package com.venter.hopweb.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.venter.hopweb.R;

/* JADX INFO: loaded from: classes2.dex */
public final class ExplorerItemBinding implements ViewBinding {
    public final TextView fileDateTextView;
    public final TextView fileNameTextView;
    public final ImageView iconView;
    public final LinearLayout root;
    private final LinearLayout rootView;

    private ExplorerItemBinding(LinearLayout linearLayout, TextView textView, TextView textView2, ImageView imageView, LinearLayout linearLayout2) {
        this.rootView = linearLayout;
        this.fileDateTextView = textView;
        this.fileNameTextView = textView2;
        this.iconView = imageView;
        this.root = linearLayout2;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ExplorerItemBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static ExplorerItemBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.explorer_item, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ExplorerItemBinding bind(View view) {
        int i = R.id.file_date_text_view;
        TextView textView = (TextView) ViewBindings.findChildViewById(view, R.id.file_date_text_view);
        if (textView != null) {
            i = R.id.file_name_text_view;
            TextView textView2 = (TextView) ViewBindings.findChildViewById(view, R.id.file_name_text_view);
            if (textView2 != null) {
                i = R.id.icon_view;
                ImageView imageView = (ImageView) ViewBindings.findChildViewById(view, R.id.icon_view);
                if (imageView != null) {
                    LinearLayout linearLayout = (LinearLayout) view;
                    return new ExplorerItemBinding(linearLayout, textView, textView2, imageView, linearLayout);
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
