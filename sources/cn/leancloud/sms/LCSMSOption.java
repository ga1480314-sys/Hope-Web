package cn.leancloud.sms;

import cn.leancloud.utils.StringUtil;
import java.util.HashMap;
import java.util.Map;
import org.eclipse.jgit.lib.ConfigConstants;

/* JADX INFO: loaded from: classes.dex */
public class LCSMSOption {
    private String applicationName;
    private String captchaValidateToken;
    private Map<String, Object> envMap;
    private String operation;
    private String signatureName;
    private String templateName;
    private LCSMS.TYPE type = LCSMS.TYPE.TEXT_SMS;
    private int ttl = 0;

    public void setApplicationName(String str) {
        this.applicationName = str;
    }

    public void setOperation(String str) {
        this.operation = str;
    }

    public void setType(LCSMS.TYPE type) {
        this.type = type;
    }

    public void setTemplateName(String str) {
        this.templateName = str;
    }

    public void setSignatureName(String str) {
        this.signatureName = str;
    }

    public void setEnvMap(Map<String, Object> map) {
        this.envMap = map;
    }

    public void setCaptchaValidateToken(String str) {
        this.captchaValidateToken = str;
    }

    public void setTtl(int i) {
        this.ttl = i;
    }

    public Map<String, Object> getOptionMap() {
        HashMap map = new HashMap();
        fillMap("name", this.applicationName, map);
        fillMap("op", this.operation, map);
        fillMap(ConfigConstants.CONFIG_KEY_COMMIT_TEMPLATE, this.templateName, map);
        fillMap("sign", this.signatureName, map);
        fillMap("ttl", this.ttl, map);
        fillMap("validate_token", this.captchaValidateToken, map);
        LCSMS.TYPE type = this.type;
        if (type != null) {
            fillMap("smsType", type.toString(), map);
        }
        Map<String, Object> map2 = this.envMap;
        if (map2 != null && !map2.isEmpty()) {
            map.putAll(this.envMap);
        }
        return map;
    }

    private static Map<String, Object> fillMap(String str, String str2, Map<String, Object> map) {
        if (!StringUtil.isEmpty(str2)) {
            map.put(str, str2);
        }
        return map;
    }

    private static Map<String, Object> fillMap(String str, int i, Map<String, Object> map) {
        if (i > 0) {
            map.put(str, Integer.valueOf(i));
        }
        return map;
    }
}
