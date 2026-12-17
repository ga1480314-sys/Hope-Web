package com.venter.hopweb.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.card.MaterialCardView;
import com.venter.hopweb.R;

/* JADX INFO: loaded from: classes2.dex */
public final class IdeaSkyDetailBinding implements ViewBinding {
    public final LinearLayout descriptionLayout;
    public final TextView descriptionTextView;
    public final LinearLayout detailLayout;
    public final MaterialCardView downloadCardView;
    public final TextView downloadNumTextView;
    public final ScrollView errorLayout;
    public final ImageView forwardImageView;
    public final ImageView ideaskyLogoImageView;
    public final LinearLayout loadLayout;
    public final ProgressBar progressBar;
    public final LinearLayout ridLayout;
    public final LinearLayout ridLayout2;
    public final TextView ridTextView;
    public final TextView ridTextView2;
    private final RelativeLayout rootView;
    public final LinearLayout screenshotsLayout;
    public final TextView shareAuthorTextView;
    public final TextView timeTextView;
    public final TextView titleTextView;
    public final MaterialCardView websiteCardView;

    private IdeaSkyDetailBinding(RelativeLayout relativeLayout, LinearLayout linearLayout, TextView textView, LinearLayout linearLayout2, MaterialCardView materialCardView, TextView textView2, ScrollView scrollView, ImageView imageView, ImageView imageView2, LinearLayout linearLayout3, ProgressBar progressBar, LinearLayout linearLayout4, LinearLayout linearLayout5, TextView textView3, TextView textView4, LinearLayout linearLayout6, TextView textView5, TextView textView6, TextView textView7, MaterialCardView materialCardView2) {
        this.rootView = relativeLayout;
        this.descriptionLayout = linearLayout;
        this.descriptionTextView = textView;
        this.detailLayout = linearLayout2;
        this.downloadCardView = materialCardView;
        this.downloadNumTextView = textView2;
        this.errorLayout = scrollView;
        this.forwardImageView = imageView;
        this.ideaskyLogoImageView = imageView2;
        this.loadLayout = linearLayout3;
        this.progressBar = progressBar;
        this.ridLayout = linearLayout4;
        this.ridLayout2 = linearLayout5;
        this.ridTextView = textView3;
        this.ridTextView2 = textView4;
        this.screenshotsLayout = linearLayout6;
        this.shareAuthorTextView = textView5;
        this.timeTextView = textView6;
        this.titleTextView = textView7;
        this.websiteCardView = materialCardView2;
    }

    @Override // androidx.viewbinding.ViewBinding
    public RelativeLayout getRoot() {
        return this.rootView;
    }

    public static IdeaSkyDetailBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static IdeaSkyDetailBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.idea_sky_detail, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static IdeaSkyDetailBinding bind(View view) {
        int i = R.id.description_layout;
        LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(view, R.id.description_layout);
        if (linearLayout != null) {
            i = R.id.description_text_view;
            TextView textView = (TextView) ViewBindings.findChildViewById(view, R.id.description_text_view);
            if (textView != null) {
                i = R.id.detail_layout;
                LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.detail_layout);
                if (linearLayout2 != null) {
                    i = R.id.download_card_view;
                    MaterialCardView materialCardView = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.download_card_view);
                    if (materialCardView != null) {
                        i = R.id.download_num_text_view;
                        TextView textView2 = (TextView) ViewBindings.findChildViewById(view, R.id.download_num_text_view);
                        if (textView2 != null) {
                            i = R.id.error_layout;
                            ScrollView scrollView = (ScrollView) ViewBindings.findChildViewById(view, R.id.error_layout);
                            if (scrollView != null) {
                                i = R.id.forward_image_view;
                                ImageView imageView = (ImageView) ViewBindings.findChildViewById(view, R.id.forward_image_view);
                                if (imageView != null) {
                                    i = R.id.ideasky_logo_image_view;
                                    ImageView imageView2 = (ImageView) ViewBindings.findChildViewById(view, R.id.ideasky_logo_image_view);
                                    if (imageView2 != null) {
                                        i = R.id.load_layout;
                                        LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.load_layout);
                                        if (linearLayout3 != null) {
                                            i = R.id.progress_bar;
                                            ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(view, R.id.progress_bar);
                                            if (progressBar != null) {
                                                i = R.id.rid_layout;
                                                LinearLayout linearLayout4 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.rid_layout);
                                                if (linearLayout4 != null) {
                                                    i = R.id.rid_layout_2;
                                                    LinearLayout linearLayout5 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.rid_layout_2);
                                                    if (linearLayout5 != null) {
                                                        i = R.id.rid_text_view;
                                                        TextView textView3 = (TextView) ViewBindings.findChildViewById(view, R.id.rid_text_view);
                                                        if (textView3 != null) {
                                                            i = R.id.rid_text_view_2;
                                                            TextView textView4 = (TextView) ViewBindings.findChildViewById(view, R.id.rid_text_view_2);
                                                            if (textView4 != null) {
                                                                i = R.id.screenshots_layout;
                                                                LinearLayout linearLayout6 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.screenshots_layout);
                                                                if (linearLayout6 != null) {
                                                                    i = R.id.share_author_text_view;
                                                                    TextView textView5 = (TextView) ViewBindings.findChildViewById(view, R.id.share_author_text_view);
                                                                    if (textView5 != null) {
                                                                        i = R.id.time_text_view;
                                                                        TextView textView6 = (TextView) ViewBindings.findChildViewById(view, R.id.time_text_view);
                                                                        if (textView6 != null) {
                                                                            i = R.id.title_text_view;
                                                                            TextView textView7 = (TextView) ViewBindings.findChildViewById(view, R.id.title_text_view);
                                                                            if (textView7 != null) {
                                                                                i = R.id.website_card_view;
                                                                                MaterialCardView materialCardView2 = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.website_card_view);
                                                                                if (materialCardView2 != null) {
                                                                                    return new IdeaSkyDetailBinding((RelativeLayout) view, linearLayout, textView, linearLayout2, materialCardView, textView2, scrollView, imageView, imageView2, linearLayout3, progressBar, linearLayout4, linearLayout5, textView3, textView4, linearLayout6, textView5, textView6, textView7, materialCardView2);
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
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
