package cn.leancloud.ops;

import cn.leancloud.json.JSONArray;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class AddUniqueOperation extends AddOperation {
    public AddUniqueOperation(String str, Object obj) {
        super(str, obj);
        this.op = "AddUnique";
    }

    @Override // cn.leancloud.ops.AddOperation, cn.leancloud.ops.BaseOperation, cn.leancloud.ops.ObjectFieldOperation
    public Object apply(Object obj) {
        boolean z;
        Object objApply = super.apply(obj);
        if (objApply == null || !(((z = objApply instanceof List)) || (objApply instanceof JSONArray))) {
            return null;
        }
        int i = 0;
        if (z) {
            Object[] array = ((List) objApply).toArray();
            ArrayList arrayList = new ArrayList();
            int length = array.length;
            while (i < length) {
                Object obj2 = array[i];
                if (!arrayList.contains(obj2)) {
                    arrayList.add(obj2);
                }
                i++;
            }
            return arrayList;
        }
        JSONArray jSONArray = (JSONArray) objApply;
        Object[] array2 = jSONArray.toArray();
        jSONArray.clear();
        ArrayList arrayList2 = new ArrayList();
        int length2 = array2.length;
        while (i < length2) {
            Object obj3 = array2[i];
            if (!arrayList2.contains(obj3)) {
                arrayList2.add(obj3);
            }
            i++;
        }
        return arrayList2;
    }
}
