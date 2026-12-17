package cn.leancloud.search;

import cn.leancloud.types.LCGeoPoint;
import com.umeng.analytics.pro.d;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class LCSearchSortBuilder {
    private final List<Object> sortFields = new ArrayList();

    public static LCSearchSortBuilder newBuilder() {
        return new LCSearchSortBuilder();
    }

    public LCSearchSortBuilder orderByAscending(String str, String str2, String str3) {
        return addField(str, "asc", str2, str3);
    }

    public LCSearchSortBuilder orderByAscending(String str, String str2) {
        return orderByAscending(str, str2, "last");
    }

    public LCSearchSortBuilder orderByAscending(String str) {
        return orderByAscending(str, "avg");
    }

    public LCSearchSortBuilder orderByDescending(String str, String str2, String str3) {
        return addField(str, "desc", str2, str3);
    }

    public LCSearchSortBuilder orderByDescending(String str, String str2) {
        return orderByDescending(str, str2, "last");
    }

    public LCSearchSortBuilder orderByDescending(String str) {
        return orderByDescending(str, "avg");
    }

    private LCSearchSortBuilder addField(String str, String str2, String str3, String str4) {
        HashMap map = new HashMap();
        HashMap map2 = new HashMap();
        map2.put("order", str2);
        map2.put("mode", str3);
        map2.put("missing", "_" + str4);
        map.put(str, map2);
        this.sortFields.add(map);
        return this;
    }

    public LCSearchSortBuilder whereNear(String str, LCGeoPoint lCGeoPoint) {
        return whereNear(str, lCGeoPoint, "asc");
    }

    public LCSearchSortBuilder whereNear(String str, LCGeoPoint lCGeoPoint, String str2) {
        return whereNear(str, lCGeoPoint, str2, "avg", "km");
    }

    public LCSearchSortBuilder whereNear(String str, LCGeoPoint lCGeoPoint, String str2, String str3, String str4) {
        HashMap map = new HashMap();
        HashMap map2 = new HashMap();
        HashMap map3 = new HashMap();
        map3.put(d.C, Double.valueOf(lCGeoPoint.getLatitude()));
        map3.put("lon", Double.valueOf(lCGeoPoint.getLongitude()));
        map2.put(str, map3);
        map2.put("unit", str4);
        map2.put("mode", str3);
        map2.put("order", str2);
        map.put("_geo_distance", map2);
        this.sortFields.add(map);
        return this;
    }

    public List<Object> getSortFields() {
        return this.sortFields;
    }
}
