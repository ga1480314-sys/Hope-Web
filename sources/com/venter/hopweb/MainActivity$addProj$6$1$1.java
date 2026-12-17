package com.venter.hopweb;

import androidx.appcompat.app.AlertDialog;
import com.venter.filepicker.OnSelectedListener;
import com.venter.hopweb.u.ProjectHelper;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import java.io.File;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016¨\u0006\b"}, d2 = {"com/venter/hopweb/MainActivity$addProj$6$1$1", "Lcom/venter/filepicker/OnSelectedListener;", "run", "", "dialog", "Landroidx/appcompat/app/AlertDialog;", "file", "Ljava/io/File;", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class MainActivity$addProj$6$1$1 implements OnSelectedListener {
    final /* synthetic */ AlertDialog $ad;
    final /* synthetic */ MainActivity this$0;

    MainActivity$addProj$6$1$1(MainActivity mainActivity, AlertDialog alertDialog) {
        this.this$0 = mainActivity;
        this.$ad = alertDialog;
    }

    @Override // com.venter.filepicker.OnSelectedListener
    public void run(AlertDialog dialog, final File file) {
        Intrinsics.checkNotNullParameter(dialog, "dialog");
        Intrinsics.checkNotNullParameter(file, "file");
        try {
            final File file2 = new File(Vers.getProjectsFolder(), file.getName());
            if (file2.exists()) {
                this.this$0.toast(R.string.has_same_file);
                return;
            }
            String path = file2.getPath();
            Intrinsics.checkNotNullExpressionValue(path, "toFile.path");
            String path2 = file.getPath();
            Intrinsics.checkNotNullExpressionValue(path2, "file.path");
            if (StringsKt.startsWith$default(path, path2, false, 2, (Object) null)) {
                this.this$0.toast(R.string.cant_do_dir);
                return;
            }
            dialog.dismiss();
            this.$ad.dismiss();
            final MainActivity mainActivity = this.this$0;
            Utils.showWaitAndRunInThread(false, mainActivity, new Runnable() { // from class: com.venter.hopweb.MainActivity$addProj$6$1$1$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity$addProj$6$1$1.run$lambda$2(file, file2, mainActivity);
                }
            });
        } catch (Exception e) {
            Utils.showError(this.this$0, e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void run$lambda$2(File file, File toFile, final MainActivity this$0) {
        Intrinsics.checkNotNullParameter(file, "$file");
        Intrinsics.checkNotNullParameter(toFile, "$toFile");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        try {
            Utils.copyDir(file.getPath() + "/", toFile.getPath() + "/");
            String name = toFile.getName();
            Intrinsics.checkNotNullExpressionValue(name, "toFile.name");
            ProjectHelper.INSTANCE.record(this$0, name);
            this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.MainActivity$addProj$6$1$1$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity$addProj$6$1$1.run$lambda$2$lambda$0(this$0);
                }
            });
        } catch (Exception e) {
            this$0.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.MainActivity$addProj$6$1$1$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity$addProj$6$1$1.run$lambda$2$lambda$1(this$0, e);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void run$lambda$2$lambda$0(MainActivity this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Utils.finishWaiting();
        this$0.toast(R.string.finished);
        this$0.reloadProjects();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void run$lambda$2$lambda$1(MainActivity this$0, Exception e) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(e, "$e");
        Utils.finishWaiting();
        Utils.showError(this$0, e);
    }
}
