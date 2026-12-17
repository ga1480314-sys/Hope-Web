###### Class com.venter.hopweb.w.HButton (com.venter.hopweb.w.HButton)
.class public Lcom/venter/hopweb/w/HButton;
.super Landroid/widget/LinearLayout;
.source "HButton.java"


# instance fields
.field public descriptionTv:Landroid/widget/TextView;

.field public leftImg:Landroid/widget/ImageView;

.field textLy:Landroid/widget/LinearLayout;

.field public titleTv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 10

    .line 24
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 25
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/venter/hopweb/w/HButton;->leftImg:Landroid/widget/ImageView;

    .line 26
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/venter/hopweb/w/HButton;->titleTv:Landroid/widget/TextView;

    .line 27
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/venter/hopweb/w/HButton;->descriptionTv:Landroid/widget/TextView;

    .line 28
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/venter/hopweb/w/HButton;->textLy:Landroid/widget/LinearLayout;

    .line 30
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/HButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    .line 31
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/HButton;->setClickable(Z)V

    .line 32
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/HButton;->setFocusable(Z)V

    .line 33
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v3, 0x7f070138

    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/HButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 34
    invoke-virtual {p0}, Lcom/venter/hopweb/w/HButton;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p1, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HButton;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HButton;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HButton;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p0, p1, v4, v5, v3}, Lcom/venter/hopweb/w/HButton;->setPadding(IIII)V

    const/4 p1, 0x0

    .line 35
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/HButton;->setOrientation(I)V

    .line 36
    invoke-virtual {p0}, Lcom/venter/hopweb/w/HButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    instance-of p1, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz p1, :cond_9d

    .line 37
    invoke-virtual {p0}, Lcom/venter/hopweb/w/HButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 38
    invoke-virtual {p0}, Lcom/venter/hopweb/w/HButton;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {v3, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HButton;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HButton;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HButton;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {p1, v3, v5, v6, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 39
    invoke-virtual {p0}, Lcom/venter/hopweb/w/HButton;->requestLayout()V

    .line 42
    :cond_9d
    iget-object p1, p0, Lcom/venter/hopweb/w/HButton;->leftImg:Landroid/widget/ImageView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HButton;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v5, 0x41c80000    # 25.0f

    invoke-static {v4, v5}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HButton;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v5}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 43
    iget-object p1, p0, Lcom/venter/hopweb/w/HButton;->leftImg:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    instance-of p1, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz p1, :cond_f5

    .line 44
    iget-object p1, p0, Lcom/venter/hopweb/w/HButton;->leftImg:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 45
    invoke-virtual {p0}, Lcom/venter/hopweb/w/HButton;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v3, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HButton;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HButton;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HButton;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {p1, v3, v5, v6, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 46
    iget-object p1, p0, Lcom/venter/hopweb/w/HButton;->leftImg:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->requestLayout()V

    .line 48
    :cond_f5
    iget-object p1, p0, Lcom/venter/hopweb/w/HButton;->leftImg:Landroid/widget/ImageView;

    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 50
    iget-object p1, p0, Lcom/venter/hopweb/w/HButton;->titleTv:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HButton;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f05001c

    invoke-static {v3, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 51
    iget-object p1, p0, Lcom/venter/hopweb/w/HButton;->descriptionTv:Landroid/widget/TextView;

    const v3, -0x777778

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 53
    iget-object p1, p0, Lcom/venter/hopweb/w/HButton;->titleTv:Landroid/widget/TextView;

    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 54
    iget-object p1, p0, Lcom/venter/hopweb/w/HButton;->descriptionTv:Landroid/widget/TextView;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 56
    iget-object p1, p0, Lcom/venter/hopweb/w/HButton;->textLy:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 57
    iget-object p1, p0, Lcom/venter/hopweb/w/HButton;->textLy:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 58
    iget-object p1, p0, Lcom/venter/hopweb/w/HButton;->textLy:Landroid/widget/LinearLayout;

    const/16 v0, 0x13

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 59
    iget-object p1, p0, Lcom/venter/hopweb/w/HButton;->textLy:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/venter/hopweb/w/HButton;->titleTv:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 60
    iget-object p1, p0, Lcom/venter/hopweb/w/HButton;->textLy:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/venter/hopweb/w/HButton;->descriptionTv:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 62
    iget-object p1, p0, Lcom/venter/hopweb/w/HButton;->leftImg:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/HButton;->addView(Landroid/view/View;)V

    .line 63
    iget-object p1, p0, Lcom/venter/hopweb/w/HButton;->textLy:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/HButton;->addView(Landroid/view/View;)V

    return-void
.end method
