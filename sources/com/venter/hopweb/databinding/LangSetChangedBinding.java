package com.venter.hopweb.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.venter.hopweb.R;

/* JADX INFO: loaded from: classes2.dex */
public final class LangSetChangedBinding implements ViewBinding {
    public final ImageView ivOk;
    public final TextView permissionMsgTextview;
    private final ScrollView rootView;

    private LangSetChangedBinding(ScrollView scrollView, ImageView imageView, TextView textView) {
        this.rootView = scrollView;
        this.ivOk = imageView;
        this.permissionMsgTextview = textView;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ScrollView getRoot() {
        return this.rootView;
    }

    public static LangSetChangedBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static LangSetChangedBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.lang_set_changed, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static LangSetChangedBinding bind(View view) {
        int i = R.id.iv_ok;
        ImageView imageView = (ImageView) ViewBindings.findChildViewById(view, R.id.iv_ok);
        if (imageView != null) {
            i = R.id.permission_msg_textview;
            TextView textView = (TextView) ViewBindings.findChildViewById(view, R.id.permission_msg_textview);
            if (textView != null) {
                return new LangSetChangedBinding((ScrollView) view, imageView, textView);
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
