package com.venter.hopweb;

import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.webkit.CookieManager;
import android.webkit.WebStorage;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.appcompat.widget.SwitchCompat;
import androidx.core.content.ContextCompat;
import com.venter.hopweb.databinding.SettingsBinding;
import com.venter.hopweb.u.Settings;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import com.venter.hopweb.w.Dl;
import com.venter.hopweb.w.base.FeedButton;
import com.venter.hopweb.w.base.NumLayout;

/* JADX INFO: loaded from: classes2.dex */
public class SettingActivity extends BaseActivity {
    private SettingsBinding binding;
    private Object[][] settingsArr;
    private FeedButton warningFb;

    @Override // com.venter.hopweb.BaseActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        SettingsBinding settingsBindingInflate = SettingsBinding.inflate(getLayoutInflater());
        this.binding = settingsBindingInflate;
        setContentView(settingsBindingInflate.getRoot());
        setValue();
        FeedButton feedButton = new FeedButton(this, R.string.some_settings_may_not_work, -1, ContextCompat.getDrawable(this, R.drawable.warning));
        this.warningFb = feedButton;
        feedButton.setBackground(Utils.getRippleDrawable(this, Color.parseColor("#FFD181"), R.color.ripple_white));
        this.warningFb.setForegroundColor(Color.parseColor("#F4740F"));
        this.warningFb.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreate$0(view);
            }
        });
        this.warningFb.setVisibility(8);
        this.warningFb.minimise();
        this.binding.lySettingsBtnsBowl.addView(this.warningFb);
        for (final int i = 0; i < this.settingsArr.length; i++) {
            if (i != 3 || Vers.isArm64) {
                Drawable drawable = (Drawable) this.settingsArr[i][2];
                drawable.setTint(Utils.getColor(this, R.color.opposition));
                FeedButton feedButton2 = new FeedButton(this, ((Integer) this.settingsArr[i][0]).intValue(), ((Integer) this.settingsArr[i][1]).intValue(), drawable);
                feedButton2.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda6
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        this.f$0.lambda$onCreate$1(i, view);
                    }
                });
                this.binding.lySettingsBtnsBowl.addView(feedButton2);
            }
        }
        this.binding.ivSettingsIcon.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda7
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                return this.f$0.lambda$onCreate$3(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$0(View view) {
        Dl dl = new Dl(this);
        dl.builder.setMessage(R.string.settings_conflict_description).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$1(int i, View view) {
        ((Runnable) this.settingsArr[i][3]).run();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean lambda$onCreate$3(View view) {
        Dl dl = new Dl(this);
        dl.builder.setTitle("Debug").setItems(new String[]{"Throw A Threat", "Clear Private Files", "Clear All Projects", "Delete Tips", "Test Toast"}, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.lambda$onCreate$2(dialogInterface, i);
            }
        });
        dl.show();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onCreate$2(DialogInterface dialogInterface, int i) {
        if (i == 0) {
            int i2 = 1 / 0;
            return;
        }
        if (i == 1) {
            Utils.delete(getFilesDir().getPath());
            return;
        }
        if (i == 2) {
            Utils.delete(Vers.getProjectsFolder().getPath());
        } else if (i == 3) {
            Utils.delete(getFilesDir().getPath() + "/tips");
        } else {
            if (i != 4) {
                return;
            }
            toast("Test Toast");
        }
    }

    private void setValue() {
        this.settingsArr = new Object[][]{new Object[]{Integer.valueOf(R.string.input_chars), Integer.valueOf(R.string.use_space_to_split), AppCompatResources.getDrawable(this, R.drawable.keyboard), new Runnable() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$setValue$6();
            }
        }}, new Object[]{Integer.valueOf(R.string.control_js), Integer.valueOf(R.string.control_js_description), AppCompatResources.getDrawable(this, R.drawable.tools), new Runnable() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$setValue$8();
            }
        }}, new Object[]{Integer.valueOf(R.string.clear_webview_cache), Integer.valueOf(R.string.clear_webview_cache_description), AppCompatResources.getDrawable(this, R.drawable.clean), new Runnable() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$setValue$12();
            }
        }}, new Object[]{Integer.valueOf(R.string.php_server_setting), Integer.valueOf(R.string.php_server_setting_description), AppCompatResources.getDrawable(this, R.drawable.server), new Runnable() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$setValue$15();
            }
        }}, new Object[]{Integer.valueOf(R.string.dark_mode_setting), Integer.valueOf(R.string.dark_description), AppCompatResources.getDrawable(this, R.drawable.color), new Runnable() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$setValue$18();
            }
        }}, new Object[]{Integer.valueOf(R.string.display_language), Integer.valueOf(R.string.display_language_description), AppCompatResources.getDrawable(this, R.drawable.language), new Runnable() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda21
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$setValue$21();
            }
        }}};
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$setValue$6() {
        final EditText editText = new EditText(this);
        editText.setText(Settings.i.input_chars);
        Dl dl = new Dl(this);
        dl.builder.setTitle(R.string.input_chars).setView(editText).setPositiveButton(R.string.apply, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda14
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingActivity.lambda$setValue$4(editText, dialogInterface, i);
            }
        }).setNeutralButton(R.string.use_default_settings, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda15
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingActivity.lambda$setValue$5(dialogInterface, i);
            }
        });
        dl.show();
    }

    static /* synthetic */ void lambda$setValue$4(EditText editText, DialogInterface dialogInterface, int i) {
        String string = editText.getText().toString();
        if (string.trim().equals("")) {
            string = Settings.input_chars_default;
        }
        Settings.i.input_chars = string;
        Settings.i.saveSettings();
    }

    static /* synthetic */ void lambda$setValue$5(DialogInterface dialogInterface, int i) {
        Settings.i.input_chars = Settings.input_chars_default;
        Settings.i.saveSettings();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$setValue$8() {
        String[] strArr = {"Eruda", "vConsole", getString(R.string.none)};
        Dl dl = new Dl(this);
        dl.builder.setTitle(R.string.control_js).setSingleChoiceItems(strArr, Settings.i.control_js, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda9
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingActivity.lambda$setValue$7(dialogInterface, i);
            }
        });
        dl.show();
    }

    static /* synthetic */ void lambda$setValue$7(DialogInterface dialogInterface, int i) {
        dialogInterface.dismiss();
        Settings.i.control_js = i;
        Settings.i.saveSettings();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$setValue$12() {
        Utils.showWaitAndRunInThread(false, this, new Runnable() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$setValue$11();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$setValue$11() {
        try {
            deleteDatabase("webview.db");
            deleteDatabase("webviewCache.db");
            Utils.delete(getApplicationContext().getCacheDir().getAbsoluteFile().getPath());
            CookieManager.getInstance().removeAllCookies(null);
            CookieManager.getInstance().flush();
            WebStorage.getInstance().deleteAllData();
            runOnUiThread(new Runnable() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$setValue$9();
                }
            });
        } catch (Exception e) {
            runOnUiThread(new Runnable() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$setValue$10(e);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$setValue$9() {
        Utils.finishWaiting();
        toast(R.string.finished);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$setValue$10(Exception exc) {
        Utils.finishWaiting();
        toast(exc.getMessage());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$setValue$15() {
        try {
            ScrollView scrollView = new ScrollView(this);
            scrollView.setFillViewport(true);
            RelativeLayout relativeLayout = new RelativeLayout(this);
            scrollView.addView(relativeLayout);
            LinearLayout linearLayout = new LinearLayout(this);
            linearLayout.setOrientation(1);
            linearLayout.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
            Utils.setPaddings(linearLayout, Utils.dp2px(this, 10.0f));
            final SwitchCompat switchCompat = new SwitchCompat(this);
            switchCompat.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
            switchCompat.setText(getString(R.string.php_auto_start));
            switchCompat.setChecked(Settings.i.autoStartPHP);
            Utils.setMargin(switchCompat, Utils.dp2px(this, 10.0f), Utils.dp2px(this, 10.0f), Utils.dp2px(this, 10.0f), Utils.dp2px(this, 10.0f));
            final SwitchCompat switchCompat2 = new SwitchCompat(this);
            switchCompat2.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
            switchCompat2.setText(getString(R.string.auto_restart_php));
            switchCompat2.setChecked(Settings.i.autoRestartPHP);
            Utils.setMargin(switchCompat2, Utils.dp2px(this, 10.0f), Utils.dp2px(this, 10.0f), Utils.dp2px(this, 10.0f), Utils.dp2px(this, 10.0f));
            final NumLayout numLayout = new NumLayout(this);
            numLayout.build(false, -1, null, R.string.php_port, null);
            numLayout.Acet.setText(String.valueOf(Settings.i.phpPort));
            numLayout.Acet.setEnabled(Settings.i.autoStartPHP);
            final NumLayout numLayout2 = new NumLayout(this);
            numLayout2.build(false, -1, null, R.string.php_max_memory, null);
            numLayout2.Acet.setText(String.valueOf(Settings.i.phpMaxMemory));
            numLayout2.Acet.setEnabled(Settings.i.autoStartPHP);
            linearLayout.addView(switchCompat);
            linearLayout.addView(switchCompat2);
            linearLayout.addView(numLayout);
            linearLayout.addView(numLayout2);
            relativeLayout.addView(linearLayout);
            switchCompat.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda10
                @Override // android.widget.CompoundButton.OnCheckedChangeListener
                public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                    SettingActivity.lambda$setValue$13(numLayout, numLayout2, switchCompat2, compoundButton, z);
                }
            });
            Dl dl = new Dl(this);
            dl.builder.setTitle(R.string.php_server_setting).setView(scrollView).setPositiveButton(R.string.apply, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda12
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    this.f$0.lambda$setValue$14(switchCompat, switchCompat2, numLayout, numLayout2, dialogInterface, i);
                }
            });
            dl.show();
        } catch (Exception e) {
            toast(e.getMessage());
        }
    }

    static /* synthetic */ void lambda$setValue$13(NumLayout numLayout, NumLayout numLayout2, SwitchCompat switchCompat, CompoundButton compoundButton, boolean z) {
        numLayout.Acet.setEnabled(z);
        numLayout2.Acet.setEnabled(z);
        switchCompat.setEnabled(z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$setValue$14(SwitchCompat switchCompat, SwitchCompat switchCompat2, NumLayout numLayout, NumLayout numLayout2, DialogInterface dialogInterface, int i) {
        Settings.i.autoStartPHP = switchCompat.isChecked();
        Settings.i.autoRestartPHP = switchCompat2.isChecked();
        if (numLayout.getText("$") != null) {
            Settings.i.phpPort = Integer.parseInt(numLayout.getText("$"));
        }
        if (numLayout2.getText("$") != null) {
            Settings.i.phpMaxMemory = Integer.parseInt(numLayout2.getText("$"));
        }
        Settings.i.saveSettings();
        toast(R.string.finished);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$setValue$18() {
        String[] strArr = {getString(R.string.enable_dark_mode), getString(R.string.enable_light_mode), getString(R.string.follow_system_setting)};
        Dl dl = new Dl(this);
        dl.builder.setTitle(R.string.dark_mode_setting).setSingleChoiceItems(strArr, Settings.i.darkMode, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.lambda$setValue$17(dialogInterface, i);
            }
        });
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$setValue$17(DialogInterface dialogInterface, int i) {
        dialogInterface.dismiss();
        Settings.i.darkMode = i;
        Settings.i.saveSettings();
        Dl dl = new Dl(this);
        dl.builder.setTitle(R.string.need_restart).setMessage(R.string.need_restart_because_of_changing_style).setPositiveButton(android.R.string.yes, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda13
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface2, int i2) {
                this.f$0.lambda$setValue$16(dialogInterface2, i2);
            }
        }).setCancelable(false);
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$setValue$16(DialogInterface dialogInterface, int i) {
        Utils.restartApplication(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$setValue$21() {
        if (Build.VERSION.SDK_INT >= 33) {
            startActivity(new Intent(this, (Class<?>) LangSetChangedActivity.class));
            return;
        }
        String[] strArr = {getString(R.string.follow_system_setting), getString(R.string.chinese_simplified), getString(R.string.english), getString(R.string.spanish)};
        Dl dl = new Dl(this);
        AlertDialog.Builder title = dl.builder.setTitle(R.string.display_language);
        Settings settings = Settings.i;
        title.setSingleChoiceItems(strArr, Settings.language, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda8
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.lambda$setValue$20(dialogInterface, i);
            }
        });
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$setValue$20(DialogInterface dialogInterface, int i) {
        dialogInterface.dismiss();
        Settings settings = Settings.i;
        Settings.language = i;
        Settings.i.saveSettings();
        Dl dl = new Dl(this);
        dl.builder.setTitle(R.string.need_restart).setMessage(R.string.need_restart_because_of_changing_language).setPositiveButton(android.R.string.yes, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.SettingActivity$$ExternalSyntheticLambda2
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface2, int i2) {
                this.f$0.lambda$setValue$19(dialogInterface2, i2);
            }
        }).setCancelable(false);
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$setValue$19(DialogInterface dialogInterface, int i) {
        Utils.restartApplication(this);
    }
}
