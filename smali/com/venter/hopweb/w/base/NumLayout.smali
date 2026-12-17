###### Class com.venter.hopweb.w.base.NumLayout (com.venter.hopweb.w.base.NumLayout)
.class public Lcom/venter/hopweb/w/base/NumLayout;
.super Landroid/widget/LinearLayout;
.source "NumLayout.java"


# instance fields
.field public Acet:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 20
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x41200000    # 10.0f

    .line 22
    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p0, v1, v2, v3, p1}, Lcom/venter/hopweb/w/base/NumLayout;->setPadding(IIII)V

    .line 23
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/NumLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    .line 24
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/NumLayout;->setOrientation(I)V

    return-void
.end method


# virtual methods
.method public build(ZILjava/lang/String;ILjava/lang/Object;)V
    .registers 11

    .line 29
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/NumLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 30
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 31
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/NumLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f050032

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 32
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 33
    new-instance v1, Landroid/widget/EditText;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/NumLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/venter/hopweb/w/base/NumLayout;->Acet:Landroid/widget/EditText;

    .line 34
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p1, :cond_43

    .line 36
    iget-object p1, p0, Lcom/venter/hopweb/w/base/NumLayout;->Acet:Landroid/widget/EditText;

    const/16 v1, 0x2002

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setInputType(I)V

    goto :goto_49

    .line 38
    :cond_43
    iget-object p1, p0, Lcom/venter/hopweb/w/base/NumLayout;->Acet:Landroid/widget/EditText;

    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setInputType(I)V

    :goto_49
    if-ne p4, v2, :cond_51

    const/16 p1, 0x8

    .line 44
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7e

    :cond_51
    if-nez p3, :cond_5c

    .line 50
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/NumLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, p4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_7b

    .line 54
    :cond_5c
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ":"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/NumLayout;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3, p4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 56
    :goto_7b
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_7e
    if-eqz p5, :cond_93

    .line 60
    iget-object p1, p0, Lcom/venter/hopweb/w/base/NumLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/NumLayout;->getContext()Landroid/content/Context;

    move-result-object p3

    check-cast p5, Ljava/lang/Integer;

    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 63
    :cond_93
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/NumLayout;->addView(Landroid/view/View;)V

    .line 64
    iget-object p1, p0, Lcom/venter/hopweb/w/base/NumLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/NumLayout;->addView(Landroid/view/View;)V

    if-ltz p2, :cond_a0

    .line 66
    invoke-virtual {p0, p2}, Lcom/venter/hopweb/w/base/NumLayout;->setId(I)V

    :cond_a0
    return-void
.end method

.method public getText(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 71
    iget-object v0, p0, Lcom/venter/hopweb/w/base/NumLayout;->Acet:Landroid/widget/EditText;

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

    .line 77
    :cond_14
    iget-object v0, p0, Lcom/venter/hopweb/w/base/NumLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "$"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
