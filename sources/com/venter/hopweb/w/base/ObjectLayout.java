package com.venter.hopweb.w.base;

import android.content.Context;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import com.venter.hopweb.R;
import com.venter.hopweb.u.Utils;

/* JADX INFO: loaded from: classes2.dex */
public class ObjectLayout extends LinearLayout {
    public LinearLayout Ly;

    public ObjectLayout(Context context) {
        super(context);
        setPadding(Utils.dp2px(context, 10.0f), Utils.dp2px(context, 10.0f), Utils.dp2px(context, 10.0f), Utils.dp2px(context, 10.0f));
        setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        setOrientation(1);
    }

    public void build(int i, String str, int i2, Object obj) {
        String string;
        TextView textView = new TextView(getContext());
        textView.setTextSize(12.0f);
        textView.setTextColor(ContextCompat.getColor(getContext(), R.color.colorPrimary));
        textView.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        LinearLayout linearLayout = new LinearLayout(getContext());
        this.Ly = linearLayout;
        linearLayout.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        this.Ly.setOrientation(1);
        this.Ly.setGravity(17);
        Utils.setMargin(this.Ly, 0, Utils.dp2px(getContext(), 10.0f), 0, 0);
        if (i2 == -1) {
            textView.setVisibility(8);
        } else {
            if (str == null) {
                string = getContext().getString(i2);
            } else {
                string = str + ":" + getContext().getString(i2);
            }
            textView.setText(string);
        }
        if (obj != null) {
            this.Ly.removeAllViews();
            this.Ly.addView((View) obj);
        }
        addView(textView);
        addView(this.Ly);
        if (i >= 0) {
            setId(i);
        }
    }

    public LinearLayout getCup() {
        return this.Ly;
    }
}
