package cn.leancloud.query;

import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class QueryOperation {
    public static final String AND_OP = "$and";
    public static final String EQUAL_OP = "__eq";
    public static final String OR_OP = "$or";
    private String key;
    private String op;
    private Object value;

    public QueryOperation(String str, String str2, Object obj) {
        this.key = str;
        this.op = str2;
        this.value = obj;
    }

    public String getKey() {
        return this.key;
    }

    public Object getValue() {
        return this.value;
    }

    public String getOp() {
        return this.op;
    }

    public Object toResult() {
        String str = this.op;
        if (str == null || str.equals(EQUAL_OP) || this.op.equals(OR_OP)) {
            return this.value;
        }
        HashMap map = new HashMap();
        map.put(this.op, this.value);
        return map;
    }

    public Object toResult(String str) {
        HashMap map = new HashMap();
        map.put(str, toResult());
        return map;
    }

    public boolean sameOp(QueryOperation queryOperation) {
        String str;
        String str2;
        if (queryOperation == null) {
            return false;
        }
        String str3 = this.key;
        if (str3 != null && (str2 = queryOperation.key) != null) {
            if (!str3.equals(str2)) {
                return false;
            }
        } else {
            if (str3 == null && queryOperation.key == null) {
            }
        }
        String str4 = this.op;
        if (str4 == null || (str = queryOperation.op) == null) {
            return str4 == null && queryOperation.op == null;
        }
        return str4.equals(str);
    }

    public int hashCode() {
        String str = this.key;
        int iHashCode = ((str == null ? 0 : str.hashCode()) + 31) * 31;
        String str2 = this.op;
        int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
        Object obj = this.value;
        return iHashCode2 + (obj != null ? obj.hashCode() : 0);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        QueryOperation queryOperation = (QueryOperation) obj;
        String str = this.key;
        if (str == null) {
            if (queryOperation.key != null) {
                return false;
            }
        } else if (!str.equals(queryOperation.key)) {
            return false;
        }
        String str2 = this.op;
        if (str2 == null) {
            if (queryOperation.op != null) {
                return false;
            }
        } else if (!str2.equals(queryOperation.op)) {
            return false;
        }
        Object obj2 = this.value;
        if (obj2 == null) {
            if (queryOperation.value != null) {
                return false;
            }
        } else if (!obj2.equals(queryOperation.value)) {
            return false;
        }
        return true;
    }
}
