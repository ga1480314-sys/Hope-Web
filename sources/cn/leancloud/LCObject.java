package cn.leancloud;

import cn.leancloud.core.AppConfiguration;
import cn.leancloud.core.PaasClient;
import cn.leancloud.json.JSON;
import cn.leancloud.json.JSONArray;
import cn.leancloud.json.JSONObject;
import cn.leancloud.network.NetworkingDetector;
import cn.leancloud.ops.BaseOperation;
import cn.leancloud.ops.CompoundOperation;
import cn.leancloud.ops.ObjectFieldOperation;
import cn.leancloud.ops.OperationBuilder;
import cn.leancloud.ops.Utils;
import cn.leancloud.types.LCDate;
import cn.leancloud.types.LCGeoPoint;
import cn.leancloud.types.LCNull;
import cn.leancloud.utils.LCUtils;
import cn.leancloud.utils.LogUtil;
import cn.leancloud.utils.StringUtil;
import com.umeng.analytics.pro.d;
import io.reactivex.Observable;
import io.reactivex.ObservableSource;
import io.reactivex.Observer;
import io.reactivex.disposables.Disposable;
import io.reactivex.functions.Function;
import io.reactivex.schedulers.Schedulers;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.TreeSet;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;
import java.util.regex.Pattern;
import org.eclipse.jgit.lib.BranchConfig;
import org.eclipse.jgit.util.HttpSupport;

/* JADX INFO: loaded from: classes.dex */
public class LCObject {
    private static final String INTERNAL_PATTERN = "^[\\da-z][\\d-a-z]*$";
    public static final String KEY_IGNORE_HOOKS = "__ignore_hooks";
    protected transient LCACL acl;
    protected String className;
    protected transient String endpointClassName;
    private volatile boolean fetchWhenSave;
    private transient Set<Hook> ignoreHooks;
    protected transient String objectId;
    protected transient ConcurrentMap<String, ObjectFieldOperation> operations;
    protected ConcurrentMap<String, Object> serverData;
    protected volatile boolean totallyOverwrite;
    private transient String uuid;
    public static final String KEY_CREATED_AT = "createdAt";
    public static final String KEY_UPDATED_AT = "updatedAt";
    public static final String KEY_OBJECT_ID = "objectId";
    public static final String KEY_ACL = "ACL";
    public static final String KEY_CLASSNAME = "className";
    private static final Set<String> RESERVED_ATTRS = new HashSet(Arrays.asList(KEY_CREATED_AT, KEY_UPDATED_AT, KEY_OBJECT_ID, KEY_ACL, KEY_CLASSNAME));
    protected static final LCLogger logger = LogUtil.getLogger(LCObject.class);
    protected static final int UUID_LEN = UUID.randomUUID().toString().length();

    public enum Hook {
        beforeSave,
        afterSave,
        beforeUpdate,
        afterUpdate,
        beforeDelete,
        afterDelete
    }

    protected void onDataSynchronized() {
    }

    protected void onSaveFailure() {
    }

    public LCObject() {
        this.endpointClassName = null;
        this.objectId = "";
        this.serverData = new ConcurrentHashMap();
        this.operations = new ConcurrentHashMap();
        this.acl = null;
        this.uuid = null;
        this.fetchWhenSave = false;
        this.totallyOverwrite = false;
        this.ignoreHooks = new TreeSet();
        this.className = Transformer.getSubClassName(getClass());
    }

    public LCObject(String str) {
        this.endpointClassName = null;
        this.objectId = "";
        this.serverData = new ConcurrentHashMap();
        this.operations = new ConcurrentHashMap();
        this.acl = null;
        this.uuid = null;
        this.fetchWhenSave = false;
        this.totallyOverwrite = false;
        this.ignoreHooks = new TreeSet();
        Transformer.checkClassName(str);
        this.className = str;
    }

    public LCObject(LCObject lCObject) {
        this.endpointClassName = null;
        this.objectId = "";
        this.serverData = new ConcurrentHashMap();
        this.operations = new ConcurrentHashMap();
        this.acl = null;
        this.uuid = null;
        this.fetchWhenSave = false;
        this.totallyOverwrite = false;
        this.ignoreHooks = new TreeSet();
        this.className = lCObject.className;
        this.objectId = lCObject.objectId;
        this.serverData.putAll(lCObject.serverData);
        this.operations.putAll(lCObject.operations);
        this.acl = lCObject.acl;
        this.endpointClassName = lCObject.endpointClassName;
    }

    public String getClassName() {
        return this.className;
    }

    public String internalClassName() {
        return getClassName();
    }

    public void setClassName(String str) {
        Transformer.checkClassName(str);
        this.className = str;
    }

    public Date getCreatedAt() {
        return StringUtil.dateFromString(getCreatedAtString());
    }

    public String getCreatedAtString() {
        return (String) this.serverData.get(KEY_CREATED_AT);
    }

    public Date getUpdatedAt() {
        return StringUtil.dateFromString(getUpdatedAtString());
    }

    public String getUpdatedAtString() {
        return (String) this.serverData.get(KEY_UPDATED_AT);
    }

    public String getObjectId() {
        if (this.serverData.containsKey(KEY_OBJECT_ID)) {
            return (String) this.serverData.get(KEY_OBJECT_ID);
        }
        return this.objectId;
    }

    public void setObjectId(String str) {
        this.objectId = str;
        if (this.serverData == null || StringUtil.isEmpty(str)) {
            return;
        }
        this.serverData.put(KEY_OBJECT_ID, str);
    }

    public boolean isFetchWhenSave() {
        return this.fetchWhenSave;
    }

    public void setFetchWhenSave(boolean z) {
        this.fetchWhenSave = z;
    }

    public String getUuid() {
        if (StringUtil.isEmpty(this.uuid)) {
            this.uuid = UUID.randomUUID().toString().toLowerCase();
        }
        return this.uuid;
    }

    void setUuid(String str) {
        this.uuid = str;
    }

