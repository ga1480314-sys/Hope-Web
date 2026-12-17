package cn.leancloud;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class LCStatisticResult {
    private List<LCStatistic> results = new ArrayList();

    public List<LCStatistic> getResults() {
        return this.results;
    }

    public void setResults(List<LCStatistic> list) {
        this.results = list;
    }
}
