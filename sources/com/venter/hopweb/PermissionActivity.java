package com.venter.hopweb;

import android.content.DialogInterface;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.View;
import androidx.core.app.ActivityCompat;
import com.venter.hopweb.databinding.PermissionBinding;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.w.Dl;

/* JADX INFO: loaded from: classes2.dex */
public class PermissionActivity extends BaseActivity {
    @Override // com.venter.hopweb.BaseActivity, androidx.appcompat.app.AppCompatActivity, android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        return false;
    }

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        PermissionBinding permissionBindingInflate = PermissionBinding.inflate(getLayoutInflater());
        setContentView(permissionBindingInflate.getRoot());
        showPermissionDialog();
        permissionBindingInflate.ivOk.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.PermissionActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$1(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$1(View view) {
        if (Utils.isHaveAuthorities(this)) {
            finish();
            return;
        }
        toast(R.string.continue_after_get_permission);
        if (Build.VERSION.SDK_INT >= 30) {
            Dl dl = new Dl(this);
            dl.builder.setTitle(R.string.how_to_set_manage_files_permission);
            dl.builder.setMessage(R.string.set_manage_files_permission_help);
            dl.builder.setPositiveButton(R.string.continue_, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.PermissionActivity$$ExternalSyntheticLambda0
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    this.f$0.lambda$onCreate$0(dialogInterface, i);
                }
            });
            dl.show();
        }
        showPermissionDialog();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$0(DialogInterface dialogInterface, int i) {
        startActivity(new Intent("android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"));
    }

    private void showPermissionDialog() {
        try {
            ActivityCompat.requestPermissions(this, new String[]{"android.permission.MANAGE_EXTERNAL_STORAGE", "android.permission.WRITE_EXTERNAL_STORAGE", "android.permission.INTERNET", "android.permission.REQUEST_INSTALL_PACKAGES"}, 0);
        } catch (Exception unused) {
        }
    }
}
