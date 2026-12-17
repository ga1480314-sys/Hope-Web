###### Class com.venter.hopweb.w.base.FeedSwitcher (com.venter.hopweb.w.base.FeedSwitcher)
.class public final Lcom/venter/hopweb/w/base/FeedSwitcher;
.super Lcom/venter/hopweb/w/base/FeedCup;
.source "FeedSwitcher.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B\u0017\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\tJ\u0006\u0010\u0010\u001a\u00020\u0011R\u001a\u0010\n\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/venter/hopweb/w/base/FeedSwitcher;",
        "Lcom/venter/hopweb/w/base/FeedCup;",
        "context",
        "Landroid/content/Context;",
        "titleId",
        "",
        "(Landroid/content/Context;I)V",
        "title",
        "",
        "(Landroid/content/Context;Ljava/lang/String;)V",
        "switchCompat",
        "Landroidx/appcompat/widget/SwitchCompat;",
        "getSwitchCompat",
        "()Landroidx/appcompat/widget/SwitchCompat;",
        "setSwitchCompat",
        "(Landroidx/appcompat/widget/SwitchCompat;)V",
        "makeNoPaddings",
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
.field private switchCompat:Landroidx/appcompat/widget/SwitchCompat;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "context.getString(titleId)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/w/base/FeedSwitcher;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "title"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-direct {p0, p1}, Lcom/venter/hopweb/w/base/FeedCup;-><init>(Landroid/content/Context;)V

    .line 16
    new-instance v0, Landroidx/appcompat/widget/SwitchCompat;

    invoke-direct {v0, p1}, Landroidx/appcompat/widget/SwitchCompat;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/venter/hopweb/w/base/FeedSwitcher;->switchCompat:Landroidx/appcompat/widget/SwitchCompat;

    .line 17
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/SwitchCompat;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 20
    iget-object v0, p0, Lcom/venter/hopweb/w/base/FeedSwitcher;->switchCompat:Landroidx/appcompat/widget/SwitchCompat;

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {v0, p2}, Landroidx/appcompat/widget/SwitchCompat;->setText(Ljava/lang/CharSequence;)V

    .line 21
    iget-object p2, p0, Lcom/venter/hopweb/w/base/FeedSwitcher;->switchCompat:Landroidx/appcompat/widget/SwitchCompat;

    check-cast p2, Landroid/view/View;

    invoke-virtual {p0, p2}, Lcom/venter/hopweb/w/base/FeedSwitcher;->addView(Landroid/view/View;)V

    const/high16 p2, 0x41200000    # 10.0f

    .line 23
    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    .line 24
    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    .line 25
    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    .line 26
    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result p1

    .line 22
    invoke-virtual {p0, v0, v1, v2, p1}, Lcom/venter/hopweb/w/base/FeedSwitcher;->setPadding(IIII)V

    return-void
.end method


# virtual methods
.method public final getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;
    .registers 2

    .line 11
    iget-object v0, p0, Lcom/venter/hopweb/w/base/FeedSwitcher;->switchCompat:Landroidx/appcompat/widget/SwitchCompat;

    return-object v0
.end method

.method public final makeNoPaddings()V
    .registers 6

    .line 33
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    .line 34
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    .line 35
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    .line 36
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    .line 32
    invoke-virtual {p0, v0, v2, v3, v1}, Lcom/venter/hopweb/w/base/FeedSwitcher;->setPadding(IIII)V

    return-void
.end method

.method public final setSwitchCompat(Landroidx/appcompat/widget/SwitchCompat;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    iput-object p1, p0, Lcom/venter/hopweb/w/base/FeedSwitcher;->switchCompat:Landroidx/appcompat/widget/SwitchCompat;

    return-void
.end method
