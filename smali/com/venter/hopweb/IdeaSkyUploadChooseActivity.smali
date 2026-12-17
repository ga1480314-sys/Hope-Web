###### Class com.venter.hopweb.IdeaSkyUploadChooseActivity (com.venter.hopweb.IdeaSkyUploadChooseActivity)
.class public final Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;
.super Lcom/venter/hopweb/BaseActivity;
.source "IdeaSkyUploadChooseActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cH\u0014J\u0010\u0010\r\u001a\u00020\n2\u0006\u0010\u000e\u001a\u00020\u000fH\u0002R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;",
        "Lcom/venter/hopweb/BaseActivity;",
        "()V",
        "binding",
        "Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;",
        "getBinding",
        "()Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;",
        "setBinding",
        "(Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;)V",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "skip",
        "isGlobal",
        "",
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
.field public binding:Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;


# direct methods
.method public static synthetic $r8$lambda$ExSfZRJoWADH6ZDqbnH9Pfg1CZo(Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->onCreate$lambda$1(Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ajtlXizdYeugkFbmdN4DeBDxKbU(Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->onCreate$lambda$0(Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Lcom/venter/hopweb/BaseActivity;-><init>()V

    return-void
.end method

.method private static final onCreate$lambda$0(Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;Landroid/view/View;)V
    .registers 2

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 17
    invoke-direct {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->skip(Z)V

    return-void
.end method

.method private static final onCreate$lambda$1(Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;Landroid/view/View;)V
    .registers 2

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 20
    invoke-direct {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->skip(Z)V

    return-void
.end method

.method private final skip(Z)V
    .registers 5

    .line 29
    new-instance v0, Landroid/content/Intent;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-class v2, Lcom/venter/hopweb/IdeaSkyUploadActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 31
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "projPath"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_21

    .line 33
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_21
    const-string v1, "isGlobal"

    .line 36
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 38
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->startActivity(Landroid/content/Intent;)V

    .line 39
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->finish()V

    return-void
.end method


# virtual methods
.method public final getBinding()Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;
    .registers 2

    .line 10
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->binding:Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;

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

    .line 12
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 13
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-static {p1}, Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;->inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;

    move-result-object p1

    const-string v0, "inflate(layoutInflater)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->setBinding(Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;)V

    .line 14
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->setContentView(Landroid/view/View;)V

    .line 16
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;->ideaskyCardView:Lcom/google/android/material/card/MaterialCardView;

    new-instance v0, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;)V

    invoke-virtual {p1, v0}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 19
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;->ideaskyGlobalCardView:Lcom/google/android/material/card/MaterialCardView;

    new-instance v0, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;)V

    invoke-virtual {p1, v0}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 23
    sget-boolean p1, Lcom/venter/hopweb/u/Vers;->isGlobal:Z

    if-eqz p1, :cond_44

    const/4 p1, 0x1

    .line 24
    invoke-direct {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->skip(Z)V

    :cond_44
    return-void
.end method

.method public final setBinding(Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->binding:Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadChooseActivity$$ExternalSyntheticLambda0 (com.venter.hopweb.IdeaSkyUploadChooseActivity$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadChooseActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->$r8$lambda$ajtlXizdYeugkFbmdN4DeBDxKbU(Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadChooseActivity$$ExternalSyntheticLambda1 (com.venter.hopweb.IdeaSkyUploadChooseActivity$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadChooseActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;->$r8$lambda$ExSfZRJoWADH6ZDqbnH9Pfg1CZo(Lcom/venter/hopweb/IdeaSkyUploadChooseActivity;Landroid/view/View;)V

    return-void
.end method
