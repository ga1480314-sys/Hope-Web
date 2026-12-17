package com.venter.hopweb;

import android.content.Context;
import android.content.DialogInterface;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import com.venter.hopweb.w.Dl;

/* JADX INFO: loaded from: classes2.dex */
public class UpdateManager {
    private static String url;
    private static String vers;

    public static abstract class OnUpdateListener {
        public abstract void onCheckingFailed();

        public abstract void onNoUpdate();

        public abstract void onUpdate(int i, String str, String str2);
    }

    public static void check(final Context context, final OnUpdateListener onUpdateListener) {
        vers = null;
        url = null;
        new Thread(new Runnable() { // from class: com.venter.hopweb.UpdateManager$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                UpdateManager.lambda$check$0(context, onUpdateListener);
            }
        }).start();
    }

    static /* synthetic */ void lambda$check$0(Context context, OnUpdateListener onUpdateListener) {
        vers = Utils.getHtmlText(Vers.i.updateInfUrl(), 10);
        url = Utils.getHtmlText(Vers.i.updateUrl(), 10);
        try {
            String str = vers;
            if (str != null && str.contains("<andnext>") && vers.split("<andnext>").length == 3) {
                String[] strArrSplit = vers.split("<andnext>");
                int i = Integer.parseInt(strArrSplit[0]);
                String str2 = strArrSplit[1];
                String str3 = strArrSplit[2];
                if (i > Utils.getVersionCode(context)) {
                    onUpdateListener.onUpdate(i, str2, str3);
                    return;
                } else {
                    onUpdateListener.onNoUpdate();
                    return;
                }
            }
            throw new Exception();
        } catch (Exception unused) {
            onUpdateListener.onCheckingFailed();
        }
    }

    public static void checkForDialog(boolean z, BaseActivity baseActivity) {
        if (z) {
            Utils.startWaiting(false);
        }
        check(baseActivity, new AnonymousClass1(baseActivity, z));
    }

    /* JADX INFO: renamed from: com.venter.hopweb.UpdateManager$1, reason: invalid class name */
    class AnonymousClass1 extends OnUpdateListener {
        final /* synthetic */ BaseActivity val$activity;
        final /* synthetic */ boolean val$isShowToast;

        AnonymousClass1(BaseActivity baseActivity, boolean z) {
            this.val$activity = baseActivity;
            this.val$isShowToast = z;
        }

        @Override // com.venter.hopweb.UpdateManager.OnUpdateListener
        public void onUpdate(int i, final String str, final String str2) {
            final BaseActivity baseActivity = this.val$activity;
            final boolean z = this.val$isShowToast;
            baseActivity.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.UpdateManager$1$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    UpdateManager.AnonymousClass1.lambda$onUpdate$1(z, baseActivity, str, str2);
                }
            });
        }

        static /* synthetic */ void lambda$onUpdate$1(boolean z, final BaseActivity baseActivity, String str, String str2) {
            if (z) {
                Utils.finishWaiting();
            }
            Dl dl = new Dl(baseActivity);
            dl.builder.setTitle(baseActivity.getString(R.string.find_new_update) + str);
            dl.builder.setMessage(str2);
            dl.builder.setPositiveButton(R.string.update, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.UpdateManager$1$$ExternalSyntheticLambda0
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    Utils.openUrl(UpdateManager.url, baseActivity);
                }
            });
            dl.builder.setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null);
            dl.builder.setCancelable(false);
            dl.show();
        }

        @Override // com.venter.hopweb.UpdateManager.OnUpdateListener
        public void onNoUpdate() {
            final BaseActivity baseActivity = this.val$activity;
            final boolean z = this.val$isShowToast;
            baseActivity.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.UpdateManager$1$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    UpdateManager.AnonymousClass1.lambda$onNoUpdate$2(z, baseActivity);
                }
            });
        }

        static /* synthetic */ void lambda$onNoUpdate$2(boolean z, BaseActivity baseActivity) {
            if (z) {
                Utils.finishWaiting();
                baseActivity.toast(R.string.newest_version);
            }
        }

        @Override // com.venter.hopweb.UpdateManager.OnUpdateListener
        public void onCheckingFailed() {
            final BaseActivity baseActivity = this.val$activity;
            final boolean z = this.val$isShowToast;
            baseActivity.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.UpdateManager$1$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    UpdateManager.AnonymousClass1.lambda$onCheckingFailed$3(z, baseActivity);
                }
            });
        }

        static /* synthetic */ void lambda$onCheckingFailed$3(boolean z, BaseActivity baseActivity) {
            if (z) {
                Utils.finishWaiting();
                baseActivity.toast(R.string.cant_check_update);
            }
        }
    }
}
