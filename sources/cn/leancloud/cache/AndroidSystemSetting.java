package cn.leancloud.cache;

import android.content.Context;
import android.content.SharedPreferences;
import cn.leancloud.LCLogger;
import cn.leancloud.utils.LogUtil;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class AndroidSystemSetting implements SystemSetting {
    private static LCLogger LOGGER = LogUtil.getLogger(AndroidSystemSetting.class);
    private Context context;

    public AndroidSystemSetting(Context context) {
        this.context = context;
    }

    @Override // cn.leancloud.cache.SystemSetting
    public boolean getBoolean(String str, String str2, boolean z) {
        Context context = this.context;
        if (context == null) {
            LOGGER.w("application context is null");
            return z;
        }
        return context.getSharedPreferences(str, 0).getBoolean(str2, z);
    }

    @Override // cn.leancloud.cache.SystemSetting
    public int getInteger(String str, String str2, int i) {
        Context context = this.context;
        if (context == null) {
            LOGGER.w("application context is null");
            return i;
        }
        return context.getSharedPreferences(str, 0).getInt(str2, i);
    }

    @Override // cn.leancloud.cache.SystemSetting
    public float getFloat(String str, String str2, float f) {
        Context context = this.context;
        if (context == null) {
            LOGGER.w("application context is null");
            return f;
        }
        return context.getSharedPreferences(str, 0).getFloat(str2, f);
    }

    @Override // cn.leancloud.cache.SystemSetting
    public long getLong(String str, String str2, long j) {
        Context context = this.context;
        if (context == null) {
            LOGGER.w("application context is null");
            return j;
        }
        return context.getSharedPreferences(str, 0).getLong(str2, j);
    }

    @Override // cn.leancloud.cache.SystemSetting
    public String getString(String str, String str2, String str3) {
        Context context = this.context;
        if (context == null) {
            LOGGER.w("application context is null");
            return str3;
        }
        return context.getSharedPreferences(str, 0).getString(str2, str3);
    }

    @Override // cn.leancloud.cache.SystemSetting
    public Map<String, Object> getAll(String str) {
        Context context = this.context;
        if (context == null) {
            return null;
        }
        return context.getSharedPreferences(str, 0).getAll();
    }

    @Override // cn.leancloud.cache.SystemSetting
    public void saveBoolean(String str, String str2, boolean z) {
        Context context = this.context;
        if (context == null) {
            LOGGER.w("application context is null");
            return;
        }
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(str, 0).edit();
        editorEdit.putBoolean(str2, z);
        editorEdit.apply();
    }

    @Override // cn.leancloud.cache.SystemSetting
    public void saveInteger(String str, String str2, int i) {
        Context context = this.context;
        if (context == null) {
            LOGGER.w("application context is null");
            return;
        }
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(str, 0).edit();
        editorEdit.putInt(str2, i);
        editorEdit.apply();
    }

    @Override // cn.leancloud.cache.SystemSetting
    public void saveFloat(String str, String str2, float f) {
        Context context = this.context;
        if (context == null) {
            LOGGER.w("application context is null");
            return;
        }
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(str, 0).edit();
        editorEdit.putFloat(str2, f);
        editorEdit.apply();
    }

    @Override // cn.leancloud.cache.SystemSetting
    public void saveLong(String str, String str2, long j) {
        Context context = this.context;
        if (context == null) {
            LOGGER.w("application context is null");
            return;
        }
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(str, 0).edit();
        editorEdit.putLong(str2, j);
        editorEdit.apply();
    }

    @Override // cn.leancloud.cache.SystemSetting
    public void saveString(String str, String str2, String str3) {
        Context context = this.context;
        if (context == null) {
            LOGGER.w("application context is null");
            return;
        }
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(str, 0).edit();
        editorEdit.putString(str2, str3);
        editorEdit.apply();
    }

    @Override // cn.leancloud.cache.SystemSetting
    public void removeKey(String str, String str2) {
        Context context = this.context;
        if (context == null) {
            LOGGER.w("application context is null");
            return;
        }
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(str, 0).edit();
        editorEdit.remove(str2);
        editorEdit.apply();
    }

    @Override // cn.leancloud.cache.SystemSetting
    public void removeKeyZone(String str) {
        Context context = this.context;
        if (context == null) {
            LOGGER.w("application context is null");
            return;
        }
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(str, 0).edit();
        editorEdit.clear();
        editorEdit.apply();
    }
}
