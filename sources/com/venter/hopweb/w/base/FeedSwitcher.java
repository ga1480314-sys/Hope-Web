package com.venter.hopweb.w.base;

import android.content.Context;
import android.widget.LinearLayout;
import androidx.appcompat.widget.SwitchCompat;
import com.umeng.analytics.pro.d;
import com.venter.hopweb.u.Utils;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import org.bouncycastle.i18n.MessageBundle;

/* JADX INFO: compiled from: FeedSwitcher.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\b\u0007\u0018\u00002\u00020\u0001B\u0017\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0002\u0010\tJ\u0006\u0010\u0010\u001a\u00020\u0011R\u001a\u0010\n\u001a\u00020\u000bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\f\u0010\r\"\u0004\b\u000e\u0010\u000f¨\u0006\u0012"}, d2 = {"Lcom/venter/hopweb/w/base/FeedSwitcher;", "Lcom/venter/hopweb/w/base/FeedCup;", d.R, "Landroid/content/Context;", "titleId", "", "(Landroid/content/Context;I)V", MessageBundle.TITLE_ENTRY, "", "(Landroid/content/Context;Ljava/lang/String;)V", "switchCompat", "Landroidx/appcompat/widget/SwitchCompat;", "getSwitchCompat", "()Landroidx/appcompat/widget/SwitchCompat;", "setSwitchCompat", "(Landroidx/appcompat/widget/SwitchCompat;)V", "makeNoPaddings", "", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class FeedSwitcher extends FeedCup {
    private SwitchCompat switchCompat;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FeedSwitcher(Context context, String title) {
        super(context);
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(title, "title");
        SwitchCompat switchCompat = new SwitchCompat(context);
        this.switchCompat = switchCompat;
        switchCompat.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        this.switchCompat.setText(title);
        addView(this.switchCompat);
        setPadding(Utils.dp2px(context, 10.0f), Utils.dp2px(context, 10.0f), Utils.dp2px(context, 10.0f), Utils.dp2px(context, 10.0f));
    }

    public final SwitchCompat getSwitchCompat() {
        return this.switchCompat;
    }

    public final void setSwitchCompat(SwitchCompat switchCompat) {
        Intrinsics.checkNotNullParameter(switchCompat, "<set-?>");
        this.switchCompat = switchCompat;
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public FeedSwitcher(Context context, int i) {
        Intrinsics.checkNotNullParameter(context, "context");
        String string = context.getString(i);
        Intrinsics.checkNotNullExpressionValue(string, "context.getString(titleId)");
        this(context, string);
    }

    public final void makeNoPaddings() {
        setPadding(Utils.dp2px(getContext(), 0.0f), Utils.dp2px(getContext(), 0.0f), Utils.dp2px(getContext(), 0.0f), Utils.dp2px(getContext(), 0.0f));
    }
}
