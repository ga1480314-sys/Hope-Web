package com.venter.hopweb.u.server.database;

import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.Process;
import com.umeng.analytics.pro.d;
import com.venter.hopweb.u.Utils;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: DatabaseServerHelper.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000P\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u000e\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\u0006\u0010,\u001a\u00020#J\u0010\u0010-\u001a\u00020.2\b\b\u0002\u0010/\u001a\u00020#J\u0006\u00100\u001a\u000201J\u0016\u00102\u001a\u0002012\u0006\u00103\u001a\u0002042\u0006\u00105\u001a\u00020.J\u0006\u00106\u001a\u000201R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u000e\u0010\t\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0011\u0010\n\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u001a\u0010\r\u001a\u00020\u000eX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012R\u001a\u0010\u0013\u001a\u00020\u0014X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0015\u0010\u0016\"\u0004\b\u0017\u0010\u0018R\u0011\u0010\u0019\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\fR\u001a\u0010\u001b\u001a\u00020\u0014X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001c\u0010\u0016\"\u0004\b\u001d\u0010\u0018R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\fR\u001a\u0010\u001f\u001a\u00020\u000eX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b \u0010\u0010\"\u0004\b!\u0010\u0012R\u001a\u0010\"\u001a\u00020#X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b$\u0010%\"\u0004\b&\u0010'R\u0014\u0010(\u001a\u00020)8BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b*\u0010+¨\u00067"}, d2 = {"Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;", "", d.R, "Landroid/content/Context;", "projectDir", "Ljava/io/File;", "(Landroid/content/Context;Ljava/io/File;)V", "getContext", "()Landroid/content/Context;", "databaseFolder", "errFlagFile", "getErrFlagFile", "()Ljava/io/File;", "errorRunnable", "Ljava/lang/Runnable;", "getErrorRunnable", "()Ljava/lang/Runnable;", "setErrorRunnable", "(Ljava/lang/Runnable;)V", "errorTryingTimes", "", "getErrorTryingTimes", "()I", "setErrorTryingTimes", "(I)V", "pidFile", "getPidFile", "processPID", "getProcessPID", "setProcessPID", "getProjectDir", "runRunnable", "getRunRunnable", "setRunRunnable", "running", "", "getRunning", "()Z", "setRunning", "(Z)V", "serviceIntent", "Landroid/content/Intent;", "getServiceIntent", "()Landroid/content/Intent;", "checkDatabase", "createAndGetCnfPath", "", "isCnfInProject", "initDatabase", "", "startServerSafely", "handler", "Landroid/os/Handler;", "cnfPath", "stopServer", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class DatabaseServerHelper {
    private final Context context;
    private final File databaseFolder;
    private final File errFlagFile;
    private Runnable errorRunnable;
    private int errorTryingTimes;
    private final File pidFile;
    private int processPID;
    private final File projectDir;
    private Runnable runRunnable;
    private boolean running;

    /* JADX INFO: Access modifiers changed from: private */
    public static final void errorRunnable$lambda$0() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void runRunnable$lambda$1() {
    }

    public DatabaseServerHelper(Context context, File projectDir) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(projectDir, "projectDir");
        this.context = context;
        this.projectDir = projectDir;
        this.databaseFolder = new File(projectDir, ".hopweb/mysql");
        this.errorRunnable = new Runnable() { // from class: com.venter.hopweb.u.server.database.DatabaseServerHelper$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                DatabaseServerHelper.errorRunnable$lambda$0();
            }
        };
        this.runRunnable = new Runnable() { // from class: com.venter.hopweb.u.server.database.DatabaseServerHelper$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                DatabaseServerHelper.runRunnable$lambda$1();
            }
        };
        this.errFlagFile = new File(context.getFilesDir(), "database_err_flag");
        this.pidFile = new File(context.getFilesDir(), "database_pid");
    }

    public final Context getContext() {
        return this.context;
    }

    public final File getProjectDir() {
        return this.projectDir;
    }

    public final boolean checkDatabase() {
        File file = new File(this.databaseFolder, "data");
        File file2 = new File(this.databaseFolder, "tmp");
        return this.databaseFolder.exists() && this.databaseFolder.isDirectory() && file.exists() && file.isDirectory() && file2.exists() && file2.isDirectory();
    }

    public final void initDatabase() {
        if (this.databaseFolder.exists()) {
            Utils.delete(this.databaseFolder.getPath());
        }
        this.databaseFolder.mkdirs();
        File file = new File(this.context.getFilesDir(), "mysql_res.zip");
        Utils.copyDataToSD(this.context, "mysql_res.zip", file.getPath());
        Utils.upZipFileDir(file, this.databaseFolder);
    }

    public static /* synthetic */ String createAndGetCnfPath$default(DatabaseServerHelper databaseServerHelper, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        return databaseServerHelper.createAndGetCnfPath(z);
    }

    public final String createAndGetCnfPath(boolean isCnfInProject) throws IOException {
        String str;
        if (isCnfInProject) {
            File file = new File(this.projectDir, ".hopweb/my.cnf");
            if (!file.exists()) {
                Utils.copyDataToSD(this.context, "my.cnf", file.getPath());
            }
            str = Utils.read(file);
            Intrinsics.checkNotNullExpressionValue(str, "read(projCnf)");
        } else {
            str = Utils.read(new InputStreamReader(this.context.getAssets().open("my.cnf")));
            Intrinsics.checkNotNullExpressionValue(str, "read(InputStreamReader(c…t.assets.open(\"my.cnf\")))");
        }
        String path = this.databaseFolder.getPath();
        Intrinsics.checkNotNullExpressionValue(path, "databaseFolder.path");
        String strReplace$default = StringsKt.replace$default(str, "$PROJ_DATABASE_PATH", path, false, 4, (Object) null);
        File file2 = new File(this.context.getFilesDir(), "my.cnf");
        file2.createNewFile();
        if (strReplace$default == null) {
            Intrinsics.throwUninitializedPropertyAccessException("cnfText");
            strReplace$default = null;
        }
        Utils.write(strReplace$default, file2);
        String path2 = file2.getPath();
        Intrinsics.checkNotNullExpressionValue(path2, "processedCnf.path");
        return path2;
    }

    public final Runnable getErrorRunnable() {
        return this.errorRunnable;
    }

    public final void setErrorRunnable(Runnable runnable) {
        Intrinsics.checkNotNullParameter(runnable, "<set-?>");
        this.errorRunnable = runnable;
    }

    public final Runnable getRunRunnable() {
        return this.runRunnable;
    }

    public final void setRunRunnable(Runnable runnable) {
        Intrinsics.checkNotNullParameter(runnable, "<set-?>");
        this.runRunnable = runnable;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Intent getServiceIntent() {
        return new Intent(this.context, (Class<?>) DatabaseProcess.class);
    }

    public final int getProcessPID() {
        return this.processPID;
    }

    public final void setProcessPID(int i) {
        this.processPID = i;
    }

    public final File getErrFlagFile() {
        return this.errFlagFile;
    }

    public final File getPidFile() {
        return this.pidFile;
    }

    public final boolean getRunning() {
        return this.running;
    }

    public final void setRunning(boolean z) {
        this.running = z;
    }

    public final int getErrorTryingTimes() {
        return this.errorTryingTimes;
    }

    public final void setErrorTryingTimes(int i) {
        this.errorTryingTimes = i;
    }

    /* JADX INFO: compiled from: DatabaseServerHelper.kt */
    @Metadata(d1 = {"\u0000\u0015\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u0003\u001a\u00020\u0004H\u0016J\u0006\u0010\u0005\u001a\u00020\u0004¨\u0006\u0006"}, d2 = {"com/venter/hopweb/u/server/database/DatabaseServerHelper$startServerSafely$ProtectionThread", "Ljava/lang/Thread;", "(Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;Ljava/lang/String;Landroid/os/Handler;)V", "run", "", "startService", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class ProtectionThread extends Thread {
        final /* synthetic */ String $cnfPath;
        final /* synthetic */ Handler $handler;
        final /* synthetic */ DatabaseServerHelper this$0;

        public ProtectionThread(DatabaseServerHelper this$0, String cnfPath, Handler handler) {
            Intrinsics.checkNotNullParameter(this$0, "this$0");
            Intrinsics.checkNotNullParameter(cnfPath, "$cnfPath");
            Intrinsics.checkNotNullParameter(handler, "$handler");
            this.this$0 = this$0;
            this.$cnfPath = cnfPath;
            this.$handler = handler;
        }

        public final void startService() {
            Intent serviceIntent = this.this$0.getServiceIntent();
            serviceIntent.putExtra("cnfPath", this.$cnfPath);
            try {
                this.this$0.getContext().startService(serviceIntent);
            } catch (Exception unused) {
            }
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() throws InterruptedException, IOException {
            while (this.this$0.getRunning()) {
                if (!this.this$0.getPidFile().exists() || Utils.read(this.this$0.getPidFile()).equals("")) {
                    startService();
                } else {
                    DatabaseServerHelper databaseServerHelper = this.this$0;
                    String str = Utils.read(databaseServerHelper.getPidFile());
                    Intrinsics.checkNotNullExpressionValue(str, "read(pidFile)");
                    databaseServerHelper.setProcessPID(Integer.parseInt(str));
                    if (this.this$0.getErrFlagFile().exists()) {
                        if (this.this$0.getErrorTryingTimes() < 3) {
                            this.this$0.setRunning(false);
                            this.this$0.getErrFlagFile().delete();
                            this.this$0.getPidFile().delete();
                            DatabaseServerHelper databaseServerHelper2 = this.this$0;
                            databaseServerHelper2.setErrorTryingTimes(databaseServerHelper2.getErrorTryingTimes() + 1);
                        } else {
                            this.$handler.post(this.this$0.getErrorRunnable());
                            this.this$0.stopServer();
                        }
                    } else if (!Utils.isProcessExist(this.this$0.getContext(), this.this$0.getProcessPID()) && !Utils.isServiceExisted(this.this$0.getContext(), DatabaseProcess.class.getName())) {
                        startService();
                    }
                }
                Thread.sleep(1000L);
            }
        }
    }

    public final void startServerSafely(final Handler handler, final String cnfPath) {
        Intrinsics.checkNotNullParameter(handler, "handler");
        Intrinsics.checkNotNullParameter(cnfPath, "cnfPath");
        if (this.running) {
            return;
        }
        new Thread(new Runnable() { // from class: com.venter.hopweb.u.server.database.DatabaseServerHelper$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() throws IOException {
                DatabaseServerHelper.startServerSafely$lambda$3(this.f$0, handler, cnfPath);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startServerSafely$lambda$3(final DatabaseServerHelper this$0, Handler handler, String cnfPath) throws IOException {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(handler, "$handler");
        Intrinsics.checkNotNullParameter(cnfPath, "$cnfPath");
        new File(this$0.context.getFilesDir(), "mysql/mysql.sock").createNewFile();
        if (this$0.pidFile.exists() && !Utils.read(this$0.pidFile).equals("")) {
            String str = Utils.read(this$0.pidFile);
            Intrinsics.checkNotNullExpressionValue(str, "read(pidFile)");
            this$0.processPID = Integer.parseInt(str);
            this$0.stopServer();
        }
        this$0.running = true;
        this$0.errFlagFile.delete();
        this$0.errorTryingTimes = 0;
        new ProtectionThread(this$0, cnfPath, handler).start();
        handler.post(new Runnable() { // from class: com.venter.hopweb.u.server.database.DatabaseServerHelper$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                DatabaseServerHelper.startServerSafely$lambda$3$lambda$2(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startServerSafely$lambda$3$lambda$2(DatabaseServerHelper this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.runRunnable.run();
    }

    public final void stopServer() {
        if (this.processPID == 0) {
            return;
        }
        while (true) {
            if (Utils.isProcessExist(this.context, this.processPID) || Utils.isServiceExisted(this.context, DatabaseProcess.class.getName())) {
                this.context.stopService(getServiceIntent());
                Process.killProcess(this.processPID);
                Thread.sleep(1000L);
            } else {
                this.errFlagFile.delete();
                this.pidFile.delete();
                return;
            }
        }
    }
}
