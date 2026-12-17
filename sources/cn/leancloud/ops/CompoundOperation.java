package cn.leancloud.ops;

import cn.leancloud.LCObject;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class CompoundOperation extends BaseOperation {
    private List<ObjectFieldOperation> operations;

    public CompoundOperation(String str) {
        super("Compound", str, null, false);
        this.operations = new LinkedList();
    }

    public CompoundOperation(String str, ObjectFieldOperation... objectFieldOperationArr) {
        this(str);
        this.operations.addAll(Arrays.asList(objectFieldOperationArr));
    }

    public List<ObjectFieldOperation> getSubOperations() {
        return this.operations;
    }

    @Override // cn.leancloud.ops.BaseOperation, cn.leancloud.ops.ObjectFieldOperation
    public boolean checkCircleReference(Map<LCObject, Boolean> map) {
        while (true) {
            boolean z = false;
            for (ObjectFieldOperation objectFieldOperation : this.operations) {
                if (z || objectFieldOperation.checkCircleReference(map)) {
                    z = true;
                }
            }
            return z;
        }
    }

    @Override // cn.leancloud.ops.BaseOperation, cn.leancloud.ops.ObjectFieldOperation
    public Object apply(Object obj) {
        Iterator<ObjectFieldOperation> it = this.operations.iterator();
        while (it.hasNext()) {
            obj = it.next().apply(obj);
        }
        return obj;
    }

    @Override // cn.leancloud.ops.BaseOperation
    protected ObjectFieldOperation mergeWithPrevious(ObjectFieldOperation objectFieldOperation) {
        this.operations.add(objectFieldOperation);
        return this;
    }

    public List<Map<String, Object>> encodeRestOp(LCObject lCObject) {
        ArrayList arrayList = new ArrayList();
        if (lCObject == null) {
            return arrayList;
        }
        String requestRawEndpoint = lCObject.getRequestRawEndpoint();
        String requestMethod = lCObject.getRequestMethod();
        for (int i = 1; i < this.operations.size(); i++) {
            Map<String, Object> mapMakeCompletedRequest = Utils.makeCompletedRequest(lCObject.getObjectId(), requestRawEndpoint, requestMethod, this.operations.get(i).encode());
            if (mapMakeCompletedRequest != null) {
                arrayList.add(mapMakeCompletedRequest);
            }
        }
        return arrayList;
    }

    private Map<String, Object> encodeHeadOp() {
        if (this.operations.size() < 1) {
            return null;
        }
        return this.operations.get(0).encode();
    }

    @Override // cn.leancloud.ops.BaseOperation, cn.leancloud.ops.ObjectFieldOperation
    public Map<String, Object> encode() {
        return encodeHeadOp();
    }
}
