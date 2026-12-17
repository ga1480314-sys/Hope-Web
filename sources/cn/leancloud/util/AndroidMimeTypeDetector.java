package cn.leancloud.util;

import android.webkit.MimeTypeMap;
import cn.leancloud.utils.FileUtil;
import cn.leancloud.utils.StringUtil;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public class AndroidMimeTypeDetector implements FileUtil.MimeTypeDetector {
    @Override // cn.leancloud.utils.FileUtil.MimeTypeDetector
    public String getMimeTypeFromUrl(String str) {
        return !StringUtil.isEmpty(str) ? getMimeTypeFromExtension(MimeTypeMap.getFileExtensionFromUrl(str)) : "";
    }

    @Override // cn.leancloud.utils.FileUtil.MimeTypeDetector
    public String getMimeTypeFromPath(String str) {
        if (StringUtil.isEmpty(str)) {
            return "";
        }
        String extensionFromFilename = FileUtil.getExtensionFromFilename(new File(str).getName());
        return !StringUtil.isEmpty(extensionFromFilename) ? getMimeTypeFromExtension(extensionFromFilename) : "";
    }

    @Override // cn.leancloud.utils.FileUtil.MimeTypeDetector
    public String getMimeTypeFromExtension(String str) {
        return !StringUtil.isEmpty(str) ? MimeTypeMap.getSingleton().getMimeTypeFromExtension(str) : "";
    }
}
