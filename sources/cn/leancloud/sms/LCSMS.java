package cn.leancloud.sms;

import cn.leancloud.core.PaasClient;
import cn.leancloud.types.LCNull;
import cn.leancloud.utils.StringUtil;
import io.reactivex.Observable;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public class LCSMS {
    static Pattern phoneNumPattern = Pattern.compile("^[1+]\\d+$");

    public enum TYPE {
        VOICE_SMS("voice"),
        TEXT_SMS("sms");

        private String name;

        TYPE(String str) {
            this.name = str;
        }

        @Override // java.lang.Enum
        public String toString() {
            return this.name;
        }
    }

    public static boolean checkMobilePhoneNumber(String str) {
        return phoneNumPattern.matcher(str).find();
    }

    public static Observable<LCNull> requestSMSCodeInBackground(String str, LCSMSOption lCSMSOption) {
        if (StringUtil.isEmpty(str) || !checkMobilePhoneNumber(str)) {
            return Observable.error(new IllegalArgumentException("mobile phone number is empty or invalid"));
        }
        if (lCSMSOption == null) {
            return Observable.error(new IllegalArgumentException("smsOption is null"));
        }
        return PaasClient.getStorageClient().requestSMSCode(str, lCSMSOption.getOptionMap());
    }

    public static Observable<LCNull> verifySMSCodeInBackground(String str, String str2) {
        if (StringUtil.isEmpty(str) || StringUtil.isEmpty(str2)) {
            return Observable.error(new IllegalArgumentException("code or mobilePhone is empty"));
        }
        return PaasClient.getStorageClient().verifySMSCode(str, str2);
    }
}
