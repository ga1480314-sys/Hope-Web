package cn.leancloud.json;

import cn.leancloud.core.AppConfiguration;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class JSON {
    public static <T> T parseObject(String str, Class<T> cls) {
        return (T) AppConfiguration.getJsonParser().parseObject(str, cls);
    }

    public static <T> T parseObject(String str, TypeReference<T> typeReference) {
        return (T) AppConfiguration.getJsonParser().parseObject(str, typeReference);
    }

    public static JSONObject parseObject(String str) {
        return AppConfiguration.getJsonParser().parseObject(str);
    }

    public static JSONArray parseArray(String str) {
        return AppConfiguration.getJsonParser().parseArray(str);
    }

    public static <T> List<T> parseArray(String str, Class<T> cls) {
        return AppConfiguration.getJsonParser().parseArray(str, cls);
    }

    public static Object parse(String str) {
        return AppConfiguration.getJsonParser().parse(str);
    }

    public static <T> T toJavaObject(JSONObject jSONObject, Class<T> cls) {
        return (T) AppConfiguration.getJsonParser().toJavaObject(jSONObject, cls);
    }

    public static String toJSONString(Object obj) {
        return AppConfiguration.getJsonParser().toJSONString(obj);
    }
}
