package com.venter.hopweb.w;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.venter.hopweb.R;
import com.venter.hopweb.u.Utils;

/* JADX INFO: loaded from: classes2.dex */
public class TemplateButton extends LinearLayout {
    public boolean isCheck;
    LinearLayout ly2;

    public TemplateButton(Context context, String str, Bitmap bitmap, boolean z, boolean z2) {
        super(context);
        this.isCheck = false;
        init(context, str, new BitmapDrawable(context.getResources(), bitmap), z, z2);
    }

    public TemplateButton(Context context, String str, Drawable drawable, boolean z, boolean z2) {
        super(context);
        this.isCheck = false;
        init(context, str, drawable, z, z2);
    }

    public void init(Context context, String str, Drawable drawable, boolean z, boolean z2) {
        setBackground(context.getDrawable(z ? R.drawable.round_stroke_white_rectangular_shape : R.drawable.round_stroke_rectangular_shape));
        setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(context, 240.0f), Utils.dp2px(context, 120.0f)));
        Utils.setMargin(this, Utils.dp2px(context, 10.0f), Utils.dp2px(context, 10.0f), Utils.dp2px(context, 10.0f), Utils.dp2px(context, 10.0f));
        RelativeLayout relativeLayout = new RelativeLayout(context);
        relativeLayout.setGravity(17);
        relativeLayout.setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(context, 240.0f), Utils.dp2px(context, 120.0f)));
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setLayoutParams(new RelativeLayout.LayoutParams(Utils.dp2px(context, 240.0f), Utils.dp2px(context, 120.0f)));
        linearLayout.setGravity(17);
        linearLayout.setOrientation(1);
        relativeLayout.addView(linearLayout);
        LinearLayout linearLayout2 = new LinearLayout(context);
        this.ly2 = linearLayout2;
        linearLayout2.setLayoutParams(new RelativeLayout.LayoutParams(Utils.dp2px(context, 240.0f), Utils.dp2px(context, 120.0f)));
        this.ly2.setBackground(context.getDrawable(R.drawable.ripple_round_trans_rectangular));
        this.ly2.setGravity(17);
        relativeLayout.addView(this.ly2);
        if (str != null) {
            TextView textView = new TextView(context);
            textView.setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(context, 240.0f), Utils.dp2px(context, 40.0f)));
            textView.setGravity(17);
            textView.setText(str);
            textView.setTextSize(13.0f);
            textView.setTextColor(Utils.getColor(context, R.color.opposition));
            Utils.setPaddings(textView, Utils.dp2px(context, 10.0f));
            linearLayout.addView(textView);
        }
        ImageView imageView = new ImageView(context);
        if (z2) {
            drawable.setTint(-1);
        }
        imageView.setImageDrawable(drawable);
        imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        imageView.setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(context, 200.0f), Utils.dp2px(context, 79.0f)));
        linearLayout.addView(imageView);
        addView(relativeLayout);
    }

    public void check(boolean z) {
        this.ly2.removeAllViews();
        if (z) {
            this.ly2.setBackground(getContext().getDrawable(R.drawable.round_stroke_tran_rectangular_shape));
            ImageView imageView = new ImageView(getContext());
            imageView.setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(getContext(), 50.0f), Utils.dp2px(getContext(), 50.0f)));
            Drawable drawable = getContext().getDrawable(R.drawable.check_mark);
            drawable.setTint(Color.parseColor("#00DA07"));
            imageView.setImageDrawable(drawable);
            this.ly2.addView(imageView);
            this.isCheck = true;
            return;
        }
        this.ly2.setBackground(getContext().getDrawable(R.drawable.ripple_round_trans_rectangular));
        this.isCheck = false;
    }

    @Override // android.view.View
    public void setOnClickListener(View.OnClickListener onClickListener) {
        this.ly2.setOnClickListener(onClickListener);
    }
}
