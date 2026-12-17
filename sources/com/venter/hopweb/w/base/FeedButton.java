package com.venter.hopweb.w.base;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.venter.hopweb.R;
import com.venter.hopweb.u.Utils;

/* JADX INFO: loaded from: classes2.dex */
public class FeedButton extends LinearLayout {
    public int description;
    public Drawable icon;
    public ImageView iv;
    public int name;
    public TextView tvDescription;
    public TextView tvTitle;

    public FeedButton(Context context, int i, int i2, Drawable drawable) {
        super(context);
        this.icon = drawable;
        this.name = i;
        this.description = i2;
        setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        setPadding(0, Utils.dp2px(getContext(), 10.0f), 0, Utils.dp2px(getContext(), 10.0f));
        setOrientation(0);
        setGravity(19);
        setBackground(Utils.getRippleDrawable(getContext(), -1, -1));
        setClickable(true);
        Utils.setMargin(this, Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f));
        ImageView imageView = new ImageView(context);
        this.iv = imageView;
        imageView.setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(getContext(), 40.0f), Utils.dp2px(getContext(), 40.0f)));
        this.iv.setScaleType(ImageView.ScaleType.FIT_XY);
        this.iv.setImageDrawable(drawable);
        Utils.setMargin(this.iv, Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f));
        addView(this.iv);
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setLayoutParams(new LinearLayout.LayoutParams(-2, -2, 1.0f));
        linearLayout.setGravity(19);
        linearLayout.setOrientation(1);
        Utils.setPaddings(linearLayout, Utils.dp2px(context, 10.0f));
        addView(linearLayout);
        TextView textView = new TextView(context);
        this.tvTitle = textView;
        textView.setMaxLines(2);
        this.tvTitle.setEllipsize(TextUtils.TruncateAt.END);
        if (i != -1) {
            this.tvTitle.setText(i);
        }
        this.tvTitle.setTextSize(16.0f);
        this.tvTitle.setTextColor(Utils.getColor(context, R.color.opposition));
        linearLayout.addView(this.tvTitle);
        TextView textView2 = new TextView(context);
        this.tvDescription = textView2;
        textView2.setTextSize(13.0f);
        this.tvDescription.setTextColor(-7829368);
        if (i2 != -1) {
            this.tvDescription.setText(i2);
            this.tvDescription.setVisibility(0);
        } else {
            this.tvDescription.setVisibility(8);
        }
        linearLayout.addView(this.tvDescription);
    }

    public void setForegroundColor(int i) {
        this.icon.setTint(i);
        this.tvTitle.setTextColor(i);
        this.tvDescription.setTextColor(i);
    }

    public void minimise() {
        this.iv.setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(getContext(), 20.0f), Utils.dp2px(getContext(), 20.0f)));
        this.tvDescription.setVisibility(8);
        this.tvTitle.setTextSize(11.0f);
        setPadding(Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f));
    }
}