    protected static boolean verifyInternalId(String str) {
        return Pattern.matches(INTERNAL_PATTERN, str);
    }

    protected String internalId() {
        return StringUtil.isEmpty(getObjectId()) ? getUuid() : getObjectId();
    }

    public boolean containsKey(String str) {
        return this.serverData.containsKey(str);
    }

    public boolean has(String str) {
        return get(str) != null;
    }

    public Object get(String str) {
        return internalGet(str);
    }

    protected Object internalGet(String str) {
        Object obj = this.serverData.get(str);
        ObjectFieldOperation objectFieldOperation = this.operations.get(str);
        return objectFieldOperation != null ? objectFieldOperation.apply(obj) : obj;
    }

    public boolean getBoolean(String str) {
        Boolean bool = (Boolean) get(str);
        if (bool == null) {
            return false;
        }
        return bool.booleanValue();
    }

    public byte[] getBytes(String str) {
        return (byte[]) get(str);
    }

    public Date getDate(String str) {
        Object obj = get(str);
        if (obj instanceof Date) {
            return (Date) obj;
        }
        if (obj instanceof Long) {
            return new Date(((Long) obj).longValue());
        }
        if (obj instanceof String) {
            return StringUtil.dateFromString((String) obj);
        }
        if (obj instanceof JSONObject) {
            return new LCDate((JSONObject) obj).getDate();
        }
        if (obj instanceof Map) {
            return new LCDate(JSONObject.Builder.create((Map) obj)).getDate();
        }
        return null;
    }

    public String getString(String str) {
        Object obj = get(str);
        if (obj instanceof String) {
            return (String) obj;
        }
        return null;
    }

    public int getInt(String str) {
        Number number = (Number) get(str);
        if (number != null) {
            return number.intValue();
        }
        return 0;
    }

    public long getLong(String str) {
        Number number = (Number) get(str);
        if (number != null) {
            return number.longValue();
        }
        return 0L;
    }

    public double getDouble(String str) {
        Number number = (Number) get(str);
        if (number != null) {
            return number.doubleValue();
        }
        return 0.0d;
    }

    public Number getNumber(String str) {
        return (Number) get(str);
    }

    public List getList(String str) {
        return (List) get(str);
    }

    public JSONArray getJSONArray(String str) {
        Object obj = get(str);
        JSONArray jSONArrayCreate = null;
        if (obj == null) {
            return null;
        }
        if (obj instanceof JSONArray) {
            return (JSONArray) obj;
        }
        if (obj instanceof List) {
            return JSONArray.Builder.create((List) obj);
        }
        if (obj instanceof Object[]) {
            jSONArrayCreate = JSONArray.Builder.create(null);
            for (Object obj2 : (Object[]) obj) {
                jSONArrayCreate.add(obj2);
            }
        }
        return jSONArrayCreate;
    }

    public JSONObject getJSONObject(String str) {
        Object obj = get(str);
        if (obj instanceof JSONObject) {
            return (JSONObject) obj;
        }
        try {
            return JSON.parseObject(JSON.toJSONString(obj));
        } catch (Exception e) {
            throw new IllegalStateException("Invalid json string", e);
        }
    }

    public LCGeoPoint getLCGeoPoint(String str) {
        return (LCGeoPoint) get(str);
    }

    public LCFile getLCFile(String str) {
        return (LCFile) get(str);
    }

    public <T extends LCObject> T getLCObject(String str) {
        try {
            return (T) get(str);
        } catch (Exception e) {
            logger.w("failed to convert Object.", e);
            return null;
        }
    }

    public <T extends LCObject> LCRelation<T> getRelation(String str) {
        validFieldName(str);
        Object obj = get(str);
        if (obj instanceof LCRelation) {
            LCRelation<T> lCRelation = (LCRelation) obj;
            lCRelation.setParent(this);
            lCRelation.setKey(str);
            return lCRelation;
        }
        return new LCRelation<>(this, str);
    }

    void addRelation(LCObject lCObject, String str) {
        validFieldName(str);
        addNewOperation(OperationBuilder.gBuilder.create(OperationBuilder.OperationType.AddRelation, str, lCObject));
    }

    void removeRelation(LCObject lCObject, String str) {
        validFieldName(str);
        addNewOperation(OperationBuilder.gBuilder.create(OperationBuilder.OperationType.RemoveRelation, str, lCObject));
    }

    public ConcurrentMap<String, Object> getServerData() {
        return this.serverData;
    }

    protected void validFieldName(String str) {
        if (StringUtil.isEmpty(str)) {
            throw new IllegalArgumentException("Blank key");
        }
        if (str.startsWith("_")) {
            throw new IllegalArgumentException("key should not start with '_'");
        }
        if (RESERVED_ATTRS.contains(str)) {
            throw new IllegalArgumentException("key(" + str + ") is reserved by LeanCloud");
        }
    }

    public boolean isDataAvailable() {
        return (StringUtil.isEmpty(this.objectId) || this.serverData.isEmpty()) ? false : true;
    }

    public void add(String str, Object obj) {
        validFieldName(str);
        addNewOperation(OperationBuilder.gBuilder.create(OperationBuilder.OperationType.Add, str, obj));
    }

    public void addAll(String str, Collection<?> collection) {
        validFieldName(str);
        addNewOperation(OperationBuilder.gBuilder.create(OperationBuilder.OperationType.Add, str, collection));
    }

    public void addUnique(String str, Object obj) {
        validFieldName(str);
        addNewOperation(OperationBuilder.gBuilder.create(OperationBuilder.OperationType.AddUnique, str, obj));
    }

    public void addAllUnique(String str, Collection<?> collection) {
        validFieldName(str);
        addNewOperation(OperationBuilder.gBuilder.create(OperationBuilder.OperationType.AddUnique, str, collection));
    }

    public void put(String str, Object obj) {
        validFieldName(str);
        if (obj == null) {
            return;
        }
        internalPut(str, obj);
    }

