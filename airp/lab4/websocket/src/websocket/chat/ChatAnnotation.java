package websocket.chat;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArraySet;
import java.util.concurrent.atomic.AtomicInteger;

import javax.websocket.OnClose;
import javax.websocket.OnError;
import javax.websocket.OnMessage;
import javax.websocket.OnOpen;
import javax.websocket.Session;
import javax.websocket.server.ServerEndpoint;

// Web-socket чат из Tomcat (examples), метод incoming изменён по методичке.
// Вариант 2: на слово клиента сокет отвечает переводом из web-сервиса TranslateService.
@ServerEndpoint(value = "/websocket/chat")      // адрес сокета: ws://host/examples/websocket/chat
public class ChatAnnotation {

    // Адрес web-сервиса перевода (порт 8079 из методички)
    private static final String SERVICE = "http://localhost:8079/TranslateService/api/translate?word=";

    private static final String GUEST_PREFIX = "Guest";
    private static final AtomicInteger connectionIds = new AtomicInteger(0);          // счётчик гостей
    private static final Set<ChatAnnotation> connections = new CopyOnWriteArraySet<>(); // все открытые соединения

    private final String nickname;   // имя гостя
    private Session session;         // сессия сокета этого клиента

    public ChatAnnotation() {
        nickname = GUEST_PREFIX + connectionIds.getAndIncrement();
    }

    @OnOpen                          // клиент подключился
    public void start(Session session) {
        this.session = session;
        connections.add(this);
        String message = String.format("* %s %s", nickname, "has joined.");
        broadcast(message);
    }

    @OnClose                         // клиент отключился
    public void end() {
        connections.remove(this);
        String message = String.format("* %s %s", nickname, "has disconnected.");
        broadcast(message);
    }

    @OnMessage                       // пришло сообщение от клиента
    public void incoming(String message) {
        // Просим web-сервис перевести слово; если сервис не нашёл слово, это обычная реплика чата
        String translation = translate(message.trim());
        if (translation != null) {
            broadcast(message.trim() + " = " + translation);
        } else {
            String filteredMessage = String.format("%s: %s", nickname, message);
            broadcast(filteredMessage);
        }
    }

    @OnError
    public void onError(Throwable t) {
        // Обработка ошибок
    }

    // Рассылка сообщения всем подключённым клиентам
    private static void broadcast(String msg) {
        for (ChatAnnotation client : connections) {
            try {
                synchronized (client) {
                    client.session.getBasicRemote().sendText(msg);
                }
            } catch (IOException e) {
                connections.remove(client);
                try {
                    client.session.close();
                } catch (IOException e1) {

                }
                String message = String.format("* %s %s", client.nickname, "has been disconnected.");
                broadcast(message);
            }
        }
    }

    // Вызов web-сервиса: GET .../api/translate?word=слово, из JSON берём поле translation
    private String translate(String word) {
        if (word.isEmpty()) {
            return null;
        }
        try {
            URL url = new URL(SERVICE + URLEncoder.encode(word, "UTF-8"));
            HttpURLConnection c = (HttpURLConnection) url.openConnection();
            BufferedReader in = new BufferedReader(new InputStreamReader(c.getInputStream(), "UTF-8"));
            String json = in.readLine();
            in.close();
            String key = "\"translation\": \"";
            int from = json.indexOf(key) + key.length();
            String result = json.substring(from, json.indexOf("\"", from));
            return result.equals("не найдено") ? null : result;
        } catch (IOException e) {
            return null;             // сервис недоступен: сообщение уйдёт как обычное
        }
    }
}
