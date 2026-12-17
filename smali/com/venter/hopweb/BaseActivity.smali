###### Class com.venter.hopweb.BaseActivity (com.venter.hopweb.BaseActivity)
.class public Lcom/venter/hopweb/BaseActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "BaseActivity.java"


# instance fields
.field protected isFront:Z

.field public isNightMode:Z

.field protected runWhenResumeList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field protected statusBarHeight:I

.field protected taskNum:I


# direct methods
.method public static synthetic $r8$lambda$lOyoZN5LcTVMmrxbDYat2s72-rM(Lcom/venter/hopweb/BaseActivity;Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/BaseActivity;->lambda$onKeyDown$0(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 30
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x1

    .line 34
    iput-boolean v0, p0, Lcom/venter/hopweb/BaseActivity;->isFront:Z

    const/4 v0, 0x0

    .line 35
    iput v0, p0, Lcom/venter/hopweb/BaseActivity;->taskNum:I

    const/4 v0, 0x0

    .line 36
    iput-object v0, p0, Lcom/venter/hopweb/BaseActivity;->runWhenResumeList:Ljava/util/List;

    return-void
.end method

.method private synthetic lambda$onKeyDown$0(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 183
    invoke-virtual {p0}, Lcom/venter/hopweb/BaseActivity;->finish()V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .registers 7

    .line 94
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 96
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    const/4 v3, 0x0

    if-lt v1, v2, :cond_b

    .line 97
    sput v3, Lcom/venter/hopweb/u/Settings;->language:I

    .line 99
    :cond_b
    sget v1, Lcom/venter/hopweb/u/Settings;->language:I

    if-nez v1, :cond_13

    .line 101
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void

    .line 105
    :cond_13
    sget v1, Lcom/venter/hopweb/u/Settings;->language:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_26

    const/4 v4, 0x3

    if-eq v1, v4, :cond_1c

    goto :goto_28

    .line 113
    :cond_1c
    new-instance v0, Ljava/util/Locale;

    const-string v1, "es"

    const-string v4, "US"

    invoke-direct {v0, v1, v4}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_28

    .line 108
    :cond_26
    sget-object v0, Ljava/util/Locale;->SIMPLIFIED_CHINESE:Ljava/util/Locale;

    .line 117
    :goto_28
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 118
    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    .line 122
    invoke-virtual {v1, v0}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    .line 123
    new-instance v4, Landroid/os/LocaleList;

    new-array v2, v2, [Ljava/util/Locale;

    aput-object v0, v2, v3

    invoke-direct {v4, v2}, Landroid/os/LocaleList;-><init>([Ljava/util/Locale;)V

    .line 124
    invoke-static {v4}, Landroid/os/LocaleList;->setDefault(Landroid/os/LocaleList;)V

    .line 125
    invoke-virtual {v1, v4}, Landroid/content/res/Configuration;->setLocales(Landroid/os/LocaleList;)V

    .line 126
    invoke-virtual {p1, v1}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p1

    .line 133
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 8

    .line 39
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 40
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/BaseActivity;->requestWindowFeature(I)Z

    .line 42
    invoke-virtual {p0}, Lcom/venter/hopweb/BaseActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, -0x80000000

    .line 44
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const/high16 v1, 0x4000000

    .line 45
    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    const/4 v1, 0x0

    .line 46
    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 48
    invoke-virtual {p0}, Lcom/venter/hopweb/BaseActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "dimen"

    const-string v4, "android"

    const-string v5, "status_bar_height"

    invoke-virtual {v2, v5, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 49
    invoke-virtual {p0}, Lcom/venter/hopweb/BaseActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/venter/hopweb/BaseActivity;->statusBarHeight:I

    .line 51
    invoke-static {}, Lcom/venter/hopweb/CrashHandler;->getInstance()Lcom/venter/hopweb/CrashHandler;

    move-result-object v2

    .line 52
    invoke-virtual {v2, p0}, Lcom/venter/hopweb/CrashHandler;->init(Landroid/content/Context;)V

    .line 54
    new-instance v2, Lcom/venter/hopweb/u/Vers;

    invoke-direct {v2}, Lcom/venter/hopweb/u/Vers;-><init>()V

    sput-object v2, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    .line 56
    new-instance v2, Lcom/venter/hopweb/u/Settings;

    invoke-direct {v2, p0}, Lcom/venter/hopweb/u/Settings;-><init>(Landroid/app/Activity;)V

    sput-object v2, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    .line 59
    sget-object v2, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    iget v2, v2, Lcom/venter/hopweb/u/Settings;->darkMode:I

    if-eqz v2, :cond_56

    if-eq v2, p1, :cond_52

    const v2, 0x7f110222

    goto :goto_59

    :cond_52
    const v2, 0x7f11011e

    goto :goto_59

    :cond_56
    const v2, 0x7f11011d

    .line 67
    :goto_59
    invoke-virtual {p0, v2}, Lcom/venter/hopweb/BaseActivity;->setTheme(I)V

    .line 69
    sget-object v2, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    iget v2, v2, Lcom/venter/hopweb/u/Settings;->darkMode:I

    const/4 v3, 0x2

    if-eqz v2, :cond_7b

    sget-object v2, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    iget v2, v2, Lcom/venter/hopweb/u/Settings;->darkMode:I

    if-ne v2, v3, :cond_7c

    .line 70
    invoke-virtual {p0}, Lcom/venter/hopweb/BaseActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v2, v2, 0x20

    if-eqz v2, :cond_7c

    :cond_7b
    move v1, p1

    :cond_7c
    iput-boolean v1, p0, Lcom/venter/hopweb/BaseActivity;->isNightMode:Z

    if-eqz v1, :cond_81

    goto :goto_82

    :cond_81
    move v3, p1

    .line 73
    :goto_82
    invoke-static {v3}, Landroidx/appcompat/app/AppCompatDelegate;->setDefaultNightMode(I)V

    .line 75
    iget-boolean v1, p0, Lcom/venter/hopweb/BaseActivity;->isNightMode:Z

    xor-int/2addr p1, v1

    invoke-static {p0, p1}, Lcom/venter/hopweb/u/StyleUtils;->setAndroidNativeLightStatusBar(Landroid/app/Activity;Z)V

    .line 77
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result p1

    .line 78
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_a9

    .line 79
    iget-boolean v1, p0, Lcom/venter/hopweb/BaseActivity;->isNightMode:Z

    if-eqz v1, :cond_a0

    and-int/lit8 p1, p1, -0x11

    goto :goto_a2

    :cond_a0
    or-int/lit8 p1, p1, 0x10

    .line 86
    :goto_a2
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_a9
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 5

    const/4 p2, 0x4

    if-ne p1, p2, :cond_35

    .line 177
    iget p1, p0, Lcom/venter/hopweb/BaseActivity;->taskNum:I

    if-lez p1, :cond_32

    .line 179
    new-instance p1, Lcom/venter/hopweb/w/Dl;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 180
    iget-object p2, p1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v0, 0x7f10025d

    invoke-virtual {p2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    const v0, 0x7f100224

    .line 181
    invoke-virtual {p2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lcom/venter/hopweb/BaseActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/BaseActivity$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/BaseActivity;)V

    const v1, 0x7f1000ba

    .line 182
    invoke-virtual {p2, v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    .line 185
    invoke-virtual {p2, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 186
    invoke-virtual {p1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    goto :goto_35

    .line 189
    :cond_32
    invoke-virtual {p0}, Lcom/venter/hopweb/BaseActivity;->finish()V

    :cond_35
    :goto_35
    const/4 p1, 0x1

    return p1
.end method

.method protected onPause()V
    .registers 2

    .line 152
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    const/4 v0, 0x0

    .line 153
    iput-boolean v0, p0, Lcom/venter/hopweb/BaseActivity;->isFront:Z

    return-void
.end method

.method protected onResume()V
    .registers 3

    .line 158
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    const/4 v0, 0x1

    .line 159
    iput-boolean v0, p0, Lcom/venter/hopweb/BaseActivity;->isFront:Z

    .line 160
    iget-object v0, p0, Lcom/venter/hopweb/BaseActivity;->runWhenResumeList:Ljava/util/List;

    if-eqz v0, :cond_26

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_26

    .line 162
    iget-object v0, p0, Lcom/venter/hopweb/BaseActivity;->runWhenResumeList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 164
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_16

    :cond_26
    const/4 v0, 0x0

    .line 167
    iput-object v0, p0, Lcom/venter/hopweb/BaseActivity;->runWhenResumeList:Ljava/util/List;

    .line 168
    sget-object v0, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v0, v0, Lcom/venter/hopweb/u/Vers;->progressDialog:Lcom/venter/hopweb/w/ProgressDialog;

    if-eqz v0, :cond_3d

    sget-object v0, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v0, v0, Lcom/venter/hopweb/u/Vers;->progressDialog:Lcom/venter/hopweb/w/ProgressDialog;

    invoke-virtual {v0}, Lcom/venter/hopweb/w/ProgressDialog;->isShowing()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_46

    .line 169
    :cond_3d
    sget-object v0, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    new-instance v1, Lcom/venter/hopweb/w/ProgressDialog;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/w/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/venter/hopweb/u/Vers;->progressDialog:Lcom/venter/hopweb/w/ProgressDialog;

    :cond_46
    return-void
.end method

.method protected runAndIfNotFrontRunWhenResume(Ljava/lang/Runnable;)V
    .registers 3

    .line 138
    iget v0, p0, Lcom/venter/hopweb/BaseActivity;->taskNum:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/venter/hopweb/BaseActivity;->taskNum:I

    .line 139
    iget-boolean v0, p0, Lcom/venter/hopweb/BaseActivity;->isFront:Z

    if-eqz v0, :cond_e

    .line 141
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_1e

    .line 145
    :cond_e
    iget-object v0, p0, Lcom/venter/hopweb/BaseActivity;->runWhenResumeList:Ljava/util/List;

    if-nez v0, :cond_19

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/venter/hopweb/BaseActivity;->runWhenResumeList:Ljava/util/List;

    .line 146
    :cond_19
    iget-object v0, p0, Lcom/venter/hopweb/BaseActivity;->runWhenResumeList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1e
    return-void
.end method

.method public toast(I)V
    .registers 2

    .line 199
    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    return-void
.end method

.method public toast(Ljava/lang/String;)V
    .registers 2

    .line 195
    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

###### Class com.venter.hopweb.BaseActivity$$ExternalSyntheticLambda0 (com.venter.hopweb.BaseActivity$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/BaseActivity$$ExternalSyntheticLambda0;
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

    iput-object p1, p0, Lcom/venter/hopweb/BaseActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/BaseActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/BaseActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/BaseActivity;

    invoke-static {v0, p1, p2}, Lcom/venter/hopweb/BaseActivity;->$r8$lambda$lOyoZN5LcTVMmrxbDYat2s72-rM(Lcom/venter/hopweb/BaseActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method
