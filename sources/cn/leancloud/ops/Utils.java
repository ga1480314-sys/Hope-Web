package cn.leancloud.ops;

import cn.leancloud.LCFile;
import cn.leancloud.LCObject;
import cn.leancloud.LCRelation;
import cn.leancloud.Transformer;
import cn.leancloud.codec.Base64;
import cn.leancloud.gson.ObjectDeserializer;
import cn.leancloud.json.JSONObject;
import cn.leancloud.types.LCGeoPoint;
import cn.leancloud.utils.StringUtil;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import org.eclipse.jgit.lib.Constants;
import org.eclipse.jgit.util.HttpSupport;

/* JADX INFO: loaded from: classes.dex */
public class Utils {
    private static final String typeTag = "__type";

    public static Map<String, Object> createPointerArrayOpMap(String str, String str2, Collection<LCObject> collection) {
        HashMap map = new HashMap();
        map.put("__op", str2);
        ArrayList arrayList = new ArrayList();
        Iterator<LCObject> it = collection.iterator();
        while (it.hasNext()) {
            arrayList.add(mapFromPointerObject(it.next()));
        }
        map.put(Constants.OBJECTS, arrayList);
        HashMap map2 = new HashMap();
        map2.put(str, map);
        return map2;
    }

    public static Map<String, Object> mapFromPointerObject(LCObject lCObject) {
        return mapFromAVObject(lCObject, false);
    }

    public static Map<String, Object> mapFromGeoPoint(LCGeoPoint lCGeoPoint) {
        HashMap map = new HashMap();
        map.put(typeTag, "GeoPoint");
        map.put("latitude", Double.valueOf(lCGeoPoint.getLatitude()));
        map.put("longitude", Double.valueOf(lCGeoPoint.getLongitude()));
        return map;
    }

    public static LCGeoPoint geoPointFromMap(Map<String, Object> map) {
        return new LCGeoPoint(((Number) map.get("latitude")).doubleValue(), ((Number) map.get("longitude")).doubleValue());
    }

    public static LCObject parseObjectFromMap(Map<String, Object> map) {
        LCObject lCObjectObjectFromClassName = Transformer.objectFromClassName((String) map.get(LCObject.KEY_CLASSNAME));
        map.remove(typeTag);
        lCObjectObjectFromClassName.resetServerData(map);
        return lCObjectObjectFromClassName;
    }

    public static byte[] dataFromMap(Map<String, Object> map) {
        return Base64.decode((String) map.get("base64"), 2);
    }

    public static Date dateFromMap(Map<String, Object> map) {
        return StringUtil.dateFromString((String) map.get("iso"));
    }

    public static Map<String, Object> mapFromDate(Date date) {
        HashMap map = new HashMap();
        map.put(typeTag, HttpSupport.HDR_DATE);
        map.put("iso", StringUtil.stringFromDate(date));
        return map;
    }

    public static Map<String, Object> mapFromByteArray(byte[] bArr) {
        HashMap map = new HashMap();
        map.put(typeTag, "Bytes");
        map.put("base64", Base64.encodeToString(bArr, 2));
        return map;
    }

    public static Map<String, Object> mapFromFile(LCFile lCFile) {
        HashMap map = new HashMap();
        map.put(typeTag, LCFile.CLASS_NAME);
        map.put("metaData", lCFile.getMetaData());
        map.put("id", lCFile.getName());
        return map;
    }

    public static Map<String, Object> mapFromAVObject(LCObject lCObject, boolean z) {
        HashMap map = new HashMap();
        map.put(LCObject.KEY_CLASSNAME, lCObject.internalClassName());
        if (!StringUtil.isEmpty(lCObject.getObjectId())) {
            map.put(LCObject.KEY_OBJECT_ID, lCObject.getObjectId());
        }
        if (!z) {
            map.put(typeTag, "Pointer");
        } else {
            map.put(typeTag, "Object");
            Map<String, Object> parsedMap = getParsedMap(lCObject.getServerData(), false);
            if (parsedMap != null && !parsedMap.isEmpty()) {
                map.putAll(parsedMap);
            }
        }
        return map;
    }

    public static Map<String, Object> getParsedMap(Map<String, Object> map) {
        return getParsedMap(map, false);
    }

