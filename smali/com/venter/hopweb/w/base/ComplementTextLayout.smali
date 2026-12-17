###### Class com.venter.hopweb.w.base.ComplementTextLayout (com.venter.hopweb.w.base.ComplementTextLayout)
.class public final Lcom/venter/hopweb/w/base/ComplementTextLayout;
.super Landroid/widget/LinearLayout;
.source "ComplementTextLayout.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0008R\u001a\u0010\t\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000eR\u0011\u0010\u000f\u001a\u00020\u00058F\u00a2\u0006\u0006\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0012\u001a\u00020\u00058F\u00a2\u0006\u0006\u001a\u0004\u0008\u0013\u0010\u0011R\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0011\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/venter/hopweb/w/base/ComplementTextLayout;",
        "Landroid/widget/LinearLayout;",
        "context",
        "Landroid/content/Context;",
        "title",
        "",
        "tip",
        "hint",
        "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "editText",
        "Landroid/widget/EditText;",
        "getEditText",
        "()Landroid/widget/EditText;",
        "setEditText",
        "(Landroid/widget/EditText;)V",
        "text",
        "getText",
        "()Ljava/lang/String;",
        "textWithTip",
        "getTextWithTip",
        "getTip",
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
.field private editText:Landroid/widget/EditText;

.field private final tip:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "title"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tip"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hint"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 12
    iput-object p3, p0, Lcom/venter/hopweb/w/base/ComplementTextLayout;->tip:Ljava/lang/String;

    const/high16 v0, 0x41200000    # 10.0f

    .line 17
    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    .line 18
    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    .line 19
    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    .line 20
    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    .line 16
    invoke-virtual {p0, v1, v2, v3, v0}, Lcom/venter/hopweb/w/base/ComplementTextLayout;->setPadding(IIII)V

    .line 22
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/ComplementTextLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    .line 23
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/ComplementTextLayout;->setOrientation(I)V

    .line 25
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ComplementTextLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 26
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 27
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ComplementTextLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f050032

    invoke-static {v4, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 28
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 29
    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 31
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 32
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast p1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p1, 0x11

    .line 33
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 p1, 0x0

    .line 34
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 36
    new-instance p1, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ComplementTextLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p1, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 37
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 38
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ComplementTextLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const v3, 0x7f0502d9

    invoke-static {v1, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 39
    check-cast p3, Ljava/lang/CharSequence;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 41
    new-instance p3, Landroid/widget/EditText;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ComplementTextLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p3, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/venter/hopweb/w/base/ComplementTextLayout;->editText:Landroid/widget/EditText;

    .line 42
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p3, v1}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 43
    iget-object p3, p0, Lcom/venter/hopweb/w/base/ComplementTextLayout;->editText:Landroid/widget/EditText;

    check-cast p4, Ljava/lang/CharSequence;

    invoke-virtual {p3, p4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 45
    check-cast p1, Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 46
    iget-object p1, p0, Lcom/venter/hopweb/w/base/ComplementTextLayout;->editText:Landroid/widget/EditText;

    check-cast p1, Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 48
    check-cast v0, Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/ComplementTextLayout;->addView(Landroid/view/View;)V

    .line 49
    check-cast p2, Landroid/view/View;

    invoke-virtual {p0, p2}, Lcom/venter/hopweb/w/base/ComplementTextLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 7

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_6

    const-string p4, ""

    .line 12
    :cond_6
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/venter/hopweb/w/base/ComplementTextLayout;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final getEditText()Landroid/widget/EditText;
    .registers 2

    .line 14
    iget-object v0, p0, Lcom/venter/hopweb/w/base/ComplementTextLayout;->editText:Landroid/widget/EditText;

    return-object v0
.end method

.method public final getText()Ljava/lang/String;
    .registers 2

    .line 53
    iget-object v0, p0, Lcom/venter/hopweb/w/base/ComplementTextLayout;->editText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getTextWithTip()Ljava/lang/String;
    .registers 4

    .line 56
    iget-object v0, p0, Lcom/venter/hopweb/w/base/ComplementTextLayout;->tip:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ComplementTextLayout;->getText()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getTip()Ljava/lang/String;
    .registers 2

    .line 12
    iget-object v0, p0, Lcom/venter/hopweb/w/base/ComplementTextLayout;->tip:Ljava/lang/String;

    return-object v0
.end method

.method public final setEditText(Landroid/widget/EditText;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    iput-object p1, p0, Lcom/venter/hopweb/w/base/ComplementTextLayout;->editText:Landroid/widget/EditText;

    return-void
.end method
