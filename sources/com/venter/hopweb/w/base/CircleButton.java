package com.venter.hopweb.w.base;

import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.venter.hopweb.R;
import com.venter.hopweb.u.Utils;

/* JADX INFO: loaded from: classes2.dex */
public class CircleButton extends RelativeLayout {
    Context ctx;
    Drawable drawable;
    ImageView imageView;
    boolean isImportantBtn;
    String text;
    TextView textView;

    public CircleButton(Context context, Drawable drawable, String str, boolean z) {
        super(context);
        this.ctx = context;
        this.drawable = drawable;
        this.text = str;
        this.isImportantBtn = z;
        barMode();
    }

    public void barMode() {
        Context context;
        int i;
        removeAllViews();
        this.imageView = new ImageView(this.ctx);
        this.drawable.setTint(this.isImportantBtn ? -1 : Utils.getColor(getContext(), R.color.opposition));
        this.imageView.setImageDrawable(this.drawable);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(Utils.dp2px(this.ctx, 30.0f), Utils.dp2px(this.ctx, 30.0f));
        layoutParams.addRule(5);
        this.imageView.setLayoutParams(layoutParams);
        this.imageView.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        Utils.setMargin(this.imageView, 0, 0, Utils.dp2px(this.ctx, 15.0f), 0);
        this.textView = new TextView(this.ctx);
        this.textView.setLayoutParams(new RelativeLayout.LayoutParams(-1, Utils.dp2px(this.ctx, 30.0f)));
        this.textView.setTextColor(this.isImportantBtn ? Utils.getColor(getContext(), -1) : Utils.getColor(getContext(), R.color.opposition));
        this.textView.setText(this.text);
        this.textView.setTypeface(Typeface.defaultFromStyle(1));
        this.textView.setGravity(17);
        this.textView.setTextSize(18.0f);
        this.textView.setPadding(Utils.dp2px(this.ctx, 35.0f), 0, Utils.dp2px(this.ctx, 35.0f), 0);
        if (this.isImportantBtn) {
            context = this.ctx;
            i = R.drawable.circle_btn;
        } else {
            context = this.ctx;
            i = R.drawable.circle_ash_btn;
        }
        setBackground(context.getDrawable(i));
        setGravity(17);
        setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        setPadding(Utils.dp2px(this.ctx, 15.0f), Utils.dp2px(this.ctx, 15.0f), Utils.dp2px(this.ctx, 15.0f), Utils.dp2px(this.ctx, 15.0f));
        Utils.setMargin(this, Utils.dp2px(this.ctx, 15.0f), Utils.dp2px(this.ctx, 15.0f), Utils.dp2px(this.ctx, 15.0f), Utils.dp2px(this.ctx, 15.0f));
        addView(this.imageView);
        addView(this.textView);
    }

    public void circleMode() {
        Context context;
        int i;
        Context context2;
        int i2;
        removeAllViews();
        this.imageView = new ImageView(this.ctx);
        Drawable drawable = this.drawable;
        if (this.isImportantBtn) {
            context = getContext();
            i = -1;
        } else {
            context = getContext();
            i = R.color.opposition;
        }
        drawable.setTint(Utils.getColor(context, i));
        this.imageView.setImageDrawable(this.drawable);
        this.imageView.setLayoutParams(new RelativeLayout.LayoutParams(Utils.dp2px(this.ctx, 30.0f), Utils.dp2px(this.ctx, 30.0f)));
        this.imageView.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        if (this.isImportantBtn) {
            context2 = this.ctx;
            i2 = R.drawable.circle_btn;
        } else {
            context2 = this.ctx;
            i2 = R.drawable.circle_ash_btn;
        }
        setBackgroundDrawable(context2.getDrawable(i2));
        setGravity(17);
        setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
        setPadding(Utils.dp2px(this.ctx, 15.0f), Utils.dp2px(this.ctx, 15.0f), Utils.dp2px(this.ctx, 15.0f), Utils.dp2px(this.ctx, 15.0f));
        Utils.setMargin(this, Utils.dp2px(this.ctx, 15.0f), Utils.dp2px(this.ctx, 15.0f), Utils.dp2px(this.ctx, 15.0f), Utils.dp2px(this.ctx, 15.0f));
        addView(this.imageView);
    }
}
