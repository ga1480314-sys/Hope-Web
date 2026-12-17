package cn.leancloud.ops;

import cn.leancloud.json.JSONArray;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.apache.tools.ant.taskdefs.optional.vss.MSVSSConstants;
import org.eclipse.jgit.lib.Constants;

/* JADX INFO: loaded from: classes.dex */
public class AddOperation extends BaseOperation {
    public AddOperation(String str, Object obj) {
        super(MSVSSConstants.COMMAND_ADD, str, null, false);
        this.value = new ArrayList();
        if (obj == null) {
            return;
        }
        if (!(obj instanceof Collection)) {
            ((List) this.value).add(obj);
        } else {
            ((List) this.value).addAll((Collection) obj);
        }
    }

    @Override // cn.leancloud.ops.BaseOperation, cn.leancloud.ops.ObjectFieldOperation
    public Object apply(Object obj) {
        if (obj == null) {
            return getValue();
        }
        if ((obj instanceof List) || (obj instanceof JSONArray)) {
            if (this.value instanceof List) {
                ((Collection) obj).addAll((List) this.value);
            } else {
                ((Collection) obj).add(this.value);
            }
        } else {
            LOGGER.w("cannot apply AddOperation on non list attribute. targetValueType=" + obj.getClass().getSimpleName());
        }
        return obj;
    }

    @Override // cn.leancloud.ops.BaseOperation
    protected ObjectFieldOperation mergeWithPrevious(ObjectFieldOperation objectFieldOperation) {
        if ((objectFieldOperation instanceof SetOperation) || (objectFieldOperation instanceof DeleteOperation)) {
            return objectFieldOperation;
        }
        if (objectFieldOperation instanceof AddOperation) {
            this.value = concatCollections(this.value, ((AddOperation) objectFieldOperation).value);
            return this;
        }
        if (objectFieldOperation instanceof AddUniqueOperation) {
            this.value = concatCollections(this.value, ((AddOperation) objectFieldOperation).value);
            return this;
        }
        if (objectFieldOperation instanceof RemoveOperation) {
            return new CompoundOperation(this.field, objectFieldOperation, this);
        }
        if (objectFieldOperation instanceof CompoundOperation) {
            return ((CompoundOperation) objectFieldOperation).mergeWithPrevious(this);
        }
        if ((objectFieldOperation instanceof AddRelationOperation) || (objectFieldOperation instanceof RemoveRelationOperation) || (objectFieldOperation instanceof BitAndOperation) || (objectFieldOperation instanceof BitOrOperation) || (objectFieldOperation instanceof BitXOROperation) || (objectFieldOperation instanceof IncrementOperation) || (objectFieldOperation instanceof DecrementOperation)) {
            reportIllegalOperations(this, objectFieldOperation);
        }
        return NullOperation.gInstance;
    }

    @Override // cn.leancloud.ops.BaseOperation, cn.leancloud.ops.ObjectFieldOperation
    public Map<String, Object> encode() {
        HashMap map = new HashMap(2);
        map.put("__op", getOperation());
        map.put(Constants.OBJECTS, encodeObject(getValue()));
        HashMap map2 = new HashMap();
        map2.put(getField(), map);
        return map2;
    }
}
