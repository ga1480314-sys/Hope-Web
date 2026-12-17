package cn.leancloud.query;

import cn.leancloud.LCObject;
import cn.leancloud.ops.Utils;
import cn.leancloud.types.LCGeoPoint;
import cn.leancloud.utils.LCUtils;
import cn.leancloud.utils.StringUtil;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.apache.tools.ant.taskdefs.optional.vss.MSVSSConstants;

/* JADX INFO: loaded from: classes.dex */
public class QueryConditions implements Cloneable {
    private boolean includeACL;
    private int limit;
    private String order;
    private Set<String> selectedKeys;
    private boolean trace;
    private int skip = -1;
    Map<String, List<QueryOperation>> where = new HashMap();
    private List<String> include = new LinkedList();
    private Map<String, String> parameters = new HashMap();

    public QueryConditions() {
        this.includeACL = false;
        this.includeACL = false;
    }

    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public QueryConditions m64clone() {
        QueryConditions queryConditions = new QueryConditions();
        queryConditions.where.putAll(this.where);
        queryConditions.include.addAll(this.include);
        queryConditions.parameters.putAll(this.parameters);
        queryConditions.selectKeys(this.selectedKeys);
        queryConditions.setLimit(this.limit);
        queryConditions.setTrace(this.trace);
        queryConditions.setSkip(this.skip);
        queryConditions.setOrder(this.order);
        queryConditions.includeACL(this.includeACL);
        return queryConditions;
    }

    public int getLimit() {
        return this.limit;
    }

    public void setLimit(int i) {
        this.limit = i;
    }

    public int getSkip() {
        return this.skip;
    }

    public void setSkip(int i) {
        this.skip = i;
    }

    public String getOrder() {
        return this.order;
    }

    public void setOrder(String str) {
        this.order = str;
    }

    public List<String> getInclude() {
        return this.include;
    }

    public void setInclude(List<String> list) {
        this.include = list;
    }

    public Set<String> getSelectedKeys() {
        return this.selectedKeys;
    }

    public void setSelectedKeys(Set<String> set) {
        this.selectedKeys = set;
    }

    public Map<String, List<QueryOperation>> getWhere() {
        return this.where;
    }

    public void setWhere(Map<String, List<QueryOperation>> map) {
        this.where = map;
    }

    public Map<String, String> getParameters() {
        return new HashMap(this.parameters);
    }

    public void setParameters(Map<String, String> map) {
        this.parameters = map;
    }

    public boolean isTrace() {
        return this.trace;
    }

    public void setTrace(boolean z) {
        this.trace = z;
    }

    public void addAscendingOrder(String str) {
        if (StringUtil.isEmpty(this.order)) {
            orderByAscending(str);
        } else {
            this.order = String.format("%s,%s", this.order, str);
        }
    }

    public void orderByAscending(String str) {
        this.order = String.format("%s", str);
    }

    public void addDescendingOrder(String str) {
        if (StringUtil.isEmpty(this.order)) {
            orderByDescending(str);
        } else {
            this.order = String.format("%s,-%s", this.order, str);
        }
    }

    public void orderByDescending(String str) {
        this.order = String.format("-%s", str);
    }

    public void include(String str) {
        this.include.add(str);
    }

    public void selectKeys(Collection<String> collection) {
        if (this.selectedKeys == null) {
            this.selectedKeys = new HashSet();
        }
        if (collection != null) {
            this.selectedKeys.addAll(collection);
        }
    }

    public boolean isIncludeACL() {
        return this.includeACL;
    }

    public void includeACL(boolean z) {
        this.includeACL = z;
    }

    public Map<String, Object> compileWhereOperationMap() {
        HashMap map = new HashMap();
        for (Map.Entry<String, List<QueryOperation>> entry : this.where.entrySet()) {
            List<QueryOperation> value = entry.getValue();
            String key = entry.getKey();
            if (key.equals(QueryOperation.OR_OP)) {
                ArrayList arrayList = new ArrayList();
                Iterator<QueryOperation> it = value.iterator();
                while (it.hasNext()) {
                    arrayList.add(it.next().toResult());
                }
                List list = (List) map.get(QueryOperation.OR_OP);
                if (list != null) {
                    list.addAll(arrayList);
                } else {
                    map.put(QueryOperation.OR_OP, arrayList);
                }
            } else if (key.equals(QueryOperation.AND_OP)) {
                ArrayList arrayList2 = new ArrayList();
                Iterator<QueryOperation> it2 = value.iterator();
                while (it2.hasNext()) {
                    arrayList2.add(it2.next().getValue());
                }
                List list2 = (List) map.get(QueryOperation.AND_OP);
                if (list2 != null) {
                    list2.addAll(arrayList2);
                } else {
                    map.put(QueryOperation.AND_OP, arrayList2);
                }
            } else {
                int size = value.size();
                if (size != 0) {
                    if (size == 1) {
                        Iterator<QueryOperation> it3 = value.iterator();
                        while (it3.hasNext()) {
                            map.put(key, it3.next().toResult());
                        }
                    } else {
                        ArrayList arrayList3 = new ArrayList();
                        HashMap map2 = new HashMap();
                        boolean z = false;
                        for (QueryOperation queryOperation : value) {
                            arrayList3.add(queryOperation.toResult(key));
                            if (QueryOperation.EQUAL_OP.equals(queryOperation.getOp())) {
                                z = true;
                            }
                            if (!z) {
                                map2.putAll((Map) queryOperation.toResult());
                            }
                        }
                        if (z) {
                            List list3 = (List) map.get(QueryOperation.AND_OP);
                            if (list3 != null) {
                                list3.addAll(arrayList3);
                            } else {
                                map.put(QueryOperation.AND_OP, arrayList3);
                            }
                        } else {
                            map.put(key, map2);
                        }
                    }
                }
            }
        }
        return map;
    }

