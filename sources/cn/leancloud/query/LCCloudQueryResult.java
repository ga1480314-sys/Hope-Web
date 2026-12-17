package cn.leancloud.query;

import cn.leancloud.LCObject;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class LCCloudQueryResult {
    int count;
    List<? extends LCObject> results = Collections.emptyList();

    public List<? extends LCObject> getResults() {
        return this.results;
    }

    public void setResults(List<? extends LCObject> list) {
        this.results = list;
    }

    public int getCount() {
        return this.count;
    }

    public void setCount(int i) {
        this.count = i;
    }
}
