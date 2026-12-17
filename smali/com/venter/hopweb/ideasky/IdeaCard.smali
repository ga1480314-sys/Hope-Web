###### Class com.venter.hopweb.ideasky.IdeaCard (com.venter.hopweb.ideasky.IdeaCard)
.class public final Lcom/venter/hopweb/ideasky/IdeaCard;
.super Lcom/google/android/material/card/MaterialCardView;
.source "IdeaCard.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B/\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0002\u0010\nB\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u000bJ&\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u00052\u0006\u0010\u0008\u001a\u00020\tR\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0008\u001a\u00020\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/venter/hopweb/ideasky/IdeaCard;",
        "Lcom/google/android/material/card/MaterialCardView;",
        "context",
        "Landroid/content/Context;",
        "posterUrl",
        "",
        "title",
        "description",
        "rid",
        "",
        "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V",
        "(Landroid/content/Context;)V",
        "binding",
        "Lcom/venter/hopweb/databinding/IdeaCardBinding;",
        "getRid",
        "()I",
        "setRid",
        "(I)V",
        "init",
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
.field private final binding:Lcom/venter/hopweb/databinding/IdeaCardBinding;

.field private rid:I


# direct methods
.method public static synthetic $r8$lambda$c9iORm5NyCQR8FxM9WTBe_UDDZ4(Lcom/venter/hopweb/ideasky/IdeaCard;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/ideasky/IdeaCard;->init$lambda$0(Lcom/venter/hopweb/ideasky/IdeaCard;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    invoke-direct {p0, p1}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 20
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/venter/hopweb/databinding/IdeaCardBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/IdeaCardBinding;

    move-result-object v0

    const-string v1, "inflate(LayoutInflater.f\u2026ext),this,\n        false)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/venter/hopweb/ideasky/IdeaCard;->binding:Lcom/venter/hopweb/databinding/IdeaCardBinding;

    const/4 v1, -0x1

    .line 23
    iput v1, p0, Lcom/venter/hopweb/ideasky/IdeaCard;->rid:I

    const v1, 0x7f0502ea

    .line 26
    invoke-static {p1, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/venter/hopweb/ideasky/IdeaCard;->setStrokeColor(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 27
    invoke-static {p1, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/venter/hopweb/ideasky/IdeaCard;->setStrokeWidth(I)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 28
    invoke-static {p1, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0, v1}, Lcom/venter/hopweb/ideasky/IdeaCard;->setRadius(F)V

    const/4 v1, 0x1

    .line 29
    invoke-virtual {p0, v1}, Lcom/venter/hopweb/ideasky/IdeaCard;->setClickable(Z)V

    .line 30
    invoke-virtual {p0, v1}, Lcom/venter/hopweb/ideasky/IdeaCard;->setFocusable(Z)V

    const/4 v1, 0x0

    .line 31
    invoke-virtual {p0, v1}, Lcom/venter/hopweb/ideasky/IdeaCard;->setCardElevation(F)V

    const v1, 0x7f05001b

    .line 32
    invoke-static {p1, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/ideasky/IdeaCard;->setCardBackgroundColor(I)V

    .line 34
    invoke-virtual {v0}, Lcom/venter/hopweb/databinding/IdeaCardBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/ideasky/IdeaCard;->addView(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "posterUrl"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "title"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "description"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    invoke-direct {p0, p1}, Lcom/venter/hopweb/ideasky/IdeaCard;-><init>(Landroid/content/Context;)V

    .line 38
    invoke-virtual {p0, p2, p3, p4, p5}, Lcom/venter/hopweb/ideasky/IdeaCard;->init(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public static final synthetic access$getBinding$p(Lcom/venter/hopweb/ideasky/IdeaCard;)Lcom/venter/hopweb/databinding/IdeaCardBinding;
    .registers 1

    .line 17
    iget-object p0, p0, Lcom/venter/hopweb/ideasky/IdeaCard;->binding:Lcom/venter/hopweb/databinding/IdeaCardBinding;

    return-object p0
.end method

.method private static final init$lambda$0(Lcom/venter/hopweb/ideasky/IdeaCard;Ljava/lang/String;)V
    .registers 4

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$posterUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    :try_start_a
    invoke-virtual {p0}, Lcom/venter/hopweb/ideasky/IdeaCard;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 61
    invoke-virtual {v0, p1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p1

    .line 62
    iget-object v0, p0, Lcom/venter/hopweb/ideasky/IdeaCard;->binding:Lcom/venter/hopweb/databinding/IdeaCardBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaCardBinding;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/venter/hopweb/ideasky/IdeaCard;->binding:Lcom/venter/hopweb/databinding/IdeaCardBinding;

    iget-object v1, v1, Lcom/venter/hopweb/databinding/IdeaCardBinding;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getHeight()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/bumptech/glide/RequestBuilder;->override(II)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object p1

    check-cast p1, Lcom/bumptech/glide/RequestBuilder;

    .line 63
    new-instance v0, Lcom/venter/hopweb/ideasky/IdeaCard$init$1$1;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/ideasky/IdeaCard$init$1$1;-><init>(Lcom/venter/hopweb/ideasky/IdeaCard;)V

    check-cast v0, Lcom/bumptech/glide/request/target/Target;

    invoke-virtual {p1, v0}, Lcom/bumptech/glide/RequestBuilder;->into(Lcom/bumptech/glide/request/target/Target;)Lcom/bumptech/glide/request/target/Target;
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_36} :catch_36

    :catch_36
    return-void
.end method


# virtual methods
.method public final getRid()I
    .registers 2

    .line 23
    iget v0, p0, Lcom/venter/hopweb/ideasky/IdeaCard;->rid:I

    return v0
.end method

.method public final init(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    const-string v0, "posterUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "title"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "description"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    iput p4, p0, Lcom/venter/hopweb/ideasky/IdeaCard;->rid:I

    .line 44
    iget-object v0, p0, Lcom/venter/hopweb/ideasky/IdeaCard;->binding:Lcom/venter/hopweb/databinding/IdeaCardBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaCardBinding;->titleTextView:Landroid/widget/TextView;

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 45
    iget-object p2, p0, Lcom/venter/hopweb/ideasky/IdeaCard;->binding:Lcom/venter/hopweb/databinding/IdeaCardBinding;

    iget-object p2, p2, Lcom/venter/hopweb/databinding/IdeaCardBinding;->descriptionTextView:Landroid/widget/TextView;

    check-cast p3, Ljava/lang/CharSequence;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    iget-object p2, p0, Lcom/venter/hopweb/ideasky/IdeaCard;->binding:Lcom/venter/hopweb/databinding/IdeaCardBinding;

    iget-object p2, p2, Lcom/venter/hopweb/databinding/IdeaCardBinding;->view:Landroid/view/View;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    .line 48
    iget-object p2, p0, Lcom/venter/hopweb/ideasky/IdeaCard;->binding:Lcom/venter/hopweb/databinding/IdeaCardBinding;

    iget-object p2, p2, Lcom/venter/hopweb/databinding/IdeaCardBinding;->infLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 50
    sget-object p2, Lcom/venter/hopweb/u/Vers;->ideaSkyDownloadMap:Ljava/util/Map;

    if-eqz p2, :cond_60

    sget-object p2, Lcom/venter/hopweb/u/Vers;->ideaSkyDownloadMap:Ljava/util/Map;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_60

    .line 52
    iget-object p2, p0, Lcom/venter/hopweb/ideasky/IdeaCard;->binding:Lcom/venter/hopweb/databinding/IdeaCardBinding;

    iget-object p2, p2, Lcom/venter/hopweb/databinding/IdeaCardBinding;->downloadTextView:Landroid/widget/TextView;

    sget-object v0, Lcom/venter/hopweb/u/Vers;->ideaSkyDownloadMap:Ljava/util/Map;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-interface {v0, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    invoke-static {p4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    check-cast p4, Ljava/lang/CharSequence;

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 53
    iget-object p2, p0, Lcom/venter/hopweb/ideasky/IdeaCard;->binding:Lcom/venter/hopweb/databinding/IdeaCardBinding;

    iget-object p2, p2, Lcom/venter/hopweb/databinding/IdeaCardBinding;->downloadLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 56
    :cond_60
    iget-object p2, p0, Lcom/venter/hopweb/ideasky/IdeaCard;->binding:Lcom/venter/hopweb/databinding/IdeaCardBinding;

    iget-object p2, p2, Lcom/venter/hopweb/databinding/IdeaCardBinding;->imageView:Landroid/widget/ImageView;

    new-instance p3, Lcom/venter/hopweb/ideasky/IdeaCard$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p1}, Lcom/venter/hopweb/ideasky/IdeaCard$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/ideasky/IdeaCard;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final setRid(I)V
    .registers 2

    .line 23
    iput p1, p0, Lcom/venter/hopweb/ideasky/IdeaCard;->rid:I

    return-void
.end method

###### Class com.venter.hopweb.ideasky.IdeaCard$$ExternalSyntheticLambda0 (com.venter.hopweb.ideasky.IdeaCard$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/ideasky/IdeaCard$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/ideasky/IdeaCard;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/ideasky/IdeaCard;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ideasky/IdeaCard$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/ideasky/IdeaCard;

    iput-object p2, p0, Lcom/venter/hopweb/ideasky/IdeaCard$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/ideasky/IdeaCard$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/ideasky/IdeaCard;

    iget-object v1, p0, Lcom/venter/hopweb/ideasky/IdeaCard$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/venter/hopweb/ideasky/IdeaCard;->$r8$lambda$c9iORm5NyCQR8FxM9WTBe_UDDZ4(Lcom/venter/hopweb/ideasky/IdeaCard;Ljava/lang/String;)V

    return-void
.end method

###### Class com.venter.hopweb.ideasky.IdeaCard$init$1$1 (com.venter.hopweb.ideasky.IdeaCard$init$1$1)
.class public final Lcom/venter/hopweb/ideasky/IdeaCard$init$1$1;
.super Lcom/bumptech/glide/request/target/SimpleTarget;
.source "IdeaCard.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/ideasky/IdeaCard;->init(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bumptech/glide/request/target/SimpleTarget<",
        "Landroid/graphics/drawable/Drawable;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\"\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00022\u0010\u0010\u0006\u001a\u000c\u0012\u0006\u0008\u0000\u0012\u00020\u0002\u0018\u00010\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/venter/hopweb/ideasky/IdeaCard$init$1$1",
        "Lcom/bumptech/glide/request/target/SimpleTarget;",
        "Landroid/graphics/drawable/Drawable;",
        "onResourceReady",
        "",
        "resource",
        "transition",
        "Lcom/bumptech/glide/request/transition/Transition;",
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
.field final synthetic this$0:Lcom/venter/hopweb/ideasky/IdeaCard;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/ideasky/IdeaCard;)V
    .registers 2

    iput-object p1, p0, Lcom/venter/hopweb/ideasky/IdeaCard$init$1$1;->this$0:Lcom/venter/hopweb/ideasky/IdeaCard;

    .line 63
    invoke-direct {p0}, Lcom/bumptech/glide/request/target/SimpleTarget;-><init>()V

    return-void
.end method


# virtual methods
.method public onResourceReady(Landroid/graphics/drawable/Drawable;Lcom/bumptech/glide/request/transition/Transition;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/drawable/Drawable;",
            "Lcom/bumptech/glide/request/transition/Transition<",
            "-",
            "Landroid/graphics/drawable/Drawable;",
            ">;)V"
        }
    .end annotation

    const-string p2, "resource"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    iget-object p2, p0, Lcom/venter/hopweb/ideasky/IdeaCard$init$1$1;->this$0:Lcom/venter/hopweb/ideasky/IdeaCard;

    invoke-static {p2}, Lcom/venter/hopweb/ideasky/IdeaCard;->access$getBinding$p(Lcom/venter/hopweb/ideasky/IdeaCard;)Lcom/venter/hopweb/databinding/IdeaCardBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/venter/hopweb/databinding/IdeaCardBinding;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 69
    iget-object p1, p0, Lcom/venter/hopweb/ideasky/IdeaCard$init$1$1;->this$0:Lcom/venter/hopweb/ideasky/IdeaCard;

    invoke-static {p1}, Lcom/venter/hopweb/ideasky/IdeaCard;->access$getBinding$p(Lcom/venter/hopweb/ideasky/IdeaCard;)Lcom/venter/hopweb/databinding/IdeaCardBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaCardBinding;->imageView:Landroid/widget/ImageView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 70
    iget-object p1, p0, Lcom/venter/hopweb/ideasky/IdeaCard$init$1$1;->this$0:Lcom/venter/hopweb/ideasky/IdeaCard;

    invoke-static {p1}, Lcom/venter/hopweb/ideasky/IdeaCard;->access$getBinding$p(Lcom/venter/hopweb/ideasky/IdeaCard;)Lcom/venter/hopweb/databinding/IdeaCardBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaCardBinding;->loadingLayout:Landroid/widget/LinearLayout;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public bridge synthetic onResourceReady(Ljava/lang/Object;Lcom/bumptech/glide/request/transition/Transition;)V
    .registers 3

    .line 63
    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1, p2}, Lcom/venter/hopweb/ideasky/IdeaCard$init$1$1;->onResourceReady(Landroid/graphics/drawable/Drawable;Lcom/bumptech/glide/request/transition/Transition;)V

    return-void
.end method