    public Map<String, Object> assembleJsonParam() {
        HashMap map = new HashMap();
        if (this.where.keySet().size() > 0) {
            map.put("where", compileWhereOperationMap());
        }
        int i = this.limit;
        if (i > 0) {
            map.put("limit", Integer.valueOf(i));
        }
        int i2 = this.skip;
        if (i2 >= 0) {
            map.put(MSVSSConstants.WRITABLE_SKIP, Integer.valueOf(i2));
        }
        if (this.includeACL) {
            map.put("returnACL", "true");
        }
        if (!StringUtil.isEmpty(this.order)) {
            map.put("order", this.order);
        }
        List<String> list = this.include;
        if (list != null && list.size() > 0) {
            map.put("include", StringUtil.join(",", this.include));
        }
        Set<String> set = this.selectedKeys;
        if (set != null && set.size() > 0) {
            map.put("keys", StringUtil.join(",", this.selectedKeys));
        }
        return map;
    }

    public Map<String, String> assembleParameters() {
        if (this.where.keySet().size() > 0) {
            this.parameters.put("where", LCUtils.jsonStringFromMapWithNull(Utils.getParsedMap(compileWhereOperationMap())));
        }
        int i = this.limit;
        if (i > 0) {
            this.parameters.put("limit", Integer.toString(i));
        }
        int i2 = this.skip;
        if (i2 >= 0) {
            this.parameters.put(MSVSSConstants.WRITABLE_SKIP, Integer.toString(i2));
        }
        if (this.includeACL) {
            this.parameters.put("returnACL", "true");
        }
        if (!StringUtil.isEmpty(this.order)) {
            this.parameters.put("order", this.order);
        }
        List<String> list = this.include;
        if (list != null && list.size() > 0) {
            this.parameters.put("include", StringUtil.join(",", this.include));
        }
        Set<String> set = this.selectedKeys;
        if (set != null && set.size() > 0) {
            this.parameters.put("keys", StringUtil.join(",", this.selectedKeys));
        }
        return this.parameters;
    }

    public void addWhereItem(QueryOperation queryOperation) {
        List<QueryOperation> linkedList = this.where.get(queryOperation.getKey());
        if (linkedList == null) {
            linkedList = new LinkedList<>();
            this.where.put(queryOperation.getKey(), linkedList);
        }
        removeDuplications(queryOperation, linkedList);
        linkedList.add(queryOperation);
    }

    public void addWhereItem(String str, String str2, Object obj) {
        addWhereItem(new QueryOperation(str, str2, obj));
    }

    private void removeDuplications(QueryOperation queryOperation, List<QueryOperation> list) {
        Iterator<QueryOperation> it = list.iterator();
        while (it.hasNext()) {
            if (it.next().sameOp(queryOperation)) {
                it.remove();
            }
        }
    }

    public void addOrItems(QueryOperation queryOperation) {
        List<QueryOperation> linkedList = this.where.get(QueryOperation.OR_OP);
        if (linkedList == null) {
            linkedList = new LinkedList<>();
            this.where.put(QueryOperation.OR_OP, linkedList);
        }
        Iterator<QueryOperation> it = linkedList.iterator();
        while (it.hasNext()) {
            if (it.next().equals(queryOperation)) {
                it.remove();
            }
        }
        linkedList.add(queryOperation);
    }

    public void addAndItems(QueryConditions queryConditions) {
        QueryOperation queryOperation = new QueryOperation(QueryOperation.AND_OP, QueryOperation.AND_OP, queryConditions.compileWhereOperationMap());
        List<QueryOperation> linkedList = this.where.get(QueryOperation.AND_OP);
        if (linkedList == null) {
            linkedList = new LinkedList<>();
            this.where.put(QueryOperation.AND_OP, linkedList);
        }
        Iterator<QueryOperation> it = linkedList.iterator();
        while (it.hasNext()) {
            if (it.next().equals(queryOperation)) {
                it.remove();
            }
        }
        linkedList.add(queryOperation);
    }

    public void whereWithinRadians(String str, LCGeoPoint lCGeoPoint, double d) {
        whereWithinRadians(str, lCGeoPoint, d, -1.0d);
    }

