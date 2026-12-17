package cn.leancloud.ops;

import cn.leancloud.LCACL;
import cn.leancloud.LCFile;
import cn.leancloud.LCLogger;
import cn.leancloud.LCObject;
import cn.leancloud.codec.Base64;
import cn.leancloud.json.JSONArray;
import cn.leancloud.json.JSONObject;
import cn.leancloud.types.LCGeoPoint;
import cn.leancloud.utils.LogUtil;
import cn.leancloud.utils.StringUtil;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import org.eclipse.jgit.util.HttpSupport;

/* JADX INFO: loaded from: classes.dex */
public abstract class BaseOperation implements ObjectFieldOperation {
    static final String KEY_AMOUNT = "amount";
    public static final String KEY_BODY = "body";
    public static final String KEY_HTTP_METHOD = "method";
    public static final String KEY_INTERNAL_ID = "__internalId";
    static final String KEY_OBJECTS = "objects";
    static final String KEY_OP = "__op";
    public static final String KEY_PATH = "path";
    static final String KEY_VALUE = "value";
    static final LCLogger LOGGER = LogUtil.getLogger(BaseOperation.class);
    protected String field;
    protected boolean isFinal;
    protected String op;
    protected Object value;

    @Override // cn.leancloud.ops.ObjectFieldOperation
    public abstract Object apply(Object obj);

    @Override // cn.leancloud.ops.ObjectFieldOperation
    public abstract Map<String, Object> encode();

    public BaseOperation() {
        this.op = null;
        this.field = null;
        this.value = null;
        this.isFinal = false;
    }

    public BaseOperation(String str, String str2, Object obj, boolean z) {
        this.op = str;
        this.field = str2;
        this.value = obj;
        this.isFinal = z;
    }

    @Override // cn.leancloud.ops.ObjectFieldOperation
    public String getOperation() {
        return this.op;
    }

    @Override // cn.leancloud.ops.ObjectFieldOperation
    public String getField() {
        return this.field;
    }

    @Override // cn.leancloud.ops.ObjectFieldOperation
    public Object getValue() {
        return this.value;
    }

    public void setOp(String str) {
        this.op = str;
    }

    public void setField(String str) {
        this.field = str;
    }

    public void setValue(Object obj) {
        this.value = obj;
    }

    public boolean isFinal() {
        return this.isFinal;
    }

    public void setFinal(boolean z) {
        this.isFinal = z;
    }

    @Override // cn.leancloud.ops.ObjectFieldOperation
    public boolean checkCircleReference(Map<LCObject, Boolean> map) {
        if (map == null) {
            return false;
        }
        return checkValueCircleReference(map, this.value);
    }

