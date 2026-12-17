package cn.leancloud.core;

/* JADX INFO: loaded from: classes.dex */
public enum LeanService {
    API("api"),
    PUSH("push"),
    RTM("rtm"),
    STATS("stats"),
    ENGINE("engine");

    private String service;

    LeanService(String str) {
        this.service = str;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.service;
    }
}
