package com.venter.hopweb.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.venter.hopweb.R;
import com.venter.hopweb.w.HWToolBar;

/* JADX INFO: loaded from: classes2.dex */
public final class PreviewBinding implements ViewBinding {
    public final LinearLayout lyWebviewCup;
    private final LinearLayout rootView;
    public final HWToolBar toolbar;

    private PreviewBinding(LinearLayout linearLayout, LinearLayout linearLayout2, HWToolBar hWToolBar) {
        this.rootView = linearLayout;
        this.lyWebviewCup = linearLayout2;
        this.toolbar = hWToolBar;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static PreviewBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static PreviewBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.preview, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static PreviewBinding bind(View view) {
        int i = R.id.ly_webview_cup;
        LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(view, R.id.ly_webview_cup);
        if (linearLayout != null) {
            i = R.id.toolbar;
            HWToolBar hWToolBar = (HWToolBar) ViewBindings.findChildViewById(view, R.id.toolbar);
            if (hWToolBar != null) {
                return new PreviewBinding((LinearLayout) view, linearLayout, hWToolBar);
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
