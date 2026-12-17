package com.venter.hopweb;

import android.content.DialogInterface;
import com.umeng.analytics.pro.d;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.w.Dl;
import com.venter.venterweaver.ErrorListener;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AppConvertActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016¨\u0006\u0006"}, d2 = {"com/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$1", "Lcom/venter/venterweaver/ErrorListener;", "run", "", d.O, "", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class AppConvertActivity$onCreate$3$runBuild$1$1 implements ErrorListener {
    final /* synthetic */ AppConvertActivity this$0;

    AppConvertActivity$onCreate$3$runBuild$1$1(AppConvertActivity appConvertActivity) {
        this.this$0 = appConvertActivity;
    }

    @Override // com.venter.venterweaver.ErrorListener
    public void run(final String error) {
        Intrinsics.checkNotNullParameter(error, "error");
        final AppConvertActivity appConvertActivity = this.this$0;
        appConvertActivity.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.AppConvertActivity$onCreate$3$runBuild$1$1$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                AppConvertActivity$onCreate$3$runBuild$1$1.run$lambda$0(appConvertActivity, error);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void run$lambda$0(AppConvertActivity this$0, String error) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(error, "$error");
        Utils.finishWaiting();
        Dl dl = new Dl(this$0);
        dl.builder.setTitle(R.string.error).setMessage(error).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
        dl.show();
    }
}
