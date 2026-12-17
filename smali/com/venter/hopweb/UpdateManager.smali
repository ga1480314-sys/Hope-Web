###### Class com.venter.hopweb.UpdateManager (com.venter.hopweb.UpdateManager)
.class public Lcom/venter/hopweb/UpdateManager;
.super Ljava/lang/Object;
.source "UpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/hopweb/UpdateManager$OnUpdateListener;
    }
.end annotation


# static fields
.field private static url:Ljava/lang/String;

.field private static vers:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$sfgeturl()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/venter/hopweb/UpdateManager;->url:Ljava/lang/String;

    return-object v0
.end method

.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static check(Landroid/content/Context;Lcom/venter/hopweb/UpdateManager$OnUpdateListener;)V
    .registers 3

    const/4 v0, 0x0

    .line 17
    sput-object v0, Lcom/venter/hopweb/UpdateManager;->vers:Ljava/lang/String;

    .line 18
    sput-object v0, Lcom/venter/hopweb/UpdateManager;->url:Ljava/lang/String;

    .line 19
    new-instance v0, Lcom/venter/hopweb/UpdateManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/venter/hopweb/UpdateManager$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Lcom/venter/hopweb/UpdateManager$OnUpdateListener;)V

    .line 53
    new-instance p0, Ljava/lang/Thread;

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static checkForDialog(ZLcom/venter/hopweb/BaseActivity;)V
    .registers 3

    if-eqz p0, :cond_6

    const/4 v0, 0x0

    .line 58
    invoke-static {v0}, Lcom/venter/hopweb/u/Utils;->startWaiting(Z)V

    .line 60
    :cond_6
    new-instance v0, Lcom/venter/hopweb/UpdateManager$1;

    invoke-direct {v0, p1, p0}, Lcom/venter/hopweb/UpdateManager$1;-><init>(Lcom/venter/hopweb/BaseActivity;Z)V

    invoke-static {p1, v0}, Lcom/venter/hopweb/UpdateManager;->check(Landroid/content/Context;Lcom/venter/hopweb/UpdateManager$OnUpdateListener;)V

    return-void
.end method

.method static synthetic lambda$check$0(Landroid/content/Context;Lcom/venter/hopweb/UpdateManager$OnUpdateListener;)V
    .registers 6

    const-string v0, "<andnext>"

    .line 20
    sget-object v1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    invoke-virtual {v1}, Lcom/venter/hopweb/u/Vers;->updateInfUrl()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lcom/venter/hopweb/u/Utils;->getHtmlText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/venter/hopweb/UpdateManager;->vers:Ljava/lang/String;

    .line 21
    sget-object v1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    invoke-virtual {v1}, Lcom/venter/hopweb/u/Vers;->updateUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lcom/venter/hopweb/u/Utils;->getHtmlText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/venter/hopweb/UpdateManager;->url:Ljava/lang/String;

    .line 25
    :try_start_1c
    sget-object v1, Lcom/venter/hopweb/UpdateManager;->vers:Ljava/lang/String;

    if-eqz v1, :cond_51

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_51

    sget-object v1, Lcom/venter/hopweb/UpdateManager;->vers:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_51

    .line 27
    sget-object v1, Lcom/venter/hopweb/UpdateManager;->vers:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 28
    aget-object v1, v0, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    .line 29
    aget-object v2, v0, v2

    const/4 v3, 0x2

    .line 30
    aget-object v0, v0, v3

    .line 31
    invoke-static {p0}, Lcom/venter/hopweb/u/Utils;->getVersionCode(Landroid/content/Context;)I

    move-result p0

    if-le v1, p0, :cond_4d

    .line 35
    invoke-virtual {p1, v1, v2, v0}, Lcom/venter/hopweb/UpdateManager$OnUpdateListener;->onUpdate(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_5a

    .line 39
    :cond_4d
    invoke-virtual {p1}, Lcom/venter/hopweb/UpdateManager$OnUpdateListener;->onNoUpdate()V

    goto :goto_5a

    .line 44
    :cond_51
    new-instance p0, Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    throw p0
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_57} :catch_57

    .line 49
    :catch_57
    invoke-virtual {p1}, Lcom/venter/hopweb/UpdateManager$OnUpdateListener;->onCheckingFailed()V

    :goto_5a
    return-void
