package com.venter.hopweb;

import android.content.Context;
import android.content.DialogInterface;
import android.content.res.Configuration;
import android.os.Build;
import android.os.Bundle;
import android.os.LocaleList;
import android.view.KeyEvent;
import android.view.Window;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.app.AppCompatDelegate;
import com.venter.hopweb.u.Settings;
import com.venter.hopweb.u.StyleUtils;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import com.venter.hopweb.w.Dl;
import com.venter.hopweb.w.ProgressDialog;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public class BaseActivity extends AppCompatActivity {
    public boolean isNightMode;
    protected int statusBarHeight;
    protected boolean isFront = true;
    protected int taskNum = 0;
    protected List<Runnable> runWhenResumeList = null;

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        int i;
        super.onCreate(bundle);
        requestWindowFeature(1);
        Window window = getWindow();
        window.addFlags(Integer.MIN_VALUE);
        window.clearFlags(67108864);
        boolean z = false;
        window.setStatusBarColor(0);
        this.statusBarHeight = getResources().getDimensionPixelSize(getResources().getIdentifier("status_bar_height", "dimen", "android"));
        CrashHandler.getInstance().init(this);
        Vers.i = new Vers();
        Settings.i = new Settings(this);
        int i2 = Settings.i.darkMode;
        if (i2 != 0) {
            i = i2 != 1 ? R.style.Theme_HopWeb : R.style.LightTheme;
        } else {
            i = R.style.DarkTheme;
        }
        setTheme(i);
        if (Settings.i.darkMode == 0 || (Settings.i.darkMode == 2 && (getApplicationContext().getResources().getConfiguration().uiMode & 32) != 0)) {
            z = true;
        }
        this.isNightMode = z;
        AppCompatDelegate.setDefaultNightMode(z ? 2 : 1);
        StyleUtils.setAndroidNativeLightStatusBar(this, true ^ this.isNightMode);
        int systemUiVisibility = window.getDecorView().getSystemUiVisibility();
        if (Build.VERSION.SDK_INT >= 26) {
            window.getDecorView().setSystemUiVisibility(this.isNightMode ? systemUiVisibility & (-17) : systemUiVisibility | 16);
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper
    protected void attachBaseContext(Context context) {
        Locale locale = Locale.ENGLISH;
        if (Build.VERSION.SDK_INT >= 33) {
            Settings.language = 0;
        }
        if (Settings.language == 0) {
            super.attachBaseContext(context);
            return;
        }
        int i = Settings.language;
        if (i == 1) {
            locale = Locale.SIMPLIFIED_CHINESE;
        } else if (i == 3) {
            locale = new Locale("es", "US");
        }
        Configuration configuration = context.getResources().getConfiguration();
        configuration.setLocale(locale);
        LocaleList localeList = new LocaleList(locale);
        LocaleList.setDefault(localeList);
        configuration.setLocales(localeList);
        super.attachBaseContext(context.createConfigurationContext(configuration));
    }

    protected void runAndIfNotFrontRunWhenResume(Runnable runnable) {
        this.taskNum--;
        if (this.isFront) {
            runnable.run();
            return;
        }
        if (this.runWhenResumeList == null) {
            this.runWhenResumeList = new ArrayList();
        }
        this.runWhenResumeList.add(runnable);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        super.onPause();
        this.isFront = false;
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        this.isFront = true;
        List<Runnable> list = this.runWhenResumeList;
        if (list != null && list.size() > 0) {
            Iterator<Runnable> it = this.runWhenResumeList.iterator();
            while (it.hasNext()) {
                it.next().run();
            }
        }
        this.runWhenResumeList = null;
        if (Vers.i.progressDialog == null || !Vers.i.progressDialog.isShowing().booleanValue()) {
            Vers.i.progressDialog = new ProgressDialog(this);
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (i != 4) {
            return true;
        }
        if (this.taskNum > 0) {
            Dl dl = new Dl(this);
            dl.builder.setTitle(R.string.task_in_background).setMessage(R.string.quit_when_task_running_warn).setPositiveButton(R.string.close, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.BaseActivity$$ExternalSyntheticLambda0
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    this.f$0.lambda$onKeyDown$0(dialogInterface, i2);
                }
            }).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null);
            dl.show();
            return true;
        }
        finish();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onKeyDown$0(DialogInterface dialogInterface, int i) {
        finish();
    }

    public void toast(String str) {
        Utils.toast(this, str);
    }

    public void toast(int i) {
        Utils.toast(this, i);
    }
}
