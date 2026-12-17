package com.venter.hopweb.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.cardview.widget.CardView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.venter.hopweb.R;

/* JADX INFO: loaded from: classes2.dex */
public final class AppConvertBinding implements ViewBinding {
    public final CardView convertAppLimitationCardview;
    public final LinearLayout lyOptionsBowl;
    private final LinearLayout rootView;

    private AppConvertBinding(LinearLayout linearLayout, CardView cardView, LinearLayout linearLayout2) {
        this.rootView = linearLayout;
        this.convertAppLimitationCardview = cardView;
        this.lyOptionsBowl = linearLayout2;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static AppConvertBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static AppConvertBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.app_convert, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static AppConvertBinding bind(View view) {
        int i = R.id.convert_app_limitation_cardview;
        CardView cardView = (CardView) ViewBindings.findChildViewById(view, R.id.convert_app_limitation_cardview);
        if (cardView != null) {
            i = R.id.ly_options_bowl;
            LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(view, R.id.ly_options_bowl);
            if (linearLayout != null) {
                return new AppConvertBinding((LinearLayout) view, cardView, linearLayout);
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
