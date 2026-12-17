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
public final class IdeaCardBinding implements ViewBinding {
    public final TextView descriptionTextView;
    public final LinearLayout downloadLayout;
    public final TextView downloadTextView;
    public final ImageView imageView;
    public final LinearLayout infLayout;
    public final LinearLayout loadingLayout;
    private final LinearLayout rootView;
    public final TextView titleTextView;
    public final View view;

    private IdeaCardBinding(LinearLayout linearLayout, TextView textView, LinearLayout linearLayout2, TextView textView2, ImageView imageView, LinearLayout linearLayout3, LinearLayout linearLayout4, TextView textView3, View view) {
        this.rootView = linearLayout;
        this.descriptionTextView = textView;
        this.downloadLayout = linearLayout2;
        this.downloadTextView = textView2;
        this.imageView = imageView;
        this.infLayout = linearLayout3;
        this.loadingLayout = linearLayout4;
        this.titleTextView = textView3;
        this.view = view;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static IdeaCardBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static IdeaCardBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.idea_card, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static IdeaCardBinding bind(View view) {
        int i = R.id.description_text_view;
        TextView textView = (TextView) ViewBindings.findChildViewById(view, R.id.description_text_view);
        if (textView != null) {
            i = R.id.download_layout;
            LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(view, R.id.download_layout);
            if (linearLayout != null) {
                i = R.id.download_text_view;
                TextView textView2 = (TextView) ViewBindings.findChildViewById(view, R.id.download_text_view);
                if (textView2 != null) {
                    i = R.id.image_view;
                    ImageView imageView = (ImageView) ViewBindings.findChildViewById(view, R.id.image_view);
                    if (imageView != null) {
                        i = R.id.inf_layout;
                        LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.inf_layout);
                        if (linearLayout2 != null) {
                            i = R.id.loading_layout;
                            LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.loading_layout);
                            if (linearLayout3 != null) {
                                i = R.id.title_text_view;
                                TextView textView3 = (TextView) ViewBindings.findChildViewById(view, R.id.title_text_view);
                                if (textView3 != null) {
                                    i = R.id.view;
                                    View viewFindChildViewById = ViewBindings.findChildViewById(view, R.id.view);
                                    if (viewFindChildViewById != null) {
                                        return new IdeaCardBinding((LinearLayout) view, textView, linearLayout, textView2, imageView, linearLayout2, linearLayout3, textView3, viewFindChildViewById);
                                    }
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
