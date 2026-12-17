###### Class com.venter.hopweb.w.base.FeedCup (com.venter.hopweb.w.base.FeedCup)
.class public Lcom/venter/hopweb/w/base/FeedCup;
.super Landroid/widget/LinearLayout;
.source "FeedCup.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0016\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "Lcom/venter/hopweb/w/base/FeedCup;",
        "Landroid/widget/LinearLayout;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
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


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 11
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/FeedCup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 12
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedCup;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedCup;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p0, v4, v0, v4, v3}, Lcom/venter/hopweb/w/base/FeedCup;->setPadding(IIII)V

    const/4 v0, 0x1

    .line 13
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/FeedCup;->setOrientation(I)V

    const/16 v3, 0x13

    .line 14
    invoke-virtual {p0, v3}, Lcom/venter/hopweb/w/base/FeedCup;->setGravity(I)V

    .line 15
    invoke-static {p1, v2, v2}, Lcom/venter/hopweb/u/Utils;->getRippleDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/RippleDrawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/FeedCup;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 16
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/FeedCup;->setClickable(Z)V

    const/16 p1, 0x11

    .line 17
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/FeedCup;->setGravity(I)V

    .line 19
    move-object p1, p0

    check-cast p1, Landroid/view/View;

    .line 20
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedCup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    .line 21
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedCup;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    .line 22
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedCup;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    .line 23
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedCup;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    .line 18
    invoke-static {p1, v0, v2, v3, v1}, Lcom/venter/hopweb/u/Utils;->setMargin(Landroid/view/View;IIII)V

    return-void
.end method
