package cn.leancloud.utils;

import cn.leancloud.core.AppConfiguration;
import cn.leancloud.json.JSON;
import cn.leancloud.json.JSONObject;
import java.lang.reflect.Type;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.concurrent.ConcurrentMap;

/* JADX INFO: loaded from: classes.dex */
public class LCUtils {
    public static final double earthMeanRadiusInKM = 6378.14d;

    public static double distance(double d, double d2, double d3, double d4, double d5, double d6) {
        double radians = Math.toRadians(d2 - d);
        double d7 = radians / 2.0d;
        double radians2 = Math.toRadians(d4 - d3) / 2.0d;
        double dSin = (Math.sin(d7) * Math.sin(d7)) + (Math.cos(Math.toRadians(d)) * Math.cos(Math.toRadians(d2)) * Math.sin(radians2) * Math.sin(radians2));
        return Math.sqrt(Math.pow(Math.atan2(Math.sqrt(dSin), Math.sqrt(1.0d - dSin)) * 2.0d * 6378.14d * 1000.0d, 2.0d) + Math.pow(d5 - d6, 2.0d));
    }

    public static String getJSONString(Map<String, Object> map) {
        return JSON.toJSONString(map);
    }

    public static Map<String, Object> createMap(String str, Object obj) {
        return createStringObjectMap(str, obj);
    }

    public static Map<String, Object> createStringObjectMap(String str, Object obj) {
        HashMap map = new HashMap();
        if (obj != null) {
            map.put(str, obj);
        }
        return map;
    }

    public static JSONObject getJSONObjectFromMap(Map<String, Object> map) {
        return AppConfiguration.getJsonParser().toJSONObject(map);
    }

    public static List<JSONObject> getObjectListFromMapList(List<Map<String, Object>> list) {
        ArrayList arrayList = new ArrayList();
        if (list != null) {
            Iterator<Map<String, Object>> it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(getJSONObjectFromMap(it.next()));
            }
        }
        return arrayList;
    }

    public static String jsonStringFromMapWithNull(Object obj) {
        return JSON.toJSONString(obj);
    }

    public static String jsonStringFromObjectWithNull(Object obj) {
        return JSON.toJSONString(obj);
    }

    public static long getCurrentTimestamp() {
        return System.currentTimeMillis();
    }

    public static boolean equals(Object obj, Object obj2) {
        return Objects.equals(obj, obj2);
    }

    public static int hash(Object... objArr) {
        return Arrays.hashCode(objArr);
    }

    public static void ensureElementsNotNull(List<String> list, String str) {
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            if (it.next() == null) {
                throw new NullPointerException(str);
            }
        }
    }

    public static double normalize2Double(int i, Double d) {
        return normalize2Double(i, BigDecimal.valueOf(d.doubleValue()));
    }

    public static double normalize2Double(int i, BigDecimal bigDecimal) {
        return bigDecimal.setScale(i, 4).doubleValue();
    }

    public static void mergeConcurrentMap(ConcurrentMap<String, Object> concurrentMap, Map<String, Object> map) {
        if (concurrentMap == null || map == null) {
            return;
        }
        for (Map.Entry<String, Object> entry : map.entrySet()) {
            if (entry.getKey() != null && entry.getValue() != null) {
                concurrentMap.put(entry.getKey(), entry.getValue());
            }
        }
    }

    public static boolean isPrimitive(Type type) {
        return (type instanceof Class) && ((Class) type).isPrimitive();
    }

    public static void putAllWithNullFilter(Map<String, Object> map, Map<String, Object> map2) {
        if (map == null || map2 == null) {
            return;
        }
        for (Map.Entry<String, Object> entry : map2.entrySet()) {
            if (entry.getValue() != null) {
                map.put(entry.getKey(), entry.getValue());
            }
        }
    }
}
