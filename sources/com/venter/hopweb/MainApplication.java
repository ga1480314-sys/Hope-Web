package com.venter.hopweb;

import android.app.Application;
import cn.leancloud.LeanCloud;
import com.umeng.commonsdk.UMConfigure;
import com.venter.hopweb.u.Vers;
import kotlin.Metadata;

/* JADX INFO: compiled from: MainApplication.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u0003\u001a\u00020\u0004H\u0016¨\u0006\u0005"}, d2 = {"Lcom/venter/hopweb/MainApplication;", "Landroid/app/Application;", "()V", "onCreate", "", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class MainApplication extends Application {
    @Override // android.app.Application
    public void onCreate() {
        String str;
        super.onCreate();
        if (Vers.isForPlay) {
            str = "Google Play";
        } else {
            str = Vers.isGlobal ? "Galaxy Store" : "ChinaMainland";
        }
        MainApplication mainApplication = this;
        UMConfigure.preInit(mainApplication, "63c196ffba6a5259c4eaa7e0", str);
        LeanCloud.initializeSecurely(mainApplication, "CcEWJ1ZTVNQUVItfOneTsuyP-MdYXbMMI", "https://server.venter.top");
    }
}
