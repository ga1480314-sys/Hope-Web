package com.venter.hopweb.u;

import android.app.Activity;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.umeng.analytics.pro.bh;
import com.venter.hopweb.R;
import java.io.File;
import java.io.FileReader;

/* JADX INFO: loaded from: classes2.dex */
public class Settings {
    public static Settings i = null;
    public static String input_chars_default = "< > { } [ ] ( ) ; , . : ` & = + # \" ' ! ? % * - _ / | $ @ ~ \\";
    public static int language;
    private Activity activity;
    public boolean autoRestartPHP;
    public boolean autoStartPHP;
    public int control_js;
    public int darkMode;
    public String input_chars;
    public int phpMaxMemory;
    public int phpPort;
    private File settingsFile;

    public Settings(Activity activity) {
        this.input_chars = input_chars_default;
        this.control_js = 0;
        this.autoStartPHP = Vers.isArm64;
        this.autoRestartPHP = true;
        this.phpPort = 45267;
        this.phpMaxMemory = 256;
        this.darkMode = 2;
        this.activity = activity;
        this.settingsFile = new File(activity.getFilesDir(), "settings.json");
        try {
            JsonObject jsonObject = (JsonObject) JsonParser.parseReader(new FileReader(this.settingsFile));
            if (jsonObject.has("input_chars")) {
                this.input_chars = jsonObject.get("input_chars").getAsString();
            }
            if (jsonObject.has("control_js")) {
                this.control_js = jsonObject.get("control_js").getAsInt();
            }
            if (jsonObject.has("php_autostart")) {
                this.autoStartPHP = jsonObject.get("php_autostart").getAsBoolean();
            }
            if (jsonObject.has("php_auto_restart")) {
                this.autoRestartPHP = jsonObject.get("php_auto_restart").getAsBoolean();
            }
            if (!Vers.isArm64) {
                this.autoStartPHP = false;
            }
            if (jsonObject.has("php_port")) {
                this.phpPort = jsonObject.get("php_port").getAsInt();
            }
            if (jsonObject.has("php_max_memory")) {
                this.phpMaxMemory = jsonObject.get("php_max_memory").getAsInt();
            }
            if (jsonObject.has("dark_mode")) {
                this.darkMode = jsonObject.get("dark_mode").getAsInt();
            }
            if (jsonObject.has(bh.N)) {
                language = jsonObject.get(bh.N).getAsInt();
            }
        } catch (Exception unused) {
        }
    }

    public void saveSettings() {
        Utils.showWaitAndRunInThread(false, this.activity, new Runnable() { // from class: com.venter.hopweb.u.Settings$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$saveSettings$2();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$saveSettings$2() {
        JsonObject jsonObject = new JsonObject();
        if (!this.input_chars.equals(input_chars_default)) {
            jsonObject.addProperty("input_chars", this.input_chars);
        }
        jsonObject.addProperty("control_js", Integer.valueOf(this.control_js));
        jsonObject.addProperty("php_autostart", Boolean.valueOf(this.autoStartPHP));
        jsonObject.addProperty("php_auto_restart", Boolean.valueOf(this.autoRestartPHP));
        jsonObject.addProperty("php_port", Integer.valueOf(this.phpPort));
        jsonObject.addProperty("php_max_memory", Integer.valueOf(this.phpMaxMemory));
        jsonObject.addProperty("dark_mode", Integer.valueOf(this.darkMode));
        jsonObject.addProperty(bh.N, Integer.valueOf(language));
        this.settingsFile.delete();
        try {
            this.settingsFile.createNewFile();
            Utils.write(jsonObject.toString(), this.settingsFile);
            this.activity.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.u.Settings$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    Utils.finishWaiting();
                }
            });
        } catch (Exception unused) {
            this.activity.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.u.Settings$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$saveSettings$1();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$saveSettings$1() {
        Utils.finishWaiting();
        Utils.toast(this.activity, R.string.cannot_save_settings);
    }

    public String getControlJsPath(int i2) {
        return new String[]{"eruda.min.js", "vconsole.min.js", ""}[i2];
    }
}
