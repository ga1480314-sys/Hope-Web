package com.venter.hopweb.w;

import android.R;
import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.appcompat.widget.Toolbar;
import androidx.core.content.ContextCompat;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;

/* JADX INFO: loaded from: classes2.dex */
public class HWToolBar extends Toolbar {
    ImageView imageView;
    boolean isSetLogo;
    ProgressBar progressBar;
    TextView subTextView;
    TextView textView;

    public HWToolBar(Context context) {
        super(context);
        this.isSetLogo = false;
        init();
    }

    public HWToolBar(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.isSetLogo = false;
        init();
    }

    public HWToolBar(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.isSetLogo = false;
        init();
    }

    private void init() {
        ProgressBar progressBar = new ProgressBar(getContext(), null, R.attr.progressBarStyle);
        this.progressBar = progressBar;
        progressBar.setLayoutParams(new ViewGroup.LayoutParams(Utils.dp2px(getContext(), 30.0f), Utils.dp2px(getContext(), 30.0f)));
        this.progressBar.setVisibility(8);
        Utils.setMargin(this.progressBar, Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f));
        addView(this.progressBar);
        ImageView imageView = new ImageView(getContext());
        this.imageView = imageView;
        imageView.setLayoutParams(new ViewGroup.LayoutParams(Utils.dp2px(getContext(), 30.0f), Utils.dp2px(getContext(), 30.0f)));
        this.imageView.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        this.imageView.setVisibility(8);
        Utils.setMargin(this.imageView, Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f));
        addView(this.imageView);
        LinearLayout linearLayout = new LinearLayout(getContext());
        linearLayout.setGravity(8388627);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(Utils.dp2px(getContext(), 10.0f), 0, 0, 0);
        TextView textView = new TextView(getContext());
        this.textView = textView;
        textView.setTextSize(Vers.i.largeSize);
        this.textView.setTextColor(ContextCompat.getColor(getContext(), com.venter.hopweb.R.color.activityForeground));
        this.textView.setTypeface(Typeface.defaultFromStyle(1));
        this.textView.setMaxLines(2);
        this.textView.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout.addView(this.textView);
        TextView textView2 = new TextView(getContext());
        this.subTextView = textView2;
        textView2.setTextSize(Vers.i.smallSize);
        this.subTextView.setTextColor(ContextCompat.getColor(getContext(), com.venter.hopweb.R.color.sub_theme_color));
        this.subTextView.setMaxLines(1);
        this.subTextView.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout.addView(this.subTextView);
        this.subTextView.setVisibility(8);
        addView(linearLayout);
        setTitle("");
    }

    @Override // androidx.appcompat.widget.Toolbar
    public void setLogo(Drawable drawable) {
        if (drawable == null) {
            this.imageView.setVisibility(8);
            this.isSetLogo = false;
            return;
        }
        this.imageView.setVisibility(0);
        this.imageView.setImageDrawable(drawable);
        this.isSetLogo = true;
        if (this.progressBar.getVisibility() == 0) {
            this.imageView.setVisibility(8);
        }
    }

    @Override // androidx.appcompat.widget.Toolbar
    public void setTitle(CharSequence charSequence) {
        this.textView.setText(charSequence);
    }

    @Override // androidx.appcompat.widget.Toolbar
    public void setSubtitle(CharSequence charSequence) {
        if (charSequence == null) {
            this.subTextView.setVisibility(8);
        } else {
            this.subTextView.setText(charSequence);
            this.subTextView.setVisibility(0);
        }
    }

    public void controlProgressBar(boolean z) {
        if (this.isSetLogo) {
            this.imageView.setVisibility(z ? 8 : 0);
        }
        this.progressBar.setVisibility(z ? 0 : 8);
    }
}
