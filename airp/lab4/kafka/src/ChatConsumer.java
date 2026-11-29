import java.time.Duration;
import java.util.Collection;
import java.util.Collections;
import java.util.Properties;
import org.apache.kafka.clients.consumer.ConsumerRebalanceListener;
import org.apache.kafka.clients.consumer.ConsumerRecord;
import org.apache.kafka.clients.consumer.KafkaConsumer;
import org.apache.kafka.common.TopicPartition;
import org.apache.kafka.common.serialization.StringDeserializer;

// Потребитель чата: все потребители в одной группе chat-group, партиции топика делятся между ними.
// Подключение к трём брокерам. Если один потребитель завершится, Kafka сама перераспределит партиции.
public class ChatConsumer {
    public static void main(String[] args) {
        String name = args.length > 0 ? args[0] : "consumer";    // имя потребителя

        Properties p = new Properties();
        p.put("bootstrap.servers", "localhost:9092,localhost:9093,localhost:9094");  // три брокера
        p.put("group.id", "chat-group");                         // общая группа
        p.put("key.deserializer", StringDeserializer.class.getName());
        p.put("value.deserializer", StringDeserializer.class.getName());
        p.put("auto.offset.reset", "earliest");                  // новая группа читает с начала
        p.put("session.timeout.ms", "10000");                    // через 10 с тишины потребитель считается упавшим

        KafkaConsumer<String, String> consumer = new KafkaConsumer<>(p);
        consumer.subscribe(Collections.singletonList("chat"), new ConsumerRebalanceListener() {
            public void onPartitionsRevoked(Collection<TopicPartition> parts) {
                System.out.println("[" + name + "] партиции отобраны: " + parts);
            }
            public void onPartitionsAssigned(Collection<TopicPartition> parts) {
                System.out.println("[" + name + "] получил партиции: " + parts);   // результат перераспределения
            }
        });

        System.out.println("Потребитель " + name + " запущен (Ctrl+C - 'крашнуть' его)");
        while (true) {
            for (ConsumerRecord<String, String> r : consumer.poll(Duration.ofMillis(500))) {
                System.out.println("[" + name + "] партиция " + r.partition() + ", offset " + r.offset() + ": " + r.value());
            }
        }
    }
}
