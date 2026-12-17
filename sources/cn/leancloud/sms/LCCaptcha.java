package cn.leancloud.sms;

import cn.leancloud.core.PaasClient;
import cn.leancloud.utils.StringUtil;
import io.reactivex.Observable;

/* JADX INFO: loaded from: classes.dex */
public class LCCaptcha {
    public static Observable<LCCaptchaDigest> requestCaptchaInBackground(LCCaptchaOption lCCaptchaOption) {
        if (lCCaptchaOption == null) {
            throw new IllegalArgumentException("option is null");
        }
        return PaasClient.getStorageClient().requestCaptcha(lCCaptchaOption);
    }

    public static Observable<LCCaptchaValidateResult> verifyCaptchaCodeInBackground(String str, LCCaptchaDigest lCCaptchaDigest) {
        if (StringUtil.isEmpty(str)) {
            throw new IllegalArgumentException("captcha code is empty");
        }
        if (lCCaptchaDigest == null) {
            throw new IllegalArgumentException("captcha digest is null");
        }
        return PaasClient.getStorageClient().verifyCaptcha(str, lCCaptchaDigest.getCaptchaToken());
    }
}
