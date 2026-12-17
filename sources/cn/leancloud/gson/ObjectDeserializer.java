package cn.leancloud.gson;

import cn.leancloud.LCFile;
import cn.leancloud.LCInstallation;
import cn.leancloud.LCObject;
import cn.leancloud.LCRole;
import cn.leancloud.LCStatus;
import cn.leancloud.LCUser;
import cn.leancloud.Transformer;
import cn.leancloud.json.JSONObject;
import cn.leancloud.ops.Utils;
import cn.leancloud.utils.StringUtil;
import com.google.gson.JsonDeserializationContext;
import com.google.gson.JsonDeserializer;
import com.google.gson.JsonElement;
import com.google.gson.JsonParseException;
import java.lang.reflect.Type;
import java.util.Collection;
import java.util.Map;
import org.eclipse.jgit.lib.BranchConfig;

/* JADX INFO: loaded from: classes.dex */
public class ObjectDeserializer implements JsonDeserializer<LCObject> {
    public static final String KEY_SERVERDATA = "serverData";
    public static final String KEY_VERSION = "_version";
    private MapDeserializerDoubleAsIntFix mapDeserializer = new MapDeserializerDoubleAsIntFix();

    private LCObject generateObject(Map<String, Object> map, String str) {
        LCObject lCObject;
        if (map.containsKey(KEY_VERSION)) {
            str = (String) map.get(LCObject.KEY_CLASSNAME);
            if (map.containsKey(KEY_SERVERDATA)) {
                map = (Map) map.get(KEY_SERVERDATA);
            }
        } else if (map.containsKey(LCObject.KEY_CLASSNAME)) {
            str = (String) map.get(LCObject.KEY_CLASSNAME);
            map.remove(LCObject.KEY_CLASSNAME);
            if (map.containsKey(KEY_SERVERDATA)) {
                Map<? extends String, ? extends Object> map2 = (Map) map.get(KEY_SERVERDATA);
                map.remove(KEY_SERVERDATA);
                map.putAll(map2);
            }
            map.remove("operationQueue");
        }
        if (str.endsWith(LCFile.class.getCanonicalName())) {
            lCObject = new LCFile();
        } else if (str.endsWith(LCUser.class.getCanonicalName())) {
            lCObject = new LCUser();
        } else if (str.endsWith(LCInstallation.class.getCanonicalName())) {
            lCObject = new LCInstallation();
        } else if (str.endsWith(LCStatus.class.getCanonicalName())) {
            lCObject = new LCStatus();
        } else if (str.endsWith(LCRole.class.getCanonicalName())) {
            lCObject = new LCRole();
        } else if (!StringUtil.isEmpty(str) && str.indexOf(BranchConfig.LOCAL_REPOSITORY) < 0) {
            lCObject = Transformer.objectFromClassName(str);
        } else {
            lCObject = new LCObject();
        }
        map.remove("@type");
        for (Map.Entry<String, Object> entry : map.entrySet()) {
            String key = entry.getKey();
            Object value = entry.getValue();
            if ((value instanceof String) || (value instanceof Number) || (value instanceof Boolean) || (value instanceof Byte) || (value instanceof Character)) {
                lCObject.getServerData().put(key, value);
            } else if ((value instanceof Map) || (value instanceof JSONObject)) {
                lCObject.getServerData().put(key, Utils.getObjectFrom(value));
            } else if (value instanceof Collection) {
                lCObject.getServerData().put(key, Utils.getObjectFrom(value));
            } else if (value != null) {
                lCObject.getServerData().put(key, value);
            }
        }
        return lCObject;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.google.gson.JsonDeserializer
    public LCObject deserialize(JsonElement jsonElement, Type type, JsonDeserializationContext jsonDeserializationContext) throws JsonParseException {
        if (jsonElement == null || !jsonElement.isJsonObject()) {
            return null;
        }
        return generateObject(this.mapDeserializer.deserialize(jsonElement, type, jsonDeserializationContext), ((Class) type).getCanonicalName());
    }
}
