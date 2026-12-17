package com.venter.hopweb.ideasky;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ScrollView;
import androidx.core.os.BundleKt;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import com.venter.hopweb.BaseFragment;
import com.venter.hopweb.R;
import com.venter.hopweb.databinding.IdeaskyOobeBinding;
import com.venter.hopweb.u.TipsManager;
import com.venter.hopweb.u.Utils;
import kotlin.Metadata;
import kotlin.TuplesKt;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: IdeaSkyOOBEFragment.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J$\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\b\u0010\r\u001a\u0004\u0018\u00010\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0016J\u001a\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\n2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0016R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\b¨\u0006\u0014"}, d2 = {"Lcom/venter/hopweb/ideasky/IdeaSkyOOBEFragment;", "Lcom/venter/hopweb/BaseFragment;", "()V", "binding", "Lcom/venter/hopweb/databinding/IdeaskyOobeBinding;", "getBinding", "()Lcom/venter/hopweb/databinding/IdeaskyOobeBinding;", "setBinding", "(Lcom/venter/hopweb/databinding/IdeaskyOobeBinding;)V", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", "container", "Landroid/view/ViewGroup;", "savedInstanceState", "Landroid/os/Bundle;", "onViewCreated", "", "view", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class IdeaSkyOOBEFragment extends BaseFragment {
    public IdeaskyOobeBinding binding;

    public final IdeaskyOobeBinding getBinding() {
        IdeaskyOobeBinding ideaskyOobeBinding = this.binding;
        if (ideaskyOobeBinding != null) {
            return ideaskyOobeBinding;
        }
        Intrinsics.throwUninitializedPropertyAccessException("binding");
        return null;
    }

    public final void setBinding(IdeaskyOobeBinding ideaskyOobeBinding) {
        Intrinsics.checkNotNullParameter(ideaskyOobeBinding, "<set-?>");
        this.binding = ideaskyOobeBinding;
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        IdeaskyOobeBinding ideaskyOobeBindingInflate = IdeaskyOobeBinding.inflate(inflater, container, false);
        Intrinsics.checkNotNullExpressionValue(ideaskyOobeBindingInflate, "inflate(inflater,container,false)");
        setBinding(ideaskyOobeBindingInflate);
        ScrollView root = getBinding().getRoot();
        Intrinsics.checkNotNullExpressionValue(root, "binding.root");
        return root;
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        getBinding().startCardView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.ideasky.IdeaSkyOOBEFragment$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                IdeaSkyOOBEFragment.onViewCreated$lambda$2(this.f$0, view2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$2(final IdeaSkyOOBEFragment this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Utils.setAlphaAnimation(this$0.getBinding().getRoot(), true, 500, new Runnable() { // from class: com.venter.hopweb.ideasky.IdeaSkyOOBEFragment$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                IdeaSkyOOBEFragment.onViewCreated$lambda$2$lambda$1(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$2$lambda$1(IdeaSkyOOBEFragment this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.getBinding().getRoot().setVisibility(8);
        TipsManager.create("ideasky_oobe", this$0.getContext());
        FragmentManager parentFragmentManager = this$0.getParentFragmentManager();
        Intrinsics.checkNotNullExpressionValue(parentFragmentManager, "parentFragmentManager");
        FragmentTransaction fragmentTransactionBeginTransaction = parentFragmentManager.beginTransaction();
        Intrinsics.checkNotNullExpressionValue(fragmentTransactionBeginTransaction, "beginTransaction()");
        fragmentTransactionBeginTransaction.setReorderingAllowed(true);
        Intrinsics.checkNotNullExpressionValue(fragmentTransactionBeginTransaction.replace(R.id.ideasky_fragment_container_view, IdeaSkyFragment.class, BundleKt.bundleOf(TuplesKt.to("isShowAnimation", true)), "IdeaSkyFragment"), "replace(containerViewId, F::class.java, args, tag)");
        fragmentTransactionBeginTransaction.commit();
    }
}
