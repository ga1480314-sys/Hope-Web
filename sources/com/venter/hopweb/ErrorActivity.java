package com.venter.hopweb;

import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.view.WindowManager;
import com.venter.hopweb.databinding.ErrorBinding;
import com.venter.hopweb.u.StyleUtils;
import com.venter.hopweb.u.Utils;
import org.eclipse.jgit.lib.ConfigConstants;

/* JADX INFO: loaded from: classes2.dex */
public class ErrorActivity extends BaseActivity {
    private ErrorBinding binding;

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        StyleUtils.setAndroidNativeLightStatusBar(this, false);
        ErrorBinding errorBindingInflate = ErrorBinding.inflate(getLayoutInflater());
        this.binding = errorBindingInflate;
        setContentView(errorBindingInflate.getRoot());
        final String stringExtra = getIntent().getStringExtra("ErrorMsg");
        try {
            String str = Build.BRAND;
            String str2 = Build.MODEL;
            WindowManager windowManager = (WindowManager) getSystemService(ConfigConstants.CONFIG_KEY_WINDOW);
            String str3 = windowManager.getDefaultDisplay().getWidth() + "";
            String str4 = windowManager.getDefaultDisplay().getHeight() + "";
            stringExtra = "Brand:" + str + "\nModel:" + str2 + "\nOS Version:" + Build.VERSION.RELEASE + "|" + (Build.VERSION.SDK_INT + "") + "\nApplication Version:" + getPackageManager().getPackageInfo(getPackageName(), 0).versionName + "|" + getPackageManager().getPackageInfo(getPackageName(), 0).versionCode + "\nWidth:" + str3 + "\nHeight:" + str4 + "\n\n" + stringExtra;
        } catch (Exception unused) {
        }
        this.binding.textview.setText(stringExtra);
        this.binding.copy.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.ErrorActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$0(stringExtra, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$0(String str, View view) {
        Utils.copyText(this, str);
        finish();
    }
}
