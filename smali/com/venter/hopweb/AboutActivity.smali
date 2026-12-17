###### Class com.venter.hopweb.AboutActivity (com.venter.hopweb.AboutActivity)
.class public Lcom/venter/hopweb/AboutActivity;
.super Lcom/venter/hopweb/BaseActivity;
.source "AboutActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/hopweb/AboutActivity$ButtonItem;
    }
.end annotation


# direct methods
.method public static synthetic $r8$lambda$59k4gGG4kSePqFcBALp2hXZsvZQ(Lcom/venter/hopweb/AboutActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/AboutActivity;->lambda$onCreate$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UZ4z5VkrQAHj0iQQvKoaNTYUDpI(Lcom/venter/hopweb/AboutActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/AboutActivity;->lambda$onCreate$1(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Lcom/venter/hopweb/BaseActivity;-><init>()V

    return-void
.end method

.method private synthetic lambda$onCreate$0(Landroid/view/View;)V
    .registers 3

    .line 153
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v0, v0, Lcom/venter/hopweb/u/Vers;->venterWebsiteUrl:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "privacy/hopweb/user-agreement.html"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/venter/hopweb/u/Utils;->openUrl(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method private synthetic lambda$onCreate$1(Landroid/view/View;)V
    .registers 3

    .line 155
    sget-boolean p1, Lcom/venter/hopweb/u/Vers;->isGlobal:Z

    if-eqz p1, :cond_1f

    .line 156
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v0, v0, Lcom/venter/hopweb/u/Vers;->venterWebsiteUrl:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "privacy/hopweb/privacy-policy-global.html"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/venter/hopweb/u/Utils;->openUrl(Ljava/lang/String;Landroid/content/Context;)V

    goto :goto_39

    .line 158
    :cond_1f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v0, v0, Lcom/venter/hopweb/u/Vers;->venterWebsiteUrl:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "privacy/hopweb/privacy-policy.html"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/venter/hopweb/u/Utils;->openUrl(Ljava/lang/String;Landroid/content/Context;)V

    :goto_39
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    .line 29
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 30
    invoke-virtual {p0}, Lcom/venter/hopweb/AboutActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-static {p1}, Lcom/venter/hopweb/databinding/AboutBinding;->inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/AboutBinding;

    move-result-object p1

    .line 31
    invoke-virtual {p1}, Lcom/venter/hopweb/databinding/AboutBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/AboutActivity;->setContentView(Landroid/view/View;)V

    .line 33
    iget-object v0, p1, Lcom/venter/hopweb/databinding/AboutBinding;->lyAbout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    iget v2, p0, Lcom/venter/hopweb/AboutActivity;->statusBarHeight:I

    invoke-virtual {v0, v1, v2, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 35
    iget-object v0, p1, Lcom/venter/hopweb/databinding/AboutBinding;->aboutVersion:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/venter/hopweb/u/Utils;->getVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 37
    new-instance v0, Lcom/venter/hopweb/AboutActivity$ButtonItem;

    const v1, 0x7f0700db

    const v2, 0x7f10025b

    invoke-direct {v0, p0, p0, v1, v2}, Lcom/venter/hopweb/AboutActivity$ButtonItem;-><init>(Lcom/venter/hopweb/AboutActivity;Landroid/content/Context;II)V

    .line 38
    new-instance v1, Lcom/venter/hopweb/AboutActivity$1;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/AboutActivity$1;-><init>(Lcom/venter/hopweb/AboutActivity;)V

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/AboutActivity$ButtonItem;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 47
    new-instance v1, Lcom/venter/hopweb/AboutActivity$ButtonItem;

    const v2, 0x7f07014b

    const v3, 0x7f100225

    invoke-direct {v1, p0, p0, v2, v3}, Lcom/venter/hopweb/AboutActivity$ButtonItem;-><init>(Lcom/venter/hopweb/AboutActivity;Landroid/content/Context;II)V

    .line 48
    new-instance v2, Lcom/venter/hopweb/AboutActivity$2;

    invoke-direct {v2, p0}, Lcom/venter/hopweb/AboutActivity$2;-><init>(Lcom/venter/hopweb/AboutActivity;)V

    invoke-virtual {v1, v2}, Lcom/venter/hopweb/AboutActivity$ButtonItem;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 57
    sget-boolean v2, Lcom/venter/hopweb/u/Vers;->isGlobal:Z

    if-nez v2, :cond_52

    .line 58
    iget-object v2, p1, Lcom/venter/hopweb/databinding/AboutBinding;->aboutBtnsBowl:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 60
    :cond_52
    sget-boolean v0, Lcom/venter/hopweb/u/Vers;->isGlobal:Z

    if-eqz v0, :cond_5b

    .line 61
    iget-object v0, p1, Lcom/venter/hopweb/databinding/AboutBinding;->aboutBtnsBowl:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 63
    :cond_5b
    new-instance v0, Lcom/venter/hopweb/AboutActivity$ButtonItem;

    const v1, 0x7f070155

    const v2, 0x7f1000a7

    invoke-direct {v0, p0, p0, v1, v2}, Lcom/venter/hopweb/AboutActivity$ButtonItem;-><init>(Lcom/venter/hopweb/AboutActivity;Landroid/content/Context;II)V

    .line 64
    new-instance v1, Lcom/venter/hopweb/AboutActivity$3;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/AboutActivity$3;-><init>(Lcom/venter/hopweb/AboutActivity;)V

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/AboutActivity$ButtonItem;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    iget-object v1, p1, Lcom/venter/hopweb/databinding/AboutBinding;->aboutBtnsBowl:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 74
    new-instance v0, Lcom/venter/hopweb/AboutActivity$ButtonItem;

    const v1, 0x7f07014f

    const v2, 0x7f10026a

    invoke-direct {v0, p0, p0, v1, v2}, Lcom/venter/hopweb/AboutActivity$ButtonItem;-><init>(Lcom/venter/hopweb/AboutActivity;Landroid/content/Context;II)V

    .line 75
    new-instance v1, Lcom/venter/hopweb/AboutActivity$4;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/AboutActivity$4;-><init>(Lcom/venter/hopweb/AboutActivity;)V

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/AboutActivity$ButtonItem;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 111
    iget-object v1, p1, Lcom/venter/hopweb/databinding/AboutBinding;->aboutBtnsBowl:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 113
    new-instance v0, Lcom/venter/hopweb/AboutActivity$ButtonItem;

    const v1, 0x7f0700dd

    const v2, 0x7f1000fe

    invoke-direct {v0, p0, p0, v1, v2}, Lcom/venter/hopweb/AboutActivity$ButtonItem;-><init>(Lcom/venter/hopweb/AboutActivity;Landroid/content/Context;II)V

    .line 114
    new-instance v1, Lcom/venter/hopweb/AboutActivity$5;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/AboutActivity$5;-><init>(Lcom/venter/hopweb/AboutActivity;)V

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/AboutActivity$ButtonItem;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    sget-boolean v1, Lcom/venter/hopweb/u/Vers;->isGlobal:Z

    if-nez v1, :cond_a7

    .line 124
    iget-object v1, p1, Lcom/venter/hopweb/databinding/AboutBinding;->aboutBtnsBowl:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 126
    :cond_a7
    new-instance v0, Lcom/venter/hopweb/AboutActivity$ButtonItem;

    const v1, 0x7f0700ba

    const v2, 0x7f100167

    invoke-direct {v0, p0, p0, v1, v2}, Lcom/venter/hopweb/AboutActivity$ButtonItem;-><init>(Lcom/venter/hopweb/AboutActivity;Landroid/content/Context;II)V

    .line 127
    new-instance v1, Lcom/venter/hopweb/AboutActivity$6;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/AboutActivity$6;-><init>(Lcom/venter/hopweb/AboutActivity;)V

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/AboutActivity$ButtonItem;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 138
    iget-object v1, p1, Lcom/venter/hopweb/databinding/AboutBinding;->aboutBtnsBowl:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    new-instance v0, Lcom/venter/hopweb/AboutActivity$ButtonItem;

    const v1, 0x7f070099

    const v2, 0x7f1000d8

    invoke-direct {v0, p0, p0, v1, v2}, Lcom/venter/hopweb/AboutActivity$ButtonItem;-><init>(Lcom/venter/hopweb/AboutActivity;Landroid/content/Context;II)V

    .line 141
    new-instance v1, Lcom/venter/hopweb/AboutActivity$7;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/AboutActivity$7;-><init>(Lcom/venter/hopweb/AboutActivity;)V

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/AboutActivity$ButtonItem;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 149
    sget-boolean v1, Lcom/venter/hopweb/u/Vers;->isGlobal:Z

    if-nez v1, :cond_db

    .line 150
    iget-object v1, p1, Lcom/venter/hopweb/databinding/AboutBinding;->aboutBtnsBowl:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 152
    :cond_db
    iget-object v0, p1, Lcom/venter/hopweb/databinding/AboutBinding;->usBtn:Landroid/widget/Button;

    new-instance v1, Lcom/venter/hopweb/AboutActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/AboutActivity$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/AboutActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 154
    iget-object v0, p1, Lcom/venter/hopweb/databinding/AboutBinding;->ppBtn:Landroid/widget/Button;

    new-instance v1, Lcom/venter/hopweb/AboutActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/AboutActivity$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/AboutActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    sget-boolean v0, Lcom/venter/hopweb/u/Vers;->isGlobal:Z

    if-eqz v0, :cond_fa

    .line 162
    iget-object p1, p1, Lcom/venter/hopweb/databinding/AboutBinding;->usBtn:Landroid/widget/Button;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    :cond_fa
    return-void
.end method

###### Class com.venter.hopweb.AboutActivity.AnonymousClass1 (com.venter.hopweb.AboutActivity$1)
.class Lcom/venter/hopweb/AboutActivity$1;
.super Ljava/lang/Object;
.source "AboutActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/AboutActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/AboutActivity;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/AboutActivity;)V
    .registers 2

    .line 38
    iput-object p1, p0, Lcom/venter/hopweb/AboutActivity$1;->this$0:Lcom/venter/hopweb/AboutActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 43
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v0, v0, Lcom/venter/hopweb/u/Vers;->supportWebsiteUrl:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "index.html"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/venter/hopweb/AboutActivity$1;->this$0:Lcom/venter/hopweb/AboutActivity;

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->openUrl(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

###### Class com.venter.hopweb.AboutActivity.AnonymousClass2 (com.venter.hopweb.AboutActivity$2)
.class Lcom/venter/hopweb/AboutActivity$2;
.super Ljava/lang/Object;
.source "AboutActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/AboutActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/AboutActivity;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/AboutActivity;)V
    .registers 2

    .line 48
    iput-object p1, p0, Lcom/venter/hopweb/AboutActivity$2;->this$0:Lcom/venter/hopweb/AboutActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 53
    sget-boolean p1, Lcom/venter/hopweb/u/Vers;->isForPlay:Z

    if-eqz p1, :cond_9

    sget-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object p1, p1, Lcom/venter/hopweb/u/Vers;->playUrl:Ljava/lang/String;

    goto :goto_d

    :cond_9
    sget-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object p1, p1, Lcom/venter/hopweb/u/Vers;->galaxyStoreUrl:Ljava/lang/String;

    :goto_d
    iget-object v0, p0, Lcom/venter/hopweb/AboutActivity$2;->this$0:Lcom/venter/hopweb/AboutActivity;

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->openUrl(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

###### Class com.venter.hopweb.AboutActivity.AnonymousClass3 (com.venter.hopweb.AboutActivity$3)
.class Lcom/venter/hopweb/AboutActivity$3;
.super Ljava/lang/Object;
.source "AboutActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/AboutActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/AboutActivity;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/AboutActivity;)V
    .registers 2

    .line 64
    iput-object p1, p0, Lcom/venter/hopweb/AboutActivity$3;->this$0:Lcom/venter/hopweb/AboutActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const/4 p1, 0x1

    .line 69
    iget-object v0, p0, Lcom/venter/hopweb/AboutActivity$3;->this$0:Lcom/venter/hopweb/AboutActivity;

    invoke-static {p1, v0}, Lcom/venter/hopweb/UpdateManager;->checkForDialog(ZLcom/venter/hopweb/BaseActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.AboutActivity.AnonymousClass4 (com.venter.hopweb.AboutActivity$4)
.class Lcom/venter/hopweb/AboutActivity$4;
.super Ljava/lang/Object;
.source "AboutActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/AboutActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/AboutActivity;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/AboutActivity;)V
    .registers 2

    .line 75
    iput-object p1, p0, Lcom/venter/hopweb/AboutActivity$4;->this$0:Lcom/venter/hopweb/AboutActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 10

    const-string p1, " - 2.7.4"

    const-string v0, " \u2022 2.7.4"

    .line 81
    :try_start_4
    sget-boolean v1, Lcom/venter/hopweb/u/Vers;->isGlobal:Z

    const/4 v2, 0x0

    const v3, 0x104000a

    const v4, 0x7f10026a

    if-eqz v1, :cond_53

    .line 83
    new-instance v0, Ljava/io/InputStreamReader;

    iget-object v1, p0, Lcom/venter/hopweb/AboutActivity$4;->this$0:Lcom/venter/hopweb/AboutActivity;

    .line 85
    invoke-virtual {v1}, Lcom/venter/hopweb/AboutActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v5, "update_log_gl.txt"

    invoke-virtual {v1, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 83
    invoke-static {v0}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/InputStreamReader;)Ljava/lang/String;

    move-result-object v0

    .line 86
    new-instance v1, Lcom/venter/hopweb/w/Dl;

    iget-object v5, p0, Lcom/venter/hopweb/AboutActivity$4;->this$0:Lcom/venter/hopweb/AboutActivity;

    invoke-direct {v1, v5}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 87
    iget-object v5, v1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/venter/hopweb/AboutActivity$4;->this$0:Lcom/venter/hopweb/AboutActivity;

    .line 88
    invoke-virtual {v7, v4}, Lcom/venter/hopweb/AboutActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 89
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 90
    invoke-virtual {p1, v3, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 91
    invoke-virtual {v1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    goto :goto_9d

    .line 95
    :cond_53
    new-instance p1, Ljava/io/InputStreamReader;

    iget-object v1, p0, Lcom/venter/hopweb/AboutActivity$4;->this$0:Lcom/venter/hopweb/AboutActivity;

    .line 97
    invoke-virtual {v1}, Lcom/venter/hopweb/AboutActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v5, "update_log.txt"

    invoke-virtual {v1, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 95
    invoke-static {p1}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/InputStreamReader;)Ljava/lang/String;

    move-result-object p1

    .line 98
    new-instance v1, Lcom/venter/hopweb/w/Dl;

    iget-object v5, p0, Lcom/venter/hopweb/AboutActivity$4;->this$0:Lcom/venter/hopweb/AboutActivity;

    invoke-direct {v1, v5}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 99
    iget-object v5, v1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/venter/hopweb/AboutActivity$4;->this$0:Lcom/venter/hopweb/AboutActivity;

    .line 100
    invoke-virtual {v7, v4}, Lcom/venter/hopweb/AboutActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 101
    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 102
    invoke-virtual {p1, v3, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 103
    invoke-virtual {v1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;
    :try_end_96
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_96} :catch_97

    goto :goto_9d

    :catch_97
    move-exception p1

    .line 106
    iget-object v0, p0, Lcom/venter/hopweb/AboutActivity$4;->this$0:Lcom/venter/hopweb/AboutActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    :goto_9d
    return-void
.end method

###### Class com.venter.hopweb.AboutActivity.AnonymousClass5 (com.venter.hopweb.AboutActivity$5)
.class Lcom/venter/hopweb/AboutActivity$5;
.super Ljava/lang/Object;
.source "AboutActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/AboutActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/AboutActivity;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/AboutActivity;)V
    .registers 2

    .line 114
    iput-object p1, p0, Lcom/venter/hopweb/AboutActivity$5;->this$0:Lcom/venter/hopweb/AboutActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 119
    new-instance p1, Lcom/venter/hopweb/u/DonateUtils;

    iget-object v0, p0, Lcom/venter/hopweb/AboutActivity$5;->this$0:Lcom/venter/hopweb/AboutActivity;

    invoke-direct {p1, v0}, Lcom/venter/hopweb/u/DonateUtils;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1}, Lcom/venter/hopweb/u/DonateUtils;->showDialog()V

    return-void
.end method

###### Class com.venter.hopweb.AboutActivity.AnonymousClass6 (com.venter.hopweb.AboutActivity$6)
.class Lcom/venter/hopweb/AboutActivity$6;
.super Ljava/lang/Object;
.source "AboutActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/AboutActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/AboutActivity;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/AboutActivity;)V
    .registers 2

    .line 127
    iput-object p1, p0, Lcom/venter/hopweb/AboutActivity$6;->this$0:Lcom/venter/hopweb/AboutActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 132
    sget-boolean p1, Lcom/venter/hopweb/u/Vers;->isGlobal:Z

    if-eqz p1, :cond_a

    .line 133
    iget-object p1, p0, Lcom/venter/hopweb/AboutActivity$6;->this$0:Lcom/venter/hopweb/AboutActivity;

    invoke-static {p1}, Lcom/venter/hopweb/u/Utils;->showTGGroup(Landroid/content/Context;)V

    goto :goto_f

    .line 135
    :cond_a
    iget-object p1, p0, Lcom/venter/hopweb/AboutActivity$6;->this$0:Lcom/venter/hopweb/AboutActivity;

    invoke-static {p1}, Lcom/venter/hopweb/u/Utils;->showQQGroup(Landroid/content/Context;)V

    :goto_f
    return-void
.end method

###### Class com.venter.hopweb.AboutActivity.AnonymousClass7 (com.venter.hopweb.AboutActivity$7)
.class Lcom/venter/hopweb/AboutActivity$7;
.super Ljava/lang/Object;
.source "AboutActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/AboutActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/AboutActivity;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/AboutActivity;)V
    .registers 2

    .line 141
    iput-object p1, p0, Lcom/venter/hopweb/AboutActivity$7;->this$0:Lcom/venter/hopweb/AboutActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 7

    .line 146
    new-instance p1, Lcom/venter/hopweb/w/Dl;

    iget-object v0, p0, Lcom/venter/hopweb/AboutActivity$7;->this$0:Lcom/venter/hopweb/AboutActivity;

    const v1, 0x7f1000d8

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/AboutActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/venter/hopweb/AboutActivity$7;->this$0:Lcom/venter/hopweb/AboutActivity;

    const v3, 0x7f1000d9

    invoke-virtual {v2, v3}, Lcom/venter/hopweb/AboutActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/venter/hopweb/AboutActivity$7;->this$0:Lcom/venter/hopweb/AboutActivity;

    const v4, 0x104000a

    invoke-virtual {v3, v4}, Lcom/venter/hopweb/AboutActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p1, v0, v1, v2, v3}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    return-void
.end method

###### Class com.venter.hopweb.AboutActivity.ButtonItem (com.venter.hopweb.AboutActivity$ButtonItem)
.class Lcom/venter/hopweb/AboutActivity$ButtonItem;
.super Landroid/widget/LinearLayout;
.source "AboutActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/AboutActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ButtonItem"
.end annotation


# instance fields
.field fbtn:Lcom/venter/hopweb/w/base/FeedButton;

.field final synthetic this$0:Lcom/venter/hopweb/AboutActivity;


# direct methods
.method public constructor <init>(Lcom/venter/hopweb/AboutActivity;Landroid/content/Context;II)V
    .registers 6

    .line 169
    iput-object p1, p0, Lcom/venter/hopweb/AboutActivity$ButtonItem;->this$0:Lcom/venter/hopweb/AboutActivity;

    .line 170
    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 171
    invoke-static {p2, p3}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const p3, 0x7f050032

    .line 172
    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 174
    new-instance p3, Lcom/venter/hopweb/w/base/FeedButton;

    const/4 v0, -0x1

    invoke-direct {p3, p2, p4, v0, p1}, Lcom/venter/hopweb/w/base/FeedButton;-><init>(Landroid/content/Context;IILandroid/graphics/drawable/Drawable;)V

    iput-object p3, p0, Lcom/venter/hopweb/AboutActivity$ButtonItem;->fbtn:Lcom/venter/hopweb/w/base/FeedButton;

    .line 175
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, v0, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/AboutActivity$ButtonItem;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    iget-object p1, p0, Lcom/venter/hopweb/AboutActivity$ButtonItem;->fbtn:Lcom/venter/hopweb/w/base/FeedButton;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/AboutActivity$ButtonItem;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .registers 3

    .line 181
    iget-object v0, p0, Lcom/venter/hopweb/AboutActivity$ButtonItem;->fbtn:Lcom/venter/hopweb/w/base/FeedButton;

    invoke-virtual {v0, p1}, Lcom/venter/hopweb/w/base/FeedButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

###### Class com.venter.hopweb.AboutActivity$$ExternalSyntheticLambda0 (com.venter.hopweb.AboutActivity$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/AboutActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/AboutActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/AboutActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/AboutActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/AboutActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/AboutActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/AboutActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/AboutActivity;->$r8$lambda$59k4gGG4kSePqFcBALp2hXZsvZQ(Lcom/venter/hopweb/AboutActivity;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.AboutActivity$$ExternalSyntheticLambda1 (com.venter.hopweb.AboutActivity$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/AboutActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/AboutActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/AboutActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/AboutActivity$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/AboutActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/AboutActivity$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/AboutActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/AboutActivity;->$r8$lambda$UZ4z5VkrQAHj0iQQvKoaNTYUDpI(Lcom/venter/hopweb/AboutActivity;Landroid/view/View;)V

    return-void
.end method
