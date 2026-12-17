###### Class com.venter.hopweb.PolicyActivity (com.venter.hopweb.PolicyActivity)
.class public final Lcom/venter/hopweb/PolicyActivity;
.super Lcom/venter/hopweb/BaseActivity;
.source "PolicyActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cH\u0014R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/venter/hopweb/PolicyActivity;",
        "Lcom/venter/hopweb/BaseActivity;",
        "()V",
        "binding",
        "Lcom/venter/hopweb/databinding/PolicyBinding;",
        "getBinding",
        "()Lcom/venter/hopweb/databinding/PolicyBinding;",
        "setBinding",
        "(Lcom/venter/hopweb/databinding/PolicyBinding;)V",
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
.field public binding:Lcom/venter/hopweb/databinding/PolicyBinding;


# direct methods
.method public static synthetic $r8$lambda$9SFttt7UZGdoOj_FxomqSyUzsyI(Lcom/venter/hopweb/PolicyActivity;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/PolicyActivity;->onCreate$lambda$1(Lcom/venter/hopweb/PolicyActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$G5EMuzwMl0M23rYd8s1ljskQJq4(Lcom/venter/hopweb/PolicyActivity;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/PolicyActivity;->onCreate$lambda$3(Lcom/venter/hopweb/PolicyActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$OzkGj822HZpt25OSp6MxMyteOi8(Lcom/venter/hopweb/PolicyActivity;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/PolicyActivity;->onCreate$lambda$2(Lcom/venter/hopweb/PolicyActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qzM4Enz5WcY19QdasvNrXJW8S8M(Lcom/venter/hopweb/PolicyActivity;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/PolicyActivity;->onCreate$lambda$0(Lcom/venter/hopweb/PolicyActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Lcom/venter/hopweb/BaseActivity;-><init>()V

    return-void
.end method

.method private static final onCreate$lambda$0(Lcom/venter/hopweb/PolicyActivity;Landroid/view/View;)V
    .registers 3

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    sget-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object p1, p1, Lcom/venter/hopweb/u/Vers;->venterWebsiteUrl:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "privacy/hopweb/user-agreement.html"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p0, Landroid/content/Context;

    invoke-static {p1, p0}, Lcom/venter/hopweb/u/Utils;->openUrl(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method private static final onCreate$lambda$1(Lcom/venter/hopweb/PolicyActivity;Landroid/view/View;)V
    .registers 3

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    sget-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object p1, p1, Lcom/venter/hopweb/u/Vers;->venterWebsiteUrl:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "privacy/hopweb/privacy-policy.html"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p0, Landroid/content/Context;

    invoke-static {p1, p0}, Lcom/venter/hopweb/u/Utils;->openUrl(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method private static final onCreate$lambda$2(Lcom/venter/hopweb/PolicyActivity;Landroid/view/View;)V
    .registers 4

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    move-object p1, p0

    check-cast p1, Landroid/content/Context;

    const-string v0, "policy"

    invoke-static {v0, p1}, Lcom/venter/hopweb/u/TipsManager;->create(Ljava/lang/String;Landroid/content/Context;)V

    .line 30
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/venter/hopweb/MainActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/PolicyActivity;->startActivity(Landroid/content/Intent;)V

    .line 31
    invoke-virtual {p0}, Lcom/venter/hopweb/PolicyActivity;->finish()V

    return-void
.end method

.method private static final onCreate$lambda$3(Lcom/venter/hopweb/PolicyActivity;Landroid/view/View;)V
    .registers 2

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    invoke-virtual {p0}, Lcom/venter/hopweb/PolicyActivity;->finish()V

    return-void
.end method


# virtual methods
.method public final getBinding()Lcom/venter/hopweb/databinding/PolicyBinding;
    .registers 2

    .line 13
    iget-object v0, p0, Lcom/venter/hopweb/PolicyActivity;->binding:Lcom/venter/hopweb/databinding/PolicyBinding;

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

    .line 15
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 17
    invoke-virtual {p0}, Lcom/venter/hopweb/PolicyActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-static {p1}, Lcom/venter/hopweb/databinding/PolicyBinding;->inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/PolicyBinding;

    move-result-object p1

    const-string v0, "inflate(layoutInflater)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/PolicyActivity;->setBinding(Lcom/venter/hopweb/databinding/PolicyBinding;)V

    .line 19
    invoke-virtual {p0}, Lcom/venter/hopweb/PolicyActivity;->getBinding()Lcom/venter/hopweb/databinding/PolicyBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/venter/hopweb/databinding/PolicyBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/PolicyActivity;->setContentView(Landroid/view/View;)V

    .line 22
    :try_start_20
    invoke-virtual {p0}, Lcom/venter/hopweb/PolicyActivity;->getBinding()Lcom/venter/hopweb/databinding/PolicyBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/PolicyBinding;->usBtn:Landroid/widget/Button;

    new-instance v0, Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/PolicyActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 25
    invoke-virtual {p0}, Lcom/venter/hopweb/PolicyActivity;->getBinding()Lcom/venter/hopweb/databinding/PolicyBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/PolicyBinding;->ppBtn:Landroid/widget/Button;

    new-instance v0, Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/PolicyActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 28
    invoke-virtual {p0}, Lcom/venter/hopweb/PolicyActivity;->getBinding()Lcom/venter/hopweb/databinding/PolicyBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/PolicyBinding;->ivOk:Landroid/widget/ImageView;

    new-instance v0, Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda2;-><init>(Lcom/venter/hopweb/PolicyActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 33
    invoke-virtual {p0}, Lcom/venter/hopweb/PolicyActivity;->getBinding()Lcom/venter/hopweb/databinding/PolicyBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/PolicyBinding;->ivNo:Landroid/widget/ImageView;

    new-instance v0, Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda3;-><init>(Lcom/venter/hopweb/PolicyActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_58
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_58} :catch_59

    goto :goto_62

    :catch_59
    move-exception p1

    .line 39
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    check-cast p1, Ljava/lang/Exception;

    invoke-static {v0, p1}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    :goto_62
    return-void
.end method

.method public final setBinding(Lcom/venter/hopweb/databinding/PolicyBinding;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    iput-object p1, p0, Lcom/venter/hopweb/PolicyActivity;->binding:Lcom/venter/hopweb/databinding/PolicyBinding;

    return-void
.end method

###### Class com.venter.hopweb.PolicyActivity$$ExternalSyntheticLambda0 (com.venter.hopweb.PolicyActivity$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/PolicyActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/PolicyActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/PolicyActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/PolicyActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/PolicyActivity;->$r8$lambda$qzM4Enz5WcY19QdasvNrXJW8S8M(Lcom/venter/hopweb/PolicyActivity;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.PolicyActivity$$ExternalSyntheticLambda1 (com.venter.hopweb.PolicyActivity$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/PolicyActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/PolicyActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/PolicyActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/PolicyActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/PolicyActivity;->$r8$lambda$9SFttt7UZGdoOj_FxomqSyUzsyI(Lcom/venter/hopweb/PolicyActivity;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.PolicyActivity$$ExternalSyntheticLambda2 (com.venter.hopweb.PolicyActivity$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/PolicyActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/PolicyActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/PolicyActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/PolicyActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/PolicyActivity;->$r8$lambda$OzkGj822HZpt25OSp6MxMyteOi8(Lcom/venter/hopweb/PolicyActivity;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.PolicyActivity$$ExternalSyntheticLambda3 (com.venter.hopweb.PolicyActivity$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/PolicyActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/PolicyActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/PolicyActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/PolicyActivity$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/PolicyActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/PolicyActivity;->$r8$lambda$G5EMuzwMl0M23rYd8s1ljskQJq4(Lcom/venter/hopweb/PolicyActivity;Landroid/view/View;)V

    return-void
.end method
