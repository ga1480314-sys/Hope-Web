###### Class com.venter.hopweb.w.base.FeedButton (com.venter.hopweb.w.base.FeedButton)
.class public Lcom/venter/hopweb/w/base/FeedButton;
.super Landroid/widget/LinearLayout;
.source "FeedButton.java"


# instance fields
.field public description:I

.field public icon:Landroid/graphics/drawable/Drawable;

.field public iv:Landroid/widget/ImageView;

.field public name:I

.field public tvDescription:Landroid/widget/TextView;

.field public tvTitle:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;IILandroid/graphics/drawable/Drawable;)V
    .registers 16

    .line 38
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 40
    iput-object p4, p0, Lcom/venter/hopweb/w/base/FeedButton;->icon:Landroid/graphics/drawable/Drawable;

    .line 41
    iput p2, p0, Lcom/venter/hopweb/w/base/FeedButton;->name:I

    .line 42
    iput p3, p0, Lcom/venter/hopweb/w/base/FeedButton;->description:I

    .line 44
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/FeedButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 45
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v0, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {p0, v5, v0, v5, v4}, Lcom/venter/hopweb/w/base/FeedButton;->setPadding(IIII)V

    .line 46
    invoke-virtual {p0, v5}, Lcom/venter/hopweb/w/base/FeedButton;->setOrientation(I)V

    const/16 v0, 0x13

    .line 47
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/FeedButton;->setGravity(I)V

    .line 48
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v1, v1}, Lcom/venter/hopweb/u/Utils;->getRippleDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/RippleDrawable;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/venter/hopweb/w/base/FeedButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v4, 0x1

    .line 49
    invoke-virtual {p0, v4}, Lcom/venter/hopweb/w/base/FeedButton;->setClickable(Z)V

    .line 50
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-static {v9, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p0, v6, v7, v8, v9}, Lcom/venter/hopweb/u/Utils;->setMargin(Landroid/view/View;IIII)V

    .line 52
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lcom/venter/hopweb/w/base/FeedButton;->iv:Landroid/widget/ImageView;

    .line 53
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v8

    const/high16 v9, 0x42200000    # 40.0f

    invoke-static {v8, v9}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v10, v9}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 54
    iget-object v6, p0, Lcom/venter/hopweb/w/base/FeedButton;->iv:Landroid/widget/ImageView;

    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 55
    iget-object v6, p0, Lcom/venter/hopweb/w/base/FeedButton;->iv:Landroid/widget/ImageView;

    invoke-virtual {v6, p4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 56
    iget-object p4, p0, Lcom/venter/hopweb/w/base/FeedButton;->iv:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-static {v9, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p4, v6, v7, v8, v9}, Lcom/venter/hopweb/u/Utils;->setMargin(Landroid/view/View;IIII)V

    .line 57
    iget-object p4, p0, Lcom/venter/hopweb/w/base/FeedButton;->iv:Landroid/widget/ImageView;

    invoke-virtual {p0, p4}, Lcom/venter/hopweb/w/base/FeedButton;->addView(Landroid/view/View;)V

    .line 59
    new-instance p4, Landroid/widget/LinearLayout;

    invoke-direct {p4, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 60
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p4, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 61
    invoke-virtual {p4, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 62
    invoke-virtual {p4, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 63
    invoke-static {p1, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p4, v0}, Lcom/venter/hopweb/u/Utils;->setPaddings(Landroid/view/View;I)V

    .line 64
    invoke-virtual {p0, p4}, Lcom/venter/hopweb/w/base/FeedButton;->addView(Landroid/view/View;)V

    .line 66
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/venter/hopweb/w/base/FeedButton;->tvTitle:Landroid/widget/TextView;

    const/4 v2, 0x2

    .line 67
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 68
    iget-object v0, p0, Lcom/venter/hopweb/w/base/FeedButton;->tvTitle:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    if-eq p2, v1, :cond_f2

    .line 70
    iget-object v0, p0, Lcom/venter/hopweb/w/base/FeedButton;->tvTitle:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(I)V

    .line 71
    :cond_f2
    iget-object p2, p0, Lcom/venter/hopweb/w/base/FeedButton;->tvTitle:Landroid/widget/TextView;

    const/high16 v0, 0x41800000    # 16.0f

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 72
    iget-object p2, p0, Lcom/venter/hopweb/w/base/FeedButton;->tvTitle:Landroid/widget/TextView;

    const v0, 0x7f0502d9

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 73
    iget-object p2, p0, Lcom/venter/hopweb/w/base/FeedButton;->tvTitle:Landroid/widget/TextView;

    invoke-virtual {p4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 75
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/venter/hopweb/w/base/FeedButton;->tvDescription:Landroid/widget/TextView;

    const/high16 p1, 0x41500000    # 13.0f

    .line 77
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 78
    iget-object p1, p0, Lcom/venter/hopweb/w/base/FeedButton;->tvDescription:Landroid/widget/TextView;

    const p2, -0x777778

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    if-eq p3, v1, :cond_12b

    .line 81
    iget-object p1, p0, Lcom/venter/hopweb/w/base/FeedButton;->tvDescription:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(I)V

    .line 82
    iget-object p1, p0, Lcom/venter/hopweb/w/base/FeedButton;->tvDescription:Landroid/widget/TextView;

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_132

    .line 86
    :cond_12b
    iget-object p1, p0, Lcom/venter/hopweb/w/base/FeedButton;->tvDescription:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 88
    :goto_132
    iget-object p1, p0, Lcom/venter/hopweb/w/base/FeedButton;->tvDescription:Landroid/widget/TextView;

    invoke-virtual {p4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public minimise()V
    .registers 6

    .line 99
    iget-object v0, p0, Lcom/venter/hopweb/w/base/FeedButton;->iv:Landroid/widget/ImageView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {v2, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    iget-object v0, p0, Lcom/venter/hopweb/w/base/FeedButton;->tvDescription:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 101
    iget-object v0, p0, Lcom/venter/hopweb/w/base/FeedButton;->tvTitle:Landroid/widget/TextView;

    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 102
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/FeedButton;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p0, v0, v2, v3, v1}, Lcom/venter/hopweb/w/base/FeedButton;->setPadding(IIII)V

    return-void
.end method

.method public setForegroundColor(I)V
    .registers 3

    .line 92
    iget-object v0, p0, Lcom/venter/hopweb/w/base/FeedButton;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 93
    iget-object v0, p0, Lcom/venter/hopweb/w/base/FeedButton;->tvTitle:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 94
    iget-object v0, p0, Lcom/venter/hopweb/w/base/FeedButton;->tvDescription:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method
