###### Class com.venter.hopweb.u.add.AddCSS (com.venter.hopweb.u.add.AddCSS)
.class public Lcom/venter/hopweb/u/add/AddCSS;
.super Ljava/lang/Object;
.source "AddCSS.java"


# instance fields
.field Eo:Lcom/venter/hopweb/w/Editor;

.field Ly:Landroid/widget/LinearLayout;

.field ctx:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/venter/hopweb/w/Editor;)V
    .registers 12

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/venter/hopweb/u/add/AddCSS;->ctx:Landroid/content/Context;

    .line 26
    iput-object p2, p0, Lcom/venter/hopweb/u/add/AddCSS;->Eo:Lcom/venter/hopweb/w/Editor;

    .line 28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v1, 0x7f100158

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "CSS"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 30
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 31
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 32
    new-instance v4, Landroid/widget/RelativeLayout;

    invoke-direct {v4, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 33
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 34
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/venter/hopweb/u/add/AddCSS;->Ly:Landroid/widget/LinearLayout;

    .line 35
    new-instance v8, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v8, v6, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 36
    iget-object v5, p0, Lcom/venter/hopweb/u/add/AddCSS;->Ly:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 37
    iget-object v5, p0, Lcom/venter/hopweb/u/add/AddCSS;->Ly:Landroid/widget/LinearLayout;

    const/16 v6, 0x1e

    invoke-virtual {v5, v6, v6, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 38
    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 39
    iget-object v5, p0, Lcom/venter/hopweb/u/add/AddCSS;->Ly:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 41
    new-instance v4, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-direct {v4, p1}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    const-string v6, "Selector"

    const v7, 0x7f100029

    const/4 v8, 0x0

    .line 42
    invoke-virtual {v4, v5, v6, v7, v8}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 43
    iget-object v5, p0, Lcom/venter/hopweb/u/add/AddCSS;->Ly:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 44
    new-instance v5, Lcom/venter/hopweb/w/base/StyleLayout;

    invoke-direct {v5, p1}, Lcom/venter/hopweb/w/base/StyleLayout;-><init>(Landroid/content/Context;)V

    const-string v6, "Style"

    const v7, 0x7f10025a

    .line 45
    invoke-virtual {v5, v3, v6, v7, v8}, Lcom/venter/hopweb/w/base/StyleLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 46
    iget-object v3, p0, Lcom/venter/hopweb/u/add/AddCSS;->Ly:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 48
    new-instance v3, Lcom/venter/hopweb/w/Dl;

    invoke-direct {v3, p1}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 49
    iget-object p1, v3, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 50
    iget-object p1, v3, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 51
    iget-object p1, v3, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    new-instance v0, Lcom/venter/hopweb/u/add/AddCSS$1;

    invoke-direct {v0, p0, v4, v5, p2}, Lcom/venter/hopweb/u/add/AddCSS$1;-><init>(Lcom/venter/hopweb/u/add/AddCSS;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/StyleLayout;Lcom/venter/hopweb/w/Editor;)V

    invoke-virtual {p1, v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 71
    invoke-virtual {v3}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

###### Class com.venter.hopweb.u.add.AddCSS.AnonymousClass1 (com.venter.hopweb.u.add.AddCSS$1)
.class Lcom/venter/hopweb/u/add/AddCSS$1;
.super Ljava/lang/Object;
.source "AddCSS.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/u/add/AddCSS;-><init>(Landroid/content/Context;Lcom/venter/hopweb/w/Editor;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/u/add/AddCSS;

.field final synthetic val$Eo:Lcom/venter/hopweb/w/Editor;

.field final synthetic val$Sl:Lcom/venter/hopweb/w/base/StyleLayout;

.field final synthetic val$Tl:Lcom/venter/hopweb/w/base/TextLayout;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/u/add/AddCSS;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/StyleLayout;Lcom/venter/hopweb/w/Editor;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 51
    iput-object p1, p0, Lcom/venter/hopweb/u/add/AddCSS$1;->this$0:Lcom/venter/hopweb/u/add/AddCSS;

    iput-object p2, p0, Lcom/venter/hopweb/u/add/AddCSS$1;->val$Tl:Lcom/venter/hopweb/w/base/TextLayout;

    iput-object p3, p0, Lcom/venter/hopweb/u/add/AddCSS$1;->val$Sl:Lcom/venter/hopweb/w/base/StyleLayout;

    iput-object p4, p0, Lcom/venter/hopweb/u/add/AddCSS$1;->val$Eo:Lcom/venter/hopweb/w/Editor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 55
    iget-object p1, p0, Lcom/venter/hopweb/u/add/AddCSS$1;->val$Tl:Lcom/venter/hopweb/w/base/TextLayout;

    const-string p2, "$"

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/w/base/TextLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_44

    iget-object p1, p0, Lcom/venter/hopweb/u/add/AddCSS$1;->val$Sl:Lcom/venter/hopweb/w/base/StyleLayout;

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/w/base/StyleLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_13

    goto :goto_44

    .line 61
    :cond_13
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 62
    iget-object p2, p0, Lcom/venter/hopweb/u/add/AddCSS$1;->val$Tl:Lcom/venter/hopweb/w/base/TextLayout;

    const-string v0, "$\n"

    invoke-virtual {p2, v0}, Lcom/venter/hopweb/w/base/TextLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p2, "{\n"

    .line 63
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    iget-object p2, p0, Lcom/venter/hopweb/u/add/AddCSS$1;->val$Sl:Lcom/venter/hopweb/w/base/StyleLayout;

    const-string v0, "    $\n"

    invoke-virtual {p2, v0}, Lcom/venter/hopweb/w/base/StyleLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p2, "}\n"

    .line 65
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    iget-object p2, p0, Lcom/venter/hopweb/u/add/AddCSS$1;->val$Eo:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/venter/hopweb/w/Editor;->insert(Ljava/lang/String;)V

    goto :goto_4c

    .line 57
    :cond_44
    :goto_44
    sget-object p1, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    const p2, 0x7f100067

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/EditorActivity;->toast(I)V

    :goto_4c
    return-void
.end method
