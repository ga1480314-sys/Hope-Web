###### Class com.venter.hopweb.w.BottomSwitcher (com.venter.hopweb.w.BottomSwitcher)
.class public final Lcom/venter/hopweb/w/BottomSwitcher;
.super Landroid/widget/LinearLayout;
.source "BottomSwitcher.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u0006\u0010\u000c\u001a\u00020\rJ\u0006\u0010\u000e\u001a\u00020\rJ\u000e\u0010\u000f\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\u0011R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/venter/hopweb/w/BottomSwitcher;",
        "Landroid/widget/LinearLayout;",
        "context",
        "Landroid/content/Context;",
        "attrs",
        "Landroid/util/AttributeSet;",
        "(Landroid/content/Context;Landroid/util/AttributeSet;)V",
        "binding",
        "Lcom/venter/hopweb/databinding/BottomSwitcherBinding;",
        "drawable",
        "Landroid/graphics/drawable/Drawable;",
        "drawableTinted",
        "active",
        "",
        "inactive",
        "setIsClickable",
        "canClick",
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
.field private final binding:Lcom/venter/hopweb/databinding/BottomSwitcherBinding;

.field private drawable:Landroid/graphics/drawable/Drawable;

.field private drawableTinted:Landroid/graphics/drawable/Drawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 8

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "attrs"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 14
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/venter/hopweb/databinding/BottomSwitcherBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/BottomSwitcherBinding;

    move-result-object v0

    const-string v1, "inflate(LayoutInflater.from(context),this,true)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/venter/hopweb/w/BottomSwitcher;->binding:Lcom/venter/hopweb/databinding/BottomSwitcherBinding;

    .line 19
    sget-object v1, Lcom/venter/hopweb/R$styleable;->BottomSwitcher:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    const-string v1, "context.obtainStyledAttr\u2026styleable.BottomSwitcher)"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 20
    invoke-virtual {p2, v1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iput-object v3, p0, Lcom/venter/hopweb/w/BottomSwitcher;->drawableTinted:Landroid/graphics/drawable/Drawable;

    .line 21
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 22
    iget-object v3, p0, Lcom/venter/hopweb/w/BottomSwitcher;->drawableTinted:Landroid/graphics/drawable/Drawable;

    const v4, 0x7f05001c

    invoke-static {p1, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 23
    iget-object v3, p0, Lcom/venter/hopweb/w/BottomSwitcher;->drawableTinted:Landroid/graphics/drawable/Drawable;

    invoke-static {p1, v3}, Lcom/venter/hopweb/u/Utils;->getBitmapDrawableFromVectorDrawable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v3

    const-string v4, "getBitmapDrawableFromVec\u2026e(context,drawableTinted)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/graphics/drawable/Drawable;

    iput-object v3, p0, Lcom/venter/hopweb/w/BottomSwitcher;->drawableTinted:Landroid/graphics/drawable/Drawable;

    .line 25
    invoke-virtual {p2, v1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 24
    invoke-static {p1, v1}, Lcom/venter/hopweb/u/Utils;->getBitmapDrawableFromVectorDrawable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p1

    const-string v1, "getBitmapDrawableFromVec\u2026e.BottomSwitcher_icon)!!)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/graphics/drawable/Drawable;

    iput-object p1, p0, Lcom/venter/hopweb/w/BottomSwitcher;->drawable:Landroid/graphics/drawable/Drawable;

    .line 26
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 28
    iget-object p1, v0, Lcom/venter/hopweb/databinding/BottomSwitcherBinding;->imageView:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/venter/hopweb/w/BottomSwitcher;->drawableTinted:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 30
    iget-object p1, v0, Lcom/venter/hopweb/databinding/BottomSwitcherBinding;->textView:Landroid/widget/TextView;

    invoke-virtual {p2, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 32
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 34
    invoke-virtual {p0, v2}, Lcom/venter/hopweb/w/BottomSwitcher;->setIsClickable(Z)V

    return-void
.end method


# virtual methods
.method public final active()V
    .registers 5

    .line 45
    iget-object v0, p0, Lcom/venter/hopweb/w/BottomSwitcher;->binding:Lcom/venter/hopweb/databinding/BottomSwitcherBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/BottomSwitcherBinding;->imageView:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/venter/hopweb/w/BottomSwitcher;->drawableTinted:Landroid/graphics/drawable/Drawable;

    iget-object v2, p0, Lcom/venter/hopweb/w/BottomSwitcher;->drawable:Landroid/graphics/drawable/Drawable;

    const/16 v3, 0x12c

    invoke-static {v1, v2, v3}, Lcom/venter/hopweb/u/Utils;->getTransitionDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/TransitionDrawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x0

    .line 46
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/BottomSwitcher;->setIsClickable(Z)V

    return-void
.end method

.method public final inactive()V
    .registers 5

    .line 51
    iget-object v0, p0, Lcom/venter/hopweb/w/BottomSwitcher;->binding:Lcom/venter/hopweb/databinding/BottomSwitcherBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/BottomSwitcherBinding;->imageView:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/venter/hopweb/w/BottomSwitcher;->drawable:Landroid/graphics/drawable/Drawable;

    iget-object v2, p0, Lcom/venter/hopweb/w/BottomSwitcher;->drawableTinted:Landroid/graphics/drawable/Drawable;

    const/16 v3, 0x12c

    invoke-static {v1, v2, v3}, Lcom/venter/hopweb/u/Utils;->getTransitionDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/TransitionDrawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x1

    .line 52
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/BottomSwitcher;->setIsClickable(Z)V

    return-void
.end method

.method public final setIsClickable(Z)V
    .registers 2

    .line 39
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/BottomSwitcher;->setClickable(Z)V

    .line 40
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/BottomSwitcher;->setFocusable(Z)V

    return-void
.end method
