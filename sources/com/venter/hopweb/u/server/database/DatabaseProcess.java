package com.venter.hopweb.u.server.database;

import android.app.Service;
import android.content.Intent;
import android.os.IBinder;
import android.os.Process;
import com.venter.hopweb.u.Utils;
import java.io.File;
import java.io.IOException;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: DatabaseProcess.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0014\u0010\b\u001a\u0004\u0018\u00010\t2\b\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0016J \u0010\f\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\rH\u0016R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0003\u0010\u0005\"\u0004\b\u0006\u0010\u0007¨\u0006\u0010"}, d2 = {"Lcom/venter/hopweb/u/server/database/DatabaseProcess;", "Landroid/app/Service;", "()V", "isStarted", "", "()Z", "setStarted", "(Z)V", "onBind", "Landroid/os/IBinder;", "intent", "Landroid/content/Intent;", "onStartCommand", "", "flags", "startId", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class DatabaseProcess extends Service {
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
        final String stringExtra = intent.getStringExtra("cnfPath");
        final File file = new File(getApplicationInfo().nativeLibraryDir, "libmariadbd-10.11.4.so");
        final File file2 = new File(getFilesDir().getPath() + "/lib");
        File file3 = new File(getFilesDir(), "database_pid");
        final File file4 = new File(getFilesDir(), "database_err_flag");
        file4.delete();
        file3.createNewFile();
        Utils.write(String.valueOf(Process.myPid()), file3);
        new Thread(new Runnable() { // from class: com.venter.hopweb.u.server.database.DatabaseProcess$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                DatabaseProcess.onStartCommand$lambda$0(file2, file, stringExtra, file4, this);
            }
        }).start();
        return super.onStartCommand(intent, flags, startId);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onStartCommand$lambda$0(File lib, File mariadbd, String str, File errFlagFile, DatabaseProcess this$0) {
        Intrinsics.checkNotNullParameter(lib, "$lib");
        Intrinsics.checkNotNullParameter(mariadbd, "$mariadbd");
        Intrinsics.checkNotNullParameter(errFlagFile, "$errFlagFile");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        try {
            String strRunCommand = Utils.runCommand(new String[]{"/system/bin/sh", "-c", "export LD_LIBRARY_PATH=\"" + lib.getPath() + "\" && \"" + mariadbd.getPath() + "\" --defaults-file=\"" + str + "\" --skip-grant-tables"});
            errFlagFile.createNewFile();
            Utils.write(strRunCommand, errFlagFile);
            this$0.stopSelf();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
