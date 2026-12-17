###### Class com.venter.hopweb.ideasky.IdeaSkyAlertFragment (com.venter.hopweb.ideasky.IdeaSkyAlertFragment)
.class public final Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;
.super Lcom/venter/hopweb/BaseFragment;
.source "IdeaSkyAlertFragment.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nIdeaSkyAlertFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 IdeaSkyAlertFragment.kt\ncom/venter/hopweb/ideasky/IdeaSkyAlertFragment\n+ 2 FragmentManager.kt\nandroidx/fragment/app/FragmentManagerKt\n+ 3 FragmentTransaction.kt\nandroidx/fragment/app/FragmentTransactionKt\n*L\n1#1,52:1\n26#2,6:53\n32#2,6:60\n84#3:59\n*S KotlinDebug\n*F\n+ 1 IdeaSkyAlertFragment.kt\ncom/venter/hopweb/ideasky/IdeaSkyAlertFragment\n*L\n40#1:53,6\n40#1:60,6\n42#1:59\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J$\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0008\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0016J\u001a\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\n2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0016R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;",
        "Lcom/venter/hopweb/BaseFragment;",
        "()V",
        "binding",
        "Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;",
        "getBinding",
        "()Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;",
        "setBinding",
        "(Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;)V",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "container",
        "Landroid/view/ViewGroup;",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onViewCreated",
        "",
        "view",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field public binding:Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;


# direct methods
.method public static synthetic $r8$lambda$YNGPiCaXqXDz-CELff68Ge6FeC0(Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->onViewCreated$lambda$4$lambda$3$lambda$2(Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pCRMNnvY53FPNI_jjzFmfCp7IPQ(Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->onViewCreated$lambda$4(Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xB2Z3B8Qz6wCoW5Es1tt7BCkQJ0(Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->onViewCreated$lambda$4$lambda$3(Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Lcom/venter/hopweb/BaseFragment;-><init>()V

    return-void
.end method

.method private static final onViewCreated$lambda$4(Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;)V
    .registers 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    invoke-virtual {p0}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;->controlCardView:Lcom/google/android/material/card/MaterialCardView;

    new-instance v1, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;)V

    invoke-virtual {v0, v1}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final onViewCreated$lambda$4$lambda$3(Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;Landroid/view/View;)V
    .registers 4

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    invoke-virtual {p0}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;->controlCardView:Lcom/google/android/material/card/MaterialCardView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/google/android/material/card/MaterialCardView;->setClickable(Z)V

    .line 38
    invoke-virtual {p0}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    new-instance v0, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;)V

    const/4 p0, 0x1

    const/16 v1, 0x1f4

    invoke-static {p1, p0, v1, v0}, Lcom/venter/hopweb/u/Utils;->setAlphaAnimation(Landroid/view/View;ZILjava/lang/Runnable;)V

    return-void
.end method

.method private static final onViewCreated$lambda$4$lambda$3$lambda$2(Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;)V
    .registers 5

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    invoke-virtual {p0}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;

    move-result-object v0

    invoke-virtual {v0}, Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 40
    invoke-virtual {p0}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    const-string v0, "parentFragmentManager"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 57
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    const-string v0, "beginTransaction()"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 41
    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentTransaction;->setReorderingAllowed(Z)Landroidx/fragment/app/FragmentTransaction;

    new-array v1, v0, [Lkotlin/Pair;

    const-string v2, "isShowAnimation"

    .line 45
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v2, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x0

    aput-object v0, v1, v2

    invoke-static {v1}, Landroidx/core/os/BundleKt;->bundleOf([Lkotlin/Pair;)Landroid/os/Bundle;

    move-result-object v0

    .line 59
    const-class v1, Lcom/venter/hopweb/ideasky/IdeaSkyFragment;

    const v2, 0x7f080108

    const-string v3, "IdeaSkyFragment"

    invoke-virtual {p0, v2, v1, v0, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILjava/lang/Class;Landroid/os/Bundle;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    const-string v1, "replace(containerViewId, F::class.java, args, tag)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method


# virtual methods
.method public final getBinding()Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;
    .registers 2

    .line 18
    iget-object v0, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->binding:Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "binding"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 4

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p3, 0x0

    .line 25
    invoke-static {p1, p2, p3}, Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;

    move-result-object p1

    const-string p2, "inflate(inflater,container,false)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->setBinding(Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;)V

    .line 27
    invoke-virtual {p0}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object p1

    const-string p2, "binding.root"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/View;

    return-object p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 5

    const-string/jumbo p2, "view"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    invoke-virtual {p0}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_2e

    .line 32
    invoke-virtual {p0}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;->titleTextView:Landroid/widget/TextView;

    const-string v0, "title"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 33
    invoke-virtual {p0}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;->msgTextView:Landroid/widget/TextView;

    const-string v0, "msg"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 35
    :cond_2e
    invoke-virtual {p0}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    new-instance p2, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment$$ExternalSyntheticLambda2;-><init>(Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;)V

    const/4 v0, 0x0

    const/16 v1, 0x1f4

    invoke-static {p1, v0, v1, p2}, Lcom/venter/hopweb/u/Utils;->setAlphaAnimation(Landroid/view/View;ZILjava/lang/Runnable;)V

    return-void
.end method

.method public final setBinding(Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    iput-object p1, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->binding:Lcom/venter/hopweb/databinding/IdeaSkyAlertBinding;

    return-void
.end method

###### Class com.venter.hopweb.ideasky.IdeaSkyAlertFragment$$ExternalSyntheticLambda0 (com.venter.hopweb.ideasky.IdeaSkyAlertFragment$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;

    invoke-static {v0, p1}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->$r8$lambda$xB2Z3B8Qz6wCoW5Es1tt7BCkQJ0(Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.ideasky.IdeaSkyAlertFragment$$ExternalSyntheticLambda1 (com.venter.hopweb.ideasky.IdeaSkyAlertFragment$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;

    invoke-static {v0}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->$r8$lambda$YNGPiCaXqXDz-CELff68Ge6FeC0(Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;)V

    return-void
.end method

###### Class com.venter.hopweb.ideasky.IdeaSkyAlertFragment$$ExternalSyntheticLambda2 (com.venter.hopweb.ideasky.IdeaSkyAlertFragment$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;

    invoke-static {v0}, Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;->$r8$lambda$pCRMNnvY53FPNI_jjzFmfCp7IPQ(Lcom/venter/hopweb/ideasky/IdeaSkyAlertFragment;)V

    return-void
.end method
