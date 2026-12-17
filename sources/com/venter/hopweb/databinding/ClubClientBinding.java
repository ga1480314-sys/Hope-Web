package com.venter.hopweb.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.appcompat.widget.Toolbar;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.venter.club.client.ClientWebView;
import com.venter.hopweb.R;

/* JADX INFO: loaded from: classes2.dex */
public final class ClubClientBinding implements ViewBinding {
    public final ClientWebView clientWebView;
    public final LinearLayout progressLayout;
    private final LinearLayout rootView;
    public final Toolbar toolbar;

    private ClubClientBinding(LinearLayout linearLayout, ClientWebView clientWebView, LinearLayout linearLayout2, Toolbar toolbar) {
        this.rootView = linearLayout;
        this.clientWebView = clientWebView;
        this.progressLayout = linearLayout2;
        this.toolbar = toolbar;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ClubClientBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static ClubClientBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.club_client, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ClubClientBinding bind(View view) {
        int i = R.id.client_web_view;
        ClientWebView clientWebView = (ClientWebView) ViewBindings.findChildViewById(view, R.id.client_web_view);
        if (clientWebView != null) {
            i = R.id.progress_layout;
            LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(view, R.id.progress_layout);
            if (linearLayout != null) {
                i = R.id.toolbar;
                Toolbar toolbar = (Toolbar) ViewBindings.findChildViewById(view, R.id.toolbar);
                if (toolbar != null) {
                    return new ClubClientBinding((LinearLayout) view, clientWebView, linearLayout, toolbar);
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
