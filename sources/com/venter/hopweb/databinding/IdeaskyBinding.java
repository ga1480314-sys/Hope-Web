package com.venter.hopweb.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.card.MaterialCardView;
import com.venter.hopweb.R;

/* JADX INFO: loaded from: classes2.dex */
public final class IdeaskyBinding implements ViewBinding {
    public final LinearLayout buttonsLayout;
    public final LinearLayout contentLayout;
    public final LinearLayout ideaskyCup;
    public final ImageView ideaskyImageView;
    public final LinearLayout progressLayout;
    private final LinearLayout rootView;
    public final MaterialCardView uploadCardView;
    public final MaterialCardView viewMoreCardView;

    private IdeaskyBinding(LinearLayout linearLayout, LinearLayout linearLayout2, LinearLayout linearLayout3, LinearLayout linearLayout4, ImageView imageView, LinearLayout linearLayout5, MaterialCardView materialCardView, MaterialCardView materialCardView2) {
        this.rootView = linearLayout;
        this.buttonsLayout = linearLayout2;
        this.contentLayout = linearLayout3;
        this.ideaskyCup = linearLayout4;
        this.ideaskyImageView = imageView;
        this.progressLayout = linearLayout5;
        this.uploadCardView = materialCardView;
        this.viewMoreCardView = materialCardView2;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static IdeaskyBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static IdeaskyBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.ideasky, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static IdeaskyBinding bind(View view) {
        int i = R.id.buttons_layout;
        LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(view, R.id.buttons_layout);
        if (linearLayout != null) {
            i = R.id.content_layout;
            LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.content_layout);
            if (linearLayout2 != null) {
                i = R.id.ideasky_cup;
                LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.ideasky_cup);
                if (linearLayout3 != null) {
                    i = R.id.ideasky_image_view;
                    ImageView imageView = (ImageView) ViewBindings.findChildViewById(view, R.id.ideasky_image_view);
                    if (imageView != null) {
                        i = R.id.progress_layout;
                        LinearLayout linearLayout4 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.progress_layout);
                        if (linearLayout4 != null) {
                            i = R.id.upload_card_view;
                            MaterialCardView materialCardView = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.upload_card_view);
                            if (materialCardView != null) {
                                i = R.id.view_more_card_view;
                                MaterialCardView materialCardView2 = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.view_more_card_view);
                                if (materialCardView2 != null) {
                                    return new IdeaskyBinding((LinearLayout) view, linearLayout, linearLayout2, linearLayout3, imageView, linearLayout4, materialCardView, materialCardView2);
                                }
                            }
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
