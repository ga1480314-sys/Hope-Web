package com.venter.hopweb.u;

import android.content.Context;
import java.io.File;
import java.io.IOException;

/* JADX INFO: loaded from: classes2.dex */
public class TipsManager {
    public static String CONTINUE_ON_EASYWEB = "continue_on_easyweb_2";
    public static String CONVERT_EASYWEB = "convert_to_easyweb";
    public static String EDITOR_TURN = "editor_turn";

    public static void create(String str, Context context) {
        File file = new File(context.getFilesDir(), "tips");
        if (!file.exists()) {
            file.mkdirs();
        }
        try {
            new File(file, str).createNewFile();
        } catch (IOException unused) {
        }
    }

    public static boolean has(String str, Context context) {
        File file = new File(context.getFilesDir(), "tips");
        if (!file.exists()) {
            file.mkdirs();
        }
        return new File(file, str).exists();
    }

    public static boolean isNewVersion(Context context) {
        int i;
        int versionCode = Utils.getVersionCode(context);
        File file = new File(context.getFilesDir(), "versionCode");
        if (file.exists()) {
            try {
                i = Integer.parseInt(Utils.read(file));
            } catch (Exception unused) {
                i = -1;
            }
        } else {
            i = -1;
        }
        return versionCode > i;
    }

    public static void updateLocalVersion(Context context) {
        int versionCode = Utils.getVersionCode(context);
        File file = new File(context.getFilesDir(), "versionCode");
        try {
            file.createNewFile();
            Utils.write(versionCode + "", file);
        } catch (Exception unused) {
        }
    }
}
