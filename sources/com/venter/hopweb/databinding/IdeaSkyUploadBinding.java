package com.venter.hopweb.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.card.MaterialCardView;
import com.google.android.material.textfield.TextInputEditText;
import com.venter.hopweb.R;

/* JADX INFO: loaded from: classes2.dex */
public final class IdeaSkyUploadBinding implements ViewBinding {
    public final TextInputEditText authorEditText;
    public final MaterialCardView chooseProjCardView;
    public final LinearLayout containerLayout;
    public final TextInputEditText descriptionEditText;
    public final ImageView ideaskyBrandImageView;
    public final MaterialCardView infHiderCardView;
    public final TextView infHiderTextView;
    public final TextView infTextView;
    public final ImageView ivOk;
    public final TextInputEditText longDescriptionEditText;
    public final TextView posterTipTextView;
    public final ProgressBar progressBar;
    public final ImageView projIconImageView;
    public final TextView projNameTextView;
    public final LinearLayout projectChooseLayout;
    public final LinearLayout resInfLayout;
    private final ScrollView rootView;
    public final LinearLayout screenshotsLayout;
    public final TextInputEditText titleEditText;
    public final TextInputEditText websiteEditText;

    private IdeaSkyUploadBinding(ScrollView scrollView, TextInputEditText textInputEditText, MaterialCardView materialCardView, LinearLayout linearLayout, TextInputEditText textInputEditText2, ImageView imageView, MaterialCardView materialCardView2, TextView textView, TextView textView2, ImageView imageView2, TextInputEditText textInputEditText3, TextView textView3, ProgressBar progressBar, ImageView imageView3, TextView textView4, LinearLayout linearLayout2, LinearLayout linearLayout3, LinearLayout linearLayout4, TextInputEditText textInputEditText4, TextInputEditText textInputEditText5) {
        this.rootView = scrollView;
        this.authorEditText = textInputEditText;
        this.chooseProjCardView = materialCardView;
        this.containerLayout = linearLayout;
        this.descriptionEditText = textInputEditText2;
        this.ideaskyBrandImageView = imageView;
        this.infHiderCardView = materialCardView2;
        this.infHiderTextView = textView;
        this.infTextView = textView2;
        this.ivOk = imageView2;
        this.longDescriptionEditText = textInputEditText3;
        this.posterTipTextView = textView3;
        this.progressBar = progressBar;
        this.projIconImageView = imageView3;
        this.projNameTextView = textView4;
        this.projectChooseLayout = linearLayout2;
        this.resInfLayout = linearLayout3;
        this.screenshotsLayout = linearLayout4;
        this.titleEditText = textInputEditText4;
        this.websiteEditText = textInputEditText5;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ScrollView getRoot() {
        return this.rootView;
    }

    public static IdeaSkyUploadBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static IdeaSkyUploadBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.idea_sky_upload, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static IdeaSkyUploadBinding bind(View view) {
        int i = R.id.author_edit_text;
        TextInputEditText textInputEditText = (TextInputEditText) ViewBindings.findChildViewById(view, R.id.author_edit_text);
        if (textInputEditText != null) {
            i = R.id.choose_proj_card_view;
            MaterialCardView materialCardView = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.choose_proj_card_view);
            if (materialCardView != null) {
                i = R.id.container_layout;
                LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(view, R.id.container_layout);
                if (linearLayout != null) {
                    i = R.id.description_edit_text;
                    TextInputEditText textInputEditText2 = (TextInputEditText) ViewBindings.findChildViewById(view, R.id.description_edit_text);
                    if (textInputEditText2 != null) {
                        i = R.id.ideasky_brand_image_view;
                        ImageView imageView = (ImageView) ViewBindings.findChildViewById(view, R.id.ideasky_brand_image_view);
                        if (imageView != null) {
                            i = R.id.inf_hider_card_view;
                            MaterialCardView materialCardView2 = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.inf_hider_card_view);
                            if (materialCardView2 != null) {
                                i = R.id.inf_hider_text_view;
                                TextView textView = (TextView) ViewBindings.findChildViewById(view, R.id.inf_hider_text_view);
                                if (textView != null) {
                                    i = R.id.inf_text_view;
                                    TextView textView2 = (TextView) ViewBindings.findChildViewById(view, R.id.inf_text_view);
                                    if (textView2 != null) {
                                        i = R.id.iv_ok;
                                        ImageView imageView2 = (ImageView) ViewBindings.findChildViewById(view, R.id.iv_ok);
                                        if (imageView2 != null) {
                                            i = R.id.long_description_edit_text;
                                            TextInputEditText textInputEditText3 = (TextInputEditText) ViewBindings.findChildViewById(view, R.id.long_description_edit_text);
                                            if (textInputEditText3 != null) {
                                                i = R.id.poster_tip_text_view;
                                                TextView textView3 = (TextView) ViewBindings.findChildViewById(view, R.id.poster_tip_text_view);
                                                if (textView3 != null) {
                                                    i = R.id.progress_bar;
                                                    ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(view, R.id.progress_bar);
                                                    if (progressBar != null) {
                                                        i = R.id.proj_icon_image_view;
                                                        ImageView imageView3 = (ImageView) ViewBindings.findChildViewById(view, R.id.proj_icon_image_view);
                                                        if (imageView3 != null) {
                                                            i = R.id.proj_name_text_view;
                                                            TextView textView4 = (TextView) ViewBindings.findChildViewById(view, R.id.proj_name_text_view);
                                                            if (textView4 != null) {
                                                                i = R.id.project_choose_layout;
                                                                LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.project_choose_layout);
                                                                if (linearLayout2 != null) {
                                                                    i = R.id.res_inf_layout;
                                                                    LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.res_inf_layout);
                                                                    if (linearLayout3 != null) {
                                                                        i = R.id.screenshots_layout;
                                                                        LinearLayout linearLayout4 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.screenshots_layout);
                                                                        if (linearLayout4 != null) {
                                                                            i = R.id.title_edit_text;
                                                                            TextInputEditText textInputEditText4 = (TextInputEditText) ViewBindings.findChildViewById(view, R.id.title_edit_text);
                                                                            if (textInputEditText4 != null) {
                                                                                i = R.id.website_edit_text;
                                                                                TextInputEditText textInputEditText5 = (TextInputEditText) ViewBindings.findChildViewById(view, R.id.website_edit_text);
                                                                                if (textInputEditText5 != null) {
                                                                                    return new IdeaSkyUploadBinding((ScrollView) view, textInputEditText, materialCardView, linearLayout, textInputEditText2, imageView, materialCardView2, textView, textView2, imageView2, textInputEditText3, textView3, progressBar, imageView3, textView4, linearLayout2, linearLayout3, linearLayout4, textInputEditText4, textInputEditText5);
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
