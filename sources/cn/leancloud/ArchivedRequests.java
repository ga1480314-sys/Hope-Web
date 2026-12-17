package cn.leancloud;

import cn.leancloud.cache.PersistenceUtil;
import cn.leancloud.codec.MDFive;
import cn.leancloud.core.AppConfiguration;
import cn.leancloud.json.JSON;
import cn.leancloud.network.NetworkingDetector;
import cn.leancloud.ops.BaseOperation;
import cn.leancloud.types.LCNull;
import cn.leancloud.utils.LogUtil;
import cn.leancloud.utils.StringUtil;
import io.reactivex.Observer;
import io.reactivex.disposables.Disposable;
import java.io.File;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: loaded from: classes.dex */
public class ArchivedRequests {
    private static final String ATTR_INTERNAL_ID = "internalId";
    private static final String ATTR_METHOD = "method";
    private static final String ATTR_OBJECT = "objectJson";
    private static final String ATTR_OPERATION = "opertions";
    private static final String METHOD_DELETE = "Delete";
    private static final String METHOD_SAVE = "Save";
    private Timer timer;
    private static final LCLogger logger = LogUtil.getLogger(ArchivedRequests.class);
    private static ArchivedRequests instance = null;
    private Map<String, LCObject> saveObjects = new HashMap();
    private Map<String, LCObject> deleteObjects = new HashMap();

    public static synchronized ArchivedRequests getInstance() {
        if (instance == null) {
            instance = new ArchivedRequests();
        }
        return instance;
    }

