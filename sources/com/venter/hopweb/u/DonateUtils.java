package com.venter.hopweb.u;

import android.app.Activity;
import android.content.DialogInterface;
import android.didikee.donate.WeiXinDonate;
import android.graphics.BitmapFactory;
import android.os.Environment;
import com.venter.hopweb.R;
import com.venter.hopweb.w.Dl;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: DonateUtils.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\b\u0010\u0007\u001a\u00020\bH\u0002J\u0006\u0010\t\u001a\u00020\bR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\n"}, d2 = {"Lcom/venter/hopweb/u/DonateUtils;", "", "activity", "Landroid/app/Activity;", "(Landroid/app/Activity;)V", "getActivity", "()Landroid/app/Activity;", "donateWeixin", "", "showDialog", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class DonateUtils {
    private final Activity activity;

    public DonateUtils(Activity activity) {
        Intrinsics.checkNotNullParameter(activity, "activity");
        this.activity = activity;
    }

    public final Activity getActivity() {
        return this.activity;
    }

    public final void showDialog() {
        Dl dl = new Dl(this.activity);
        dl.builder.setTitle(R.string.donate_title).setMessage(R.string.donate_msg).setPositiveButton(R.string.weixin_pay, new DialogInterface.OnClickListener() { // from class: com.venter.hopweb.u.DonateUtils$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) throws IOException {
                DonateUtils.showDialog$lambda$0(this.f$0, dialogInterface, i);
            }
        }).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null).setCancelable(false);
        dl.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showDialog$lambda$0(DonateUtils this$0, DialogInterface dialogInterface, int i) throws IOException {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Utils.toast(this$0.activity, R.string.weixin_pay_guide);
        this$0.donateWeixin();
    }

    private final void donateWeixin() throws IOException {
        InputStream inputStreamOpen = this.activity.getAssets().open("weixin_pay.png");
        Intrinsics.checkNotNullExpressionValue(inputStreamOpen, "activity.assets.open(\"weixin_pay.png\")");
        String path = new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_PICTURES), "weixin_pay.png").getPath();
        Intrinsics.checkNotNullExpressionValue(path, "File(Environment.getExte…   \"weixin_pay.png\").path");
        WeiXinDonate.saveDonateQrImage2SDCard(path, BitmapFactory.decodeStream(inputStreamOpen));
        WeiXinDonate.donateViaWeiXin(this.activity, path);
    }
}
