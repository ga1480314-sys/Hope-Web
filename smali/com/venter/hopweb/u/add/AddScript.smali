###### Class com.venter.hopweb.u.add.AddScript (com.venter.hopweb.u.add.AddScript)
.class public Lcom/venter/hopweb/u/add/AddScript;
.super Ljava/lang/Object;
.source "AddScript.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;[[Ljava/lang/Object;)V
    .registers 7

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    array-length v0, p2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    move v2, v1

    .line 15
    :goto_8
    array-length v3, p2

    if-ge v2, v3, :cond_1e

    .line 17
    aget-object v3, p2, v2

    aget-object v3, v3, v1

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 19
    :cond_1e
    new-instance v1, Lcom/venter/hopweb/w/Dl;

    invoke-direct {v1, p1}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 20
    iget-object p1, v1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f100158

    invoke-virtual {p1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 21
    iget-object p1, v1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    new-instance v2, Lcom/venter/hopweb/u/add/AddScript$1;

    invoke-direct {v2, p0, p2}, Lcom/venter/hopweb/u/add/AddScript$1;-><init>(Lcom/venter/hopweb/u/add/AddScript;[[Ljava/lang/Object;)V

    invoke-virtual {p1, v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 28
    invoke-virtual {v1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

###### Class com.venter.hopweb.u.add.AddScript.AnonymousClass1 (com.venter.hopweb.u.add.AddScript$1)
.class Lcom/venter/hopweb/u/add/AddScript$1;
.super Ljava/lang/Object;
.source "AddScript.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/u/add/AddScript;-><init>(Landroid/content/Context;[[Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/u/add/AddScript;

.field final synthetic val$Oa:[[Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/u/add/AddScript;[[Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 21
    iput-object p1, p0, Lcom/venter/hopweb/u/add/AddScript$1;->this$0:Lcom/venter/hopweb/u/add/AddScript;

    iput-object p2, p0, Lcom/venter/hopweb/u/add/AddScript$1;->val$Oa:[[Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 25
    sget-object p1, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    iget-object v0, p0, Lcom/venter/hopweb/u/add/AddScript$1;->val$Oa:[[Ljava/lang/Object;

    aget-object p2, v0, p2

    const/4 v0, 0x1

    aget-object p2, p2, v0

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/w/Editor;->insert(Ljava/lang/String;)V

    return-void
.end method
