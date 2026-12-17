package org.apache.tools.ant.util;

import java.util.Map;
import java.util.function.Function;

/* JADX INFO: compiled from: D8$$SyntheticClass */
/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class ScriptRunnerCreator$$ExternalSyntheticLambda0 implements Function {
    public final /* synthetic */ Map f$0;

    @Override // java.util.function.Function
    public final Object apply(Object obj) {
        return (ScriptRunnerCreator.ScriptRunnerFactory) this.f$0.get((ScriptManager) obj);
    }
}
