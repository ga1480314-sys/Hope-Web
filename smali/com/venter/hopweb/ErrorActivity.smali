###### Class com.venter.hopweb.ErrorActivity (com.venter.hopweb.ErrorActivity)
.class public Lcom/venter/hopweb/ErrorActivity;
.super Lcom/venter/hopweb/BaseActivity;
.source "ErrorActivity.java"


# instance fields
.field private binding:Lcom/venter/hopweb/databinding/ErrorBinding;


# direct methods
.method public static synthetic $r8$lambda$aKR0FNLZPWPGIpGh03eZ0L5ZonA(Lcom/venter/hopweb/ErrorActivity;Ljava/lang/String;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/ErrorActivity;->lambda$onCreate$0(Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Lcom/venter/hopweb/BaseActivity;-><init>()V

    return-void
.end method

.method private synthetic lambda$onCreate$0(Ljava/lang/String;Landroid/view/View;)V
    .registers 3

    .line 47
    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->copyText(Landroid/content/Context;Ljava/lang/String;)V

    .line 48
    invoke-virtual {p0}, Lcom/venter/hopweb/ErrorActivity;->finish()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 13

    const-string/jumbo v0, "|"

    const-string v1, ""

    const-string v2, "Brand:"

    .line 19
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 20
    invoke-static {p0, p1}, Lcom/venter/hopweb/u/StyleUtils;->setAndroidNativeLightStatusBar(Landroid/app/Activity;Z)V

    .line 22
    invoke-virtual {p0}, Lcom/venter/hopweb/ErrorActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v3

    invoke-static {v3}, Lcom/venter/hopweb/databinding/ErrorBinding;->inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/ErrorBinding;

    move-result-object v3

    iput-object v3, p0, Lcom/venter/hopweb/ErrorActivity;->binding:Lcom/venter/hopweb/databinding/ErrorBinding;

    .line 23
    invoke-virtual {v3}, Lcom/venter/hopweb/databinding/ErrorBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/venter/hopweb/ErrorActivity;->setContentView(Landroid/view/View;)V

    .line 25
    invoke-virtual {p0}, Lcom/venter/hopweb/ErrorActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v4, "ErrorMsg"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 28
    :try_start_29
    sget-object v4, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 29
    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string/jumbo v6, "window"

    .line 30
    invoke-virtual {p0, v6}, Lcom/venter/hopweb/ErrorActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/WindowManager;

    .line 31
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v6}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v8

    invoke-virtual {v8}, Landroid/view/Display;->getWidth()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 32
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v6}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/Display;->getHeight()I

    move-result v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 33
    sget-object v8, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 34
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 35
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\nModel:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\nOS Version:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\nApplication Version:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/venter/hopweb/ErrorActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 36
    invoke-virtual {p0}, Lcom/venter/hopweb/ErrorActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, p1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/venter/hopweb/ErrorActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 37
    invoke-virtual {p0}, Lcom/venter/hopweb/ErrorActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, p1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    iget p1, p1, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\nWidth:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\nHeight:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_f2
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_f2} :catch_f2

    .line 44
    :catch_f2
    iget-object p1, p0, Lcom/venter/hopweb/ErrorActivity;->binding:Lcom/venter/hopweb/databinding/ErrorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/ErrorBinding;->textview:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 46
    iget-object p1, p0, Lcom/venter/hopweb/ErrorActivity;->binding:Lcom/venter/hopweb/databinding/ErrorBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/ErrorBinding;->copy:Landroid/widget/Button;

    new-instance v0, Lcom/venter/hopweb/ErrorActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, v3}, Lcom/venter/hopweb/ErrorActivity$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/ErrorActivity;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

###### Class com.venter.hopweb.ErrorActivity$$ExternalSyntheticLambda0 (com.venter.hopweb.ErrorActivity$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/ErrorActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/ErrorActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/ErrorActivity;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ErrorActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/ErrorActivity;

    iput-object p2, p0, Lcom/venter/hopweb/ErrorActivity$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/ErrorActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/ErrorActivity;

    iget-object v1, p0, Lcom/venter/hopweb/ErrorActivity$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/ErrorActivity;->$r8$lambda$aKR0FNLZPWPGIpGh03eZ0L5ZonA(Lcom/venter/hopweb/ErrorActivity;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method