    protected void internalPut(String str, Object obj) {
        addNewOperation(OperationBuilder.gBuilder.create(OperationBuilder.OperationType.Set, str, obj));
    }

    public void remove(String str) {
        validFieldName(str);
        addNewOperation(OperationBuilder.gBuilder.create(OperationBuilder.OperationType.Delete, str, null));
    }

    public void removeAll(String str, Collection<?> collection) {
        validFieldName(str);
        addNewOperation(OperationBuilder.gBuilder.create(OperationBuilder.OperationType.Remove, str, collection));
    }

    public void increment(String str) {
        increment(str, 1);
    }

    public void increment(String str, Number number) {
        validFieldName(str);
        addNewOperation(OperationBuilder.gBuilder.create(OperationBuilder.OperationType.Increment, str, number));
    }

    public void decrement(String str) {
        decrement(str, 1);
    }

    public void decrement(String str, Number number) {
        validFieldName(str);
        addNewOperation(OperationBuilder.gBuilder.create(OperationBuilder.OperationType.Decrement, str, number));
    }

    public void bitAnd(String str, long j) {
        validFieldName(str);
        addNewOperation(OperationBuilder.gBuilder.create(OperationBuilder.OperationType.BitAnd, str, Long.valueOf(j)));
    }

    public void bitOr(String str, long j) {
        validFieldName(str);
        addNewOperation(OperationBuilder.gBuilder.create(OperationBuilder.OperationType.BitOr, str, Long.valueOf(j)));
    }

    public void bitXor(String str, long j) {
        validFieldName(str);
        addNewOperation(OperationBuilder.gBuilder.create(OperationBuilder.OperationType.BitXor, str, Long.valueOf(j)));
    }

    public void abortOperations() {
        if (this.totallyOverwrite) {
            logger.w("Can't abort modify operations under TotalOverWrite mode.");
        }
        this.operations.clear();
    }

    protected void removeOperationForKey(String str) {
        this.operations.remove(str);
    }

    protected void addNewOperation(ObjectFieldOperation objectFieldOperation) {
        if (objectFieldOperation == null) {
            return;
        }
        if (this.totallyOverwrite) {
            if ("Delete".equalsIgnoreCase(objectFieldOperation.getOperation())) {
                this.serverData.remove(objectFieldOperation.getField());
                return;
            }
            Object objApply = objectFieldOperation.apply(this.serverData.get(objectFieldOperation.getField()));
            if (objApply == null) {
                this.serverData.remove(objectFieldOperation.getField());
                return;
            } else {
                this.serverData.put(objectFieldOperation.getField(), objApply);
                return;
            }
        }
        this.operations.put(objectFieldOperation.getField(), objectFieldOperation.merge(this.operations.containsKey(objectFieldOperation.getField()) ? this.operations.get(objectFieldOperation.getField()) : null));
    }

    private boolean needBatchMode() {
        Iterator<ObjectFieldOperation> it = this.operations.values().iterator();
        while (it.hasNext()) {
            if (it.next() instanceof CompoundOperation) {
                return true;
            }
        }
        return false;
    }