    public static Map<String, Object> getParsedMap(Map<String, Object> map, boolean z) {
        HashMap map2 = new HashMap(map.size());
        for (Map.Entry<String, Object> entry : map.entrySet()) {
            map2.put(entry.getKey(), getParsedObject(entry.getValue(), z));
        }
        return map2;
    }

    public static List getParsedList(Collection collection) {
        ArrayList arrayList = new ArrayList(collection.size());
        Iterator it = collection.iterator();
        while (it.hasNext()) {
            arrayList.add(getParsedObject(it.next()));
        }
        return arrayList;
    }

    public static List getParsedList(Collection collection, boolean z) {
        if (!z) {
            return getParsedList(collection);
        }
        ArrayList arrayList = new ArrayList(collection.size());
        Iterator it = collection.iterator();
        while (it.hasNext()) {
            arrayList.add(getParsedObject(it.next(), true));
        }
        return arrayList;
    }

    public static Object getParsedObject(Object obj) {
        return getParsedObject(obj, false);
    }

    public static Object getParsedObject(Object obj, boolean z) {
        if (obj == null) {
            return null;
        }
        if (obj instanceof Map) {
            return getParsedMap((Map) obj, z);
        }
        if (obj instanceof Collection) {
            return getParsedList((Collection) obj, z);
        }
        if (obj instanceof LCObject) {
            if (!z) {
                return mapFromPointerObject((LCObject) obj);
            }
            return mapFromAVObject((LCObject) obj, true);
        }
        if (obj instanceof LCGeoPoint) {
            return mapFromGeoPoint((LCGeoPoint) obj);
        }
        if (obj instanceof Date) {
            return mapFromDate((Date) obj);
        }
        if (obj instanceof byte[]) {
            return mapFromByteArray((byte[]) obj);
        }
        return obj instanceof LCFile ? mapFromFile((LCFile) obj) : obj;
    }

    public static Map<String, Object> createArrayOpMap(String str, String str2, Collection<?> collection) {
        HashMap map = new HashMap();
        map.put("__op", str2);
        ArrayList arrayList = new ArrayList();
        Iterator<?> it = collection.iterator();
        while (it.hasNext()) {
            arrayList.add(getParsedObject(it.next()));
        }
        map.put(Constants.OBJECTS, arrayList);
        HashMap map2 = new HashMap();
        map2.put(str, map);
        return map2;
    }

    public static LCRelation objectFromRelationMap(Map<String, Object> map) {
        return new LCRelation((String) map.get(LCObject.KEY_CLASSNAME));
    }

    public static LCFile fileFromMap(Map<String, Object> map) {
        LCFile lCFile = new LCFile("", "");
        lCFile.resetServerData(map);
        Object obj = map.get("metaData");
        if (obj != null && (obj instanceof Map)) {
            lCFile.getMetaData().putAll((Map) obj);
        }
        return lCFile;
    }

    public static List getObjectFrom(Collection collection) {
        ArrayList arrayList = new ArrayList();
        Iterator it = collection.iterator();
        while (it.hasNext()) {
            arrayList.add(getObjectFrom(it.next()));
        }
        return arrayList;
    }

