package com.venter.hopweb.w;

import android.content.Context;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import com.venter.hopweb.R;
import com.venter.hopweb.u.Utils;

/* JADX INFO: loaded from: classes2.dex */
public class HButton extends LinearLayout {
    public TextView descriptionTv;
    public ImageView leftImg;
    LinearLayout textLy;
    public TextView titleTv;

    public HButton(Context context) {
        super(context);
        this.leftImg = new ImageView(context);
        this.titleTv = new TextView(context);
        this.descriptionTv = new TextView(context);
        this.textLy = new LinearLayout(context);
        setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        setClickable(true);
        setFocusable(true);
        setBackground(context.getResources().getDrawable(R.drawable.round_btn));
        setPadding(Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f), Utils.dp2px(getContext(), 10.0f));
        setOrientation(0);
        if (getLayoutParams() instanceof ViewGroup.MarginLayoutParams) {
            ((ViewGroup.MarginLayoutParams) getLayoutParams()).setMargins(Utils.dp2px(getContext(), 3.0f), Utils.dp2px(getContext(), 3.0f), Utils.dp2px(getContext(), 3.0f), Utils.dp2px(getContext(), 3.0f));
            requestLayout();
        }
        this.leftImg.setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(getContext(), 25.0f), Utils.dp2px(getContext(), 25.0f)));
        if (this.leftImg.getLayoutParams() instanceof ViewGroup.MarginLayoutParams) {
            ((ViewGroup.MarginLayoutParams) this.leftImg.getLayoutParams()).setMargins(Utils.dp2px(getContext(), 5.0f), Utils.dp2px(getContext(), 5.0f), Utils.dp2px(getContext(), 5.0f), Utils.dp2px(getContext(), 5.0f));
            this.leftImg.requestLayout();
        }
        this.leftImg.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        this.titleTv.setTextColor(ContextCompat.getColor(getContext(), R.color.activityForeground));
        this.descriptionTv.setTextColor(-7829368);
        this.titleTv.setTextSize(15.0f);
        this.descriptionTv.setTextSize(12.0f);
        this.textLy.setLayoutParams(new LinearLayout.LayoutParams(-1, -2, 1.0f));
        this.textLy.setOrientation(1);
        this.textLy.setGravity(19);
        this.textLy.addView(this.titleTv);
        this.textLy.addView(this.descriptionTv);
        addView(this.leftImg);
        addView(this.textLy);
    }
}
