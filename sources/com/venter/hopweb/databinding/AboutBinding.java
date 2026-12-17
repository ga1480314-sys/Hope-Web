package com.venter.hopweb.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.venter.hopweb.R;

/* JADX INFO: loaded from: classes2.dex */
public final class AboutBinding implements ViewBinding {
    public final LinearLayout aboutBtnsBowl;
    public final TextView aboutVersion;
    public final LinearLayout lyAbout;
    public final Button ppBtn;
    private final LinearLayout rootView;
    public final Button usBtn;

    private AboutBinding(LinearLayout linearLayout, LinearLayout linearLayout2, TextView textView, LinearLayout linearLayout3, Button button, Button button2) {
        this.rootView = linearLayout;
        this.aboutBtnsBowl = linearLayout2;
        this.aboutVersion = textView;
        this.lyAbout = linearLayout3;
        this.ppBtn = button;
        this.usBtn = button2;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static AboutBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static AboutBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.about, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static AboutBinding bind(View view) {
        int i = R.id.about_btns_bowl;
        LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(view, R.id.about_btns_bowl);
        if (linearLayout != null) {
            i = R.id.about_version;
            TextView textView = (TextView) ViewBindings.findChildViewById(view, R.id.about_version);
            if (textView != null) {
                i = R.id.ly_about;
                LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.ly_about);
                if (linearLayout2 != null) {
                    i = R.id.pp_btn;
                    Button button = (Button) ViewBindings.findChildViewById(view, R.id.pp_btn);
                    if (button != null) {
                        i = R.id.us_btn;
                        Button button2 = (Button) ViewBindings.findChildViewById(view, R.id.us_btn);
                        if (button2 != null) {
                            return new AboutBinding((LinearLayout) view, linearLayout, textView, linearLayout2, button, button2);
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
