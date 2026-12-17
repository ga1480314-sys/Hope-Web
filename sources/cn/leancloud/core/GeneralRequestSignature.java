package cn.leancloud.core;

import cn.leancloud.codec.MDFive;
import cn.leancloud.utils.LCUtils;
import cn.leancloud.utils.StringUtil;
import org.eclipse.jgit.lib.Constants;

/* JADX INFO: loaded from: classes.dex */
public class GeneralRequestSignature implements RequestSignature {
    private static String masterKey = null;
    private static boolean useMasterKey = false;

    @Override // cn.leancloud.core.RequestSignature
    public String generateSign() {
        return requestSign(LCUtils.getCurrentTimestamp(), isUseMasterKey());
    }

    public static String requestSign(String str, long j, String str2) {
        StringBuilder sb = new StringBuilder();
        StringBuilder sb2 = new StringBuilder();
        sb2.append(MDFive.computeMD5(sb.append(j).append(str).toString()).toLowerCase());
        sb2.append(',').append(j);
        if (str2 != null) {
            sb2.append(',').append(str2);
        }
        return sb2.toString();
    }

    public static String requestSign(long j, boolean z) {
        String applicationKey = LeanCloud.getApplicationKey();
        if (z) {
            applicationKey = masterKey;
        }
        return requestSign(applicationKey, j, z ? Constants.MASTER : null);
    }

    public static void setMasterKey(String str) {
        if (!StringUtil.isEmpty(str)) {
            masterKey = str;
            useMasterKey = true;
        } else {
            useMasterKey = false;
            masterKey = null;
        }
    }

    protected static boolean isUseMasterKey() {
        return useMasterKey;
    }
}
