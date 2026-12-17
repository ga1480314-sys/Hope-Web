package cn.leancloud.ops;

import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class DeleteOperation extends BaseOperation {
    @Override // cn.leancloud.ops.BaseOperation, cn.leancloud.ops.ObjectFieldOperation
    public Object apply(Object obj) {
        return null;
    }

    DeleteOperation(String str) {
        super("Delete", str, null, true);
    }

    @Override // cn.leancloud.ops.BaseOperation, cn.leancloud.ops.ObjectFieldOperation
    public Map<String, Object> encode() {
        HashMap map = new HashMap();
        map.put("__op", getOperation());
        HashMap map2 = new HashMap();
        map2.put(getField(), map);
        return map2;
    }
}
