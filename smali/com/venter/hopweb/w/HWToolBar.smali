###### Class com.venter.hopweb.w.HWToolBar (com.venter.hopweb.w.HWToolBar)
.class public Lcom/venter/hopweb/w/HWToolBar;
.super Landroidx/appcompat/widget/Toolbar;
.source "HWToolBar.java"


# instance fields
.field imageView:Landroid/widget/ImageView;

.field isSetLogo:Z

.field progressBar:Landroid/widget/ProgressBar;

.field subTextView:Landroid/widget/TextView;

.field textView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 18
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/Toolbar;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 38
    iput-boolean p1, p0, Lcom/venter/hopweb/w/HWToolBar;->isSetLogo:Z

    .line 19
    invoke-direct {p0}, Lcom/venter/hopweb/w/HWToolBar;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 24
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/Toolbar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 38
    iput-boolean p1, p0, Lcom/venter/hopweb/w/HWToolBar;->isSetLogo:Z

    .line 25
    invoke-direct {p0}, Lcom/venter/hopweb/w/HWToolBar;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 30
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/Toolbar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 38
    iput-boolean p1, p0, Lcom/venter/hopweb/w/HWToolBar;->isSetLogo:Z

    .line 31
    invoke-direct {p0}, Lcom/venter/hopweb/w/HWToolBar;->init()V

    return-void
.end method

.method private init()V
    .registers 9

    .line 42
    new-instance v0, Landroid/widget/ProgressBar;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    const v3, 0x1010077

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v0, p0, Lcom/venter/hopweb/w/HWToolBar;->progressBar:Landroid/widget/ProgressBar;

    .line 43
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-static {v2, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v1, v2, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 44
    iget-object v0, p0, Lcom/venter/hopweb/w/HWToolBar;->progressBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 45
    iget-object v0, p0, Lcom/venter/hopweb/w/HWToolBar;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v2, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v2, v5, v6, v7}, Lcom/venter/hopweb/u/Utils;->setMargin(Landroid/view/View;IIII)V

    .line 46
    iget-object v0, p0, Lcom/venter/hopweb/w/HWToolBar;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/HWToolBar;->addView(Landroid/view/View;)V

    .line 48
    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/venter/hopweb/w/HWToolBar;->imageView:Landroid/widget/ImageView;

    .line 49
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v5, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 50
    iget-object v0, p0, Lcom/venter/hopweb/w/HWToolBar;->imageView:Landroid/widget/ImageView;

    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 51
    iget-object v0, p0, Lcom/venter/hopweb/w/HWToolBar;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 52
    iget-object v0, p0, Lcom/venter/hopweb/w/HWToolBar;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v2, v3, v5, v6}, Lcom/venter/hopweb/u/Utils;->setMargin(Landroid/view/View;IIII)V

    .line 53
    iget-object v0, p0, Lcom/venter/hopweb/w/HWToolBar;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/HWToolBar;->addView(Landroid/view/View;)V

    .line 55
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const v2, 0x800013

    .line 56
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v2, 0x1

    .line 57
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 58
    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 60
    new-instance v3, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/venter/hopweb/w/HWToolBar;->textView:Landroid/widget/TextView;

    .line 61
    sget-object v4, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget v4, v4, Lcom/venter/hopweb/u/Vers;->largeSize:F

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 62
    iget-object v3, p0, Lcom/venter/hopweb/w/HWToolBar;->textView:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f05001c

    invoke-static {v4, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 63
    iget-object v3, p0, Lcom/venter/hopweb/w/HWToolBar;->textView:Landroid/widget/TextView;

    invoke-static {v2}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 64
    iget-object v3, p0, Lcom/venter/hopweb/w/HWToolBar;->textView:Landroid/widget/TextView;

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 65
    iget-object v3, p0, Lcom/venter/hopweb/w/HWToolBar;->textView:Landroid/widget/TextView;

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 66
    iget-object v3, p0, Lcom/venter/hopweb/w/HWToolBar;->textView:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 68
    new-instance v3, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/venter/hopweb/w/HWToolBar;->subTextView:Landroid/widget/TextView;

    .line 69
    sget-object v4, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget v4, v4, Lcom/venter/hopweb/u/Vers;->smallSize:F

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 70
    iget-object v3, p0, Lcom/venter/hopweb/w/HWToolBar;->subTextView:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/HWToolBar;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f0502ea

    invoke-static {v4, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 71
    iget-object v3, p0, Lcom/venter/hopweb/w/HWToolBar;->subTextView:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 72
    iget-object v2, p0, Lcom/venter/hopweb/w/HWToolBar;->subTextView:Landroid/widget/TextView;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 73
    iget-object v2, p0, Lcom/venter/hopweb/w/HWToolBar;->subTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 74
    iget-object v2, p0, Lcom/venter/hopweb/w/HWToolBar;->subTextView:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 76
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/HWToolBar;->addView(Landroid/view/View;)V

    const-string v0, ""

    .line 78
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/HWToolBar;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public controlProgressBar(Z)V
    .registers 6

    .line 118
    iget-boolean v0, p0, Lcom/venter/hopweb/w/HWToolBar;->isSetLogo:Z

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_11

    .line 119
    iget-object v0, p0, Lcom/venter/hopweb/w/HWToolBar;->imageView:Landroid/widget/ImageView;

    if-eqz p1, :cond_d

    move v3, v2

    goto :goto_e

    :cond_d
    move v3, v1

    :goto_e
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 120
    :cond_11
    iget-object v0, p0, Lcom/venter/hopweb/w/HWToolBar;->progressBar:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_16

    goto :goto_17

    :cond_16
    move v1, v2

    :goto_17
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method public setLogo(Landroid/graphics/drawable/Drawable;)V
    .registers 5

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-nez p1, :cond_d

    .line 86
    iget-object p1, p0, Lcom/venter/hopweb/w/HWToolBar;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 87
    iput-boolean v1, p0, Lcom/venter/hopweb/w/HWToolBar;->isSetLogo:Z

    goto :goto_27

    .line 91
    :cond_d
    iget-object v2, p0, Lcom/venter/hopweb/w/HWToolBar;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 92
    iget-object v1, p0, Lcom/venter/hopweb/w/HWToolBar;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x1

    .line 93
    iput-boolean p1, p0, Lcom/venter/hopweb/w/HWToolBar;->isSetLogo:Z

    .line 94
    iget-object p1, p0, Lcom/venter/hopweb/w/HWToolBar;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1}, Landroid/widget/ProgressBar;->getVisibility()I

    move-result p1

    if-nez p1, :cond_27

    .line 95
    iget-object p1, p0, Lcom/venter/hopweb/w/HWToolBar;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_27
    :goto_27
    return-void
.end method

.method public setSubtitle(Ljava/lang/CharSequence;)V
    .registers 3

    if-nez p1, :cond_a

    .line 108
    iget-object p1, p0, Lcom/venter/hopweb/w/HWToolBar;->subTextView:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_15

    .line 111
    :cond_a
    iget-object v0, p0, Lcom/venter/hopweb/w/HWToolBar;->subTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 112
    iget-object p1, p0, Lcom/venter/hopweb/w/HWToolBar;->subTextView:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_15
    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .registers 3

    .line 102
    iget-object v0, p0, Lcom/venter/hopweb/w/HWToolBar;->textView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
