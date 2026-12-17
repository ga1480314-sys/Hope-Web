package cn.leancloud.query;

import cn.leancloud.LCObject;
import cn.leancloud.json.JSON;
import java.util.List;
import org.apache.commons.text.StringSubstitutor;

/* JADX INFO: loaded from: classes.dex */
public class LCQueryResult {
    private List<LCObject> results = null;
    private int count = 0;
    private String className = "";

    public List<LCObject> getResults() {
        return this.results;
    }

    public void setResults(List<LCObject> list) {
        this.results = list;
    }

    public int getCount() {
        return this.count;
    }

    public void setCount(int i) {
        this.count = i;
    }

    public String getClassName() {
        return this.className;
    }

    public void setClassName(String str) {
        this.className = str;
    }

    public String toString() {
        return "{\"count\":" + this.count + ", \"results\":" + this.results + StringSubstitutor.DEFAULT_VAR_END;
    }

    public String toJSONString() {
        return JSON.toJSONString(this);
    }

    public static LCQueryResult fromJSONString(String str) {
        return (LCQueryResult) JSON.parseObject(str, LCQueryResult.class);
    }
}
