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
public final class ErrorBinding implements ViewBinding {
    public final Button copy;
    private final LinearLayout rootView;
    public final TextView textview;

    private ErrorBinding(LinearLayout linearLayout, Button button, TextView textView) {
        this.rootView = linearLayout;
        this.copy = button;
        this.textview = textView;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ErrorBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static ErrorBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.error, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ErrorBinding bind(View view) {
        int i = R.id.copy;
        Button button = (Button) ViewBindings.findChildViewById(view, R.id.copy);
        if (button != null) {
            i = R.id.textview;
            TextView textView = (TextView) ViewBindings.findChildViewById(view, R.id.textview);
            if (textView != null) {
                return new ErrorBinding((LinearLayout) view, button, textView);
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
