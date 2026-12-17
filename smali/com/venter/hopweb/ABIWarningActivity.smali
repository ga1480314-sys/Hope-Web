###### Class com.venter.hopweb.ABIWarningActivity (com.venter.hopweb.ABIWarningActivity)
.class public final Lcom/venter/hopweb/ABIWarningActivity;
.super Lcom/venter/hopweb/BaseActivity;
.source "ABIWarningActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cH\u0014R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/venter/hopweb/ABIWarningActivity;",
        "Lcom/venter/hopweb/BaseActivity;",
        "()V",
        "binding",
        "Lcom/venter/hopweb/databinding/AbiWarningBinding;",
        "getBinding",
        "()Lcom/venter/hopweb/databinding/AbiWarningBinding;",
        "setBinding",
        "(Lcom/venter/hopweb/databinding/AbiWarningBinding;)V",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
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
.field public binding:Lcom/venter/hopweb/databinding/AbiWarningBinding;


# direct methods
.method public static synthetic $r8$lambda$SQQw7cNahlzcMVmEF_Wq0IceCzg(Lcom/venter/hopweb/ABIWarningActivity;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/ABIWarningActivity;->onCreate$lambda$0(Lcom/venter/hopweb/ABIWarningActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Lcom/venter/hopweb/BaseActivity;-><init>()V

    return-void
.end method

.method private static final onCreate$lambda$0(Lcom/venter/hopweb/ABIWarningActivity;Landroid/view/View;)V
    .registers 3

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "abi_warning"

    .line 23
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/TipsManager;->create(Ljava/lang/String;Landroid/content/Context;)V

    .line 24
    invoke-virtual {p0}, Lcom/venter/hopweb/ABIWarningActivity;->finish()V

    return-void
.end method


# virtual methods
.method public final getBinding()Lcom/venter/hopweb/databinding/AbiWarningBinding;
    .registers 2

    .line 9
    iget-object v0, p0, Lcom/venter/hopweb/ABIWarningActivity;->binding:Lcom/venter/hopweb/databinding/AbiWarningBinding;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "binding"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 11
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 13
    invoke-virtual {p0}, Lcom/venter/hopweb/ABIWarningActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-static {p1}, Lcom/venter/hopweb/databinding/AbiWarningBinding;->inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/AbiWarningBinding;

    move-result-object p1

    const-string v0, "inflate(layoutInflater)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/ABIWarningActivity;->setBinding(Lcom/venter/hopweb/databinding/AbiWarningBinding;)V

    .line 15
    invoke-virtual {p0}, Lcom/venter/hopweb/ABIWarningActivity;->getBinding()Lcom/venter/hopweb/databinding/AbiWarningBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/venter/hopweb/databinding/AbiWarningBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/ABIWarningActivity;->setContentView(Landroid/view/View;)V

    .line 17
    sget-boolean p1, Lcom/venter/hopweb/u/Vers;->isArm:Z

    if-nez p1, :cond_30

    .line 19
    invoke-virtual {p0}, Lcom/venter/hopweb/ABIWarningActivity;->getBinding()Lcom/venter/hopweb/databinding/AbiWarningBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/AbiWarningBinding;->text:Landroid/widget/TextView;

    const v0, 0x7f10001c

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 22
    :cond_30
    invoke-virtual {p0}, Lcom/venter/hopweb/ABIWarningActivity;->getBinding()Lcom/venter/hopweb/databinding/AbiWarningBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/AbiWarningBinding;->ivOk:Landroid/widget/ImageView;

    new-instance v0, Lcom/venter/hopweb/ABIWarningActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/ABIWarningActivity$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/ABIWarningActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public final setBinding(Lcom/venter/hopweb/databinding/AbiWarningBinding;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    iput-object p1, p0, Lcom/venter/hopweb/ABIWarningActivity;->binding:Lcom/venter/hopweb/databinding/AbiWarningBinding;

    return-void
.end method

###### Class com.venter.hopweb.ABIWarningActivity$$ExternalSyntheticLambda0 (com.venter.hopweb.ABIWarningActivity$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/ABIWarningActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/ABIWarningActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/ABIWarningActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ABIWarningActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/ABIWarningActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/ABIWarningActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/ABIWarningActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/ABIWarningActivity;->$r8$lambda$SQQw7cNahlzcMVmEF_Wq0IceCzg(Lcom/venter/hopweb/ABIWarningActivity;Landroid/view/View;)V

    return-void
.end method
