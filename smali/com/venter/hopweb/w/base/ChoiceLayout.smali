###### Class com.venter.hopweb.w.base.ChoiceLayout (com.venter.hopweb.w.base.ChoiceLayout)
.class public Lcom/venter/hopweb/w/base/ChoiceLayout;
.super Landroid/widget/LinearLayout;
.source "ChoiceLayout.java"


# instance fields
.field public Acs:Landroid/widget/Spinner;

.field public Snow:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 24
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x41200000    # 10.0f

    .line 26
    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p0, v1, v2, v3, p1}, Lcom/venter/hopweb/w/base/ChoiceLayout;->setPadding(IIII)V

    .line 27
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/ChoiceLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    .line 28
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/ChoiceLayout;->setOrientation(I)V

    return-void
.end method


# virtual methods
.method public build(ZILjava/lang/String;ILjava/lang/Object;)V
    .registers 11

    .line 33
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ChoiceLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 34
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 35
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ChoiceLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f050032

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 36
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 37
    new-instance v1, Landroid/widget/Spinner;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ChoiceLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/venter/hopweb/w/base/ChoiceLayout;->Acs:Landroid/widget/Spinner;

    .line 38
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4}, Landroid/widget/Spinner;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-ne p4, v2, :cond_41

    const/16 p3, 0x8

    .line 44
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_6e

    :cond_41
    if-nez p3, :cond_4c

    .line 50
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ChoiceLayout;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3, p4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    goto :goto_6b

    .line 54
    :cond_4c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ":"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ChoiceLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 56
    :goto_6b
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_6e
    if-eqz p5, :cond_c7

    .line 60
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ChoiceLayout;->getContext()Landroid/content/Context;

    move-result-object p4

    const v1, 0x7f1000ea

    invoke-virtual {p4, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string/jumbo p4, "|"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    if-nez p1, :cond_93

    const-string p3, ""

    .line 63
    :cond_93
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    check-cast p5, Ljava/lang/String;

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p4, "\\|"

    invoke-virtual {p3, p4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    .line 65
    new-instance p4, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ChoiceLayout;->getContext()Landroid/content/Context;

    move-result-object p5

    const v1, 0x1090008

    invoke-direct {p4, p5, v1, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 68
    iget-object p5, p0, Lcom/venter/hopweb/w/base/ChoiceLayout;->Acs:Landroid/widget/Spinner;

    invoke-virtual {p5, p4}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 69
    iget-object p4, p0, Lcom/venter/hopweb/w/base/ChoiceLayout;->Acs:Landroid/widget/Spinner;

    new-instance p5, Lcom/venter/hopweb/w/base/ChoiceLayout$1;

    invoke-direct {p5, p0, p1, p3}, Lcom/venter/hopweb/w/base/ChoiceLayout$1;-><init>(Lcom/venter/hopweb/w/base/ChoiceLayout;Z[Ljava/lang/String;)V

    invoke-virtual {p4, p5}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 87
    :cond_c7
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/ChoiceLayout;->addView(Landroid/view/View;)V

    .line 88
    iget-object p1, p0, Lcom/venter/hopweb/w/base/ChoiceLayout;->Acs:Landroid/widget/Spinner;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/ChoiceLayout;->addView(Landroid/view/View;)V

    if-ltz p2, :cond_d4

    .line 90
    invoke-virtual {p0, p2}, Lcom/venter/hopweb/w/base/ChoiceLayout;->setId(I)V

    :cond_d4
    return-void
.end method

.method public getText(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 95
    iget-object v0, p0, Lcom/venter/hopweb/w/base/ChoiceLayout;->Snow:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return-object p1

    :cond_6
    const-string v1, "$"

    .line 98
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class com.venter.hopweb.w.base.ChoiceLayout.AnonymousClass1 (com.venter.hopweb.w.base.ChoiceLayout$1)
.class Lcom/venter/hopweb/w/base/ChoiceLayout$1;
.super Ljava/lang/Object;
.source "ChoiceLayout.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/w/base/ChoiceLayout;->build(ZILjava/lang/String;ILjava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/w/base/ChoiceLayout;

.field final synthetic val$IsDefault:Z

.field final synthetic val$Sa:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/w/base/ChoiceLayout;Z[Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 69
    iput-object p1, p0, Lcom/venter/hopweb/w/base/ChoiceLayout$1;->this$0:Lcom/venter/hopweb/w/base/ChoiceLayout;

    iput-boolean p2, p0, Lcom/venter/hopweb/w/base/ChoiceLayout$1;->val$IsDefault:Z

    iput-object p3, p0, Lcom/venter/hopweb/w/base/ChoiceLayout$1;->val$Sa:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    if-nez p3, :cond_c

    .line 74
    iget-boolean p1, p0, Lcom/venter/hopweb/w/base/ChoiceLayout$1;->val$IsDefault:Z

    if-eqz p1, :cond_c

    .line 75
    iget-object p1, p0, Lcom/venter/hopweb/w/base/ChoiceLayout$1;->this$0:Lcom/venter/hopweb/w/base/ChoiceLayout;

    const/4 p2, 0x0

    iput-object p2, p1, Lcom/venter/hopweb/w/base/ChoiceLayout;->Snow:Ljava/lang/String;

    goto :goto_14

    .line 77
    :cond_c
    iget-object p1, p0, Lcom/venter/hopweb/w/base/ChoiceLayout$1;->this$0:Lcom/venter/hopweb/w/base/ChoiceLayout;

    iget-object p2, p0, Lcom/venter/hopweb/w/base/ChoiceLayout$1;->val$Sa:[Ljava/lang/String;

    aget-object p2, p2, p3

    iput-object p2, p1, Lcom/venter/hopweb/w/base/ChoiceLayout;->Snow:Ljava/lang/String;

    :goto_14
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    .line 82
    iget-object p1, p0, Lcom/venter/hopweb/w/base/ChoiceLayout$1;->this$0:Lcom/venter/hopweb/w/base/ChoiceLayout;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/venter/hopweb/w/base/ChoiceLayout;->Snow:Ljava/lang/String;

    return-void
.end method
