package org.apache.tools.ant.taskdefs.condition;

import org.apache.tools.ant.BuildException;
import org.apache.tools.ant.util.StreamUtils;

/* JADX INFO: loaded from: classes2.dex */
public class And extends ConditionBase implements Condition {
    @Override // org.apache.tools.ant.taskdefs.condition.Condition
    public boolean eval() throws BuildException {
        return StreamUtils.enumerationAsStream(getConditions()).allMatch(new And$$ExternalSyntheticLambda0());
    }
}
