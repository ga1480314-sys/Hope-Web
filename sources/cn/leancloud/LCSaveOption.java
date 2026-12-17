package cn.leancloud;

/* JADX INFO: loaded from: classes.dex */
public class LCSaveOption {
    boolean fetchWhenSave;
    LCQuery matchQuery;

    public LCSaveOption setFetchWhenSave(boolean z) {
        this.fetchWhenSave = z;
        return this;
    }

    public LCSaveOption query(LCQuery lCQuery) {
        this.matchQuery = lCQuery;
        return this;
    }
}
