package com.venter.hopweb.u.server.php;

import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.Process;
import androidx.vectordrawable.graphics.drawable.PathInterpolatorCompat;
import com.umeng.analytics.pro.d;
import com.venter.hopweb.u.Settings;
import com.venter.hopweb.u.Utils;
import java.io.File;
import java.io.IOException;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: PHPServerHelper.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\b\n\u0002\b\u000b\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u0000 )2\u00020\u0001:\u0001)B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\u0016\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020%2\u0006\u0010&\u001a\u00020'J\u0006\u0010(\u001a\u00020#R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\t\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u001a\u0010\f\u001a\u00020\rX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010\u000f\"\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0012\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u000bR\u001a\u0010\u0014\u001a\u00020\rX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0015\u0010\u000f\"\u0004\b\u0016\u0010\u0011R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u000bR\u001a\u0010\u0018\u001a\u00020\u0019X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001a\u0010\u001b\"\u0004\b\u001c\u0010\u001dR\u0014\u0010\u001e\u001a\u00020\u001f8BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b \u0010!¨\u0006*"}, d2 = {"Lcom/venter/hopweb/u/server/php/PHPServerHelper;", "", d.R, "Landroid/content/Context;", "projectDir", "Ljava/io/File;", "(Landroid/content/Context;Ljava/io/File;)V", "getContext", "()Landroid/content/Context;", "errorFile", "getErrorFile", "()Ljava/io/File;", "errorTryingTimes", "", "getErrorTryingTimes", "()I", "setErrorTryingTimes", "(I)V", "pidFile", "getPidFile", "processPID", "getProcessPID", "setProcessPID", "getProjectDir", "running", "", "getRunning", "()Z", "setRunning", "(Z)V", "serviceIntent", "Landroid/content/Intent;", "getServiceIntent", "()Landroid/content/Intent;", "startServer", "", "handler", "Landroid/os/Handler;", "runnable", "Ljava/lang/Runnable;", "stopServer", "Companion", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class PHPServerHelper {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private final Context context;
    private final File errorFile;
    private int errorTryingTimes;
    private final File pidFile;
    private int processPID;
    private final File projectDir;
    private boolean running;

    public PHPServerHelper(Context context, File projectDir) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(projectDir, "projectDir");
        this.context = context;
        this.projectDir = projectDir;
        this.errorFile = new File(context.getFilesDir(), "php_error");
        this.pidFile = new File(context.getFilesDir(), "php_pid");
    }

    public final Context getContext() {
        return this.context;
    }

    public final File getProjectDir() {
        return this.projectDir;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Intent getServiceIntent() {
        return new Intent(this.context, (Class<?>) PHPProcess.class);
    }

    public final int getProcessPID() {
        return this.processPID;
    }

    public final void setProcessPID(int i) {
        this.processPID = i;
    }

    public final File getErrorFile() {
        return this.errorFile;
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

    /* JADX INFO: compiled from: PHPServerHelper.kt */
    @Metadata(d1 = {"\u0000\u0015\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u0003\u001a\u00020\u0004H\u0016J\u0006\u0010\u0005\u001a\u00020\u0004¨\u0006\u0006"}, d2 = {"com/venter/hopweb/u/server/php/PHPServerHelper$startServer$ProtectionThread", "Ljava/lang/Thread;", "(Lcom/venter/hopweb/u/server/php/PHPServerHelper;Landroid/os/Handler;Ljava/lang/Runnable;)V", "run", "", "startService", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class ProtectionThread extends Thread {
        final /* synthetic */ Handler $handler;
        final /* synthetic */ Runnable $runnable;
        final /* synthetic */ PHPServerHelper this$0;

        public ProtectionThread(PHPServerHelper this$0, Handler handler, Runnable runnable) {
            Intrinsics.checkNotNullParameter(this$0, "this$0");
            Intrinsics.checkNotNullParameter(handler, "$handler");
            Intrinsics.checkNotNullParameter(runnable, "$runnable");
            this.this$0 = this$0;
            this.$handler = handler;
            this.$runnable = runnable;
        }

        public final void startService() {
            Intent serviceIntent = this.this$0.getServiceIntent();
            serviceIntent.putExtra("port", Settings.i.phpPort);
            serviceIntent.putExtra("projectPath", this.this$0.getProjectDir().getPath());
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
                    PHPServerHelper pHPServerHelper = this.this$0;
                    String str = Utils.read(pHPServerHelper.getPidFile());
                    Intrinsics.checkNotNullExpressionValue(str, "read(pidFile)");
                    pHPServerHelper.setProcessPID(Integer.parseInt(str));
                    if (this.this$0.getErrorFile().exists()) {
                        if (this.this$0.getErrorTryingTimes() < 3) {
                            this.this$0.setRunning(false);
                            this.this$0.getErrorFile().delete();
                            this.this$0.getPidFile().delete();
                            PHPServerHelper pHPServerHelper2 = this.this$0;
                            pHPServerHelper2.setErrorTryingTimes(pHPServerHelper2.getErrorTryingTimes() + 1);
                        } else {
                            this.$handler.post(this.$runnable);
                            this.this$0.stopServer();
                        }
                    } else if (!Utils.isProcessExist(this.this$0.getContext(), this.this$0.getProcessPID()) && !Utils.isServiceExisted(this.this$0.getContext(), PHPProcess.class.getName())) {
                        startService();
                    } else if (Settings.i.autoRestartPHP) {
                        if (!Utils.isConnected("http://0.0.0.0:" + Settings.i.phpPort + "/hopweb_test_is_php_is_alive.php", PathInterpolatorCompat.MAX_NUM_POINTS)) {
                            this.this$0.stopServer();
                            startService();
                        }
                    }
                }
                Thread.sleep(1000L);
            }
        }
    }

    public final void startServer(final Handler handler, final Runnable runnable) {
        Intrinsics.checkNotNullParameter(handler, "handler");
        Intrinsics.checkNotNullParameter(runnable, "runnable");
        if (this.running) {
            return;
        }
        new Thread(new Runnable() { // from class: com.venter.hopweb.u.server.php.PHPServerHelper$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() throws IOException {
                PHPServerHelper.startServer$lambda$0(this.f$0, handler, runnable);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startServer$lambda$0(PHPServerHelper this$0, Handler handler, Runnable runnable) throws IOException {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(handler, "$handler");
        Intrinsics.checkNotNullParameter(runnable, "$runnable");
        File file = new File(this$0.context.getFilesDir(), "php.ini");
        Utils.copyDataToSD(this$0.context, "php.ini", file.getPath());
        String str = Utils.read(file);
        Intrinsics.checkNotNullExpressionValue(str, "read(phpIni)");
        String strReplace$default = StringsKt.replace$default(str, "$MEMORY$", String.valueOf(Settings.i.phpMaxMemory), false, 4, (Object) null);
        String path = this$0.context.getFilesDir().getPath();
        Intrinsics.checkNotNullExpressionValue(path, "context.filesDir.path");
        Utils.write(StringsKt.replace$default(strReplace$default, "$PRIVATE_FILES_PATH$", path, false, 4, (Object) null), file);
        new File(this$0.context.getFilesDir(), "php/tmp").mkdirs();
        if (this$0.pidFile.exists() && !Utils.read(this$0.pidFile).equals("")) {
            String str2 = Utils.read(this$0.pidFile);
            Intrinsics.checkNotNullExpressionValue(str2, "read(pidFile)");
            this$0.processPID = Integer.parseInt(str2);
            this$0.stopServer();
        }
        this$0.running = true;
        this$0.errorFile.delete();
        this$0.errorTryingTimes = 0;
        new ProtectionThread(this$0, handler, runnable).start();
    }

    public final void stopServer() {
        if (this.processPID == 0) {
            return;
        }
        while (true) {
            if (Utils.isProcessExist(this.context, this.processPID) || Utils.isServiceExisted(this.context, PHPProcess.class.getName())) {
                this.context.stopService(getServiceIntent());
                Process.killProcess(this.processPID);
                Thread.sleep(1000L);
            } else {
                this.errorFile.delete();
                this.pidFile.delete();
                return;
            }
        }
    }

    /* JADX INFO: compiled from: PHPServerHelper.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0016\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\b¨\u0006\t"}, d2 = {"Lcom/venter/hopweb/u/server/php/PHPServerHelper$Companion;", "", "()V", "runOffline", "", d.R, "Landroid/content/Context;", "phpFile", "Ljava/io/File;", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final String runOffline(Context context, File phpFile) throws Exception {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(phpFile, "phpFile");
            File file = new File(context.getApplicationInfo().nativeLibraryDir, "libphp-8.2.8.so");
            String strRunCommand = Utils.runCommand(new String[]{"/system/bin/sh", "-c", "export LD_LIBRARY_PATH=\"" + new File(context.getFilesDir().getPath() + "/lib").getPath() + "\" && \"" + file.getPath() + "\" -f \"" + phpFile + "\" -c \"" + new File(context.getFilesDir(), "php.ini").getPath() + "\""});
            Intrinsics.checkNotNullExpressionValue(strRunCommand, "runCommand(\n            …          )\n            )");
            return strRunCommand;
        }
    }
}
