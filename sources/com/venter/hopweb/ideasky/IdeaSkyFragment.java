package com.venter.hopweb.ideasky;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.core.app.NotificationCompat;
import androidx.core.os.BundleKt;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.venter.hopweb.BaseFragment;
import com.venter.hopweb.IdeaSkyDetailActivity;
import com.venter.hopweb.IdeaSkyItemsActivity;
import com.venter.hopweb.IdeaSkyUploadChooseActivity;
import com.venter.hopweb.R;
import com.venter.hopweb.databinding.IdeaskyBinding;
import com.venter.hopweb.u.Utils;
import com.venter.hopweb.u.Vers;
import kotlin.Metadata;
import kotlin.TuplesKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import org.bouncycastle.i18n.MessageBundle;

/* JADX INFO: compiled from: IdeaSkyFragment.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J$\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u00152\b\u0010\u0016\u001a\u0004\u0018\u00010\u0017H\u0016J\u001a\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u00112\b\u0010\u0016\u001a\u0004\u0018\u00010\u0017H\u0016J\u0006\u0010\u001b\u001a\u00020\u0019R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\bR\u001a\u0010\t\u001a\u00020\nX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\t\u0010\u000b\"\u0004\b\f\u0010\rR\u001a\u0010\u000e\u001a\u00020\nX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010\u000b\"\u0004\b\u000f\u0010\r¨\u0006\u001c"}, d2 = {"Lcom/venter/hopweb/ideasky/IdeaSkyFragment;", "Lcom/venter/hopweb/BaseFragment;", "()V", "binding", "Lcom/venter/hopweb/databinding/IdeaskyBinding;", "getBinding", "()Lcom/venter/hopweb/databinding/IdeaskyBinding;", "setBinding", "(Lcom/venter/hopweb/databinding/IdeaskyBinding;)V", "isLoaded", "", "()Z", "setLoaded", "(Z)V", "isLoading", "setLoading", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", "container", "Landroid/view/ViewGroup;", "savedInstanceState", "Landroid/os/Bundle;", "onViewCreated", "", "view", "reLoad", "app_release"}, k = 1, mv = {1, 8, 0}, xi = 48)
public final class IdeaSkyFragment extends BaseFragment {
    public IdeaskyBinding binding;
    private boolean isLoaded;
    private boolean isLoading;

    /* JADX INFO: Access modifiers changed from: private */
    public static final void reLoad$lambda$13$lambda$12$lambda$8$lambda$7$lambda$3() {
    }

    public final IdeaskyBinding getBinding() {
        IdeaskyBinding ideaskyBinding = this.binding;
        if (ideaskyBinding != null) {
            return ideaskyBinding;
        }
        Intrinsics.throwUninitializedPropertyAccessException("binding");
        return null;
    }

    public final void setBinding(IdeaskyBinding ideaskyBinding) {
        Intrinsics.checkNotNullParameter(ideaskyBinding, "<set-?>");
        this.binding = ideaskyBinding;
    }

    /* JADX INFO: renamed from: isLoaded, reason: from getter */
    public final boolean getIsLoaded() {
        return this.isLoaded;
    }

    public final void setLoaded(boolean z) {
        this.isLoaded = z;
    }

    /* JADX INFO: renamed from: isLoading, reason: from getter */
    public final boolean getIsLoading() {
        return this.isLoading;
    }

    public final void setLoading(boolean z) {
        this.isLoading = z;
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        IdeaskyBinding ideaskyBindingInflate = IdeaskyBinding.inflate(inflater, container, false);
        Intrinsics.checkNotNullExpressionValue(ideaskyBindingInflate, "inflate(inflater,container,false)");
        setBinding(ideaskyBindingInflate);
        this.isLoaded = false;
        LinearLayout root = getBinding().getRoot();
        Intrinsics.checkNotNullExpressionValue(root, "binding.root");
        return root;
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle savedInstanceState) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, savedInstanceState);
        if (getArguments() != null && requireArguments().getBoolean("isShowAnimation", false)) {
            Utils.setAlphaAnimation(getBinding().getRoot(), false, 500, new Runnable() { // from class: com.venter.hopweb.ideasky.IdeaSkyFragment$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    IdeaSkyFragment.onViewCreated$lambda$0(this.f$0);
                }
            });
        }
        getBinding().viewMoreCardView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.ideasky.IdeaSkyFragment$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                IdeaSkyFragment.onViewCreated$lambda$1(this.f$0, view2);
            }
        });
        getBinding().uploadCardView.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.ideasky.IdeaSkyFragment$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                IdeaSkyFragment.onViewCreated$lambda$2(this.f$0, view2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$0(IdeaSkyFragment this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.isLoaded = false;
        this$0.reLoad();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$1(IdeaSkyFragment this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.startActivity(new Intent(this$0.requireActivity(), (Class<?>) IdeaSkyItemsActivity.class));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onViewCreated$lambda$2(IdeaSkyFragment this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.startActivity(new Intent(this$0.requireActivity(), (Class<?>) IdeaSkyUploadChooseActivity.class));
    }

    public final void reLoad() {
        if (this.isLoaded || this.isLoading) {
            return;
        }
        this.isLoading = true;
        getBinding().progressLayout.setVisibility(0);
        getBinding().buttonsLayout.setVisibility(8);
        getBinding().ideaskyCup.removeAllViews();
        getBinding().ideaskyCup.post(new Runnable() { // from class: com.venter.hopweb.ideasky.IdeaSkyFragment$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                IdeaSkyFragment.reLoad$lambda$13(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void reLoad$lambda$13(final IdeaSkyFragment this$0) {
        int width;
        int iDp2px;
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if (this$0.getBinding().contentLayout.getWidth() > Utils.dp2px(this$0.getContext(), 350.0f)) {
            width = this$0.getBinding().contentLayout.getHeight() / 2;
            iDp2px = Utils.dp2px(this$0.getContext(), 20.0f);
        } else {
            width = this$0.getBinding().contentLayout.getWidth();
            iDp2px = Utils.dp2px(this$0.getContext(), 40.0f);
        }
        final int i = width - iDp2px;
        new Thread(new Runnable() { // from class: com.venter.hopweb.ideasky.IdeaSkyFragment$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                IdeaSkyFragment.reLoad$lambda$13$lambda$12(this.f$0, i);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void reLoad$lambda$13$lambda$12(final IdeaSkyFragment this$0, final int i) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        try {
            final JsonArray recommendationsJsonArray = ServerHelper.INSTANCE.getRecommendationsJsonArray(Vers.isGlobal);
            ServerHelper.INSTANCE.applyDownloadMap(new Runnable() { // from class: com.venter.hopweb.ideasky.IdeaSkyFragment$$ExternalSyntheticLambda9
                @Override // java.lang.Runnable
                public final void run() {
                    IdeaSkyFragment.reLoad$lambda$13$lambda$12$lambda$8(this.f$0, recommendationsJsonArray, i);
                }
            });
        } catch (Exception unused) {
            try {
                FragmentActivity activity = this$0.getActivity();
                if (activity != null) {
                    activity.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.ideasky.IdeaSkyFragment$$ExternalSyntheticLambda10
                        @Override // java.lang.Runnable
                        public final void run() {
                            IdeaSkyFragment.reLoad$lambda$13$lambda$12$lambda$11(this.f$0);
                        }
                    });
                }
            } catch (Exception unused2) {
            } finally {
                this$0.isLoaded = true;
                this$0.isLoading = false;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void reLoad$lambda$13$lambda$12$lambda$8(final IdeaSkyFragment this$0, final JsonArray recmdsJsonArray, final int i) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(recmdsJsonArray, "$recmdsJsonArray");
        FragmentActivity activity = this$0.getActivity();
        if (activity != null) {
            activity.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.ideasky.IdeaSkyFragment$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    IdeaSkyFragment.reLoad$lambda$13$lambda$12$lambda$8$lambda$7(this.f$0, recmdsJsonArray, i);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void reLoad$lambda$13$lambda$12$lambda$8$lambda$7(final IdeaSkyFragment this$0, JsonArray recmdsJsonArray, int i) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(recmdsJsonArray, "$recmdsJsonArray");
        this$0.getBinding().progressLayout.setVisibility(8);
        this$0.getBinding().buttonsLayout.setVisibility(0);
        final Ref.IntRef intRef = new Ref.IntRef();
        for (JsonElement jsonElement : recmdsJsonArray) {
            Context contextRequireContext = this$0.requireContext();
            Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext()");
            IdeaCard ideaCard = new IdeaCard(contextRequireContext);
            ideaCard.setId(intRef.element);
            ideaCard.setRid(jsonElement.getAsInt());
            ideaCard.setLayoutParams(new LinearLayout.LayoutParams(i, -1));
            IdeaCard ideaCard2 = ideaCard;
            this$0.getBinding().ideaskyCup.addView(ideaCard2);
            Utils.setMargin(ideaCard2, Utils.dp2px(this$0.getContext(), 10.0f), 0, Utils.dp2px(this$0.getContext(), 10.0f), 0);
            Utils.setAlphaAnimation(ideaCard2, false, 500, new Runnable() { // from class: com.venter.hopweb.ideasky.IdeaSkyFragment$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    IdeaSkyFragment.reLoad$lambda$13$lambda$12$lambda$8$lambda$7$lambda$3();
                }
            });
            intRef.element++;
        }
        new Thread(new Runnable() { // from class: com.venter.hopweb.ideasky.IdeaSkyFragment$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() throws Exception {
                IdeaSkyFragment.reLoad$lambda$13$lambda$12$lambda$8$lambda$7$lambda$6(intRef, this$0);
            }
        }).start();
        this$0.isLoaded = true;
        this$0.isLoading = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void reLoad$lambda$13$lambda$12$lambda$8$lambda$7$lambda$6(Ref.IntRef id, final IdeaSkyFragment this$0) throws Exception {
        Intrinsics.checkNotNullParameter(id, "$id");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        int i = id.element;
        for (int i2 = 0; i2 < i; i2++) {
            final IdeaCard ideaCard = (IdeaCard) this$0.getBinding().ideaskyCup.findViewById(i2);
            final ShortInfModel itemShortInf = ServerHelper.INSTANCE.getItemShortInf(ideaCard.getRid());
            FragmentActivity activity = this$0.getActivity();
            if (activity != null) {
                activity.runOnUiThread(new Runnable() { // from class: com.venter.hopweb.ideasky.IdeaSkyFragment$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        IdeaSkyFragment.reLoad$lambda$13$lambda$12$lambda$8$lambda$7$lambda$6$lambda$5(ideaCard, itemShortInf, this$0);
                    }
                });
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void reLoad$lambda$13$lambda$12$lambda$8$lambda$7$lambda$6$lambda$5(IdeaCard ideaCard, final ShortInfModel shortInfModel, final IdeaSkyFragment this$0) {
        Intrinsics.checkNotNullParameter(shortInfModel, "$shortInfModel");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        ideaCard.init(ServerHelper.INSTANCE.getPosterUrl(shortInfModel.getRid(), Vers.isGlobal), shortInfModel.getTitle(), shortInfModel.getDescription(), shortInfModel.getRid());
        ideaCard.setOnClickListener(new View.OnClickListener() { // from class: com.venter.hopweb.ideasky.IdeaSkyFragment$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                IdeaSkyFragment.reLoad$lambda$13$lambda$12$lambda$8$lambda$7$lambda$6$lambda$5$lambda$4(this.f$0, shortInfModel, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void reLoad$lambda$13$lambda$12$lambda$8$lambda$7$lambda$6$lambda$5$lambda$4(IdeaSkyFragment this$0, ShortInfModel shortInfModel, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(shortInfModel, "$shortInfModel");
        Intent intent = new Intent(this$0.requireActivity(), (Class<?>) IdeaSkyDetailActivity.class);
        intent.putExtra("rid", shortInfModel.getRid());
        this$0.requireActivity().startActivity(intent);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void reLoad$lambda$13$lambda$12$lambda$11(final IdeaSkyFragment this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Utils.setAlphaAnimation(this$0.getBinding().getRoot(), true, 500, new Runnable() { // from class: com.venter.hopweb.ideasky.IdeaSkyFragment$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                IdeaSkyFragment.reLoad$lambda$13$lambda$12$lambda$11$lambda$10(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void reLoad$lambda$13$lambda$12$lambda$11$lambda$10(IdeaSkyFragment this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.getBinding().getRoot().setVisibility(8);
        FragmentManager parentFragmentManager = this$0.getParentFragmentManager();
        Intrinsics.checkNotNullExpressionValue(parentFragmentManager, "parentFragmentManager");
        FragmentTransaction fragmentTransactionBeginTransaction = parentFragmentManager.beginTransaction();
        Intrinsics.checkNotNullExpressionValue(fragmentTransactionBeginTransaction, "beginTransaction()");
        fragmentTransactionBeginTransaction.setReorderingAllowed(true);
        Intrinsics.checkNotNullExpressionValue(fragmentTransactionBeginTransaction.replace(R.id.ideasky_fragment_container_view, IdeaSkyAlertFragment.class, BundleKt.bundleOf(TuplesKt.to(MessageBundle.TITLE_ENTRY, this$0.requireContext().getString(R.string.had_accident)), TuplesKt.to(NotificationCompat.CATEGORY_MESSAGE, this$0.requireContext().getString(R.string.get_data_error))), "IdeaSkyAlertFragment"), "replace(containerViewId, F::class.java, args, tag)");
        fragmentTransactionBeginTransaction.commit();
    }
}
