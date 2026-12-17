###### Class com.venter.hopweb.IdeaSkyUploadFinishActivity (com.venter.hopweb.IdeaSkyUploadFinishActivity)
.class public final Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;
.super Lcom/venter/hopweb/BaseActivity;
.source "IdeaSkyUploadFinishActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cH\u0014R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;",
        "Lcom/venter/hopweb/BaseActivity;",
        "()V",
        "binding",
        "Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;",
        "getBinding",
        "()Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;",
        "setBinding",
        "(Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;)V",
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
.field public binding:Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;


# direct methods
.method public static synthetic $r8$lambda$qUIZREW5JwXhwQQrgSEOW4bQgjo(Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;->onCreate$lambda$0(Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Lcom/venter/hopweb/BaseActivity;-><init>()V

    return-void
.end method

.method private static final onCreate$lambda$0(Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;Landroid/view/View;)V
    .registers 2

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;->finish()V

    return-void
.end method


# virtual methods
.method public final getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;
    .registers 2

    .line 9
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;->binding:Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "binding"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7

    .line 12
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 14
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-static {p1}, Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;->inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;

    move-result-object p1

    const-string v0, "inflate(layoutInflater)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;->setBinding(Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;)V

    .line 16
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;->setContentView(Landroid/view/View;)V

    .line 18
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;->containerLayout:Landroid/widget/LinearLayout;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    .line 19
    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    iget v4, p0, Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;->statusBarHeight:I

    add-int/2addr v3, v4

    .line 20
    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    .line 21
    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    .line 18
    invoke-virtual {p1, v2, v3, v4, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 23
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;->ivOk:Landroid/widget/ImageView;

    new-instance v0, Lcom/venter/hopweb/IdeaSkyUploadFinishActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/IdeaSkyUploadFinishActivity$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public final setBinding(Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;->binding:Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadFinishActivity$$ExternalSyntheticLambda0 (com.venter.hopweb.IdeaSkyUploadFinishActivity$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadFinishActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadFinishActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadFinishActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;->$r8$lambda$qUIZREW5JwXhwQQrgSEOW4bQgjo(Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;Landroid/view/View;)V

    return-void
.end method
