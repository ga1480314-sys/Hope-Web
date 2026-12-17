package cn.leancloud.sms;

import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class LCCaptchaOption {
    private int width = 0;
    private int height = 0;

    public int getWidth() {
        return this.width;
    }

    public void setWidth(int i) {
        this.width = i;
    }

    public int getHeight() {
        return this.height;
    }

    public void setHeight(int i) {
        this.height = i;
    }

    public Map<String, String> getRequestParam() {
        HashMap map = new HashMap(2);
        map.put("height", String.valueOf(this.height));
        map.put("width", String.valueOf(this.width));
        return map;
    }
}
