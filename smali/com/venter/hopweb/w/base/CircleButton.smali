###### Class com.venter.hopweb.w.base.CircleButton (com.venter.hopweb.w.base.CircleButton)
.class public Lcom/venter/hopweb/w/base/CircleButton;
.super Landroid/widget/RelativeLayout;
.source "CircleButton.java"


# instance fields
.field ctx:Landroid/content/Context;

.field drawable:Landroid/graphics/drawable/Drawable;

.field imageView:Landroid/widget/ImageView;

.field isImportantBtn:Z

.field text:Ljava/lang/String;

.field textView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Z)V
    .registers 5

    .line 20
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 21
    iput-object p1, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    .line 22
    iput-object p2, p0, Lcom/venter/hopweb/w/base/CircleButton;->drawable:Landroid/graphics/drawable/Drawable;

    .line 23
    iput-object p3, p0, Lcom/venter/hopweb/w/base/CircleButton;->text:Ljava/lang/String;

    .line 24
    iput-boolean p4, p0, Lcom/venter/hopweb/w/base/CircleButton;->isImportantBtn:Z

    .line 25
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/CircleButton;->barMode()V

    return-void
.end method


# virtual methods
.method public barMode()V
    .registers 9

    .line 30
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/CircleButton;->removeAllViews()V

    .line 33
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->imageView:Landroid/widget/ImageView;

    .line 34
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->drawable:Landroid/graphics/drawable/Drawable;

    iget-boolean v1, p0, Lcom/venter/hopweb/w/base/CircleButton;->isImportantBtn:Z

    const v2, 0x7f0502d9

    const/4 v3, -0x1

    if-eqz v1, :cond_18

    move v1, v3

    goto :goto_20

    :cond_18
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/CircleButton;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v2}, Lcom/venter/hopweb/u/Utils;->getColor(Landroid/content/Context;I)I

    move-result v1

    :goto_20
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 35
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->imageView:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/venter/hopweb/w/base/CircleButton;->drawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 36
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v1, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-static {v1, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    iget-object v5, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v5, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v0, v1, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/4 v1, 0x5

    .line 37
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 38
    iget-object v1, p0, Lcom/venter/hopweb/w/base/CircleButton;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 39
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->imageView:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 40
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->imageView:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    const/high16 v5, 0x41700000    # 15.0f

    invoke-static {v1, v5}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    const/4 v6, 0x0

    invoke-static {v0, v6, v6, v1, v6}, Lcom/venter/hopweb/u/Utils;->setMargin(Landroid/view/View;IIII)V

    .line 42
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->textView:Landroid/widget/TextView;

    .line 43
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v1, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v1, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v0, v3, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 44
    iget-object v1, p0, Lcom/venter/hopweb/w/base/CircleButton;->textView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 45
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->textView:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/venter/hopweb/w/base/CircleButton;->isImportantBtn:Z

    if-eqz v1, :cond_83

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/CircleButton;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v3}, Lcom/venter/hopweb/u/Utils;->getColor(Landroid/content/Context;I)I

    move-result v1

    goto :goto_8b

    :cond_83
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/CircleButton;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v2}, Lcom/venter/hopweb/u/Utils;->getColor(Landroid/content/Context;I)I

    move-result v1

    :goto_8b
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 46
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->textView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/venter/hopweb/w/base/CircleButton;->text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->textView:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-static {v1}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 48
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->textView:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 49
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->textView:Landroid/widget/TextView;

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 50
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->textView:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    const/high16 v4, 0x420c0000    # 35.0f

    invoke-static {v2, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    iget-object v7, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v7, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v2, v6, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 52
    iget-boolean v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->isImportantBtn:Z

    if-eqz v0, :cond_ca

    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    const v2, 0x7f070092

    goto :goto_cf

    :cond_ca
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    const v2, 0x7f070090

    :goto_cf
    invoke-virtual {v0, v2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/CircleButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 53
    invoke-virtual {p0, v1}, Lcom/venter/hopweb/w/base/CircleButton;->setGravity(I)V

    .line 54
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/CircleButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 55
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v0, v5}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iget-object v1, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v1, v5}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    iget-object v2, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v2, v5}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    iget-object v3, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v3, v5}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/venter/hopweb/w/base/CircleButton;->setPadding(IIII)V

    .line 56
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v0, v5}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iget-object v1, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v1, v5}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    iget-object v2, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v2, v5}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    iget-object v3, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v3, v5}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v0, v1, v2, v3}, Lcom/venter/hopweb/u/Utils;->setMargin(Landroid/view/View;IIII)V

    .line 58
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/CircleButton;->addView(Landroid/view/View;)V

    .line 59
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->textView:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/CircleButton;->addView(Landroid/view/View;)V

    return-void
.end method

.method public circleMode()V
    .registers 6

    .line 63
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/CircleButton;->removeAllViews()V

    .line 66
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->imageView:Landroid/widget/ImageView;

    .line 67
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->drawable:Landroid/graphics/drawable/Drawable;

    iget-boolean v1, p0, Lcom/venter/hopweb/w/base/CircleButton;->isImportantBtn:Z

    if-eqz v1, :cond_18

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/CircleButton;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, -0x1

    goto :goto_1f

    :cond_18
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/CircleButton;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0502d9

    :goto_1f
    invoke-static {v1, v2}, Lcom/venter/hopweb/u/Utils;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 68
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->imageView:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/venter/hopweb/w/base/CircleButton;->drawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 69
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v1, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-static {v1, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    iget-object v3, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v3, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 70
    iget-object v1, p0, Lcom/venter/hopweb/w/base/CircleButton;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->imageView:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 73
    iget-boolean v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->isImportantBtn:Z

    if-eqz v0, :cond_56

    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    const v1, 0x7f070092

    goto :goto_5b

    :cond_56
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    const v1, 0x7f070090

    :goto_5b
    invoke-virtual {v0, v1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/CircleButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v0, 0x11

    .line 74
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/CircleButton;->setGravity(I)V

    .line 75
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/CircleButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    const/high16 v1, 0x41700000    # 15.0f

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iget-object v2, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    iget-object v3, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v3, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    iget-object v4, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v4, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {p0, v0, v2, v3, v4}, Lcom/venter/hopweb/w/base/CircleButton;->setPadding(IIII)V

    .line 77
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iget-object v2, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    iget-object v3, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v3, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    iget-object v4, p0, Lcom/venter/hopweb/w/base/CircleButton;->ctx:Landroid/content/Context;

    invoke-static {v4, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v0, v2, v3, v1}, Lcom/venter/hopweb/u/Utils;->setMargin(Landroid/view/View;IIII)V

    .line 79
    iget-object v0, p0, Lcom/venter/hopweb/w/base/CircleButton;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/CircleButton;->addView(Landroid/view/View;)V

    return-void
.end method
