###### Class com.venter.hopweb.PermissionActivity (com.venter.hopweb.PermissionActivity)
.class public Lcom/venter/hopweb/PermissionActivity;
.super Lcom/venter/hopweb/BaseActivity;
.source "PermissionActivity.java"


# direct methods
.method public static synthetic $r8$lambda$HqL1kTBixauKw6x7tNkt5R0SVR0(Lcom/venter/hopweb/PermissionActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/PermissionActivity;->lambda$onCreate$1(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$maPJQMSL4wbjstZ7aKzhVX5YuW0(Lcom/venter/hopweb/PermissionActivity;Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/PermissionActivity;->lambda$onCreate$0(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Lcom/venter/hopweb/BaseActivity;-><init>()V

    return-void
.end method

.method private synthetic lambda$onCreate$0(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 42
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 43
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/PermissionActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private synthetic lambda$onCreate$1(Landroid/view/View;)V
    .registers 5

    .line 29
    invoke-static {p0}, Lcom/venter/hopweb/u/Utils;->isHaveAuthorities(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 31
    invoke-virtual {p0}, Lcom/venter/hopweb/PermissionActivity;->finish()V

    goto :goto_3e

    :cond_a
    const p1, 0x7f1000c7

    .line 35
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/PermissionActivity;->toast(I)V

    .line 36
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p1, v0, :cond_3b

    .line 38
    new-instance p1, Lcom/venter/hopweb/w/Dl;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 39
    iget-object v0, p1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f10013b

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 40
    iget-object v0, p1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f10024b

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 41
    iget-object v0, p1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    new-instance v1, Lcom/venter/hopweb/PermissionActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/PermissionActivity$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/PermissionActivity;)V

    const v2, 0x7f1000c6

    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 45
    invoke-virtual {p1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    .line 47
    :cond_3b
    invoke-direct {p0}, Lcom/venter/hopweb/PermissionActivity;->showPermissionDialog()V

    :goto_3e
    return-void
.end method

.method private showPermissionDialog()V
    .registers 5

    :try_start_0
    const-string v0, "android.permission.MANAGE_EXTERNAL_STORAGE"

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v2, "android.permission.INTERNET"

    const-string v3, "android.permission.REQUEST_INSTALL_PACKAGES"

    .line 55
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_10

    :catch_10
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 21
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 23
    invoke-virtual {p0}, Lcom/venter/hopweb/PermissionActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-static {p1}, Lcom/venter/hopweb/databinding/PermissionBinding;->inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/PermissionBinding;

    move-result-object p1

    .line 24
    invoke-virtual {p1}, Lcom/venter/hopweb/databinding/PermissionBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/PermissionActivity;->setContentView(Landroid/view/View;)V

    .line 26
    invoke-direct {p0}, Lcom/venter/hopweb/PermissionActivity;->showPermissionDialog()V

    .line 28
    iget-object p1, p1, Lcom/venter/hopweb/databinding/PermissionBinding;->ivOk:Landroid/widget/ImageView;

    new-instance v0, Lcom/venter/hopweb/PermissionActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/PermissionActivity$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/PermissionActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

###### Class com.venter.hopweb.PermissionActivity$$ExternalSyntheticLambda0 (com.venter.hopweb.PermissionActivity$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/PermissionActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/PermissionActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/PermissionActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/PermissionActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/PermissionActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/PermissionActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/PermissionActivity;

    invoke-static {v0, p1, p2}, Lcom/venter/hopweb/PermissionActivity;->$r8$lambda$maPJQMSL4wbjstZ7aKzhVX5YuW0(Lcom/venter/hopweb/PermissionActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.PermissionActivity$$ExternalSyntheticLambda1 (com.venter.hopweb.PermissionActivity$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/PermissionActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/PermissionActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/PermissionActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/PermissionActivity$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/PermissionActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/PermissionActivity$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/PermissionActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/PermissionActivity;->$r8$lambda$HqL1kTBixauKw6x7tNkt5R0SVR0(Lcom/venter/hopweb/PermissionActivity;Landroid/view/View;)V

    return-void
.end method
