package com.venter.hopweb.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ScrollView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.card.MaterialCardView;
import com.venter.hopweb.R;

/* JADX INFO: loaded from: classes2.dex */
public final class IdeaskyOobeBinding implements ViewBinding {
    private final ScrollView rootView;
    public final MaterialCardView startCardView;

    private IdeaskyOobeBinding(ScrollView scrollView, MaterialCardView materialCardView) {
        this.rootView = scrollView;
        this.startCardView = materialCardView;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ScrollView getRoot() {
        return this.rootView;
    }

    public static IdeaskyOobeBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static IdeaskyOobeBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.ideasky_oobe, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static IdeaskyOobeBinding bind(View view) {
        MaterialCardView materialCardView = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.start_card_view);
        if (materialCardView != null) {
            return new IdeaskyOobeBinding((ScrollView) view, materialCardView);
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(R.id.start_card_view)));
    }
}