    public static Object getObjectFrom(Map<String, Object> map) {
        String str;
        Object obj = map.get(typeTag);
        if (obj == null || !(obj instanceof String)) {
            if (map.containsKey(LCObject.KEY_CLASSNAME) && map.containsKey(ObjectDeserializer.KEY_SERVERDATA)) {
                LCObject lCObjectObjectFromClassName = Transformer.objectFromClassName((String) (map.containsKey(LCObject.KEY_CLASSNAME) ? map.get(LCObject.KEY_CLASSNAME) : map.get("@type")));
                Map map2 = (Map) map.get(ObjectDeserializer.KEY_SERVERDATA);
                if (map2.containsKey(LCObject.KEY_CLASSNAME)) {
                    map2.remove(LCObject.KEY_CLASSNAME);
                }
                HashMap map3 = new HashMap();
                for (Map.Entry entry : map2.entrySet()) {
                    String str2 = (String) entry.getKey();
                    Object value = entry.getValue();
                    if ((value instanceof String) || (value instanceof Number) || (value instanceof Boolean) || (value instanceof Byte) || (value instanceof Character)) {
                        map3.put(str2, value);
                    } else if ((value instanceof Map) || (value instanceof JSONObject)) {
                        map3.put(str2, getObjectFrom(value));
                    } else if (value instanceof Collection) {
                        map3.put(str2, getObjectFrom(value));
                    } else if (value != null) {
                        map3.put(str2, value);
                    }
                }
                lCObjectObjectFromClassName.resetServerData(map3);
                return lCObjectObjectFromClassName;
            }
            if (map.containsKey("@type") && (map.get("@type") instanceof String) && (str = (String) map.get("@type")) != null && str.startsWith("cn.leancloud.")) {
                try {
                    LCObject lCObject = (LCObject) Class.forName(str).newInstance();
                    map.remove("@type");
                    HashMap map4 = new HashMap();
                    for (Map.Entry<String, Object> entry2 : map.entrySet()) {
                        String key = entry2.getKey();
                        Object value2 = entry2.getValue();
                        if ((value2 instanceof String) || (value2 instanceof Number) || (value2 instanceof Boolean) || (value2 instanceof Byte) || (value2 instanceof Character)) {
                            map4.put(key, value2);
                        } else if ((value2 instanceof Map) || (value2 instanceof JSONObject)) {
                            map4.put(key, getObjectFrom(value2));
                        } else if (value2 instanceof Collection) {
                            map4.put(key, getObjectFrom(value2));
                        } else if (value2 != null) {
                            map4.put(key, value2);
                        }
                    }
                    lCObject.resetServerData(map4);
                    return lCObject;
                } catch (ClassNotFoundException e) {
                    e.printStackTrace();
                } catch (IllegalAccessException e2) {
                    e2.printStackTrace();
                } catch (InstantiationException e3) {
                    e3.printStackTrace();
                }
            }
            HashMap map5 = new HashMap(map.size());
            for (Map.Entry<String, Object> entry3 : map.entrySet()) {
                map5.put(entry3.getKey(), getObjectFrom(entry3.getValue()));
            }
            return map5;
        }
        map.remove(typeTag);
        if (obj.equals("Pointer") || obj.equals("Object")) {
            LCObject lCObjectObjectFromClassName2 = Transformer.objectFromClassName((String) map.get(LCObject.KEY_CLASSNAME));
            map.remove(LCObject.KEY_CLASSNAME);
            for (Map.Entry<String, Object> entry4 : map.entrySet()) {
                String key2 = entry4.getKey();
                Object value3 = entry4.getValue();
                if ((value3 instanceof String) || (value3 instanceof Number) || (value3 instanceof Boolean) || (value3 instanceof Byte) || (value3 instanceof Character)) {
                    lCObjectObjectFromClassName2.getServerData().put(key2, value3);
                } else if ((value3 instanceof Map) || (value3 instanceof JSONObject)) {
                    lCObjectObjectFromClassName2.getServerData().put(key2, getObjectFrom(value3));
                } else if (value3 instanceof Collection) {
                    lCObjectObjectFromClassName2.getServerData().put(key2, getObjectFrom(value3));
                } else if (value3 != null) {
                    lCObjectObjectFromClassName2.getServerData().put(key2, value3);
                }
            }
            return lCObjectObjectFromClassName2;
        }
        if (obj.equals("GeoPoint")) {
            return geoPointFromMap(map);
        }
        if (obj.equals("Bytes")) {
            return dataFromMap(map);
        }
        if (obj.equals(HttpSupport.HDR_DATE)) {
            return dateFromMap(map);
        }
        if (obj.equals("Relation")) {
            return objectFromRelationMap(map);
        }
        return obj.equals("File") ? fileFromMap(map) : map;
    }

    public static Object getObjectFrom(Object obj) {
        if (obj instanceof Collection) {
            return getObjectFrom((Collection) obj);
        }
        return ((obj instanceof Map) || (obj instanceof JSONObject)) ? getObjectFrom((Map<String, Object>) obj) : obj;
    }

    public static Map<String, Object> makeCompletedRequest(String str, String str2, String str3, Map<String, Object> map) {
        if (map == null || StringUtil.isEmpty(str2) || StringUtil.isEmpty(str3)) {
            return null;
        }
        map.put(BaseOperation.KEY_INTERNAL_ID, str);
        HashMap map2 = new HashMap();
        map2.put(BaseOperation.KEY_BODY, map);
        map2.put("path", str2);
        map2.put(BaseOperation.KEY_HTTP_METHOD, str3);
        return map2;
    }
}
