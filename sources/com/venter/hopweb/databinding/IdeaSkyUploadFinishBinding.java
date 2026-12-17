package com.venter.hopweb.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.venter.hopweb.R;

/* JADX INFO: loaded from: classes2.dex */
public final class IdeaSkyUploadFinishBinding implements ViewBinding {
    public final LinearLayout containerLayout;
    public final ImageView ivOk;
    private final ScrollView rootView;

    private IdeaSkyUploadFinishBinding(ScrollView scrollView, LinearLayout linearLayout, ImageView imageView) {
        this.rootView = scrollView;
        this.containerLayout = linearLayout;
        this.ivOk = imageView;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ScrollView getRoot() {
        return this.rootView;
    }

    public static IdeaSkyUploadFinishBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static IdeaSkyUploadFinishBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.idea_sky_upload_finish, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static IdeaSkyUploadFinishBinding bind(View view) {
        int i = R.id.container_layout;
        LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(view, R.id.container_layout);
        if (linearLayout != null) {
            i = R.id.iv_ok;
            ImageView imageView = (ImageView) ViewBindings.findChildViewById(view, R.id.iv_ok);
            if (imageView != null) {
                return new IdeaSkyUploadFinishBinding((ScrollView) view, linearLayout, imageView);
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
