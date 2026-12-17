###### Class com.venter.hopweb.w.base.StyleLayout (com.venter.hopweb.w.base.StyleLayout)
.class public Lcom/venter/hopweb/w/base/StyleLayout;
.super Landroid/widget/LinearLayout;
.source "StyleLayout.java"


# instance fields
.field public Acet:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 23
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x41200000    # 10.0f

    .line 25
    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p0, v1, v2, v3, p1}, Lcom/venter/hopweb/w/base/StyleLayout;->setPadding(IIII)V

    .line 26
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/StyleLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    .line 27
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/StyleLayout;->setOrientation(I)V

    return-void
.end method


# virtual methods
.method public build(ILjava/lang/String;ILjava/lang/Object;)V
    .registers 13

    .line 32
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/StyleLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 33
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 34
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/StyleLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f050032

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 35
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 36
    new-instance v1, Landroid/widget/EditText;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/StyleLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/venter/hopweb/w/base/StyleLayout;->Acet:Landroid/widget/EditText;

    .line 37
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v3, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 38
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/StyleLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 39
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 40
    new-instance v3, Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/StyleLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 41
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/StyleLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f070135

    invoke-static {v4, v5}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 42
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/StyleLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v6, 0x42300000    # 44.0f

    invoke-static {v5, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/StyleLayout;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 43
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/StyleLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f07007b

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 44
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/StyleLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    const v7, 0x7f05001c

    invoke-static {v6, v7}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 45
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/StyleLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 47
    new-instance v4, Lcom/venter/hopweb/w/base/StyleLayout$1;

    invoke-direct {v4, p0}, Lcom/venter/hopweb/w/base/StyleLayout$1;-><init>(Lcom/venter/hopweb/w/base/StyleLayout;)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 55
    iget-object v4, p0, Lcom/venter/hopweb/w/base/StyleLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 56
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-ne p3, v2, :cond_b9

    const/16 p2, 0x8

    .line 61
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_e6

    :cond_b9
    if-nez p2, :cond_c4

    .line 67
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/StyleLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_e3

    .line 71
    :cond_c4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, ":"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/StyleLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 73
    :goto_e3
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_e6
    if-eqz p4, :cond_fb

    .line 78
    iget-object p2, p0, Lcom/venter/hopweb/w/base/StyleLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/StyleLayout;->getContext()Landroid/content/Context;

    move-result-object p3

    check-cast p4, Ljava/lang/Integer;

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 81
    :cond_fb
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/StyleLayout;->addView(Landroid/view/View;)V

    .line 82
    invoke-virtual {p0, v1}, Lcom/venter/hopweb/w/base/StyleLayout;->addView(Landroid/view/View;)V

    if-ltz p1, :cond_106

    .line 84
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/StyleLayout;->setId(I)V

    :cond_106
    return-void
.end method

.method public getText(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 89
    iget-object v0, p0, Lcom/venter/hopweb/w/base/StyleLayout;->Acet:Landroid/widget/EditText;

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

    .line 95
    :cond_14
    iget-object v0, p0, Lcom/venter/hopweb/w/base/StyleLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "$"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class com.venter.hopweb.w.base.StyleLayout.AnonymousClass1 (com.venter.hopweb.w.base.StyleLayout$1)
.class Lcom/venter/hopweb/w/base/StyleLayout$1;
.super Ljava/lang/Object;
.source "StyleLayout.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/w/base/StyleLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/w/base/StyleLayout;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/w/base/StyleLayout;)V
    .registers 2

    .line 47
    iput-object p1, p0, Lcom/venter/hopweb/w/base/StyleLayout$1;->this$0:Lcom/venter/hopweb/w/base/StyleLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 51
    new-instance p1, Lcom/venter/hopweb/u/add/AddStyle;

    invoke-direct {p1}, Lcom/venter/hopweb/u/add/AddStyle;-><init>()V

    iget-object v0, p0, Lcom/venter/hopweb/w/base/StyleLayout$1;->this$0:Lcom/venter/hopweb/w/base/StyleLayout;

    invoke-virtual {v0}, Lcom/venter/hopweb/w/base/StyleLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/venter/hopweb/w/base/StyleLayout$1;->this$0:Lcom/venter/hopweb/w/base/StyleLayout;

    iget-object v1, v1, Lcom/venter/hopweb/w/base/StyleLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {p1, v0, v1}, Lcom/venter/hopweb/u/add/AddStyle;->add(Landroid/content/Context;Landroid/widget/EditText;)V

    return-void
.end method
