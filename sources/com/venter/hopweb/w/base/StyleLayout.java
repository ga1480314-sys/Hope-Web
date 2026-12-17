package com.venter.hopweb.w.base;

import android.content.Context;
import android.view.View;
import android.widget.EditText;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.core.content.ContextCompat;
import com.venter.hopweb.R;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.add.AddStyle;

/* JADX INFO: loaded from: classes2.dex */
public class StyleLayout extends LinearLayout {
    public EditText Acet;

    public StyleLayout(Context context) {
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
        LinearLayout linearLayout = new LinearLayout(getContext());
        linearLayout.setLayoutParams(new LinearLayout.LayoutParams(-1, -1));
        ImageButton imageButton = new ImageButton(getContext());
        imageButton.setBackground(AppCompatResources.getDrawable(getContext(), R.drawable.ripple_dark));
        imageButton.setLayoutParams(new LinearLayout.LayoutParams(Utils.dp2px(getContext(), 44.0f), Utils.dp2px(getContext(), 44.0f)));
        getResources().getDrawable(R.drawable.add_circle).setTint(ContextCompat.getColor(getContext(), R.color.activityForeground));
        imageButton.setImageDrawable(getResources().getDrawable(R.drawable.add_circle));
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.w.base.StyleLayout.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                new AddStyle().add(StyleLayout.this.getContext(), StyleLayout.this.Acet);
            }
        });
        linearLayout.addView(this.Acet);
        linearLayout.addView(imageButton);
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
        return str.replace("$", this.Acet.getText().toString());
    }
}
