###### Class com.venter.hopweb.w.ProgressDialog (com.venter.hopweb.w.ProgressDialog)
.class public Lcom/venter/hopweb/w/ProgressDialog;
.super Ljava/lang/Object;
.source "ProgressDialog.java"


# instance fields
.field private ad:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 9

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x11

    .line 22
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 23
    new-instance v2, Landroid/widget/ProgressBar;

    const/4 v3, 0x0

    const v4, 0x1010077

    invoke-direct {v2, p1, v3, v4}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 24
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v4, 0x7f10027d

    .line 25
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    const v4, 0x7f05001c

    .line 26
    invoke-static {p1, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 27
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 28
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 29
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 30
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 31
    invoke-static {p1, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p1, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p1, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p1, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 33
    new-instance v1, Lcom/venter/hopweb/w/Dl;

    invoke-direct {v1, p1}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 34
    iget-object p1, v1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    .line 35
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const/4 v0, 0x0

    .line 36
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/venter/hopweb/w/ProgressDialog$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/venter/hopweb/w/ProgressDialog$$ExternalSyntheticLambda0;-><init>()V

    const v2, 0x7f100134

    .line 37
    invoke-virtual {p1, v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 40
    invoke-virtual {v1}, Lcom/venter/hopweb/w/Dl;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/venter/hopweb/w/ProgressDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method static synthetic lambda$new$0(Landroid/content/DialogInterface;I)V
    .registers 2

    .line 38
    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method


# virtual methods
.method public Show(Z)V
    .registers 4

    .line 44
    iget-object v0, p0, Lcom/venter/hopweb/w/ProgressDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->show()V

    .line 45
    iget-object v0, p0, Lcom/venter/hopweb/w/ProgressDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    if-eqz p1, :cond_10

    const/4 p1, 0x0

    goto :goto_12

    :cond_10
    const/16 p1, 0x8

    :goto_12
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method public dismiss()V
    .registers 2

    .line 49
    invoke-virtual {p0}, Lcom/venter/hopweb/w/ProgressDialog;->isShowing()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 50
    iget-object v0, p0, Lcom/venter/hopweb/w/ProgressDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    :cond_f
    return-void
.end method

.method public isShowing()Ljava/lang/Boolean;
    .registers 2

    .line 55
    iget-object v0, p0, Lcom/venter/hopweb/w/ProgressDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->isShowing()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

###### Class com.venter.hopweb.w.ProgressDialog$$ExternalSyntheticLambda0 (com.venter.hopweb.w.ProgressDialog$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/w/ProgressDialog$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-static {p1, p2}, Lcom/venter/hopweb/w/ProgressDialog;->lambda$new$0(Landroid/content/DialogInterface;I)V

    return-void
.end method
