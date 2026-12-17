package cn.leancloud.gson;

import cn.leancloud.json.JSONArray;
import cn.leancloud.json.JSONObject;
import cn.leancloud.json.JSONParser;
import cn.leancloud.json.TypeReference;
import com.google.gson.JsonArray;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class GSONParser implements JSONParser {
    @Override // cn.leancloud.json.JSONParser
    public <T> T parseObject(String str, Class<T> cls) {
        return (T) GsonWrapper.parseObject(str, (Class) cls);
    }

    @Override // cn.leancloud.json.JSONParser
    public <T> T parseObject(String str, TypeReference<T> typeReference) {
        return (T) GsonWrapper.parseObject(str, typeReference.getType());
    }

    @Override // cn.leancloud.json.JSONParser
    public JSONObject parseObject(String str) {
        return new GsonObject((Map<String, Object>) GsonWrapper.parseObject(str, Map.class));
    }

    @Override // cn.leancloud.json.JSONParser
    public JSONArray parseArray(String str) {
        return new GsonArray((JsonArray) GsonWrapper.parseObject(str, JsonArray.class));
    }

    @Override // cn.leancloud.json.JSONParser
    public <T> List<T> parseArray(String str, Class<T> cls) {
        JsonArray jsonArray = (JsonArray) GsonWrapper.parseObject(str, JsonArray.class);
        ArrayList arrayList = new ArrayList(jsonArray.size());
        for (int i = 0; i < jsonArray.size(); i++) {
            arrayList.add(GsonWrapper.toJavaObject(jsonArray.get(i), cls));
        }
        return arrayList;
    }

    @Override // cn.leancloud.json.JSONParser
    public Object parse(String str) {
        return GsonWrapper.parseObject(str);
    }

    @Override // cn.leancloud.json.JSONParser
    public JSONObject toJSONObject(Map<String, Object> map) {
        if (map == null) {
            return new GsonObject();
        }
        return new GsonObject(map);
    }

    @Override // cn.leancloud.json.JSONParser
    public JSONArray toJSONArray(List<Object> list) {
        if (list == null) {
            return new GsonArray();
        }
        return new GsonArray(list);
    }

    @Override // cn.leancloud.json.JSONParser
    public <T> T toJavaObject(JSONObject jSONObject, Class<T> cls) {
        return (T) GsonWrapper.toJavaObject(((GsonObject) jSONObject).getRawObject(), cls);
    }

    @Override // cn.leancloud.json.JSONParser
    public String toJSONString(Object obj) {
        if (obj instanceof String) {
            return (String) obj;
        }
        return GsonWrapper.getGsonInstance().toJson(obj);
    }
}
