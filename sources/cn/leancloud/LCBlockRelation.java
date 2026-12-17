package cn.leancloud;

import cn.leancloud.annotation.LCClassName;

/* JADX INFO: loaded from: classes.dex */
@LCClassName(LCBlockRelation.CLASS_NAME)
public class LCBlockRelation extends LCObject {
    public static final String ATTR_BLOCK_USER = "blockedUser";
    public static final String CLASS_NAME = "_Blocklist";

    public LCBlockRelation() {
        super(CLASS_NAME);
    }

    public LCBlockRelation(LCObject lCObject) {
        super(lCObject);
        setClassName(CLASS_NAME);
    }

    public LCUser getUser() {
        return (LCUser) getLCObject(ATTR_BLOCK_USER);
    }

    public void setUser(LCUser lCUser) {
        put(ATTR_BLOCK_USER, lCUser);
    }
}