.end method

###### Class com.venter.hopweb.UpdateManager.AnonymousClass1 (com.venter.hopweb.UpdateManager$1)
.class Lcom/venter/hopweb/UpdateManager$1;
.super Lcom/venter/hopweb/UpdateManager$OnUpdateListener;
.source "UpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/UpdateManager;->checkForDialog(ZLcom/venter/hopweb/BaseActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Lcom/venter/hopweb/BaseActivity;

.field final synthetic val$isShowToast:Z


# direct methods
.method constructor <init>(Lcom/venter/hopweb/BaseActivity;Z)V
    .registers 3

    .line 60
    iput-object p1, p0, Lcom/venter/hopweb/UpdateManager$1;->val$activity:Lcom/venter/hopweb/BaseActivity;

    iput-boolean p2, p0, Lcom/venter/hopweb/UpdateManager$1;->val$isShowToast:Z

    invoke-direct {p0}, Lcom/venter/hopweb/UpdateManager$OnUpdateListener;-><init>()V

    return-void
.end method

.method static synthetic lambda$onCheckingFailed$3(ZLcom/venter/hopweb/BaseActivity;)V
    .registers 2

    if-eqz p0, :cond_b

    .line 94
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    const p0, 0x7f1000a1

    .line 95
    invoke-virtual {p1, p0}, Lcom/venter/hopweb/BaseActivity;->toast(I)V

    :cond_b
    return-void
.end method

.method static synthetic lambda$onNoUpdate$2(ZLcom/venter/hopweb/BaseActivity;)V
    .registers 2

    if-eqz p0, :cond_b

    .line 83
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    const p0, 0x7f1001e7

    .line 84
    invoke-virtual {p1, p0}, Lcom/venter/hopweb/BaseActivity;->toast(I)V

    :cond_b
    return-void
.end method

