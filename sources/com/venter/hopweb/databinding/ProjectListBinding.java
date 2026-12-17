package com.venter.hopweb.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.card.MaterialCardView;
import com.venter.hopweb.R;

/* JADX INFO: loaded from: classes2.dex */
public final class ProjectListBinding implements ViewBinding {
    public final TextView noResultTextView;
    public final LinearLayout progressBarLayout;
    public final RecyclerView projectRecycleView;
    private final LinearLayout rootView;
    public final MaterialCardView searchCardView;
    public final TextView searchTextView;
    public final MaterialCardView tipCardView;

    private ProjectListBinding(LinearLayout linearLayout, TextView textView, LinearLayout linearLayout2, RecyclerView recyclerView, MaterialCardView materialCardView, TextView textView2, MaterialCardView materialCardView2) {
        this.rootView = linearLayout;
        this.noResultTextView = textView;
        this.progressBarLayout = linearLayout2;
        this.projectRecycleView = recyclerView;
        this.searchCardView = materialCardView;
        this.searchTextView = textView2;
        this.tipCardView = materialCardView2;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ProjectListBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static ProjectListBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.project_list, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ProjectListBinding bind(View view) {
        int i = R.id.no_result_text_view;
        TextView textView = (TextView) ViewBindings.findChildViewById(view, R.id.no_result_text_view);
        if (textView != null) {
            i = R.id.progress_bar_layout;
            LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(view, R.id.progress_bar_layout);
            if (linearLayout != null) {
                i = R.id.project_recycle_view;
                RecyclerView recyclerView = (RecyclerView) ViewBindings.findChildViewById(view, R.id.project_recycle_view);
                if (recyclerView != null) {
                    i = R.id.search_card_view;
                    MaterialCardView materialCardView = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.search_card_view);
                    if (materialCardView != null) {
                        i = R.id.search_text_view;
                        TextView textView2 = (TextView) ViewBindings.findChildViewById(view, R.id.search_text_view);
                        if (textView2 != null) {
                            i = R.id.tip_card_view;
                            MaterialCardView materialCardView2 = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.tip_card_view);
                            if (materialCardView2 != null) {
                                return new ProjectListBinding((LinearLayout) view, textView, linearLayout, recyclerView, materialCardView, textView2, materialCardView2);
                            }
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