    private ArchivedRequests() throws Throwable {
        this.timer = null;
        String commandCacheDir = AppConfiguration.getCommandCacheDir();
        PersistenceUtil.sharedInstance();
        Iterator<File> it = PersistenceUtil.listFiles(commandCacheDir).iterator();
        while (it.hasNext()) {
            parseArchiveFile(it.next());
        }
        this.timer = new Timer(true);
        this.timer.schedule(new TimerTask() { // from class: cn.leancloud.ArchivedRequests.1
            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                ArchivedRequests.logger.i("begin to run timer task for archived request.");
                NetworkingDetector globalNetworkingDetector = AppConfiguration.getGlobalNetworkingDetector();
                if (globalNetworkingDetector == null || !globalNetworkingDetector.isConnected()) {
                    ArchivedRequests.logger.i("ignore timer task bcz networking is unavailable.");
                    return;
                }
                if (!ArchivedRequests.this.saveObjects.isEmpty() || !ArchivedRequests.this.deleteObjects.isEmpty()) {
                    if (ArchivedRequests.this.saveObjects.size() > 0) {
                        ArchivedRequests archivedRequests = ArchivedRequests.this;
                        archivedRequests.sendArchivedRequest(archivedRequests.saveObjects, false);
                    }
                    if (ArchivedRequests.this.deleteObjects.size() > 0) {
                        ArchivedRequests archivedRequests2 = ArchivedRequests.this;
                        archivedRequests2.sendArchivedRequest(archivedRequests2.deleteObjects, true);
                    }
                    ArchivedRequests.logger.i("end to run timer task for archived request.");
                    return;
                }
                ArchivedRequests.logger.i("ignore timer task bcz request queue is empty.");
            }
        }, 10000L, 15000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendArchivedRequest(final Map<String, LCObject> map, final boolean z) {
        if (map == null || map.isEmpty()) {
            return;
        }
        Collection<LCObject> collectionValues = map.values();
        int size = collectionValues.size() <= 5 ? collectionValues.size() : 5;
        Iterator<LCObject> it = collectionValues.iterator();
        ArrayList<LCObject> arrayList = new ArrayList(size);
        int i = 0;
        while (i < size && it.hasNext()) {
            i++;
            arrayList.add(it.next());
        }
        for (final LCObject lCObject : arrayList) {
            if (z) {
                lCObject.deleteInBackground().subscribe(new Observer<LCNull>() { // from class: cn.leancloud.ArchivedRequests.2
                    @Override // io.reactivex.Observer
                    public void onComplete() {
                    }

                    @Override // io.reactivex.Observer
                    public void onSubscribe(Disposable disposable) {
                    }

                    @Override // io.reactivex.Observer
                    public void onNext(LCNull lCNull) {
                        map.remove(lCObject.internalId());
                        File archivedFile = ArchivedRequests.this.getArchivedFile(lCObject, z);
                        if (!PersistenceUtil.sharedInstance().forceDeleteFile(archivedFile)) {
                            ArchivedRequests.logger.w("failed to delete file:" + archivedFile.getAbsolutePath() + " for objectInternalId: " + lCObject.internalId());
                        } else {
                            ArchivedRequests.logger.d("succeed to delete file:" + archivedFile.getAbsolutePath() + " for objectInternalId: " + lCObject.internalId());
                        }
                    }

                    @Override // io.reactivex.Observer
                    public void onError(Throwable th) {
                        ArchivedRequests.logger.w("failed to delete archived request. cause: ", th);
                    }
                });
            } else {
                final String strInternalId = lCObject.internalId();
                lCObject.saveInBackground().subscribe(new Observer<LCObject>() { // from class: cn.leancloud.ArchivedRequests.3
                    @Override // io.reactivex.Observer
                    public void onComplete() {
                    }

                    @Override // io.reactivex.Observer
                    public void onSubscribe(Disposable disposable) {
                    }

                    @Override // io.reactivex.Observer
                    public void onNext(LCObject lCObject2) {
                        map.remove(strInternalId);
                        File archivedFile = ArchivedRequests.this.getArchivedFile(strInternalId, z);
                        if (!PersistenceUtil.sharedInstance().forceDeleteFile(archivedFile)) {
                            ArchivedRequests.logger.w("failed to delete file:" + archivedFile.getAbsolutePath() + " for objectInternalId: " + strInternalId);
                        } else {
                            ArchivedRequests.logger.d("succeed to delete file:" + archivedFile.getAbsolutePath() + " for objectInternalId: " + strInternalId);
                        }
                    }

                    @Override // io.reactivex.Observer
                    public void onError(Throwable th) {
                        ArchivedRequests.logger.w("failed to save archived request. cause: ", th);
                    }
                });
            }
        }
    }

    public void saveEventually(LCObject lCObject) {
        if (lCObject == null) {
            return;
        }
        saveArchivedRequest(lCObject, false);
        this.saveObjects.put(lCObject.internalId(), lCObject);
    }

    public void deleteEventually(LCObject lCObject) {
        if (lCObject == null) {
            return;
        }
        saveArchivedRequest(lCObject, true);
        this.deleteObjects.put(lCObject.internalId(), lCObject);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public File getArchivedFile(LCObject lCObject, boolean z) {
        return new File(AppConfiguration.getCommandCacheDir(), getArchiveRequestFileName(lCObject));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public File getArchivedFile(String str, boolean z) {
        return new File(AppConfiguration.getCommandCacheDir(), str);
    }

    private void saveArchivedRequest(LCObject lCObject, boolean z) {
        PersistenceUtil.sharedInstance().saveContentToFile(getArchiveContent(lCObject, z), getArchivedFile(lCObject, z));
    }

    public static String getArchiveContent(LCObject lCObject, boolean z) {
        HashMap map = new HashMap(3);
        map.put("method", z ? METHOD_DELETE : METHOD_SAVE);
        map.put(ATTR_INTERNAL_ID, lCObject.internalId());
        map.put(ATTR_OBJECT, lCObject.toJSONString());
        map.put(ATTR_OPERATION, JSON.toJSONString(lCObject.operations.values()));
        return JSON.toJSONString(map);
    }

    private void parseArchiveFile(File file) throws Throwable {
        if (file == null) {
            return;
        }
        if (!LCObject.verifyInternalId(file.getName())) {
            logger.d("ignore invalid file. " + file.getAbsolutePath());
            return;
        }
        String contentFromFile = PersistenceUtil.sharedInstance().readContentFromFile(file);
        if (StringUtil.isEmpty(contentFromFile)) {
            return;
        }
        try {
            Map map = (Map) JSON.parseObject(contentFromFile, Map.class);
            String str = (String) map.get("method");
            LCObject aVObject = parseAVObject((Map<String, String>) map);
            logger.d("get archived request. method=" + str + ", object=" + aVObject.toString());
            if (METHOD_SAVE.equalsIgnoreCase(str)) {
                this.saveObjects.put(aVObject.internalId(), aVObject);
            } else {
                this.deleteObjects.put(aVObject.internalId(), aVObject);
            }
        } catch (Exception e) {
            logger.w("encounter exception whiling parse archived file.", e);
        }
    }

    protected static LCObject parseAVObject(String str) {
        return parseAVObject((Map<String, String>) JSON.parseObject(str, Map.class));
    }

    private static LCObject parseAVObject(Map<String, String> map) {
        String str = map.get(ATTR_INTERNAL_ID);
        String str2 = map.get(ATTR_OBJECT);
        String str3 = map.get(ATTR_OPERATION);
        LCObject lCObject = LCObject.parseLCObject(str2);
        if (!StringUtil.isEmpty(str) && !str.equals(lCObject.getObjectId())) {
            lCObject.setUuid(str);
        }
        if (!StringUtil.isEmpty(str3)) {
            Iterator it = JSON.parseArray(str3, BaseOperation.class).iterator();
            while (it.hasNext()) {
                lCObject.addNewOperation((BaseOperation) it.next());
            }
        }
        return lCObject;
    }

    private static String getArchiveRequestFileName(LCObject lCObject) {
        if (!StringUtil.isEmpty(lCObject.getObjectId())) {
            return lCObject.getObjectId();
        }
        if (!StringUtil.isEmpty(lCObject.getUuid())) {
            return lCObject.getUuid();
        }
        return MDFive.computeMD5(lCObject.getRequestRawEndpoint());
    }
}