.method static synthetic lambda$onUpdate$0(Lcom/venter/hopweb/BaseActivity;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 71
    invoke-static {}, Lcom/venter/hopweb/UpdateManager;->-$$Nest$sfgeturl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/venter/hopweb/u/Utils;->openUrl(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$onUpdate$1(ZLcom/venter/hopweb/BaseActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    if-eqz p0, :cond_5

    .line 66
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    .line 68
    :cond_5
    new-instance p0, Lcom/venter/hopweb/w/Dl;

    invoke-direct {p0, p1}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 69
    iget-object v0, p0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f10011a

    invoke-virtual {p1, v2}, Lcom/venter/hopweb/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 70
    iget-object p2, p0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p2, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 71
    iget-object p2, p0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    new-instance p3, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda0;

    invoke-direct {p3, p1}, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/BaseActivity;)V

    const p1, 0x7f100269

    invoke-virtual {p2, p1, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 72
    iget-object p1, p0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const/high16 p2, 0x1040000

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 73
    iget-object p1, p0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 74
    invoke-virtual {p0}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public onCheckingFailed()V
    .registers 4

    .line 91
    iget-object v0, p0, Lcom/venter/hopweb/UpdateManager$1;->val$activity:Lcom/venter/hopweb/BaseActivity;

    iget-boolean v1, p0, Lcom/venter/hopweb/UpdateManager$1;->val$isShowToast:Z

    new-instance v2, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda3;

    invoke-direct {v2, v1, v0}, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda3;-><init>(ZLcom/venter/hopweb/BaseActivity;)V

    invoke-virtual {v0, v2}, Lcom/venter/hopweb/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onNoUpdate()V
    .registers 4

    .line 80
    iget-object v0, p0, Lcom/venter/hopweb/UpdateManager$1;->val$activity:Lcom/venter/hopweb/BaseActivity;

    iget-boolean v1, p0, Lcom/venter/hopweb/UpdateManager$1;->val$isShowToast:Z

    new-instance v2, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, v0}, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda1;-><init>(ZLcom/venter/hopweb/BaseActivity;)V

    invoke-virtual {v0, v2}, Lcom/venter/hopweb/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onUpdate(ILjava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 63
    iget-object p1, p0, Lcom/venter/hopweb/UpdateManager$1;->val$activity:Lcom/venter/hopweb/BaseActivity;

    iget-boolean v0, p0, Lcom/venter/hopweb/UpdateManager$1;->val$isShowToast:Z

    new-instance v1, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0, p1, p2, p3}, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda2;-><init>(ZLcom/venter/hopweb/BaseActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/venter/hopweb/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.venter.hopweb.UpdateManager$1$$ExternalSyntheticLambda0 (com.venter.hopweb.UpdateManager$1$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/BaseActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/BaseActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/BaseActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/BaseActivity;

    invoke-static {v0, p1, p2}, Lcom/venter/hopweb/UpdateManager$1;->lambda$onUpdate$0(Lcom/venter/hopweb/BaseActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.UpdateManager$1$$ExternalSyntheticLambda1 (com.venter.hopweb.UpdateManager$1$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Lcom/venter/hopweb/BaseActivity;


# direct methods
.method public synthetic constructor <init>(ZLcom/venter/hopweb/BaseActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda1;->f$0:Z

    iput-object p2, p0, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda1;->f$1:Lcom/venter/hopweb/BaseActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-boolean v0, p0, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda1;->f$0:Z

    iget-object v1, p0, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda1;->f$1:Lcom/venter/hopweb/BaseActivity;

    invoke-static {v0, v1}, Lcom/venter/hopweb/UpdateManager$1;->lambda$onNoUpdate$2(ZLcom/venter/hopweb/BaseActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.UpdateManager$1$$ExternalSyntheticLambda2 (com.venter.hopweb.UpdateManager$1$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Lcom/venter/hopweb/BaseActivity;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(ZLcom/venter/hopweb/BaseActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda2;->f$0:Z

    iput-object p2, p0, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda2;->f$1:Lcom/venter/hopweb/BaseActivity;

    iput-object p3, p0, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-boolean v0, p0, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda2;->f$0:Z

    iget-object v1, p0, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda2;->f$1:Lcom/venter/hopweb/BaseActivity;

    iget-object v2, p0, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/venter/hopweb/UpdateManager$1;->lambda$onUpdate$1(ZLcom/venter/hopweb/BaseActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.venter.hopweb.UpdateManager$1$$ExternalSyntheticLambda3 (com.venter.hopweb.UpdateManager$1$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Lcom/venter/hopweb/BaseActivity;


# direct methods
.method public synthetic constructor <init>(ZLcom/venter/hopweb/BaseActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda3;->f$0:Z

    iput-object p2, p0, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda3;->f$1:Lcom/venter/hopweb/BaseActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-boolean v0, p0, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda3;->f$0:Z

    iget-object v1, p0, Lcom/venter/hopweb/UpdateManager$1$$ExternalSyntheticLambda3;->f$1:Lcom/venter/hopweb/BaseActivity;

    invoke-static {v0, v1}, Lcom/venter/hopweb/UpdateManager$1;->lambda$onCheckingFailed$3(ZLcom/venter/hopweb/BaseActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.UpdateManager.OnUpdateListener (com.venter.hopweb.UpdateManager$OnUpdateListener)
.class public abstract Lcom/venter/hopweb/UpdateManager$OnUpdateListener;
.super Ljava/lang/Object;
.source "UpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/UpdateManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "OnUpdateListener"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract onCheckingFailed()V
.end method

.method public abstract onNoUpdate()V
.end method

.method public abstract onUpdate(ILjava/lang/String;Ljava/lang/String;)V
.end method

###### Class com.venter.hopweb.UpdateManager$$ExternalSyntheticLambda0 (com.venter.hopweb.UpdateManager$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/UpdateManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Lcom/venter/hopweb/UpdateManager$OnUpdateListener;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Lcom/venter/hopweb/UpdateManager$OnUpdateListener;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/UpdateManager$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/venter/hopweb/UpdateManager$$ExternalSyntheticLambda0;->f$1:Lcom/venter/hopweb/UpdateManager$OnUpdateListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/UpdateManager$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/venter/hopweb/UpdateManager$$ExternalSyntheticLambda0;->f$1:Lcom/venter/hopweb/UpdateManager$OnUpdateListener;

    invoke-static {v0, v1}, Lcom/venter/hopweb/UpdateManager;->lambda$check$0(Landroid/content/Context;Lcom/venter/hopweb/UpdateManager$OnUpdateListener;)V

    return-void
.end method
