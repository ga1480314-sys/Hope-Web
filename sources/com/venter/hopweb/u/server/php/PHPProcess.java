package com.venter.hopweb.u.server.php;

import android.app.Service;
import android.content.Intent;
import android.os.IBinder;
import android.os.Process;
import com.venter.hopweb.u.Utils;
import java.io.File;
import java.io.IOException;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: PHPProcess.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0014\u0010\b\u001a\u0004\u0018\u00010\t2\b\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0016J \u0010\f\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\rH\u0016R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0003\u0010\u0005\"\u0004\b\u0006\u0010\u0007¨\u0006\u0010"}, d2 = {"Lcom/venter/hopweb/u/server/php/PHPProcess;", "Landroid/app/Service;", "()V", "isStarted", "", "()Z", "setStarted", "(Z)V", "onBind", "Landroid/os/IBinder;", "intent", "Landroid/content/Intent;", "onStartCommand", "", "flags", "startId", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class PHPProcess extends Service {
    private boolean isStarted;

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    /* JADX INFO: renamed from: isStarted, reason: from getter */
    public final boolean getIsStarted() {
        return this.isStarted;
    }

    public final void setStarted(boolean z) {
        this.isStarted = z;
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int flags, int startId) throws IOException {
        Intrinsics.checkNotNullParameter(intent, "intent");
        if (this.isStarted) {
            return super.onStartCommand(intent, flags, startId);
        }
        this.isStarted = true;
        final int intExtra = intent.getIntExtra("port", -1);
        final String stringExtra = intent.getStringExtra("projectPath");
        final File file = new File(getApplicationInfo().nativeLibraryDir, "libphp-8.2.8.so");
        final File file2 = new File(getFilesDir().getPath() + "/lib");
        final File file3 = new File(getFilesDir(), "php_error");
        File file4 = new File(getFilesDir(), "php_pid");
        final File file5 = new File(getFilesDir(), "php.ini");
        file3.delete();
        file4.createNewFile();
        Utils.write(String.valueOf(Process.myPid()), file4);
        new Thread(new Runnable() { // from class: com.venter.hopweb.u.server.php.PHPProcess$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                PHPProcess.onStartCommand$lambda$0(file2, file, intExtra, stringExtra, file5, file3, this);
            }
        }).start();
        return super.onStartCommand(intent, flags, startId);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onStartCommand$lambda$0(File lib, File php, int i, String str, File phpIni, File errorFile, PHPProcess this$0) {
        Intrinsics.checkNotNullParameter(lib, "$lib");
        Intrinsics.checkNotNullParameter(php, "$php");
        Intrinsics.checkNotNullParameter(phpIni, "$phpIni");
        Intrinsics.checkNotNullParameter(errorFile, "$errorFile");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        try {
            String processOutput = Utils.runCommand(new String[]{"/system/bin/sh", "-c", "export LD_LIBRARY_PATH=\"" + lib.getPath() + "\" && \"" + php.getPath() + "\" -S 0.0.0.0:" + i + " -t \"" + str + "\" -c \"" + phpIni.getPath() + "\""});
            Intrinsics.checkNotNullExpressionValue(processOutput, "processOutput");
            if (StringsKt.startsWith$default(processOutput, "Error: ", false, 2, (Object) null)) {
                errorFile.createNewFile();
                Utils.write(processOutput, errorFile);
                this$0.stopSelf();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
