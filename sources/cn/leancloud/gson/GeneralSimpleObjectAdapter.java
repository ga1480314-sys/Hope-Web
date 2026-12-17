package cn.leancloud.gson;

import cn.leancloud.annotation.JsonField;
import com.google.gson.TypeAdapter;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonToken;
import com.google.gson.stream.JsonWriter;
import java.io.IOException;
import java.lang.reflect.Field;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class GeneralSimpleObjectAdapter<T> extends TypeAdapter<T> {
    private Map<String, Field> displayFields = new HashMap();
    private Class targetClazz;

    public GeneralSimpleObjectAdapter(Class cls) {
        this.targetClazz = cls;
        for (Field field : cls.getDeclaredFields()) {
            String name = field.getName();
            JsonField jsonField = (JsonField) field.getAnnotation(JsonField.class);
            if (jsonField != null) {
                name = jsonField.value();
            }
            this.displayFields.put(name, field);
        }
    }

    @Override // com.google.gson.TypeAdapter
    public void write(JsonWriter jsonWriter, T t) throws IOException {
        jsonWriter.beginObject();
        for (Field field : t.getClass().getDeclaredFields()) {
            field.setAccessible(true);
            String name = field.getName();
            JsonField jsonField = (JsonField) field.getAnnotation(JsonField.class);
            if (jsonField != null) {
                name = jsonField.value();
            }
            Class<?> type = field.getType();
            try {
                if (type.equals(Character.class) || type.equals(Character.TYPE)) {
                    jsonWriter.name(name).value(field.getChar(t));
                } else if (type.equals(Boolean.class) || type.equals(Boolean.TYPE)) {
                    jsonWriter.name(name).value(field.getBoolean(t));
                } else if (type.equals(String.class)) {
                    jsonWriter.name(name).value((String) field.get(t));
                } else if (type.equals(Integer.class) || type.equals(Integer.TYPE)) {
                    jsonWriter.name(name).value((Integer) field.get(t));
                } else if (type.equals(Long.class) || type.equals(Long.TYPE)) {
                    jsonWriter.name(name).value((Long) field.get(t));
                } else if (type.equals(Float.class) || type.equals(Float.TYPE)) {
                    jsonWriter.name(name).value((Float) field.get(t));
                } else if (type.equals(Double.class) || type.equals(Double.TYPE)) {
                    jsonWriter.name(name).value((Double) field.get(t));
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        jsonWriter.endObject();
        jsonWriter.flush();
    }

    @Override // com.google.gson.TypeAdapter
    public T read(JsonReader jsonReader) throws IOException {
        Object objValueOf;
        try {
            T t = (T) this.targetClazz.newInstance();
            jsonReader.beginObject();
            String strNextName = null;
            while (jsonReader.hasNext()) {
                if (jsonReader.peek().equals(JsonToken.NAME)) {
                    strNextName = jsonReader.nextName();
                }
                Field field = this.displayFields.get(strNextName);
                jsonReader.peek();
                if (field == null) {
                    try {
                        jsonReader.skipValue();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                } else {
                    field.setAccessible(true);
                    Class<?> type = field.getType();
                    if (type.equals(String.class)) {
                        objValueOf = jsonReader.nextString();
                    } else if (type.equals(Integer.class) || type.equals(Integer.TYPE)) {
                        objValueOf = Integer.valueOf(jsonReader.nextInt());
                    } else if (type.equals(Boolean.class) || type.equals(Boolean.TYPE)) {
                        objValueOf = Boolean.valueOf(jsonReader.nextBoolean());
                    } else if (type.equals(Character.class) || type.equals(Character.TYPE)) {
                        objValueOf = jsonReader.nextString();
                    } else if (type.equals(Long.class) || type.equals(Long.TYPE)) {
                        objValueOf = Long.valueOf(jsonReader.nextLong());
                    } else if (type.equals(Float.class) || type.equals(Float.TYPE) || type.equals(Double.class) || type.equals(Double.TYPE)) {
                        objValueOf = Double.valueOf(jsonReader.nextDouble());
                    } else {
                        jsonReader.skipValue();
                        objValueOf = null;
                    }
                    if (objValueOf != null) {
                        field.set(t, objValueOf);
                    }
                }
            }
            jsonReader.endObject();
            return t;
        } catch (IllegalAccessException e2) {
            throw new RuntimeException(e2);
        } catch (InstantiationException e3) {
            throw new RuntimeException(e3);
        }
    }
}
