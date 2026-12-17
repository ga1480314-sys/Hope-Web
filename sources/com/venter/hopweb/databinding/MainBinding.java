package com.venter.hopweb.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.fragment.app.FragmentContainerView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.card.MaterialCardView;
import com.venter.hopweb.R;
import com.venter.hopweb.w.BottomSwitcher;

/* JADX INFO: loaded from: classes2.dex */
public final class MainBinding implements ViewBinding {
    public final ImageButton aboutButton;
    public final ImageButton accountButton;
    public final MaterialCardView addCardView;
    public final LinearLayout bottomLayout;
    public final MaterialCardView gitCardView;
    public final BottomSwitcher homeBottomSwitcher;
    public final LinearLayout homeLayout;
    public final BottomSwitcher ideaskyBottomSwitcher;
    public final FragmentContainerView ideaskyFragmentContainerView;
    public final LinearLayout itemCup;
    public final ImageButton moreProjectsButton;
    public final LinearLayout moreProjectsLayout;
    public final TextView noItemTextView;
    public final RecyclerView projectRecycleView;
    public final CardView recoveryCardView;
    private final LinearLayout rootView;
    public final ImageButton settingButton;
    public final LinearLayout topBar;
    public final TextView versionSignTextView;

    private MainBinding(LinearLayout linearLayout, ImageButton imageButton, ImageButton imageButton2, MaterialCardView materialCardView, LinearLayout linearLayout2, MaterialCardView materialCardView2, BottomSwitcher bottomSwitcher, LinearLayout linearLayout3, BottomSwitcher bottomSwitcher2, FragmentContainerView fragmentContainerView, LinearLayout linearLayout4, ImageButton imageButton3, LinearLayout linearLayout5, TextView textView, RecyclerView recyclerView, CardView cardView, ImageButton imageButton4, LinearLayout linearLayout6, TextView textView2) {
        this.rootView = linearLayout;
        this.aboutButton = imageButton;
        this.accountButton = imageButton2;
        this.addCardView = materialCardView;
        this.bottomLayout = linearLayout2;
        this.gitCardView = materialCardView2;
        this.homeBottomSwitcher = bottomSwitcher;
        this.homeLayout = linearLayout3;
        this.ideaskyBottomSwitcher = bottomSwitcher2;
        this.ideaskyFragmentContainerView = fragmentContainerView;
        this.itemCup = linearLayout4;
        this.moreProjectsButton = imageButton3;
        this.moreProjectsLayout = linearLayout5;
        this.noItemTextView = textView;
        this.projectRecycleView = recyclerView;
        this.recoveryCardView = cardView;
        this.settingButton = imageButton4;
        this.topBar = linearLayout6;
        this.versionSignTextView = textView2;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static MainBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static MainBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.main, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static MainBinding bind(View view) {
        int i = R.id.about_button;
        ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(view, R.id.about_button);
        if (imageButton != null) {
            i = R.id.account_button;
            ImageButton imageButton2 = (ImageButton) ViewBindings.findChildViewById(view, R.id.account_button);
            if (imageButton2 != null) {
                i = R.id.add_card_view;
                MaterialCardView materialCardView = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.add_card_view);
                if (materialCardView != null) {
                    i = R.id.bottom_layout;
                    LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(view, R.id.bottom_layout);
                    if (linearLayout != null) {
                        i = R.id.git_card_view;
                        MaterialCardView materialCardView2 = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.git_card_view);
                        if (materialCardView2 != null) {
                            i = R.id.home_bottom_switcher;
                            BottomSwitcher bottomSwitcher = (BottomSwitcher) ViewBindings.findChildViewById(view, R.id.home_bottom_switcher);
                            if (bottomSwitcher != null) {
                                i = R.id.home_layout;
                                LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.home_layout);
                                if (linearLayout2 != null) {
                                    i = R.id.ideasky_bottom_switcher;
                                    BottomSwitcher bottomSwitcher2 = (BottomSwitcher) ViewBindings.findChildViewById(view, R.id.ideasky_bottom_switcher);
                                    if (bottomSwitcher2 != null) {
                                        i = R.id.ideasky_fragment_container_view;
                                        FragmentContainerView fragmentContainerView = (FragmentContainerView) ViewBindings.findChildViewById(view, R.id.ideasky_fragment_container_view);
                                        if (fragmentContainerView != null) {
                                            i = R.id.item_cup;
                                            LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.item_cup);
                                            if (linearLayout3 != null) {
                                                i = R.id.more_projects_button;
                                                ImageButton imageButton3 = (ImageButton) ViewBindings.findChildViewById(view, R.id.more_projects_button);
                                                if (imageButton3 != null) {
                                                    i = R.id.more_projects_layout;
                                                    LinearLayout linearLayout4 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.more_projects_layout);
                                                    if (linearLayout4 != null) {
                                                        i = R.id.no_item_text_view;
                                                        TextView textView = (TextView) ViewBindings.findChildViewById(view, R.id.no_item_text_view);
                                                        if (textView != null) {
                                                            i = R.id.project_recycle_view;
                                                            RecyclerView recyclerView = (RecyclerView) ViewBindings.findChildViewById(view, R.id.project_recycle_view);
                                                            if (recyclerView != null) {
                                                                i = R.id.recovery_card_view;
                                                                CardView cardView = (CardView) ViewBindings.findChildViewById(view, R.id.recovery_card_view);
                                                                if (cardView != null) {
                                                                    i = R.id.setting_button;
                                                                    ImageButton imageButton4 = (ImageButton) ViewBindings.findChildViewById(view, R.id.setting_button);
                                                                    if (imageButton4 != null) {
                                                                        i = R.id.top_bar;
                                                                        LinearLayout linearLayout5 = (LinearLayout) ViewBindings.findChildViewById(view, R.id.top_bar);
                                                                        if (linearLayout5 != null) {
                                                                            return new MainBinding((LinearLayout) view, imageButton, imageButton2, materialCardView, linearLayout, materialCardView2, bottomSwitcher, linearLayout2, bottomSwitcher2, fragmentContainerView, linearLayout3, imageButton3, linearLayout4, textView, recyclerView, cardView, imageButton4, linearLayout5, (TextView) ViewBindings.findChildViewById(view, R.id.version_sign_text_view));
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
