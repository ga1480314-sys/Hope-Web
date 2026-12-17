package com.venter.hopweb;

import android.content.Intent;
import android.os.Bundle;
import com.venter.hopweb.databinding.BootBinding;
import com.venter.hopweb.u.TipsManager;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import java.io.File;
import java.io.IOException;

/* JADX INFO: loaded from: classes2.dex */
public class BootActivity extends BaseActivity {
    private BootBinding binding;

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        BootBinding bootBindingInflate = BootBinding.inflate(getLayoutInflater());
        this.binding = bootBindingInflate;
        setContentView(bootBindingInflate.getRoot());
        Vers.i = new Vers();
        new Thread(new AnonymousClass1()).start();
    }

    /* JADX INFO: renamed from: com.venter.hopweb.BootActivity$1, reason: invalid class name */
    class AnonymousClass1 implements Runnable {
        AnonymousClass1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            File file = new File(BootActivity.this.getFilesDir(), "bookmark.json");
            if (!file.exists()) {
                try {
                    file.createNewFile();
                    Utils.write("[\"" + Vers.getProjectsFolder() + "\"]", file);
                } catch (IOException unused) {
                }
            }
            try {
                File file2 = new File(BootActivity.this.getFilesDir().getPath() + "/lib.zip");
                File file3 = new File(BootActivity.this.getFilesDir().getPath() + "/lib");
                if (file2.exists()) {
                    file2.delete();
                }
                if (file3.exists()) {
                    Utils.delete(file3.getPath());
                }
                Utils.copyDataToSD(BootActivity.this, "lib.zip", file2.getPath());
                Utils.upZipFileDir(file2, BootActivity.this.getFilesDir());
                for (File file4 : new File(BootActivity.this.getFilesDir().getPath() + "/lib").listFiles()) {
                    file4.setExecutable(true);
                }
            } catch (Exception unused2) {
            }
            try {
                File file5 = new File(BootActivity.this.getFilesDir(), "mysql");
                file5.mkdirs();
                if (!new File(file5, "charsets").exists()) {
                    Utils.copyFile("mysql_charsets.zip", new File(BootActivity.this.getFilesDir(), "mysql_charsets.zip").getPath());
                    Utils.upZipFileDir(new File(BootActivity.this.getFilesDir(), "mysql_charsets.zip"), file5);
                }
            } catch (IOException unused3) {
            }
            try {
                Thread.sleep(500L);
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
            BootActivity.this.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.BootActivity$1$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$run$0();
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$run$0() {
            if (!TipsManager.isNewVersion(BootActivity.this) || Vers.isGlobal) {
                BootActivity.this.startActivity(new Intent(BootActivity.this, (Class<?>) MainActivity.class));
            } else {
                BootActivity.this.startActivity(new Intent(BootActivity.this, (Class<?>) PolicyActivity.class));
            }
            BootActivity.this.finish();
        }
    }
}
