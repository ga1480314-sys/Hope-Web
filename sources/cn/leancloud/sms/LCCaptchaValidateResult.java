package cn.leancloud.sms;

import cn.leancloud.annotation.JsonField;

/* JADX INFO: loaded from: classes.dex */
public class LCCaptchaValidateResult {

    @JsonField("validate_token")
    private String validateToken;

    public String getValidateToken() {
        return this.validateToken;
    }

    public void setValidateToken(String str) {
        this.validateToken = str;
    }

    public String getToken() {
        return getValidateToken();
    }

    public void setToken(String str) {
        setValidateToken(str);
    }
}
