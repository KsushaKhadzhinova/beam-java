package com.example.service;

import java.util.LinkedHashMap;
import java.util.Map;
import javax.ws.rs.GET;
import javax.ws.rs.Path;
import javax.ws.rs.Produces;
import javax.ws.rs.QueryParam;
import javax.ws.rs.core.MediaType;

// Вариант 2: web-сервис перевода с русского на английский и наоборот.
// Сделан по образцу TimeResource из методички: те же три аннотации.
@Path("/translate")                       // адрес ресурса: /api/translate
public class TranslateResource {

    // Словарь рус -> англ (обратный перевод ищется по значениям)
    private static final Map<String, String> DICT = new LinkedHashMap<>();
    static {
        DICT.put("привет", "hello");
        DICT.put("дом", "house");
        DICT.put("книга", "book");
        DICT.put("студент", "student");
        DICT.put("компьютер", "computer");
        DICT.put("вода", "water");
        DICT.put("солнце", "sun");
    }

    @GET                                  // отвечает на HTTP-запрос GET
    @Produces(MediaType.APPLICATION_JSON + "; charset=UTF-8")   // ответ в формате JSON
    public String translate(@QueryParam("word") String word) {  // слово берём из ?word=...
        String w = word == null ? "" : word.trim().toLowerCase();
        String result = null;
        if (DICT.containsKey(w)) {                 // русский -> английский
            result = DICT.get(w);
        } else {
            for (Map.Entry<String, String> e : DICT.entrySet()) {   // английский -> русский
                if (e.getValue().equals(w)) {
                    result = e.getKey();
                }
            }
        }
        if (result == null) {
            result = "не найдено";
        }
        // JSON собираем строкой, как getCurrentTime() в методичке
        return "{\"word\": \"" + w + "\", \"translation\": \"" + result + "\"}";
    }
}
