package cn.leancloud.gson;

import cn.leancloud.utils.StringUtil;
import com.google.gson.FieldNamingPolicy;
import com.google.gson.TypeAdapter;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonToken;
import com.google.gson.stream.JsonWriter;
import java.io.IOException;
import java.lang.reflect.Field;
import java.lang.reflect.Type;
import java.util.HashMap;
import java.util.Map;
import org.eclipse.jgit.lib.BranchConfig;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class GeneralFieldMappingObjectAdapter<T> extends TypeAdapter<T> {
    private Map<String, Type> canonicalFields = new HashMap();
    private Map<String, Type> displayFields;
    private FieldNamingPolicy fieldNamingPolicy;
    private Class targetClazz;

    public GeneralFieldMappingObjectAdapter(Class cls, Map<String, Type> map, FieldNamingPolicy fieldNamingPolicy) {
        this.targetClazz = cls;
        this.displayFields = map;
        this.fieldNamingPolicy = fieldNamingPolicy;
        if (map != null) {
            for (Map.Entry<String, Type> entry : map.entrySet()) {
                this.canonicalFields.put(toCanonicalName(entry.getKey(), fieldNamingPolicy), entry.getValue());
            }
        }
    }

    @Override // com.google.gson.TypeAdapter
    public void write(JsonWriter jsonWriter, T t) throws IOException {
        jsonWriter.beginObject();
        for (Field field : t.getClass().getDeclaredFields()) {
            field.setAccessible(true);
            String name = field.getName();
            String displayName = toDisplayName(name, this.fieldNamingPolicy);
            Type type = this.canonicalFields.get(name);
            try {
                if (type.equals(Character.class)) {
                    jsonWriter.name(displayName).value(field.getChar(t));
                } else if (type.equals(Boolean.class)) {
                    jsonWriter.name(displayName).value(field.getBoolean(t));
                } else if (type.equals(String.class)) {
                    jsonWriter.name(displayName).value((String) field.get(t));
                } else if (type.equals(Integer.class)) {
                    jsonWriter.name(displayName).value((Integer) field.get(t));
                } else if (type.equals(Long.class)) {
                    jsonWriter.name(displayName).value((Long) field.get(t));
                } else if (type.equals(Float.class)) {
                    jsonWriter.name(displayName).value((Float) field.get(t));
                } else if (type.equals(Double.class)) {
                    jsonWriter.name(displayName).value((Double) field.get(t));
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
                Type type = this.displayFields.get(strNextName);
                String canonicalName = toCanonicalName(strNextName, this.fieldNamingPolicy);
                jsonReader.peek();
                try {
                    Field declaredField = t.getClass().getDeclaredField(canonicalName);
                    if (type == null || declaredField == null) {
                        jsonReader.skipValue();
                    } else {
                        declaredField.setAccessible(true);
                        if (type.equals(String.class)) {
                            objValueOf = jsonReader.nextString();
                        } else if (type.equals(Integer.class)) {
                            objValueOf = Integer.valueOf(jsonReader.nextInt());
                        } else if (type.equals(Boolean.class)) {
                            objValueOf = Boolean.valueOf(jsonReader.nextBoolean());
                        } else if (type.equals(Character.class)) {
                            objValueOf = jsonReader.nextString();
                        } else if (type.equals(Long.class)) {
                            objValueOf = Long.valueOf(jsonReader.nextLong());
                        } else {
                            objValueOf = (type.equals(Float.class) || type.equals(Double.class)) ? Double.valueOf(jsonReader.nextDouble()) : null;
                        }
                        declaredField.set(t, objValueOf);
                    }
                } catch (Exception e) {
                    e.printStackTrace();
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

    private static String toCanonicalName(String str, FieldNamingPolicy fieldNamingPolicy) {
        String str2;
        if (FieldNamingPolicy.IDENTITY == fieldNamingPolicy) {
            return str;
        }
        if (FieldNamingPolicy.LOWER_CASE_WITH_UNDERSCORES == fieldNamingPolicy) {
            str2 = "_";
        } else if (FieldNamingPolicy.LOWER_CASE_WITH_DASHES == fieldNamingPolicy) {
            str2 = "-";
        } else {
            str2 = FieldNamingPolicy.LOWER_CASE_WITH_DOTS == fieldNamingPolicy ? BranchConfig.LOCAL_REPOSITORY : "";
        }
        if (StringUtil.isEmpty(str) || StringUtil.isEmpty(str2)) {
            return str;
        }
        StringBuilder sb = new StringBuilder();
        for (String str3 : str.split(str2)) {
            if (!StringUtil.isEmpty(str3)) {
                if (sb.length() == 0) {
                    sb.append(str3);
                } else {
                    sb.append(str3.substring(0, 1).toUpperCase());
                    sb.append(str3.substring(1).toLowerCase());
                }
            }
        }
        return sb.toString();
    }

    private static String toDisplayName(String str, FieldNamingPolicy fieldNamingPolicy) {
        String str2;
        if (FieldNamingPolicy.IDENTITY == fieldNamingPolicy) {
            return str;
        }
        if (FieldNamingPolicy.LOWER_CASE_WITH_UNDERSCORES == fieldNamingPolicy) {
            str2 = "_";
        } else if (FieldNamingPolicy.LOWER_CASE_WITH_DASHES == fieldNamingPolicy) {
            str2 = "-";
        } else {
            str2 = FieldNamingPolicy.LOWER_CASE_WITH_DOTS == fieldNamingPolicy ? BranchConfig.LOCAL_REPOSITORY : "";
        }
        if (StringUtil.isEmpty(str) || StringUtil.isEmpty(str2)) {
            return str;
        }
        StringBuilder sb = new StringBuilder();
        int i = 0;
        while (i < str.length()) {
            int i2 = i + 1;
            String strSubstring = str.substring(i, i2);
            if (strSubstring.equals(strSubstring.toUpperCase()) && !Character.isDigit(strSubstring.charAt(0))) {
                sb.append(str2);
            }
            sb.append(strSubstring.toLowerCase());
            i = i2;
        }
        return sb.toString();
    }
}
