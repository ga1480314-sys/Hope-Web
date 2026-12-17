package cn.leancloud;

import cn.leancloud.annotation.LCClassName;
import cn.leancloud.cache.PersistenceUtil;
import cn.leancloud.codec.MDFive;
import cn.leancloud.core.AppConfiguration;
import cn.leancloud.utils.LogUtil;
import cn.leancloud.utils.StringUtil;
import java.io.File;
import java.util.TimeZone;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
@LCClassName(LCInstallation.CLASS_NAME)
public final class LCInstallation extends LCObject {
    private static final String CHANNELSTAG = "channel";
    public static final String CLASS_NAME = "_Installation";
    private static final String DEVICETYPETAG = "deviceType";
    static final String INSTALLATION = "installation";
    private static final String INSTALLATIONIDTAG = "installationId";
    public static final String REGISTRATION_ID = "registrationId";
    private static final String TIMEZONE = "timeZone";
    public static final String VENDOR = "vendor";
    private static volatile LCInstallation currentInstallation;
    private static final LCLogger LOGGER = LogUtil.getLogger(LCInstallation.class);
    private static String DEFAULT_DEVICETYPE = "android";

    public LCInstallation() {
        super(CLASS_NAME);
        this.totallyOverwrite = true;
        initialize();
        this.endpointClassName = "installations";
    }

    protected LCInstallation(LCObject lCObject) {
        this.objectId = lCObject.getObjectId();
        this.acl = lCObject.getACL();
        this.serverData = lCObject.getServerData();
        this.totallyOverwrite = true;
        this.endpointClassName = "installations";
    }

    public static LCInstallation getCurrentInstallation() {
        if (currentInstallation == null) {
            synchronized (LCInstallation.class) {
                if (currentInstallation == null) {
                    currentInstallation = createInstanceFromLocal(INSTALLATION);
                }
            }
        }
        return currentInstallation;
    }

    private static File getCacheFile() {
        String importantFileDir = AppConfiguration.getImportantFileDir();
        if (StringUtil.isEmpty(importantFileDir)) {
            return null;
        }
        return new File(importantFileDir, cn.leancloud.core.LeanCloud.getSimplifiedAppId() + INSTALLATION);
    }

    protected static LCInstallation createInstanceFromLocal(String str) throws Throwable {
        File cacheFile = getCacheFile();
        String strGenInstallationId = genInstallationId();
        if (cacheFile != null) {
            LCLogger lCLogger = LOGGER;
            lCLogger.d("installation cache file path: " + cacheFile.getAbsolutePath());
            if (!cacheFile.exists()) {
                File file = new File(AppConfiguration.getImportantFileDir(), INSTALLATION);
                if (file.exists() && !file.renameTo(cacheFile)) {
                    lCLogger.w("failed to rename installation cache file.");
                }
            }
            if (cacheFile.exists()) {
                String contentFromFile = PersistenceUtil.sharedInstance().readContentFromFile(cacheFile);
                if (!StringUtil.isEmpty(contentFromFile)) {
                    if (contentFromFile.indexOf("{") >= 0) {
                        try {
                            currentInstallation = (LCInstallation) LCObject.parseLCObject(contentFromFile);
                            currentInstallation.totallyOverwrite = true;
                        } catch (Exception e) {
                            LOGGER.w("failed to parse local installation data.", e);
                        }
                    } else if (contentFromFile.length() == UUID_LEN) {
                        strGenInstallationId = contentFromFile;
                    }
                } else {
                    lCLogger.d("installation cache file is empty, create new instance.");
                }
            }
        }
        if (currentInstallation == null) {
            String str2 = String.format("{ \"_version\":\"5\",\"className\":\"_Installation\",\"serverData\":{\"@type\":\"java.util.concurrent.ConcurrentHashMap\",\"deviceType\":\"android\",\"installationId\":\"%s\",\"timeZone\":\"%s\"}}", strGenInstallationId, timezone());
            PersistenceUtil.sharedInstance().saveContentToFile(str2, cacheFile);
            LOGGER.d("create-ahead installation with json: " + str2);
            try {
                currentInstallation = (LCInstallation) LCObject.parseLCObject(str2);
                currentInstallation.totallyOverwrite = true;
            } catch (Exception e2) {
                LOGGER.w("failed to parse create-ahead installation string.", e2);
                currentInstallation = new LCInstallation();
                currentInstallation.setInstallationId(strGenInstallationId);
            }
        }
        return currentInstallation;
    }

    public static void changeDeviceType(String str) {
        DEFAULT_DEVICETYPE = str;
    }

    private static String deviceType() {
        return DEFAULT_DEVICETYPE;
    }

    private static String timezone() {
        return TimeZone.getDefault().getID();
    }

    private void initialize() {
        if (currentInstallation != null) {
            put(INSTALLATIONIDTAG, currentInstallation.getInstallationId());
        } else {
            String strGenInstallationId = genInstallationId();
            if (!StringUtil.isEmpty(strGenInstallationId)) {
                put(INSTALLATIONIDTAG, strGenInstallationId);
            }
        }
        put(DEVICETYPETAG, deviceType());
        put(TIMEZONE, timezone());
    }

    private static String genInstallationId() {
        return MDFive.computeMD5(AppConfiguration.getApplicationPackageName() + UUID.randomUUID().toString());
    }

    public String getInstallationId() {
        return getString(INSTALLATIONIDTAG);
    }

    public static LCQuery<LCInstallation> getQuery() {
        return new LCQuery<>(CLASS_NAME);
    }

    @Override // cn.leancloud.LCObject
    protected void onSaveSuccess() {
        super.onSaveSuccess();
        updateCurrentInstallationCache();
    }

    @Override // cn.leancloud.LCObject
    protected void onDataSynchronized() {
        super.onDataSynchronized();
        updateCurrentInstallationCache();
    }

    void updateCurrentInstallationCache() {
        if (currentInstallation == this) {
            File cacheFile = getCacheFile();
            PersistenceUtil.sharedInstance().saveContentToFile(currentInstallation.toJSONString(), cacheFile);
        }
    }

    void setInstallationId(String str) {
        put(INSTALLATIONIDTAG, str);
    }
}