    protected JSONObject generateChangedParam() {
        List<Map<String, Object>> listEncodeRestOp;
        if (this.totallyOverwrite) {
            HashMap map = new HashMap();
            for (Map.Entry<String, Object> entry : this.serverData.entrySet()) {
                map.put(entry.getKey(), BaseOperation.encodeObject(entry.getValue()));
            }
            map.remove(KEY_CREATED_AT);
            map.remove(KEY_UPDATED_AT);
            map.remove(KEY_OBJECT_ID);
            if (this.ignoreHooks.size() > 0) {
                map.put(KEY_IGNORE_HOOKS, this.ignoreHooks);
            }
            return JSONObject.Builder.create(map);
        }
        HashMap map2 = new HashMap();
        Iterator<Map.Entry<String, ObjectFieldOperation>> it = this.operations.entrySet().iterator();
        while (it.hasNext()) {
            map2.putAll(it.next().getValue().encode());
        }
        if (this.acl != null) {
            if (!this.acl.equals(generateACLFromServerData())) {
                map2.putAll(OperationBuilder.gBuilder.create(OperationBuilder.OperationType.Set, KEY_ACL, this.acl).encode());
            }
        }
        if (this.ignoreHooks.size() > 0) {
            map2.put(KEY_IGNORE_HOOKS, this.ignoreHooks);
        }
        if (!needBatchMode()) {
            return JSONObject.Builder.create(map2);
        }
        ArrayList arrayList = new ArrayList();
        Map<String, Object> mapMakeCompletedRequest = Utils.makeCompletedRequest(getObjectId(), getRequestRawEndpoint(), getRequestMethod(), map2);
        if (mapMakeCompletedRequest != null) {
            arrayList.add(mapMakeCompletedRequest);
        }
        for (ObjectFieldOperation objectFieldOperation : this.operations.values()) {
            if ((objectFieldOperation instanceof CompoundOperation) && (listEncodeRestOp = ((CompoundOperation) objectFieldOperation).encodeRestOp(this)) != null && !listEncodeRestOp.isEmpty()) {
                arrayList.addAll(listEncodeRestOp);
            }
        }
        HashMap map3 = new HashMap(1);
        map3.put("requests", arrayList);
        return JSONObject.Builder.create(map3);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0028  */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Code duplicated, block: B:9:0x001e  */
    /* JADX WARN: Instruction removed from duplicated block: B:9:0x001e, please report this as an issue */
    protected List<LCObject> extractCascadingObjects(Object obj) {
        int i;
        List<LCObject> listExtractCascadingObjects;
        ArrayList arrayList = new ArrayList();
        if (obj instanceof LCObject) {
            LCObject lCObject = (LCObject) obj;
            if (StringUtil.isEmpty(lCObject.getObjectId())) {
                arrayList.add(lCObject);
            } else if (obj instanceof Collection) {
                for (Object obj2 : ((Collection) obj).toArray()) {
                    listExtractCascadingObjects = extractCascadingObjects(obj2);
                    if (listExtractCascadingObjects == null && !listExtractCascadingObjects.isEmpty()) {
                        arrayList.addAll(listExtractCascadingObjects);
                    }
                }
            }
        } else if (obj instanceof Collection) {
            while (i < r1) {
                listExtractCascadingObjects = extractCascadingObjects(obj2);
                if (listExtractCascadingObjects == null) {
                }
            }
        }
        return arrayList;
    }

    protected Observable<List<LCObject>> generateCascadingSaveObjects() {
        ArrayList arrayList = new ArrayList();
        Iterator<ObjectFieldOperation> it = this.operations.values().iterator();
        while (it.hasNext()) {
            List<LCObject> listExtractCascadingObjects = extractCascadingObjects(it.next().getValue());
            if (listExtractCascadingObjects != null && !listExtractCascadingObjects.isEmpty()) {
                arrayList.addAll(listExtractCascadingObjects);
            }
        }
        return Observable.just(arrayList).subscribeOn(Schedulers.io());
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0028  */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Code duplicated, block: B:9:0x001e  */
    /* JADX WARN: Instruction removed from duplicated block: B:9:0x001e, please report this as an issue */
    protected List<LCFile> extractUnsavedFiles(Object obj) {
        int i;
        List<LCFile> listExtractUnsavedFiles;
        ArrayList arrayList = new ArrayList();
        if (obj instanceof LCFile) {
            LCFile lCFile = (LCFile) obj;
            if (StringUtil.isEmpty(lCFile.getObjectId())) {
                arrayList.add(lCFile);
            } else if (obj instanceof Collection) {
                for (Object obj2 : ((Collection) obj).toArray()) {
                    listExtractUnsavedFiles = extractUnsavedFiles(obj2);
                    if (listExtractUnsavedFiles == null && !listExtractUnsavedFiles.isEmpty()) {
                        arrayList.addAll(listExtractUnsavedFiles);
                    }
                }
            }
        } else if (obj instanceof Collection) {
            while (i < r1) {
                listExtractUnsavedFiles = extractUnsavedFiles(obj2);
                if (listExtractUnsavedFiles == null) {
                }
            }
        }
        return arrayList;
    }

    protected List<LCFile> getUnsavedFiles() {
        ArrayList arrayList = new ArrayList();
        Iterator<ObjectFieldOperation> it = this.operations.values().iterator();
        while (it.hasNext()) {
            List<LCFile> listExtractUnsavedFiles = extractUnsavedFiles(it.next().getValue());
            if (listExtractUnsavedFiles != null && !listExtractUnsavedFiles.isEmpty()) {
                arrayList.addAll(listExtractUnsavedFiles);
            }
        }
        return arrayList;
    }

    protected void onSaveSuccess() {
        this.operations.clear();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Observable<? extends LCObject> saveSelfOperations(LCUser lCUser, LCSaveOption lCSaveOption) {
        final boolean zIsFetchWhenSave = lCSaveOption != null ? lCSaveOption.fetchWhenSave : isFetchWhenSave();
        if (lCSaveOption != null && lCSaveOption.matchQuery != null) {
            String className = getClassName();
            if (!StringUtil.isEmpty(className) && !className.equals(lCSaveOption.matchQuery.getClassName())) {
                return Observable.error(new LCException(0, "AVObject class inconsistant with AVQuery in AVSaveOption"));
            }
        }
        JSONObject jSONObjectGenerateChangedParam = generateChangedParam();
        LCLogger lCLogger = logger;
        lCLogger.d("saveObject param: " + jSONObjectGenerateChangedParam.toJSONString());
        final String objectId = getObjectId();
        if (needBatchMode()) {
            lCLogger.w("Caution: batch mode will ignore fetchWhenSave flag and matchQuery.");
            if (StringUtil.isEmpty(objectId)) {
                lCLogger.d("request payload: " + jSONObjectGenerateChangedParam.toJSONString());
                return PaasClient.getStorageClient().batchSave(lCUser, jSONObjectGenerateChangedParam).map(new Function<List<Map<String, Object>>, LCObject>() { // from class: cn.leancloud.LCObject.1
                    @Override // io.reactivex.functions.Function
                    public LCObject apply(List<Map<String, Object>> list) throws Exception {
                        if (list != null && !list.isEmpty()) {
                            LCObject.logger.d("batchSave result: " + list.toString());
                            Map<String, Object> map = list.get(list.size() - 1);
                            if (map != null) {
                                LCUtils.mergeConcurrentMap(LCObject.this.serverData, map);
                                LCObject.this.onSaveSuccess();
                            }
                        }
                        return LCObject.this;
                    }
                });
            }
            return PaasClient.getStorageClient().batchUpdate(lCUser, jSONObjectGenerateChangedParam).map(new Function<JSONObject, LCObject>() { // from class: cn.leancloud.LCObject.2
                @Override // io.reactivex.functions.Function
                public LCObject apply(JSONObject jSONObject) throws Exception {
                    if (jSONObject != null) {
                        LCObject.logger.d("batchUpdate result: " + jSONObject.toJSONString());
                        Map map = (Map) jSONObject.getObject(objectId, Map.class);
                        if (map != null) {
                            LCUtils.mergeConcurrentMap(LCObject.this.serverData, map);
                            LCObject.this.onSaveSuccess();
                        }
                    }
                    return LCObject.this;
                }
            });
        }
        JSONObject jSONObjectCreate = (lCSaveOption == null || lCSaveOption.matchQuery == null) ? null : JSONObject.Builder.create(lCSaveOption.matchQuery.conditions.compileWhereOperationMap());
        if (this.totallyOverwrite) {
            return PaasClient.getStorageClient().saveWholeObject(lCUser, getClass(), this.endpointClassName, objectId, jSONObjectGenerateChangedParam, zIsFetchWhenSave, jSONObjectCreate).map(new Function<LCObject, LCObject>() { // from class: cn.leancloud.LCObject.3
                @Override // io.reactivex.functions.Function
                public LCObject apply(LCObject lCObject) throws Exception {
                    LCObject.this.mergeRawData(lCObject, zIsFetchWhenSave);
                    LCObject.this.onSaveSuccess();
                    return LCObject.this;
                }
            });
        }
        if (StringUtil.isEmpty(objectId)) {
            return PaasClient.getStorageClient().createObject(lCUser, this.className, jSONObjectGenerateChangedParam, zIsFetchWhenSave, jSONObjectCreate).map(new Function<LCObject, LCObject>() { // from class: cn.leancloud.LCObject.4
                @Override // io.reactivex.functions.Function
                public LCObject apply(LCObject lCObject) throws Exception {
                    LCObject.this.mergeRawData(lCObject, zIsFetchWhenSave);
                    LCObject.this.onSaveSuccess();
                    return LCObject.this;
                }
            });
        }
        return PaasClient.getStorageClient().saveObject(lCUser, this.className, getObjectId(), jSONObjectGenerateChangedParam, zIsFetchWhenSave, jSONObjectCreate).map(new Function<LCObject, LCObject>() { // from class: cn.leancloud.LCObject.5
            @Override // io.reactivex.functions.Function
            public LCObject apply(LCObject lCObject) throws Exception {
                LCObject.this.mergeRawData(lCObject, zIsFetchWhenSave);
                LCObject.this.onSaveSuccess();
                return LCObject.this;
            }
        });
    }

    public Observable<? extends LCObject> saveInBackground() {
        return saveInBackground((LCUser) null);
    }

    public Observable<? extends LCObject> saveInBackground(LCUser lCUser) {
        LCSaveOption lCSaveOption;
        if (this.totallyOverwrite) {
            lCSaveOption = new LCSaveOption();
            lCSaveOption.setFetchWhenSave(true);
        } else {
            lCSaveOption = null;
        }
        return saveInBackground(lCUser, lCSaveOption);
    }

    public Observable<? extends LCObject> saveInBackground(LCSaveOption lCSaveOption) {
        return saveInBackground(null, lCSaveOption);
    }

    public Observable<? extends LCObject> saveInBackground(final LCUser lCUser, final LCSaveOption lCSaveOption) {
        if (hasCircleReference(new HashMap())) {
            return Observable.error(new LCException(LCException.CIRCLE_REFERENCE, "Found a circular dependency when saving."));
        }
        return generateCascadingSaveObjects().flatMap(new Function<List<LCObject>, Observable<? extends LCObject>>() { // from class: cn.leancloud.LCObject.6
            @Override // io.reactivex.functions.Function
            public Observable<? extends LCObject> apply(List<LCObject> list) throws Exception {
                LCObject.logger.d("First, try to execute save operations in thread: " + Thread.currentThread());
                Iterator<LCObject> it = list.iterator();
                while (it.hasNext()) {
                    it.next().save(lCUser);
                }
                LCObject.logger.d("Second, save object itself...");
                return LCObject.this.saveSelfOperations(lCUser, lCSaveOption);
            }
        });
    }

    public boolean hasCircleReference(Map<LCObject, Boolean> map) {
        if (map == null) {
            return false;
        }
        map.put(this, true);
        while (true) {
            boolean z = false;
            for (ObjectFieldOperation objectFieldOperation : this.operations.values()) {
                if (z || objectFieldOperation.checkCircleReference(map)) {
                    z = true;
                }
            }
            return z;
        }
    }

    public void save() {
        save(null);
    }

    public void save(LCUser lCUser) {
        saveInBackground(lCUser).blockingSubscribe();
    }

    public static void saveAll(Collection<? extends LCObject> collection) throws LCException {
        saveAll(null, collection);
    }

    public static void saveAll(LCUser lCUser, Collection<? extends LCObject> collection) throws LCException {
        saveAllInBackground(lCUser, collection).blockingSubscribe();
    }

    private static Observable<List<LCFile>> extractSaveAheadFiles(Collection<? extends LCObject> collection) {
        ArrayList arrayList = new ArrayList();
        Iterator<? extends LCObject> it = collection.iterator();
        while (it.hasNext()) {
            List<LCFile> unsavedFiles = it.next().getUnsavedFiles();
            if (unsavedFiles != null && !unsavedFiles.isEmpty()) {
                arrayList.addAll(unsavedFiles);
            }
        }
        return Observable.just(arrayList).subscribeOn(Schedulers.io());
    }

    public static Observable<JSONArray> saveAllInBackground(Collection<? extends LCObject> collection) {
        return saveAllInBackground(null, collection);
    }

    public static Observable<JSONArray> saveAllInBackground(final LCUser lCUser, final Collection<? extends LCObject> collection) {
        if (collection == null || collection.isEmpty()) {
            return Observable.just(JSONArray.Builder.create(null));
        }
        Iterator<? extends LCObject> it = collection.iterator();
        while (it.hasNext()) {
            if (it.next().hasCircleReference(new HashMap())) {
                return Observable.error(new LCException(LCException.CIRCLE_REFERENCE, "Found a circular dependency when saving."));
            }
        }
        return extractSaveAheadFiles(collection).flatMap(new Function<List<LCFile>, ObservableSource<JSONArray>>() { // from class: cn.leancloud.LCObject.7
            @Override // io.reactivex.functions.Function
            public ObservableSource<JSONArray> apply(List<LCFile> list) throws Exception {
                LCObject.logger.d("begin to save objects with batch mode...");
                if (list != null && !list.isEmpty()) {
                    Iterator<LCFile> it2 = list.iterator();
                    while (it2.hasNext()) {
                        it2.next().save(lCUser);
                    }
                }
                JSONArray jSONArrayCreate = JSONArray.Builder.create(null);
                for (LCObject lCObject : collection) {
                    JSONObject jSONObjectGenerateChangedParam = lCObject.generateChangedParam();
                    JSONObject jSONObjectCreate = JSONObject.Builder.create(null);
                    jSONObjectCreate.put(BaseOperation.KEY_HTTP_METHOD, lCObject.getRequestMethod());
                    jSONObjectCreate.put("path", lCObject.getRequestRawEndpoint());
                    jSONObjectCreate.put(BaseOperation.KEY_BODY, jSONObjectGenerateChangedParam);
                    jSONArrayCreate.add(jSONObjectCreate);
                }
                JSONObject jSONObjectCreate2 = JSONObject.Builder.create(null);
                jSONObjectCreate2.put("requests", jSONArrayCreate);
                return PaasClient.getStorageClient().batchSave(lCUser, jSONObjectCreate2).map(new Function<List<Map<String, Object>>, JSONArray>() { // from class: cn.leancloud.LCObject.7.1
                    @Override // io.reactivex.functions.Function
                    public JSONArray apply(List<Map<String, Object>> list2) throws Exception {
                        JSONArray jSONArrayCreate2 = JSONArray.Builder.create(null);
                        if (list2 != null && collection.size() == list2.size()) {
                            LCObject.logger.d("batchSave result: " + list2.toString());
                            Iterator it3 = collection.iterator();
                            for (int i = 0; i < list2.size() && it3.hasNext(); i++) {
                                JSONObject jSONObjectCreate3 = JSONObject.Builder.create(list2.get(i));
                                LCObject lCObject2 = (LCObject) it3.next();
                                if (jSONObjectCreate3.containsKey("success")) {
                                    LCUtils.mergeConcurrentMap(lCObject2.serverData, jSONObjectCreate3.getJSONObject("success").getInnerMap());
                                    lCObject2.onSaveSuccess();
                                } else if (jSONObjectCreate3.containsKey(d.O)) {
                                    lCObject2.onSaveFailure();
                                }
                                jSONArrayCreate2.add(jSONObjectCreate3);
                            }
                        }
                        return jSONArrayCreate2;
                    }
                });
            }
        });
    }

    public void saveEventually() throws LCException {
        saveEventually(null);
    }

    public void saveEventually(LCUser lCUser) throws LCException {
        if (this.operations.isEmpty()) {
            return;
        }
        if (hasCircleReference(new HashMap())) {
            throw new LCException(LCException.CIRCLE_REFERENCE, "Found a circular dependency when saving.");
        }
        NetworkingDetector globalNetworkingDetector = AppConfiguration.getGlobalNetworkingDetector();
        if (globalNetworkingDetector != null && globalNetworkingDetector.isConnected()) {
            saveInBackground(lCUser).subscribe(new Observer<LCObject>() { // from class: cn.leancloud.LCObject.8
                @Override // io.reactivex.Observer
                public void onComplete() {
                }

                @Override // io.reactivex.Observer
                public void onSubscribe(Disposable disposable) {
                }

                @Override // io.reactivex.Observer
                public void onNext(LCObject lCObject) {
                    LCObject.logger.d("succeed to save directly");
                }

                @Override // io.reactivex.Observer
                public void onError(Throwable th) {
                    LCObject.this.add2ArchivedRequest(false);
                }
            });
        } else {
            add2ArchivedRequest(false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void add2ArchivedRequest(boolean z) {
        ArchivedRequests archivedRequests = ArchivedRequests.getInstance();
        if (z) {
            archivedRequests.deleteEventually(this);
        } else {
            archivedRequests.saveEventually(this);
        }
    }

    public void deleteEventually() {
        deleteEventually(null);
    }

    public void deleteEventually(LCUser lCUser) {
        if (StringUtil.isEmpty(getObjectId())) {
            logger.w("objectId is empty, you couldn't delete a persistent object.");
            return;
        }
        NetworkingDetector globalNetworkingDetector = AppConfiguration.getGlobalNetworkingDetector();
        if (globalNetworkingDetector != null && globalNetworkingDetector.isConnected()) {
            deleteInBackground(lCUser).subscribe(new Observer<LCNull>() { // from class: cn.leancloud.LCObject.9
                @Override // io.reactivex.Observer
                public void onComplete() {
                }

                @Override // io.reactivex.Observer
                public void onSubscribe(Disposable disposable) {
                }

                @Override // io.reactivex.Observer
                public void onNext(LCNull lCNull) {
                    LCObject.logger.d("succeed to delete directly.");
                }

                @Override // io.reactivex.Observer
                public void onError(Throwable th) {
                    if (!(th.getMessage().indexOf("not find object by id") > 0)) {
                        LCObject.this.add2ArchivedRequest(true);
                    } else {
                        LCObject.logger.d("not found object, equals that operation succeed.");
                    }
                }
            });
        } else {
            add2ArchivedRequest(true);
        }
    }

    public Observable<LCNull> deleteInBackground() {
        return deleteInBackground(null);
    }

    public Observable<LCNull> deleteInBackground(LCUser lCUser) {
        HashMap map = new HashMap();
        if (this.ignoreHooks.size() > 0) {
            map.put(KEY_IGNORE_HOOKS, this.ignoreHooks);
        }
        if (this.totallyOverwrite) {
            return PaasClient.getStorageClient().deleteWholeObject(lCUser, this.endpointClassName, getObjectId(), map);
        }
        return PaasClient.getStorageClient().deleteObject(lCUser, this.className, getObjectId(), map);
    }

    public void delete() {
        delete(null);
    }

    public void delete(LCUser lCUser) {
        deleteInBackground(lCUser).blockingSubscribe();
    }

    public static void deleteAll(Collection<? extends LCObject> collection) throws LCException {
        deleteAll(null, collection);
    }

    public static void deleteAll(LCUser lCUser, Collection<? extends LCObject> collection) throws LCException {
        deleteAllInBackground(lCUser, collection).blockingSubscribe();
    }

    public static Observable<LCNull> deleteAllInBackground(Collection<? extends LCObject> collection) {
        return deleteAllInBackground(null, collection);
    }

    public static Observable<LCNull> deleteAllInBackground(LCUser lCUser, Collection<? extends LCObject> collection) {
        if (collection == null || collection.isEmpty()) {
            return Observable.just(LCNull.getINSTANCE());
        }
        HashMap map = new HashMap();
        StringBuilder sb = new StringBuilder();
        String className = null;
        for (LCObject lCObject : collection) {
            if (StringUtil.isEmpty(lCObject.getObjectId()) || StringUtil.isEmpty(lCObject.getClassName())) {
                return Observable.error(new IllegalArgumentException("Invalid AVObject, the class name or objectId is blank."));
            }
            if (className == null) {
                className = lCObject.getClassName();
                sb.append(lCObject.getObjectId());
            } else if (className.equals(lCObject.getClassName())) {
                sb.append(",").append(lCObject.getObjectId());
            } else {
                return Observable.error(new IllegalArgumentException("The objects class name must be the same."));
            }
        }
        return PaasClient.getStorageClient().deleteObject(lCUser, className, sb.toString(), map);
    }

    public void refresh() {
        refresh(null);
    }

    public void refresh(String str) {
        refreshInBackground(str).blockingSubscribe();
    }

    public void refresh(LCUser lCUser, String str) {
        refreshInBackground(lCUser, str).blockingSubscribe();
    }

    public Observable<LCObject> refreshInBackground() {
        return refreshInBackground(null, null);
    }

    public Observable<LCObject> refreshInBackground(LCUser lCUser) {
        return refreshInBackground(lCUser, null);
    }

    public Observable<LCObject> refreshInBackground(String str) {
        return refreshInBackground(null, str);
    }

    public Observable<LCObject> refreshInBackground(LCUser lCUser, final String str) {
        if (this.totallyOverwrite) {
            return PaasClient.getStorageClient().getWholeObject(lCUser, this.endpointClassName, getObjectId(), str).map(new Function<LCObject, LCObject>() { // from class: cn.leancloud.LCObject.10
                @Override // io.reactivex.functions.Function
                public LCObject apply(LCObject lCObject) throws Exception {
                    LCObject.this.serverData.clear();
                    LCObject.this.serverData.putAll(lCObject.serverData);
                    LCObject.this.onDataSynchronized();
                    return LCObject.this;
                }
            });
        }
        return PaasClient.getStorageClient().fetchObject(lCUser, this.className, getObjectId(), str).map(new Function<LCObject, LCObject>() { // from class: cn.leancloud.LCObject.11
            /* JADX WARN: Code duplicated, block: B:10:0x0021  */
            /* JADX WARN: Code duplicated, block: B:12:0x0034  */
            @Override // io.reactivex.functions.Function
            public LCObject apply(LCObject lCObject) throws Exception {
                Object obj;
                if (StringUtil.isEmpty(str)) {
                    if (LCObject.this.className.equals("_User")) {
                        obj = LCObject.this.serverData.get(LCUser.ATTR_SESSION_TOKEN);
                        LCObject.this.serverData.clear();
                        if (obj != null) {
                            LCObject.this.serverData.put(LCUser.ATTR_SESSION_TOKEN, obj);
                        }
                    } else {
                        LCObject lCObject2 = LCObject.this;
                        if (lCObject2 instanceof LCUser) {
                            obj = LCObject.this.serverData.get(LCUser.ATTR_SESSION_TOKEN);
                            LCObject.this.serverData.clear();
                            if (obj != null) {
                                LCObject.this.serverData.put(LCUser.ATTR_SESSION_TOKEN, obj);
                            }
                        } else {
                            lCObject2.serverData.clear();
                        }
                    }
                } else {
                    for (String str2 : str.split(",")) {
                        if (!StringUtil.isEmpty(str2)) {
                            if (str2.indexOf(BranchConfig.LOCAL_REPOSITORY) > 0) {
                                LCObject.this.serverData.remove(str2.substring(0, str2.indexOf(BranchConfig.LOCAL_REPOSITORY)));
                            } else {
                                LCObject.this.serverData.remove(str2);
                            }
                        }
                    }
                }
                LCObject.this.serverData.putAll(lCObject.serverData);
                LCObject.this.onDataSynchronized();
                return LCObject.this;
            }
        });
    }

    public LCObject fetch() {
        return fetch(null);
    }

    public LCObject fetch(String str) {
        return fetch(null, str);
    }

    public LCObject fetch(LCUser lCUser, String str) {
        refresh(lCUser, str);
        return this;
    }

    public Observable<LCObject> fetchInBackground() {
        return refreshInBackground();
    }

    public Observable<LCObject> fetchInBackground(String str) {
        return fetchInBackground(null, str);
    }

    public Observable<LCObject> fetchInBackground(LCUser lCUser, String str) {
        return refreshInBackground(lCUser, str);
    }

    public Observable<LCObject> fetchIfNeededInBackground() {
        if (!StringUtil.isEmpty(getObjectId()) && this.serverData.size() > 1) {
            return Observable.just(this);
        }
        return refreshInBackground();
    }

    public Observable<LCObject> fetchIfNeededInBackground(String str) {
        return fetchIfNeededInBackground(null, str);
    }

    public Observable<LCObject> fetchIfNeededInBackground(LCUser lCUser, String str) {
        if (!StringUtil.isEmpty(getObjectId()) && this.serverData.size() > 1) {
            return Observable.just(this);
        }
        return refreshInBackground(lCUser, str);
    }

    public LCObject fetchIfNeeded() {
        fetchIfNeededInBackground().blockingSubscribe();
        return this;
    }

    protected void resetAll() {
        this.objectId = "";
        this.acl = null;
        this.serverData.clear();
        this.operations.clear();
    }

    protected void resetByRawData(LCObject lCObject) {
        resetAll();
        if (lCObject != null) {
            this.serverData.putAll(lCObject.serverData);
            this.operations.putAll(lCObject.operations);
        }
    }

    void mergeRawData(LCObject lCObject, boolean z) {
        if (lCObject != null) {
            this.serverData.putAll(lCObject.serverData);
        }
        if (z || !AppConfiguration.isAutoMergeOperationDataWhenSave()) {
            return;
        }
        Iterator<Map.Entry<String, ObjectFieldOperation>> it = this.operations.entrySet().iterator();
        while (it.hasNext()) {
            String key = it.next().getKey();
            Object objInternalGet = internalGet(key);
            if (objInternalGet == null) {
                this.serverData.remove(key);
            } else {
                this.serverData.put(key, objInternalGet);
            }
        }
    }

    public void resetServerData(Map<String, Object> map) {
        this.serverData.clear();
        LCUtils.mergeConcurrentMap(this.serverData, map);
        this.operations.clear();
    }

    public String getRequestRawEndpoint() {
        if (StringUtil.isEmpty(getObjectId())) {
            return "/1.1/classes/" + getClassName();
        }
        return "/1.1/classes/" + getClassName() + "/" + getObjectId();
    }

    public String getRequestMethod() {
        return StringUtil.isEmpty(getObjectId()) ? HttpSupport.METHOD_POST : HttpSupport.METHOD_PUT;
    }

    public static <T extends LCObject> void registerSubclass(Class<T> cls) {
        Transformer.registerClass(cls);
    }

    public synchronized LCACL getACL() {
        if (this.acl == null) {
            this.acl = generateACLFromServerData();
        }
        return this.acl;
    }

    public synchronized void setACL(LCACL lcacl) {
        this.acl = lcacl;
    }

    protected LCACL generateACLFromServerData() {
        if (!this.serverData.containsKey(KEY_ACL)) {
            return new LCACL();
        }
        Object obj = this.serverData.get(KEY_ACL);
        if (obj instanceof HashMap) {
            return new LCACL((HashMap) obj);
        }
        return new LCACL();
    }

    public static <T extends LCObject> LCQuery<T> getQuery(Class<T> cls) {
        return new LCQuery<>(Transformer.getSubClassName(cls), cls);
    }

    public JSONObject toJSONObject() {
        return JSONObject.Builder.create(this.serverData);
    }

    public String toJSONString() {
        return JSON.toJSONString(this);
    }

    public static LCObject parseLCObject(String str) {
        if (StringUtil.isEmpty(str)) {
            return null;
        }
        return (LCObject) JSON.parseObject(StringUtil.replaceFastjsonDateForm(str.replaceAll("^\\{\\s*\"@type\":\\s*\"[A-Za-z\\.]+\",", "{").replaceAll("\"@type\":\\s*\"com.avos.avoscloud.AVObject\",", "\"@type\":\"cn.leancloud.LCObject\",").replaceAll("\"@type\":\\s*\"com.avos.avoscloud.AVInstallation\",", "\"@type\":\"cn.leancloud.LCInstallation\",").replaceAll("\"@type\":\\s*\"com.avos.avoscloud.AVUser\",", "\"@type\":\"cn.leancloud.LCUser\",").replaceAll("\"@type\":\\s*\"com.avos.avoscloud.AVStatus\",", "\"@type\":\"cn.leancloud.LCStatus\",").replaceAll("\"@type\":\\s*\"com.avos.avoscloud.AVRole\",", "\"@type\":\"cn.leancloud.LCRole\",").replaceAll("\"@type\":\\s*\"com.avos.avoscloud.AVFile\",", "\"@type\":\"cn.leancloud.LCFile\",").replaceAll("\"@type\":\\s*\"com.avos.avoscloud.ops.[A-Za-z]+Op\",", "")), LCObject.class);
    }

    public static LCObject createWithoutData(String str, String str2) {
        LCObject lCObject = new LCObject(str);
        lCObject.setObjectId(str2);
        return lCObject;
    }

    public static <T extends LCObject> T createWithoutData(Class<T> cls, String str) throws LCException {
        try {
            T tNewInstance = cls.newInstance();
            tNewInstance.setClassName(Transformer.getSubClassName(cls));
            tNewInstance.setObjectId(str);
            return tNewInstance;
        } catch (Exception e) {
            throw new LCException(e);
        }
    }

    public void disableBeforeHook() {
        Collections.addAll(this.ignoreHooks, Hook.beforeSave, Hook.beforeUpdate, Hook.beforeDelete);
    }

    public void disableAfterHook() {
        Collections.addAll(this.ignoreHooks, Hook.afterSave, Hook.afterUpdate, Hook.afterDelete);
    }

    public void ignoreHook(Hook hook) {
        this.ignoreHooks.add(hook);
    }

    /* JADX WARN: Multi-variable type inference failed */
    protected static <T extends LCObject> T cast(LCObject lCObject, Class<T> cls) throws Exception {
        if (cls.getClass().isAssignableFrom(lCObject.getClass())) {
            return lCObject;
        }
        T tNewInstance = cls.newInstance();
        tNewInstance.className = lCObject.className;
        tNewInstance.objectId = lCObject.objectId;
        tNewInstance.serverData.putAll(lCObject.serverData);
        tNewInstance.operations.putAll(lCObject.operations);
        tNewInstance.acl = lCObject.acl;
        tNewInstance.endpointClassName = lCObject.endpointClassName;
        return tNewInstance;
    }

    public String toString() {
        return toJSONString();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof LCObject)) {
            return false;
        }
        LCObject lCObject = (LCObject) obj;
        return isFetchWhenSave() == lCObject.isFetchWhenSave() && Objects.equals(getClassName(), lCObject.getClassName()) && Objects.equals(getServerData(), lCObject.getServerData()) && Objects.equals(this.operations, lCObject.operations) && Objects.equals(this.acl, lCObject.acl);
    }

    public int hashCode() {
        return Objects.hash(getClassName(), getServerData(), this.operations, this.acl, Boolean.valueOf(isFetchWhenSave()));
    }
}
