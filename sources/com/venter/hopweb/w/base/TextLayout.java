package com.venter.hopweb.w.base;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import com.venter.hopweb.R;
import com.venter.hopweb.u.Utils;

/* JADX INFO: loaded from: classes2.dex */
public class TextLayout extends LinearLayout {
    public EditText Acet;
    public LinearLayout vLyText;

    public TextLayout(Context context) {
        super(context);
        setPadding(Utils.dp2px(context, 10.0f), Utils.dp2px(context, 10.0f), Utils.dp2px(context, 10.0f), Utils.dp2px(context, 10.0f));
        setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        setOrientation(1);
    }

    public TextLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        setOrientation(1);
    }

    public TextLayout(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        setOrientation(1);
    }

    public TextLayout(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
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
        this.vLyText = linearLayout;
        linearLayout.setOrientation(0);
        this.vLyText.setGravity(17);
        this.vLyText.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        EditText editText = new EditText(getContext());
        this.Acet = editText;
        editText.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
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
            this.Acet.setHint(getContext().getString(((Integer) obj).intValue()));
        }
        this.vLyText.addView(this.Acet);
        addView(textView);
        addView(this.vLyText);
        if (i >= 0) {
            setId(i);
        }
    }

    public String getText(String str) {
        if (this.Acet.getText().toString().equals("")) {
            return null;
        }
        return str.replace("$", this.Acet.getText().toString());
    }
}