    public void whereWithinRadians(String str, LCGeoPoint lCGeoPoint, double d, double d2) {
        Map<String, Object> mapCreateMap = LCUtils.createMap("$nearSphere", Utils.mapFromGeoPoint(lCGeoPoint));
        if (d >= 0.0d) {
            mapCreateMap.put("$maxDistanceInRadians", Double.valueOf(d));
        }
        if (d2 >= 0.0d) {
            mapCreateMap.put("$minDistanceInRadians", Double.valueOf(d2));
        }
        addWhereItem(new QueryOperation(str, null, mapCreateMap));
    }

    public void whereGreaterThanOrEqualTo(String str, Object obj) {
        addWhereItem(new QueryOperation(str, "$gte", obj));
    }

    public void whereContainedIn(String str, Collection<? extends Object> collection) {
        addWhereItem(str, "$in", collection);
    }

    public void whereExists(String str) {
        addWhereItem(str, "$exists", true);
    }

    public void whereGreaterThan(String str, Object obj) {
        addWhereItem(str, "$gt", obj);
    }

    public void whereLessThan(String str, Object obj) {
        addWhereItem(str, "$lt", obj);
    }

    public void whereLessThanOrEqualTo(String str, Object obj) {
        addWhereItem(str, "$lte", obj);
    }

    public void whereMatches(String str, String str2) {
        addWhereItem(str, "$regex", str2);
    }

    public void whereMatches(String str, String str2, String str3) {
        addWhereItem(str, "$regex", str2);
        addWhereItem(str, "$options", str3);
    }

    public void whereNear(String str, LCGeoPoint lCGeoPoint) {
        addWhereItem(str, "$nearSphere", Utils.mapFromGeoPoint(lCGeoPoint));
    }

    public void whereNotContainedIn(String str, Collection<? extends Object> collection) {
        addWhereItem(str, "$nin", collection);
    }

    public void whereNotEqualTo(String str, Object obj) {
        addWhereItem(str, "$ne", obj);
    }

    public void whereEqualTo(String str, Object obj) {
        if (obj instanceof LCObject) {
            addWhereItem(str, QueryOperation.EQUAL_OP, Utils.mapFromPointerObject((LCObject) obj));
        } else {
            addWhereItem(str, QueryOperation.EQUAL_OP, obj);
        }
    }

    public void whereStartsWith(String str, String str2) {
        whereMatches(str, String.format("^%s.*", str2));
    }

    public void whereWithinGeoBox(String str, LCGeoPoint lCGeoPoint, LCGeoPoint lCGeoPoint2) {
        LinkedList linkedList = new LinkedList();
        linkedList.add(Utils.mapFromGeoPoint(lCGeoPoint));
        linkedList.add(Utils.mapFromGeoPoint(lCGeoPoint2));
        addWhereItem(str, "$within", LCUtils.createMap("$box", linkedList));
    }

    public void whereWithinKilometers(String str, LCGeoPoint lCGeoPoint, double d) {
        whereWithinKilometers(str, lCGeoPoint, d, -1.0d);
    }

    public void whereWithinKilometers(String str, LCGeoPoint lCGeoPoint, double d, double d2) {
        Map<String, Object> mapCreateMap = LCUtils.createMap("$nearSphere", Utils.mapFromGeoPoint(lCGeoPoint));
        if (d >= 0.0d) {
            mapCreateMap.put("$maxDistanceInKilometers", Double.valueOf(d));
        }
        if (d2 >= 0.0d) {
            mapCreateMap.put("$minDistanceInKilometers", Double.valueOf(d2));
        }
        addWhereItem(str, null, mapCreateMap);
    }

    public void whereWithinMiles(String str, LCGeoPoint lCGeoPoint, double d) {
        whereWithinMiles(str, lCGeoPoint, d, -1.0d);
    }

    public void whereWithinMiles(String str, LCGeoPoint lCGeoPoint, double d, double d2) {
        Map<String, Object> mapCreateMap = LCUtils.createMap("$nearSphere", Utils.mapFromGeoPoint(lCGeoPoint));
        if (d >= 0.0d) {
            mapCreateMap.put("$maxDistanceInMiles", Double.valueOf(d));
        }
        if (d2 >= 0.0d) {
            mapCreateMap.put("$minDistanceInMiles", Double.valueOf(d2));
        }
        addWhereItem(str, null, mapCreateMap);
    }

    public void whereEndsWith(String str, String str2) {
        whereMatches(str, String.format(".*%s$", str2));
    }

    public void whereContains(String str, String str2) {
        whereMatches(str, String.format(".*%s.*", str2));
    }

    public void whereSizeEqual(String str, int i) {
        addWhereItem(str, "$size", Integer.valueOf(i));
    }

    public void whereContainsAll(String str, Collection<?> collection) {
        addWhereItem(str, "$all", collection);
    }

    public void whereDoesNotExist(String str) {
        addWhereItem(str, "$exists", false);
    }
}
