package com.venter.hopweb.w.base;

import android.content.Context;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.LinearLayout;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import com.venter.hopweb.R;
import com.venter.hopweb.u.Utils;

/* JADX INFO: loaded from: classes2.dex */
public class ChoiceLayout extends LinearLayout {
    public Spinner Acs;
    public String Snow;

    public ChoiceLayout(Context context) {
        super(context);
        setPadding(Utils.dp2px(context, 10.0f), Utils.dp2px(context, 10.0f), Utils.dp2px(context, 10.0f), Utils.dp2px(context, 10.0f));
        setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        setOrientation(1);
    }

    public void build(final boolean z, int i, String str, int i2, Object obj) {
        String string;
        TextView textView = new TextView(getContext());
        textView.setTextSize(12.0f);
        textView.setTextColor(ContextCompat.getColor(getContext(), R.color.colorPrimary));
        textView.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        Spinner spinner = new Spinner(getContext());
        this.Acs = spinner;
        spinner.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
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
            String str2 = getContext().getString(R.string.default_) + "|";
            if (!z) {
                str2 = "";
            }
            final String[] strArrSplit = (str2 + ((String) obj)).split("\\|");
            this.Acs.setAdapter((SpinnerAdapter) new ArrayAdapter(getContext(), android.R.layout.simple_spinner_item, strArrSplit));
            this.Acs.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: com.venter.hopweb.w.base.ChoiceLayout.1
                @Override // android.widget.AdapterView.OnItemSelectedListener
                public void onItemSelected(AdapterView<?> adapterView, View view, int i3, long j) {
                    if (i3 == 0 && z) {
                        ChoiceLayout.this.Snow = null;
                    } else {
                        ChoiceLayout.this.Snow = strArrSplit[i3];
                    }
                }

                @Override // android.widget.AdapterView.OnItemSelectedListener
                public void onNothingSelected(AdapterView<?> adapterView) {
                    ChoiceLayout.this.Snow = null;
                }
            });
        }
        addView(textView);
        addView(this.Acs);
        if (i >= 0) {
            setId(i);
        }
    }

    public String getText(String str) {
        String str2 = this.Snow;
        if (str2 == null) {
            return null;
        }
        return str.replace("$", str2);
    }
}
