package com.venter.hopweb.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.card.MaterialCardView;
import com.venter.hopweb.R;

/* JADX INFO: loaded from: classes2.dex */
public final class IdeaskyUploadChooseBinding implements ViewBinding {
    public final LinearLayout containerLayout;
    public final MaterialCardView ideaskyCardView;
    public final MaterialCardView ideaskyGlobalCardView;
    private final ScrollView rootView;

    private IdeaskyUploadChooseBinding(ScrollView scrollView, LinearLayout linearLayout, MaterialCardView materialCardView, MaterialCardView materialCardView2) {
        this.rootView = scrollView;
        this.containerLayout = linearLayout;
        this.ideaskyCardView = materialCardView;
        this.ideaskyGlobalCardView = materialCardView2;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ScrollView getRoot() {
        return this.rootView;
    }

    public static IdeaskyUploadChooseBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static IdeaskyUploadChooseBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.ideasky_upload_choose, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static IdeaskyUploadChooseBinding bind(View view) {
        int i = R.id.container_layout;
        LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(view, R.id.container_layout);
        if (linearLayout != null) {
            i = R.id.ideasky_card_view;
            MaterialCardView materialCardView = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.ideasky_card_view);
            if (materialCardView != null) {
                i = R.id.ideasky_global_card_view;
                MaterialCardView materialCardView2 = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.ideasky_global_card_view);
                if (materialCardView2 != null) {
                    return new IdeaskyUploadChooseBinding((ScrollView) view, linearLayout, materialCardView, materialCardView2);
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
