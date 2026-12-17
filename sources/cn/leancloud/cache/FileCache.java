package cn.leancloud.cache;

import cn.leancloud.codec.MDFive;
import cn.leancloud.core.AppConfiguration;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public class FileCache extends LocalStorage {
    private static FileCache INSTANCE = null;
    private static final int MAX_FILE_BUF_SIZE = 4194304;

    public static synchronized FileCache getIntance() {
        if (INSTANCE == null) {
            INSTANCE = new FileCache();
        }
        return INSTANCE;
    }

    private FileCache() {
        super(AppConfiguration.getFileCacheDir());
    }

    public String saveLocalFile(String str, File file) {
        return super.saveFile(str, file);
    }

    @Override // cn.leancloud.cache.LocalStorage
    public File getCacheFile(String str) {
        if (isDisableLocalCache()) {
            return null;
        }
        return super.getCacheFile(MDFive.computeMD5(str.getBytes()));
    }
}
