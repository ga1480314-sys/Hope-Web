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
public final class ProjectPanelFlexBinding implements ViewBinding {
    public final ImageView iconView;
    public final LinearLayout rootLinearLayout;
    private final LinearLayout rootView;
    public final TextView timeTextView;
    public final TextView titleTextView;

    private ProjectPanelFlexBinding(LinearLayout linearLayout, ImageView imageView, LinearLayout linearLayout2, TextView textView, TextView textView2) {
        this.rootView = linearLayout;
        this.iconView = imageView;
        this.rootLinearLayout = linearLayout2;
        this.timeTextView = textView;
        this.titleTextView = textView2;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ProjectPanelFlexBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static ProjectPanelFlexBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.project_panel_flex, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ProjectPanelFlexBinding bind(View view) {
        int i = R.id.icon_view;
        ImageView imageView = (ImageView) ViewBindings.findChildViewById(view, R.id.icon_view);
        if (imageView != null) {
            LinearLayout linearLayout = (LinearLayout) view;
            i = R.id.time_text_view;
            TextView textView = (TextView) ViewBindings.findChildViewById(view, R.id.time_text_view);
            if (textView != null) {
                i = R.id.title_text_view;
                TextView textView2 = (TextView) ViewBindings.findChildViewById(view, R.id.title_text_view);
                if (textView2 != null) {
                    return new ProjectPanelFlexBinding(linearLayout, imageView, linearLayout, textView, textView2);
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