    private static boolean checkValueCircleReference(Map<LCObject, Boolean> map, Object obj) {
        if (obj != null && map != null) {
            if (obj instanceof LCObject) {
                LCObject lCObject = (LCObject) obj;
                if (map.containsKey(lCObject) && map.get(lCObject).booleanValue()) {
                    return true;
                }
                boolean zHasCircleReference = lCObject.hasCircleReference(map);
                map.put(lCObject, Boolean.valueOf(zHasCircleReference));
                return zHasCircleReference;
            }
            if (obj instanceof Collection) {
                Iterator it = ((Collection) obj).iterator();
                while (it.hasNext()) {
                    if (checkValueCircleReference(map, it.next())) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    protected ObjectFieldOperation mergeWithPrevious(ObjectFieldOperation objectFieldOperation) {
        return NullOperation.gInstance;
    }

    @Override // cn.leancloud.ops.ObjectFieldOperation
    public ObjectFieldOperation merge(ObjectFieldOperation objectFieldOperation) {
        return (objectFieldOperation == null || (objectFieldOperation instanceof NullOperation) || this.isFinal) ? this : mergeWithPrevious(objectFieldOperation);
    }

    protected Object concatCollections(Object obj, Object obj2) {
        if (obj == null || obj2 == null) {
            return obj == null ? obj2 : obj;
        }
        ArrayList arrayList = new ArrayList();
        if (obj instanceof Collection) {
            arrayList.addAll((Collection) obj);
        } else {
            arrayList.add(obj);
        }
        if (obj2 instanceof Collection) {
            arrayList.addAll((Collection) obj2);
        } else {
            arrayList.add(obj2);
        }
        try {
            HashSet hashSet = new HashSet(arrayList.size());
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                hashSet.add(it.next());
            }
            return Arrays.asList(hashSet.toArray());
        } catch (Exception e) {
            LOGGER.w("failed to concat collections.", e);
            return arrayList;
        }
    }

    protected void reportIllegalOperations(ObjectFieldOperation objectFieldOperation, ObjectFieldOperation objectFieldOperation2) {
        LOGGER.w("illegal operations. current=" + objectFieldOperation.getClass().getSimpleName() + ", prev=" + objectFieldOperation2.getClass().getSimpleName());
    }

    public static Object encodeObject(Object obj) {
        return encodeObject(obj, false);
    }

    protected static Object encodeObject(Object obj, boolean z) {
        if (obj == null) {
            return null;
        }
        if (obj instanceof Map) {
            return encodeMap((Map) obj, z);
        }
        if (obj instanceof Collection) {
            return encodeCollection((Collection) obj, z);
        }
        if (obj instanceof LCObject) {
            return encodeAVObject((LCObject) obj, z);
        }
        if (obj instanceof LCGeoPoint) {
            return encodeGeoPointer((LCGeoPoint) obj);
        }
        if (obj instanceof LCACL) {
            return ((LCACL) obj).toJSONObject();
        }
        if (obj instanceof LCFile) {
            return encodeAVFile((LCFile) obj);
        }
        if (obj instanceof Date) {
            return encodeDate((Date) obj);
        }
        if (obj instanceof byte[]) {
            return encodeByteArray((byte[]) obj);
        }
        if (!(obj instanceof JSONObject)) {
            boolean z2 = obj instanceof JSONArray;
        }
        return obj;
    }

    protected static Object encodeMap(Map<String, Object> map, boolean z) {
        HashMap map2 = new HashMap(map.size());
        for (Map.Entry<String, Object> entry : map.entrySet()) {
            map2.put(entry.getKey(), encodeObject(entry.getValue(), z));
        }
        return map2;
    }

    protected static Object encodeCollection(Collection collection, boolean z) {
        ArrayList arrayList = new ArrayList(collection.size());
        Iterator it = collection.iterator();
        while (it.hasNext()) {
            arrayList.add(encodeObject(it.next(), z));
        }
        return arrayList;
    }

    protected static Object encodeAVObject(LCObject lCObject, boolean z) {
        HashMap map = new HashMap();
        map.put(LCObject.KEY_CLASSNAME, lCObject.getClassName());
        if (!StringUtil.isEmpty(lCObject.getObjectId())) {
            map.put(LCObject.KEY_OBJECT_ID, lCObject.getObjectId());
        }
        if (z) {
            map.put("__type", "Object");
            Map map2 = (Map) encodeMap(lCObject.getServerData(), false);
            if (map2 != null && !map2.isEmpty()) {
                map.putAll(map2);
            }
        } else {
            map.put("__type", "Pointer");
        }
        return map;
    }

    protected static Object encodeGeoPointer(LCGeoPoint lCGeoPoint) {
        HashMap map = new HashMap();
        map.put("__type", "GeoPoint");
        map.put("latitude", Double.valueOf(lCGeoPoint.getLatitude()));
        map.put("longitude", Double.valueOf(lCGeoPoint.getLongitude()));
        return map;
    }

    protected static Object encodeAVFile(LCFile lCFile) {
        HashMap map = new HashMap();
        map.put("__type", LCFile.CLASS_NAME);
        map.put("metaData", lCFile.getMetaData());
        map.put("id", lCFile.getName());
        return map;
    }

    protected static Object encodeByteArray(byte[] bArr) {
        HashMap map = new HashMap();
        map.put("__type", "Bytes");
        map.put("base64", Base64.encodeToString(bArr, 2));
        return map;
    }

    public static Map<String, Object> encodeDate(Date date) {
        HashMap map = new HashMap();
        map.put("__type", HttpSupport.HDR_DATE);
        map.put("iso", StringUtil.stringFromDate(date));
        return map;
    }
}
