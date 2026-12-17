package com.venter.hopweb.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.card.MaterialCardView;
import com.venter.hopweb.R;

/* JADX INFO: loaded from: classes2.dex */
public final class IdeaSkyAlertBinding implements ViewBinding {
    public final MaterialCardView controlCardView;
    public final TextView msgTextView;
    private final ScrollView rootView;
    public final TextView titleTextView;

    private IdeaSkyAlertBinding(ScrollView scrollView, MaterialCardView materialCardView, TextView textView, TextView textView2) {
        this.rootView = scrollView;
        this.controlCardView = materialCardView;
        this.msgTextView = textView;
        this.titleTextView = textView2;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ScrollView getRoot() {
        return this.rootView;
    }

    public static IdeaSkyAlertBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static IdeaSkyAlertBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.idea_sky_alert, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static IdeaSkyAlertBinding bind(View view) {
        int i = R.id.control_card_view;
        MaterialCardView materialCardView = (MaterialCardView) ViewBindings.findChildViewById(view, R.id.control_card_view);
        if (materialCardView != null) {
            i = R.id.msg_text_view;
            TextView textView = (TextView) ViewBindings.findChildViewById(view, R.id.msg_text_view);
            if (textView != null) {
                i = R.id.title_text_view;
                TextView textView2 = (TextView) ViewBindings.findChildViewById(view, R.id.title_text_view);
                if (textView2 != null) {
                    return new IdeaSkyAlertBinding((ScrollView) view, materialCardView, textView, textView2);
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
