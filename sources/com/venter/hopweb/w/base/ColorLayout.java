package com.venter.hopweb.w.base;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.text.InputFilter;
import android.text.method.DigitsKeyListener;
import android.view.View;
import android.widget.EditText;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.core.content.ContextCompat;
import com.venter.hopweb.R;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.add.ChooseColor;

/* JADX INFO: loaded from: classes2.dex */
public class ColorLayout extends LinearLayout {
    public EditText Acet;

    public ColorLayout(Context context) {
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
        EditText editText = new EditText(getContext());
        this.Acet = editText;
        editText.setLayoutParams(new LinearLayout.LayoutParams(-2, -2, 1.0f));
        TextView textView2 = new TextView(getContext());
        textView2.setTextSize(2, Utils.px2sp(getContext(), this.Acet.getTextSize()));
        textView2.setTextColor(ContextCompat.getColor(getContext(), R.color.opposition));
        textView2.setText("#");
        LinearLayout linearLayout = new LinearLayout(getContext());
        linearLayout.setLayoutParams(new LinearLayout.LayoutParams(-1, -1));
        ImageButton imageButton = new ImageButton(getContext());
        imageButton.setBackground(AppCompatResources.getDrawable(getContext(), R.drawable.ripple_dark));
        imageButton.setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(getContext(), 44.0f), Utils.dp2px(getContext(), 44.0f)));
        Drawable drawable = ContextCompat.getDrawable(getContext(), R.drawable.color);
        drawable.setTint(ContextCompat.getColor(getContext(), R.color.opposition));
        imageButton.setImageDrawable(drawable);
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.w.base.ColorLayout.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                String strConvertToRGB;
                try {
                    strConvertToRGB = ChooseColor.convertToRGB(Color.parseColor("#" + ColorLayout.this.Acet.getText().toString()), true);
                } catch (Exception unused) {
                    strConvertToRGB = "#000000";
                }
                new ChooseColor().noWell().choose(ColorLayout.this.getContext(), strConvertToRGB, ColorLayout.this.Acet);
            }
        });
        this.Acet.setKeyListener(DigitsKeyListener.getInstance("1234567890ABCDEFabcdef"));
        this.Acet.setFilters(new InputFilter[]{new InputFilter.LengthFilter(6)});
        linearLayout.addView(textView2);
        linearLayout.addView(this.Acet);
        linearLayout.addView(imageButton);
        if (str == null) {
            string = getContext().getString(i2);
        } else {
            string = str + ":" + getContext().getString(i2);
        }
        textView.setText(string);
        if (obj != null) {
            this.Acet.setHint(getContext().getString(((Integer) obj).intValue()));
        }
        addView(textView);
        addView(linearLayout);
        if (i >= 0) {
            setId(i);
        }
    }

    public String getText(String str) {
        if (this.Acet.getText().toString().equals("")) {
            return null;
        }
        return str.replace("$", "#" + this.Acet.getText().toString());
    }
}
