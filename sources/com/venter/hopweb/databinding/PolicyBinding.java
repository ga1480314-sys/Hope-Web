package com.venter.hopweb.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.venter.hopweb.R;

/* JADX INFO: loaded from: classes2.dex */
public final class PolicyBinding implements ViewBinding {
    public final ImageView ivNo;
    public final ImageView ivOk;
    public final Button ppBtn;
    private final ScrollView rootView;
    public final TextView text;
    public final TextView title;
    public final Button usBtn;

    private PolicyBinding(ScrollView scrollView, ImageView imageView, ImageView imageView2, Button button, TextView textView, TextView textView2, Button button2) {
        this.rootView = scrollView;
        this.ivNo = imageView;
        this.ivOk = imageView2;
        this.ppBtn = button;
        this.text = textView;
        this.title = textView2;
        this.usBtn = button2;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ScrollView getRoot() {
        return this.rootView;
    }

    public static PolicyBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static PolicyBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.policy, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static PolicyBinding bind(View view) {
        int i = R.id.iv_no;
        ImageView imageView = (ImageView) ViewBindings.findChildViewById(view, R.id.iv_no);
        if (imageView != null) {
            i = R.id.iv_ok;
            ImageView imageView2 = (ImageView) ViewBindings.findChildViewById(view, R.id.iv_ok);
            if (imageView2 != null) {
                i = R.id.pp_btn;
                Button button = (Button) ViewBindings.findChildViewById(view, R.id.pp_btn);
                if (button != null) {
                    i = R.id.text;
                    TextView textView = (TextView) ViewBindings.findChildViewById(view, R.id.text);
                    if (textView != null) {
                        i = R.id.title;
                        TextView textView2 = (TextView) ViewBindings.findChildViewById(view, R.id.title);
                        if (textView2 != null) {
                            i = R.id.us_btn;
                            Button button2 = (Button) ViewBindings.findChildViewById(view, R.id.us_btn);
                            if (button2 != null) {
                                return new PolicyBinding((ScrollView) view, imageView, imageView2, button, textView, textView2, button2);
                            }
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
