package com.venter.hopweb.w.base;

import android.content.Context;
import android.widget.LinearLayout;
import com.umeng.analytics.pro.d;
import com.venter.hopweb.u.Utils;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: FeedCup.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0016\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004¨\u0006\u0005"}, d2 = {"Lcom/venter/hopweb/w/base/FeedCup;", "Landroid/widget/LinearLayout;", d.R, "Landroid/content/Context;", "(Landroid/content/Context;)V", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public class FeedCup extends LinearLayout {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FeedCup(Context context) {
        super(context);
        Intrinsics.checkNotNullParameter(context, "context");
        setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        setPadding(0, Utils.dp2px(getContext(), 10.0f), 0, Utils.dp2px(getContext(), 10.0f));
        setOrientation(1);
        setGravity(19);
        setBackground(Utils.getRippleDrawable(context, -1, -1));
        setClickable(true);
        setGravity(17);
        Utils.setMargin(this, Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f));
    }
}
