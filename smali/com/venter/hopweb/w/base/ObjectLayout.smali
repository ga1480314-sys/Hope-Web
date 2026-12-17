###### Class com.venter.hopweb.w.base.ObjectLayout (com.venter.hopweb.w.base.ObjectLayout)
.class public Lcom/venter/hopweb/w/base/ObjectLayout;
.super Landroid/widget/LinearLayout;
.source "ObjectLayout.java"


# instance fields
.field public Ly:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 19
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x41200000    # 10.0f

    .line 21
    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p0, v1, v2, v3, p1}, Lcom/venter/hopweb/w/base/ObjectLayout;->setPadding(IIII)V

    .line 22
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/ObjectLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    .line 23
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/ObjectLayout;->setOrientation(I)V

    return-void
.end method


# virtual methods
.method public build(ILjava/lang/String;ILjava/lang/Object;)V
    .registers 10

    .line 28
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ObjectLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 29
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 30
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ObjectLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f050032

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 31
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 32
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ObjectLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    .line 33
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 34
    iget-object v1, p0, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 35
    iget-object v1, p0, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    const/16 v3, 0x11

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 37
    iget-object v1, p0, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ObjectLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v3, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v1, v4, v3, v4, v4}, Lcom/venter/hopweb/u/Utils;->setMargin(Landroid/view/View;IIII)V

    if-ne p3, v2, :cond_5e

    const/16 p2, 0x8

    .line 43
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_8b

    :cond_5e
    if-nez p2, :cond_69

    .line 49
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ObjectLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_88

    .line 53
    :cond_69
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, ":"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ObjectLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 55
    :goto_88
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_8b
    if-eqz p4, :cond_99

    .line 59
    iget-object p2, p0, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 60
    iget-object p2, p0, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    check-cast p4, Landroid/view/View;

    invoke-virtual {p2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 63
    :cond_99
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/ObjectLayout;->addView(Landroid/view/View;)V

    .line 64
    iget-object p2, p0, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p2}, Lcom/venter/hopweb/w/base/ObjectLayout;->addView(Landroid/view/View;)V

    if-ltz p1, :cond_a6

    .line 66
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/ObjectLayout;->setId(I)V

    :cond_a6
    return-void
.end method

.method public getCup()Landroid/widget/LinearLayout;
    .registers 2

    .line 70
    iget-object v0, p0, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    return-object v0
.end method
