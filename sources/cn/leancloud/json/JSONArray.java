package cn.leancloud.json;

import cn.leancloud.core.AppConfiguration;
import java.io.Serializable;
import java.lang.reflect.Type;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.sql.Timestamp;
import java.util.Collection;
import java.util.Date;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class JSONArray implements List<Object>, Cloneable, Serializable {
    public abstract JSONArray fluentAdd(int i, Object obj);

    public abstract JSONArray fluentAdd(Object obj);

    public abstract JSONArray fluentAddAll(int i, Collection<? extends Object> collection);

    public abstract JSONArray fluentAddAll(Collection<? extends Object> collection);

    public abstract JSONArray fluentClear();

    public abstract JSONArray fluentRemove(int i);

    public abstract JSONArray fluentRemove(Object obj);

    public abstract JSONArray fluentRemoveAll(Collection<?> collection);

    public abstract JSONArray fluentRetainAll(Collection<?> collection);

    public abstract JSONArray fluentSet(int i, Object obj);

    public abstract BigDecimal getBigDecimal(int i);

    public abstract BigInteger getBigInteger(int i);

    public abstract Boolean getBoolean(int i);

    public abstract boolean getBooleanValue(int i);

    public abstract Byte getByte(int i);

    public abstract byte getByteValue(int i);

    public abstract Date getDate(int i);

    public abstract Double getDouble(int i);

    public abstract double getDoubleValue(int i);

    public abstract Float getFloat(int i);

    public abstract float getFloatValue(int i);

    public abstract int getIntValue(int i);

    public abstract Integer getInteger(int i);

    public abstract JSONArray getJSONArray(int i);

    public abstract JSONObject getJSONObject(int i);

    public abstract Long getLong(int i);

    public abstract long getLongValue(int i);

    public abstract <T> T getObject(int i, Class<T> cls);

    public abstract <T> T getObject(int i, Type type);

    public abstract Short getShort(int i);

    public abstract short getShortValue(int i);

    public abstract java.sql.Date getSqlDate(int i);

    public abstract String getString(int i);

    public abstract Timestamp getTimestamp(int i);

    public abstract String toJSONString();

    public abstract <T> List<T> toJavaList(Class<T> cls);

    public static class Builder {
        public static JSONArray create(List<Object> list) {
            return AppConfiguration.getJsonParser().toJSONArray(list);
        }
    }
}
