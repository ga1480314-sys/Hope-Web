package com.venter.hopweb;

import android.content.DialogInterface;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import com.venter.hopweb.w.Dl;
import com.venter.venterweaver.FinishListener;
import java.io.File;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AppConvertActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016¨\u0006\u0006"}, d2 = {"com/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2", "Lcom/venter/venterweaver/FinishListener;", "run", "", "apk", "Ljava/io/File;", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class AppConvertActivity$onCreate$3$runBuild$1$2 implements FinishListener {
    final /* synthetic */ AppConvertActivity this$0;

    AppConvertActivity$onCreate$3$runBuild$1$2(AppConvertActivity appConvertActivity) {
        this.this$0 = appConvertActivity;
    }

    @Override // com.venter.venterweaver.FinishListener
    public void run(final File apk) {
        Intrinsics.checkNotNullParameter(apk, "apk");
        final AppConvertActivity appConvertActivity = this.this$0;
        appConvertActivity.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                AppConvertActivity$onCreate$3$runBuild$1$2.run$lambda$1(appConvertActivity, apk);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void run$lambda$1(final AppConvertActivity this$0, final File apk) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(apk, "$apk");
        Utils.finishWaiting();
        if (Vers.isForPlay) {
            Dl dl = new Dl(this$0);
            dl.builder.setTitle(R.string.conversion_finished).setMessage(R.string.conversion_app_finish_tip).setCancelable(false).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda1
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    AppConvertActivity$onCreate$3$runBuild$1$2.run$lambda$1$lambda$0(apk, this$0, dialogInterface, i);
                }
            });
            dl.show();
            return;
        }
        Utils.installApkFile(this$0, apk.getPath());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void run$lambda$1$lambda$0(File apk, AppConvertActivity this$0, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(apk, "$apk");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Utils.shareFile(apk, "application/vnd.android.package-archive", this$0);
    }
}
