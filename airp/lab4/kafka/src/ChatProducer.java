import java.util.Properties;
import java.util.Scanner;
import org.apache.kafka.clients.producer.KafkaProducer;
import org.apache.kafka.clients.producer.ProducerRecord;
import org.apache.kafka.common.serialization.StringSerializer;

// Продюсер чата: читает строки с клавиатуры и отправляет их в топик chat.
// Подключение сразу к трём брокерам: если один упадёт, продюсер продолжит работу через остальные.
public class ChatProducer {
    public static void main(String[] args) {
        String name = args.length > 0 ? args[0] : "producer";   // имя отправителя

        Properties p = new Properties();
        p.put("bootstrap.servers", "localhost:9092,localhost:9093,localhost:9094");  // три брокера
        p.put("key.serializer", StringSerializer.class.getName());
        p.put("value.serializer", StringSerializer.class.getName());
        p.put("acks", "all");                                    // ждём подтверждения от всех реплик

        try (KafkaProducer<String, String> producer = new KafkaProducer<>(p);
             Scanner in = new Scanner(System.in, "UTF-8")) {
            System.out.println("Продюсер " + name + ". Вводите сообщения (пустая строка - выход):");
            int n = 0;
            while (in.hasNextLine()) {
                String line = in.nextLine();
                if (line.isEmpty()) {
                    break;
                }
                // ключ определяет раздел (partition): разные ключи расходятся по партициям
                String key = "k" + (n++ % 6);
                producer.send(new ProducerRecord<>("chat", key, name + ": " + line),
                        (meta, ex) -> {                          // ответ брокера: раздел и смещение
                            if (ex != null) {
                                System.out.println("Ошибка отправки: " + ex.getMessage());
                            } else {
                                System.out.println("  -> партиция " + meta.partition() + ", offset " + meta.offset());
                            }
                        });
            }
        }
    }
}
