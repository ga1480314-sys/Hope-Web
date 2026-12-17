###### Class com.venter.hopweb.w.base.ColorLayout (com.venter.hopweb.w.base.ColorLayout)
.class public Lcom/venter/hopweb/w/base/ColorLayout;
.super Landroid/widget/LinearLayout;
.source "ColorLayout.java"


# instance fields
.field public Acet:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 29
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x41200000    # 10.0f

    .line 31
    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p0, v1, v2, v3, p1}, Lcom/venter/hopweb/w/base/ColorLayout;->setPadding(IIII)V

    .line 32
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/ColorLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    .line 33
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/ColorLayout;->setOrientation(I)V

    return-void
.end method


# virtual methods
.method public build(ILjava/lang/String;ILjava/lang/Object;)V
    .registers 14

    .line 38
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ColorLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 39
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 40
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ColorLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f050032

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 41
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 43
    new-instance v1, Landroid/widget/EditText;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ColorLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/venter/hopweb/w/base/ColorLayout;->Acet:Landroid/widget/EditText;

    .line 44
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v3, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 45
    new-instance v1, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ColorLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 46
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ColorLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/venter/hopweb/w/base/ColorLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getTextSize()F

    move-result v4

    invoke-static {v3, v4}, Lcom/venter/hopweb/u/Utils;->px2sp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x2

    invoke-virtual {v1, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 47
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ColorLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f0502d9

    invoke-static {v3, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v3, "#"

    .line 48
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 49
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ColorLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 50
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 51
    new-instance v2, Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ColorLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v2, v5}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 52
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ColorLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    const v6, 0x7f070135

    invoke-static {v5, v6}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 53
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ColorLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    const/high16 v7, 0x42300000    # 44.0f

    invoke-static {v6, v7}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ColorLayout;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v7}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 54
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ColorLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    const v6, 0x7f070096

    invoke-static {v5, v6}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    .line 55
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ColorLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v5, v4}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 56
    invoke-virtual {v2, v5}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 58
    new-instance v4, Lcom/venter/hopweb/w/base/ColorLayout$1;

    invoke-direct {v4, p0}, Lcom/venter/hopweb/w/base/ColorLayout$1;-><init>(Lcom/venter/hopweb/w/base/ColorLayout;)V

    invoke-virtual {v2, v4}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    iget-object v4, p0, Lcom/venter/hopweb/w/base/ColorLayout;->Acet:Landroid/widget/EditText;

    const-string v5, "1234567890ABCDEFabcdef"

    invoke-static {v5}, Landroid/text/method/DigitsKeyListener;->getInstance(Ljava/lang/String;)Landroid/text/method/DigitsKeyListener;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setKeyListener(Landroid/text/method/KeyListener;)V

    .line 76
    iget-object v4, p0, Lcom/venter/hopweb/w/base/ColorLayout;->Acet:Landroid/widget/EditText;

    const/4 v5, 0x1

    new-array v5, v5, [Landroid/text/InputFilter;

    new-instance v6, Landroid/text/InputFilter$LengthFilter;

    const/4 v7, 0x6

    invoke-direct {v6, v7}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 78
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 79
    iget-object v1, p0, Lcom/venter/hopweb/w/base/ColorLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 80
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-nez p2, :cond_ff

    .line 85
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ColorLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_11e

    .line 89
    :cond_ff
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, ":"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ColorLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 91
    :goto_11e
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p4, :cond_136

    .line 94
    iget-object p2, p0, Lcom/venter/hopweb/w/base/ColorLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ColorLayout;->getContext()Landroid/content/Context;

    move-result-object p3

    check-cast p4, Ljava/lang/Integer;

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 97
    :cond_136
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/ColorLayout;->addView(Landroid/view/View;)V

    .line 98
    invoke-virtual {p0, v3}, Lcom/venter/hopweb/w/base/ColorLayout;->addView(Landroid/view/View;)V

    if-ltz p1, :cond_141

    .line 100
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/ColorLayout;->setId(I)V

    :cond_141
    return-void
.end method

.method public getText(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 105
    iget-object v0, p0, Lcom/venter/hopweb/w/base/ColorLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 p1, 0x0

    return-object p1

    .line 111
    :cond_14
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/venter/hopweb/w/base/ColorLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "$"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class com.venter.hopweb.w.base.ColorLayout.AnonymousClass1 (com.venter.hopweb.w.base.ColorLayout$1)
.class Lcom/venter/hopweb/w/base/ColorLayout$1;
.super Ljava/lang/Object;
.source "ColorLayout.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/w/base/ColorLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/w/base/ColorLayout;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/w/base/ColorLayout;)V
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/venter/hopweb/w/base/ColorLayout$1;->this$0:Lcom/venter/hopweb/w/base/ColorLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const-string p1, "#"

    .line 65
    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/venter/hopweb/w/base/ColorLayout$1;->this$0:Lcom/venter/hopweb/w/base/ColorLayout;

    iget-object p1, p1, Lcom/venter/hopweb/w/base/ColorLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/add/ChooseColor;->convertToRGB(IZ)Ljava/lang/String;

    move-result-object p1
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_24} :catch_25

    goto :goto_27

    :catch_25
    const-string p1, "#000000"

    .line 71
    :goto_27
    new-instance v0, Lcom/venter/hopweb/u/add/ChooseColor;

    invoke-direct {v0}, Lcom/venter/hopweb/u/add/ChooseColor;-><init>()V

    invoke-virtual {v0}, Lcom/venter/hopweb/u/add/ChooseColor;->noWell()Lcom/venter/hopweb/u/add/ChooseColor;

    move-result-object v0

    iget-object v1, p0, Lcom/venter/hopweb/w/base/ColorLayout$1;->this$0:Lcom/venter/hopweb/w/base/ColorLayout;

    invoke-virtual {v1}, Lcom/venter/hopweb/w/base/ColorLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/venter/hopweb/w/base/ColorLayout$1;->this$0:Lcom/venter/hopweb/w/base/ColorLayout;

    iget-object v2, v2, Lcom/venter/hopweb/w/base/ColorLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v0, v1, p1, v2}, Lcom/venter/hopweb/u/add/ChooseColor;->choose(Landroid/content/Context;Ljava/lang/String;Landroid/widget/EditText;)V

    return-void
.end method
