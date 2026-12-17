###### Class com.venter.hopweb.AppConvertActivity (com.venter.hopweb.AppConvertActivity)
.class public final Lcom/venter/hopweb/AppConvertActivity;
.super Lcom/venter/hopweb/BaseActivity;
.source "AppConvertActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u000b\n\u0002\u0008\u0016\n\u0002\u0010\u0008\n\u0002\u0008\u001a\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010P\u001a\u00020Q2\u0008\u0010R\u001a\u0004\u0018\u00010SH\u0014R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u001a\u0010\t\u001a\u00020\u0004X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u0006\"\u0004\u0008\u000b\u0010\u0008R\u001a\u0010\u000c\u001a\u00020\u0004X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u0006\"\u0004\u0008\u000e\u0010\u0008R\u001a\u0010\u000f\u001a\u00020\u0010X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012\"\u0004\u0008\u0013\u0010\u0014R\u001a\u0010\u0015\u001a\u00020\u0016X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018\"\u0004\u0008\u0019\u0010\u001aR\u001a\u0010\u001b\u001a\u00020\u0004X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001c\u0010\u0006\"\u0004\u0008\u001d\u0010\u0008R\u001a\u0010\u001e\u001a\u00020\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001e\u0010 \"\u0004\u0008!\u0010\"R\u001a\u0010#\u001a\u00020\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008#\u0010 \"\u0004\u0008$\u0010\"R\u001a\u0010%\u001a\u00020\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008%\u0010 \"\u0004\u0008&\u0010\"R\u001a\u0010\'\u001a\u00020\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\'\u0010 \"\u0004\u0008(\u0010\"R\u001a\u0010)\u001a\u00020\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008)\u0010 \"\u0004\u0008*\u0010\"R\u001a\u0010+\u001a\u00020\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008+\u0010 \"\u0004\u0008,\u0010\"R\u001a\u0010-\u001a\u00020\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008-\u0010 \"\u0004\u0008.\u0010\"R\u001a\u0010/\u001a\u00020\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008/\u0010 \"\u0004\u00080\u0010\"R\u001a\u00101\u001a\u00020\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00081\u0010 \"\u0004\u00082\u0010\"R\u001a\u00103\u001a\u00020\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00083\u0010 \"\u0004\u00084\u0010\"R\u001a\u00105\u001a\u000206X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00087\u00108\"\u0004\u00089\u0010:R\u001a\u0010;\u001a\u00020\u0016X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008<\u0010\u0018\"\u0004\u0008=\u0010\u001aR\u001a\u0010>\u001a\u000206X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008?\u00108\"\u0004\u0008@\u0010:R\u001a\u0010A\u001a\u00020\u0004X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008B\u0010\u0006\"\u0004\u0008C\u0010\u0008R\u001a\u0010D\u001a\u00020\u0004X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008E\u0010\u0006\"\u0004\u0008F\u0010\u0008R\u001a\u0010G\u001a\u000206X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008H\u00108\"\u0004\u0008I\u0010:R\u001a\u0010J\u001a\u00020\u0004X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008K\u0010\u0006\"\u0004\u0008L\u0010\u0008R\u001a\u0010M\u001a\u00020\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008N\u0010 \"\u0004\u0008O\u0010\"\u00a8\u0006T"
    }
    d2 = {
        "Lcom/venter/hopweb/AppConvertActivity;",
        "Lcom/venter/hopweb/BaseActivity;",
        "()V",
        "appIconPath",
        "",
        "getAppIconPath",
        "()Ljava/lang/String;",
        "setAppIconPath",
        "(Ljava/lang/String;)V",
        "appName",
        "getAppName",
        "setAppName",
        "appPackageName",
        "getAppPackageName",
        "setAppPackageName",
        "binding",
        "Lcom/venter/hopweb/databinding/AppConvertBinding;",
        "getBinding",
        "()Lcom/venter/hopweb/databinding/AppConvertBinding;",
        "setBinding",
        "(Lcom/venter/hopweb/databinding/AppConvertBinding;)V",
        "configFile",
        "Ljava/io/File;",
        "getConfigFile",
        "()Ljava/io/File;",
        "setConfigFile",
        "(Ljava/io/File;)V",
        "homePage",
        "getHomePage",
        "setHomePage",
        "isAllowCamera",
        "",
        "()Z",
        "setAllowCamera",
        "(Z)V",
        "isAllowLongClick",
        "setAllowLongClick",
        "isAllowMicrophone",
        "setAllowMicrophone",
        "isAllowSwipeRefresh",
        "setAllowSwipeRefresh",
        "isAllowZoom",
        "setAllowZoom",
        "isAutoplay",
        "setAutoplay",
        "isFullscreen",
        "setFullscreen",
        "isHideTitleBar",
        "setHideTitleBar",
        "isPCMode",
        "setPCMode",
        "isShowLoadingUI",
        "setShowLoadingUI",
        "phpServerPort",
        "",
        "getPhpServerPort",
        "()I",
        "setPhpServerPort",
        "(I)V",
        "projectFolder",
        "getProjectFolder",
        "setProjectFolder",
        "screenRotation",
        "getScreenRotation",
        "setScreenRotation",
        "splashPath",
        "getSplashPath",
        "setSplashPath",
        "titleBarBackgroundColor",
        "getTitleBarBackgroundColor",
        "setTitleBarBackgroundColor",
        "versionCode",
        "getVersionCode",
        "setVersionCode",
        "versionName",
        "getVersionName",
        "setVersionName",
        "withPHPEnv",
        "getWithPHPEnv",
        "setWithPHPEnv",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field public appIconPath:Ljava/lang/String;

.field public appName:Ljava/lang/String;

.field public appPackageName:Ljava/lang/String;

.field public binding:Lcom/venter/hopweb/databinding/AppConvertBinding;

.field public configFile:Ljava/io/File;

.field public homePage:Ljava/lang/String;

.field private isAllowCamera:Z

.field private isAllowLongClick:Z

.field private isAllowMicrophone:Z

.field private isAllowSwipeRefresh:Z

.field private isAllowZoom:Z

.field private isAutoplay:Z

.field private isFullscreen:Z

.field private isHideTitleBar:Z

.field private isPCMode:Z

.field private isShowLoadingUI:Z

.field private phpServerPort:I

.field public projectFolder:Ljava/io/File;

.field private screenRotation:I

.field public splashPath:Ljava/lang/String;

.field public titleBarBackgroundColor:Ljava/lang/String;

.field private versionCode:I

.field public versionName:Ljava/lang/String;

.field private withPHPEnv:Z


# direct methods
.method public static synthetic $r8$lambda$5NQ0QjIbOT4z3NfmGwwMCGRR1cE(Lcom/venter/hopweb/AppConvertActivity;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/widget/ImageView;Landroid/view/View;)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/venter/hopweb/AppConvertActivity;->onCreate$lambda$0(Lcom/venter/hopweb/AppConvertActivity;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/widget/ImageView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LHwoV0zIdTBfxU5LDdTwiVvocpE(Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/venter/hopweb/AppConvertActivity;Landroid/content/DialogInterface;I)V
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/venter/hopweb/AppConvertActivity;->onCreate$lambda$2$lambda$1(Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/venter/hopweb/AppConvertActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$_K_2xabbhc4IVEqZu6FvFWNGy3E(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ColorLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;Landroid/content/DialogInterface;I)V
    .registers 22

    invoke-static/range {p0 .. p21}, Lcom/venter/hopweb/AppConvertActivity;->onCreate$lambda$5$lambda$4(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ColorLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$g4pi34iY8SLePFKnVu3szQYx294(Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/ColorLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;Landroid/view/View;)V
    .registers 21

    invoke-static/range {p0 .. p20}, Lcom/venter/hopweb/AppConvertActivity;->onCreate$lambda$5(Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/ColorLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$q2T22KSs0mw4uDhpHApACuixUzI(Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;)V
    .registers 10

    invoke-static/range {p0 .. p9}, Lcom/venter/hopweb/AppConvertActivity;->onCreate$lambda$5$runBuild$lambda$3(Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uh1PbDzO3VHQifb-b2uIYIncQo4(Lcom/venter/hopweb/AppConvertActivity;Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/view/View;)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/venter/hopweb/AppConvertActivity;->onCreate$lambda$2(Lcom/venter/hopweb/AppConvertActivity;Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 30
    invoke-direct {p0}, Lcom/venter/hopweb/BaseActivity;-><init>()V

    const/4 v0, 0x1

    .line 40
    iput v0, p0, Lcom/venter/hopweb/AppConvertActivity;->versionCode:I

    const v1, 0xdfa1

    .line 42
    iput v1, p0, Lcom/venter/hopweb/AppConvertActivity;->phpServerPort:I

    .line 46
    iput-boolean v0, p0, Lcom/venter/hopweb/AppConvertActivity;->isAllowLongClick:Z

    .line 47
    iput-boolean v0, p0, Lcom/venter/hopweb/AppConvertActivity;->isShowLoadingUI:Z

    .line 48
    iput-boolean v0, p0, Lcom/venter/hopweb/AppConvertActivity;->isAllowZoom:Z

    .line 53
    iput-boolean v0, p0, Lcom/venter/hopweb/AppConvertActivity;->isAllowSwipeRefresh:Z

    return-void
.end method

.method private static final onCreate$lambda$0(Lcom/venter/hopweb/AppConvertActivity;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/widget/ImageView;Landroid/view/View;)V
    .registers 6

    const-string p3, "this$0"

    invoke-static {p0, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$appIconBitmap"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$iconView"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 128
    new-instance p3, Lcom/venter/filepicker/FilePicker;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    iget-boolean v1, p0, Lcom/venter/hopweb/AppConvertActivity;->isNightMode:Z

    invoke-direct {p3, v0, v1}, Lcom/venter/filepicker/FilePicker;-><init>(Landroid/content/Context;Z)V

    const/4 v0, 0x0

    .line 129
    invoke-virtual {p3, v0}, Lcom/venter/filepicker/FilePicker;->setForPickingFolder(Z)V

    .line 130
    invoke-virtual {p0}, Lcom/venter/hopweb/AppConvertActivity;->getProjectFolder()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/venter/filepicker/FilePicker;->setHomeFolder(Ljava/io/File;)V

    .line 131
    invoke-virtual {p3}, Lcom/venter/filepicker/FilePicker;->show()V

    .line 132
    new-instance v0, Lcom/venter/hopweb/AppConvertActivity$onCreate$1$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/venter/hopweb/AppConvertActivity$onCreate$1$1;-><init>(Lcom/venter/hopweb/AppConvertActivity;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/widget/ImageView;)V

    check-cast v0, Lcom/venter/filepicker/OnSelectedListener;

    invoke-virtual {p3, v0}, Lcom/venter/filepicker/FilePicker;->setOnSelectedListener(Lcom/venter/filepicker/OnSelectedListener;)V

    return-void
.end method

.method private static final onCreate$lambda$2(Lcom/venter/hopweb/AppConvertActivity;Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/view/View;)V
    .registers 8

    const-string p3, "this$0"

    invoke-static {p0, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$splashView"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$appIconBitmap"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 275
    new-instance p3, Lcom/venter/hopweb/w/Dl;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-direct {p3, v0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 276
    iget-object v0, p3, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f10024d

    .line 277
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const v2, 0x7f10023b

    .line 278
    invoke-virtual {p0, v2}, Lcom/venter/hopweb/AppConvertActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "getString(R.string.same_as_app_icon)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const v2, 0x7f1000ad

    .line 279
    invoke-virtual {p0, v2}, Lcom/venter/hopweb/AppConvertActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "getString(R.string.choose_new_image)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 278
    check-cast v1, [Ljava/lang/CharSequence;

    new-instance v2, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p1, p2, p0}, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda2;-><init>(Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/venter/hopweb/AppConvertActivity;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 313
    invoke-virtual {p3}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final onCreate$lambda$2$lambda$1(Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/venter/hopweb/AppConvertActivity;Landroid/content/DialogInterface;I)V
    .registers 5

    const-string p3, "$splashView"

    invoke-static {p0, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$appIconBitmap"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "this$0"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p4, :cond_38

    const/4 p1, 0x1

    if-eq p4, p1, :cond_15

    goto :goto_46

    .line 287
    :cond_15
    new-instance p1, Lcom/venter/filepicker/FilePicker;

    move-object p3, p2

    check-cast p3, Landroid/content/Context;

    iget-boolean p4, p2, Lcom/venter/hopweb/AppConvertActivity;->isNightMode:Z

    invoke-direct {p1, p3, p4}, Lcom/venter/filepicker/FilePicker;-><init>(Landroid/content/Context;Z)V

    const/4 p3, 0x0

    .line 288
    invoke-virtual {p1, p3}, Lcom/venter/filepicker/FilePicker;->setForPickingFolder(Z)V

    .line 289
    invoke-virtual {p2}, Lcom/venter/hopweb/AppConvertActivity;->getProjectFolder()Ljava/io/File;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/venter/filepicker/FilePicker;->setHomeFolder(Ljava/io/File;)V

    .line 290
    invoke-virtual {p1}, Lcom/venter/filepicker/FilePicker;->show()V

    .line 291
    new-instance p3, Lcom/venter/hopweb/AppConvertActivity$onCreate$2$1$1;

    invoke-direct {p3, p2, p0}, Lcom/venter/hopweb/AppConvertActivity$onCreate$2$1$1;-><init>(Lcom/venter/hopweb/AppConvertActivity;Landroid/widget/ImageView;)V

    check-cast p3, Lcom/venter/filepicker/OnSelectedListener;

    invoke-virtual {p1, p3}, Lcom/venter/filepicker/FilePicker;->setOnSelectedListener(Lcom/venter/filepicker/OnSelectedListener;)V

    goto :goto_46

    .line 283
    :cond_38
    iget-object p1, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 284
    invoke-virtual {p2}, Lcom/venter/hopweb/AppConvertActivity;->getAppIconPath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/venter/hopweb/AppConvertActivity;->setSplashPath(Ljava/lang/String;)V

    :goto_46
    return-void
.end method

.method private static final onCreate$lambda$5(Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/ColorLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;Landroid/view/View;)V
    .registers 45

    move-object/from16 v2, p0

    move-object/from16 v14, p1

    move-object/from16 v8, p2

    const-string v0, "this$0"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$homepageTl"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$titleBarBgColorCl"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$withPHPEnvFeedSwitcher"

    move-object/from16 v15, p3

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$appNameTl"

    move-object/from16 v1, p4

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$packageNameTl"

    move-object/from16 v3, p5

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$versionNameTl"

    move-object/from16 v4, p6

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$versionCodeTl"

    move-object/from16 v5, p7

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$fullScreenFeedSwitcher"

    move-object/from16 v6, p8

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$isHideTitleBarFeedSwitcher"

    move-object/from16 v7, p9

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$isAllowLongClickFeedSwitcher"

    move-object/from16 v9, p10

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$isShowLoadingUIFeedSwitcher"

    move-object/from16 v10, p11

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$isAllowZoomFeedSwitcher"

    move-object/from16 v11, p12

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$isPCModeFeedSwitcher"

    move-object/from16 v12, p13

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$isAllowAutoplaySwitcher"

    move-object/from16 v13, p14

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$phpServerPortNl"

    move-object/from16 v15, p15

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$isAllowSwipeRefreshSwitcher"

    move-object/from16 v15, p16

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$isAllowCameraSwitcher"

    move-object/from16 v15, p17

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$isAllowMicrophoneSwitcher"

    move-object/from16 v15, p18

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$screenRotationSettingsCl"

    move-object/from16 v15, p19

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 422
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getProjectFolder()Ljava/io/File;

    move-result-object v1

    iget-object v3, v14, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 423
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const v3, 0x104000a

    if-eqz v1, :cond_166

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_b0

    goto/16 :goto_166

    .line 430
    :cond_b0
    iget-object v0, v8, Lcom/venter/hopweb/w/base/ColorLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_d0

    .line 432
    new-instance v0, Lcom/venter/hopweb/w/Dl;

    move-object v1, v2

    check-cast v1, Landroid/content/Context;

    const v2, 0x7f10015a

    const v4, 0x7f100264

    invoke-direct {v0, v1, v2, v4, v3}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;III)V

    return-void

    .line 437
    :cond_d0
    invoke-virtual/range {p3 .. p3}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/widget/SwitchCompat;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_13a

    .line 439
    new-instance v1, Lcom/venter/hopweb/w/Dl;

    move-object v0, v2

    check-cast v0, Landroid/content/Context;

    invoke-direct {v1, v0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 440
    iget-object v0, v1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v3, 0x7f10028a

    invoke-virtual {v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v3, 0x7f10028b

    .line 441
    invoke-virtual {v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v3

    .line 442
    new-instance v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;

    move-object/from16 v21, v0

    move-object/from16 v22, v1

    move-object/from16 v1, p4

    move-object/from16 v2, p0

    move-object/from16 v23, v3

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    move-object/from16 v6, p8

    move-object/from16 v7, p9

    move-object/from16 v8, p2

    move-object/from16 v9, p10

    move-object/from16 v10, p11

    move-object/from16 v11, p12

    move-object/from16 v12, p13

    move-object/from16 v13, p14

    move-object/from16 v14, p1

    move-object/from16 v15, p3

    move-object/from16 v16, p15

    move-object/from16 v17, p16

    move-object/from16 v18, p17

    move-object/from16 v19, p18

    move-object/from16 v20, p19

    invoke-direct/range {v0 .. v20}, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ColorLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;)V

    move-object/from16 v1, v21

    move-object/from16 v0, v23

    const v3, 0x104000a

    invoke-virtual {v0, v3, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 445
    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 446
    invoke-virtual/range {v22 .. v22}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    goto :goto_165

    :cond_13a
    move-object/from16 v0, p4

    move-object/from16 v1, p0

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    move-object/from16 v4, p7

    move-object/from16 v5, p8

    move-object/from16 v6, p9

    move-object/from16 v7, p2

    move-object/from16 v8, p10

    move-object/from16 v9, p11

    move-object/from16 v10, p12

    move-object/from16 v11, p13

    move-object/from16 v12, p14

    move-object/from16 v13, p1

    move-object/from16 v14, p3

    move-object/from16 v15, p15

    move-object/from16 v16, p16

    move-object/from16 v17, p17

    move-object/from16 v18, p18

    move-object/from16 v19, p19

    .line 450
    invoke-static/range {v0 .. v19}, Lcom/venter/hopweb/AppConvertActivity;->onCreate$lambda$5$runBuild(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ColorLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;)V

    :goto_165
    return-void

    .line 425
    :cond_166
    :goto_166
    new-instance v0, Lcom/venter/hopweb/w/Dl;

    move-object v1, v2

    check-cast v1, Landroid/content/Context;

    const v2, 0x7f100159

    const v4, 0x7f100137

    invoke-direct {v0, v1, v2, v4, v3}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;III)V

    return-void
.end method

.method private static final onCreate$lambda$5$lambda$4(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ColorLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;Landroid/content/DialogInterface;I)V
    .registers 38

    const-string v0, "$appNameTl"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$packageNameTl"

    move-object/from16 v3, p2

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$versionNameTl"

    move-object/from16 v4, p3

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$versionCodeTl"

    move-object/from16 v5, p4

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$fullScreenFeedSwitcher"

    move-object/from16 v6, p5

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$isHideTitleBarFeedSwitcher"

    move-object/from16 v7, p6

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$titleBarBgColorCl"

    move-object/from16 v8, p7

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$isAllowLongClickFeedSwitcher"

    move-object/from16 v9, p8

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$isShowLoadingUIFeedSwitcher"

    move-object/from16 v10, p9

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$isAllowZoomFeedSwitcher"

    move-object/from16 v11, p10

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$isPCModeFeedSwitcher"

    move-object/from16 v12, p11

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$isAllowAutoplaySwitcher"

    move-object/from16 v13, p12

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$homepageTl"

    move-object/from16 v14, p13

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$withPHPEnvFeedSwitcher"

    move-object/from16 v15, p14

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$phpServerPortNl"

    move-object/from16 v1, p15

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$isAllowSwipeRefreshSwitcher"

    move-object/from16 v1, p16

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$isAllowCameraSwitcher"

    move-object/from16 v1, p17

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$isAllowMicrophoneSwitcher"

    move-object/from16 v1, p18

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$screenRotationSettingsCl"

    move-object/from16 v1, p19

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 443
    invoke-static/range {p0 .. p19}, Lcom/venter/hopweb/AppConvertActivity;->onCreate$lambda$5$runBuild(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ColorLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;)V

    return-void
.end method

.method private static final onCreate$lambda$5$runBuild(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ColorLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;)V
    .registers 33

    .line 349
    new-instance v0, Lcom/google/gson/JsonObject;

    invoke-direct {v0}, Lcom/google/gson/JsonObject;-><init>()V

    move-object v3, p0

    .line 350
    iget-object v1, v3, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "appName"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "appIconPath"

    .line 351
    invoke-virtual {p1}, Lcom/venter/hopweb/AppConvertActivity;->getAppIconPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "splashPath"

    .line 352
    invoke-virtual {p1}, Lcom/venter/hopweb/AppConvertActivity;->getSplashPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object v4, p2

    .line 353
    iget-object v1, v4, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "packageName"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v6, p3

    .line 354
    iget-object v1, v6, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "versionName"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v5, p4

    .line 355
    iget-object v1, v5, Lcom/venter/hopweb/w/base/NumLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    const-string/jumbo v2, "versionCode"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    .line 356
    invoke-virtual/range {p5 .. p5}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/widget/SwitchCompat;->isChecked()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isFullscreen"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 357
    invoke-virtual/range {p6 .. p6}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/widget/SwitchCompat;->isChecked()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isHideTitleBar"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Boolean;)V

    move-object/from16 v1, p7

    .line 358
    iget-object v1, v1, Lcom/venter/hopweb/w/base/ColorLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v7, "#"

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "titleBarBackgroundColor"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 359
    invoke-virtual/range {p8 .. p8}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/widget/SwitchCompat;->isChecked()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isAllowLongClick"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 360
    invoke-virtual/range {p9 .. p9}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/widget/SwitchCompat;->isChecked()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isShowLoadingUI"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 361
    invoke-virtual/range {p10 .. p10}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/widget/SwitchCompat;->isChecked()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isAllowZoom"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 362
    invoke-virtual/range {p11 .. p11}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/widget/SwitchCompat;->isChecked()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isPCMode"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 363
    invoke-virtual/range {p12 .. p12}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/widget/SwitchCompat;->isChecked()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isAllowAutoplay"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Boolean;)V

    move-object/from16 v1, p13

    .line 364
    iget-object v1, v1, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "homePage"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    invoke-virtual/range {p14 .. p14}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/widget/SwitchCompat;->isChecked()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string/jumbo v2, "withPHPEnv"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Boolean;)V

    move-object/from16 v1, p15

    .line 366
    iget-object v1, v1, Lcom/venter/hopweb/w/base/NumLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    const-string v2, "PHPPort"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    .line 367
    invoke-virtual/range {p16 .. p16}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/widget/SwitchCompat;->isChecked()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isAllowSwipeRefresh"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 368
    invoke-virtual/range {p17 .. p17}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/widget/SwitchCompat;->isChecked()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isAllowCamera"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 369
    invoke-virtual/range {p18 .. p18}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/widget/SwitchCompat;->isChecked()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isAllowMicrophone"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Boolean;)V

    move-object/from16 v8, p19

    .line 370
    iget-object v1, v8, Lcom/venter/hopweb/w/base/ChoiceLayout;->Acs:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    const-string v2, "screenRotationMethod"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    .line 372
    invoke-virtual {v0}, Lcom/google/gson/JsonObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/venter/hopweb/AppConvertActivity;->getConfigFile()Ljava/io/File;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->write(Ljava/lang/String;Ljava/io/File;)V

    .line 374
    move-object v0, p1

    check-cast v0, Landroid/app/Activity;

    new-instance v12, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;

    move-object v1, v12

    move-object v2, p1

    move-object/from16 v7, p14

    move-object/from16 v9, p17

    move-object/from16 v10, p18

    move-object/from16 v11, p5

    invoke-direct/range {v1 .. v11}, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;)V

    const/4 v1, 0x0

    invoke-static {v1, v0, v12}, Lcom/venter/hopweb/u/Utils;->showWaitAndRunInThread(ZLandroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method

.method private static final onCreate$lambda$5$runBuild$lambda$3(Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;)V
    .registers 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p6

    const-string v6, "this$0"

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "$appNameTl"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "$packageNameTl"

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "$versionCodeTl"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "$versionNameTl"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "$withPHPEnvFeedSwitcher"

    move-object/from16 v7, p5

    invoke-static {v7, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "$screenRotationSettingsCl"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "$isAllowCameraSwitcher"

    move-object/from16 v8, p7

    invoke-static {v8, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "$isAllowMicrophoneSwitcher"

    move-object/from16 v9, p8

    invoke-static {v9, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "$fullScreenFeedSwitcher"

    move-object/from16 v10, p9

    invoke-static {v10, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 375
    new-instance v6, Lcom/venter/venterweaver/AppInfModel;

    invoke-direct {v6}, Lcom/venter/venterweaver/AppInfModel;-><init>()V

    .line 376
    new-instance v11, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getProjectFolder()Ljava/io/File;

    move-result-object v12

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getAppIconPath()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v12, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6, v11}, Lcom/venter/venterweaver/AppInfModel;->setAppIconFile(Ljava/io/File;)V

    .line 377
    iget-object v1, v1, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/venter/venterweaver/AppInfModel;->setAppName(Ljava/lang/String;)V

    .line 378
    iget-object v1, v2, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/venter/venterweaver/AppInfModel;->setPackageName(Ljava/lang/String;)V

    .line 379
    iget-object v1, v3, Lcom/venter/hopweb/w/base/NumLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v6, v1}, Lcom/venter/venterweaver/AppInfModel;->setVersionCode(I)V

    .line 380
    iget-object v1, v4, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/venter/venterweaver/AppInfModel;->setVersionName(Ljava/lang/String;)V

    .line 381
    new-instance v1, Lcom/venter/venterweaver/Weaver;

    move-object v2, v0

    check-cast v2, Landroid/content/Context;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getConfigFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getProjectFolder()Ljava/io/File;

    move-result-object v11

    new-instance v4, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$1;

    invoke-direct {v4, v0}, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$1;-><init>(Lcom/venter/hopweb/AppConvertActivity;)V

    move-object v12, v4

    check-cast v12, Lcom/venter/venterweaver/ErrorListener;

    .line 392
    new-instance v4, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2;

    invoke-direct {v4, v0}, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2;-><init>(Lcom/venter/hopweb/AppConvertActivity;)V

    move-object v13, v4

    check-cast v13, Lcom/venter/venterweaver/FinishListener;

    .line 414
    invoke-virtual/range {p5 .. p5}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/appcompat/widget/SwitchCompat;->isChecked()Z

    move-result v14

    new-instance v15, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getProjectFolder()Ljava/io/File;

    move-result-object v4

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getSplashPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v15, v4, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 415
    iget-object v0, v5, Lcom/venter/hopweb/w/base/ChoiceLayout;->Acs:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v16

    .line 416
    invoke-virtual/range {p7 .. p7}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/widget/SwitchCompat;->isChecked()Z

    move-result v17

    .line 417
    invoke-virtual/range {p8 .. p8}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/widget/SwitchCompat;->isChecked()Z

    move-result v18

    .line 418
    invoke-virtual/range {p9 .. p9}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/widget/SwitchCompat;->isChecked()Z

    move-result v19

    move-object v7, v1

    move-object v8, v2

    move-object v9, v6

    move-object v10, v3

    .line 381
    invoke-direct/range {v7 .. v19}, Lcom/venter/venterweaver/Weaver;-><init>(Landroid/content/Context;Lcom/venter/venterweaver/AppInfModel;Ljava/io/File;Ljava/io/File;Lcom/venter/venterweaver/ErrorListener;Lcom/venter/venterweaver/FinishListener;ZLjava/io/File;IZZZ)V

    .line 418
    invoke-virtual {v1}, Lcom/venter/venterweaver/Weaver;->buildAPK()V

    return-void
.end method


# virtual methods
.method public final getAppIconPath()Ljava/lang/String;
    .registers 2

    .line 36
    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity;->appIconPath:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "appIconPath"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getAppName()Ljava/lang/String;
    .registers 2

    .line 35
    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity;->appName:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "appName"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getAppPackageName()Ljava/lang/String;
    .registers 2

    .line 38
    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity;->appPackageName:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "appPackageName"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getBinding()Lcom/venter/hopweb/databinding/AppConvertBinding;
    .registers 2

    .line 31
    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity;->binding:Lcom/venter/hopweb/databinding/AppConvertBinding;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "binding"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getConfigFile()Ljava/io/File;
    .registers 2

    .line 32
    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity;->configFile:Ljava/io/File;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "configFile"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getHomePage()Ljava/lang/String;
    .registers 2

    .line 51
    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity;->homePage:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "homePage"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getPhpServerPort()I
    .registers 2

    .line 42
    iget v0, p0, Lcom/venter/hopweb/AppConvertActivity;->phpServerPort:I

    return v0
.end method

.method public final getProjectFolder()Ljava/io/File;
    .registers 2

    .line 33
    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity;->projectFolder:Ljava/io/File;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "projectFolder"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getScreenRotation()I
    .registers 2

    .line 52
    iget v0, p0, Lcom/venter/hopweb/AppConvertActivity;->screenRotation:I

    return v0
.end method

.method public final getSplashPath()Ljava/lang/String;
    .registers 2

    .line 37
    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity;->splashPath:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "splashPath"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getTitleBarBackgroundColor()Ljava/lang/String;
    .registers 2

    .line 45
    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity;->titleBarBackgroundColor:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "titleBarBackgroundColor"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getVersionCode()I
    .registers 2

    .line 40
    iget v0, p0, Lcom/venter/hopweb/AppConvertActivity;->versionCode:I

    return v0
.end method

.method public final getVersionName()Ljava/lang/String;
    .registers 2

    .line 39
    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity;->versionName:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string/jumbo v0, "versionName"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getWithPHPEnv()Z
    .registers 2

    .line 41
    iget-boolean v0, p0, Lcom/venter/hopweb/AppConvertActivity;->withPHPEnv:Z

    return v0
.end method

.method public final isAllowCamera()Z
    .registers 2

    .line 54
    iget-boolean v0, p0, Lcom/venter/hopweb/AppConvertActivity;->isAllowCamera:Z

    return v0
.end method

.method public final isAllowLongClick()Z
    .registers 2

    .line 46
    iget-boolean v0, p0, Lcom/venter/hopweb/AppConvertActivity;->isAllowLongClick:Z

    return v0
.end method

.method public final isAllowMicrophone()Z
    .registers 2

    .line 55
    iget-boolean v0, p0, Lcom/venter/hopweb/AppConvertActivity;->isAllowMicrophone:Z

    return v0
.end method

.method public final isAllowSwipeRefresh()Z
    .registers 2

    .line 53
    iget-boolean v0, p0, Lcom/venter/hopweb/AppConvertActivity;->isAllowSwipeRefresh:Z

    return v0
.end method

.method public final isAllowZoom()Z
    .registers 2

    .line 48
    iget-boolean v0, p0, Lcom/venter/hopweb/AppConvertActivity;->isAllowZoom:Z

    return v0
.end method

.method public final isAutoplay()Z
    .registers 2

    .line 50
    iget-boolean v0, p0, Lcom/venter/hopweb/AppConvertActivity;->isAutoplay:Z

    return v0
.end method

.method public final isFullscreen()Z
    .registers 2

    .line 43
    iget-boolean v0, p0, Lcom/venter/hopweb/AppConvertActivity;->isFullscreen:Z

    return v0
.end method

.method public final isHideTitleBar()Z
    .registers 2

    .line 44
    iget-boolean v0, p0, Lcom/venter/hopweb/AppConvertActivity;->isHideTitleBar:Z

    return v0
.end method

.method public final isPCMode()Z
    .registers 2

    .line 49
    iget-boolean v0, p0, Lcom/venter/hopweb/AppConvertActivity;->isPCMode:Z

    return v0
.end method

.method public final isShowLoadingUI()Z
    .registers 2

    .line 47
    iget-boolean v0, p0, Lcom/venter/hopweb/AppConvertActivity;->isShowLoadingUI:Z

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 44

    move-object/from16 v8, p0

    .line 58
    invoke-super/range {p0 .. p1}, Lcom/venter/hopweb/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 59
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "projectPath"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Lcom/venter/hopweb/AppConvertActivity;->setProjectFolder(Ljava/io/File;)V

    .line 61
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-static {v0}, Lcom/venter/hopweb/databinding/AppConvertBinding;->inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/AppConvertBinding;

    move-result-object v0

    const-string v1, "inflate(layoutInflater)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Lcom/venter/hopweb/AppConvertActivity;->setBinding(Lcom/venter/hopweb/databinding/AppConvertBinding;)V

    .line 62
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getBinding()Lcom/venter/hopweb/databinding/AppConvertBinding;

    move-result-object v0

    invoke-virtual {v0}, Lcom/venter/hopweb/databinding/AppConvertBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v8, v0}, Lcom/venter/hopweb/AppConvertActivity;->setContentView(Landroid/view/View;)V

    .line 64
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getProjectFolder()Ljava/io/File;

    move-result-object v1

    const-string v2, ".hopweb/app-config.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Lcom/venter/hopweb/AppConvertActivity;->setConfigFile(Ljava/io/File;)V

    .line 69
    :goto_45
    :try_start_45
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getConfigFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_70

    .line 71
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getConfigFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_60

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 72
    :cond_60
    move-object v0, v8

    check-cast v0, Landroid/content/Context;

    const-string v1, "app-config.json"

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getConfigFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/venter/hopweb/u/Utils;->copyDataToSD(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    :cond_70
    new-instance v0, Ljava/io/FileReader;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getConfigFile()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    check-cast v0, Ljava/io/Reader;

    invoke-static {v0}, Lcom/google/gson/JsonParser;->parseReader(Ljava/io/Reader;)Lcom/google/gson/JsonElement;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.google.gson.JsonObject"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/google/gson/JsonObject;

    const-string v1, "appName"

    .line 76
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "appConfigObject.get(\"appName\").asString"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Lcom/venter/hopweb/AppConvertActivity;->setAppName(Ljava/lang/String;)V

    const-string v1, "appIconPath"

    .line 77
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "appConfigObject.get(\"appIconPath\").asString"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Lcom/venter/hopweb/AppConvertActivity;->setAppIconPath(Ljava/lang/String;)V

    const-string v1, "splashPath"

    .line 78
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "appConfigObject.get(\"splashPath\").asString"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Lcom/venter/hopweb/AppConvertActivity;->setSplashPath(Ljava/lang/String;)V

    .line 79
    new-instance v1, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getProjectFolder()Ljava/io/File;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getAppIconPath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 80
    new-instance v2, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getProjectFolder()Ljava/io/File;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getSplashPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 81
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_e8

    .line 83
    move-object v3, v8

    check-cast v3, Landroid/content/Context;

    const-string v4, "doc_icon.png"

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v4, v1}, Lcom/venter/hopweb/u/Utils;->copyDataToSD(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    :cond_e8
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_f5

    .line 87
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getAppIconPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Lcom/venter/hopweb/AppConvertActivity;->setSplashPath(Ljava/lang/String;)V

    :cond_f5
    const-string v1, "packageName"

    .line 90
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "appConfigObject.get(\"packageName\").asString"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Lcom/venter/hopweb/AppConvertActivity;->setAppPackageName(Ljava/lang/String;)V

    const-string/jumbo v1, "versionName"

    .line 91
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "appConfigObject.get(\"versionName\").asString"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Lcom/venter/hopweb/AppConvertActivity;->setVersionName(Ljava/lang/String;)V

    const-string/jumbo v1, "versionCode"

    .line 92
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result v1

    iput v1, v8, Lcom/venter/hopweb/AppConvertActivity;->versionCode:I

    const-string v1, "isFullscreen"

    .line 93
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v1

    iput-boolean v1, v8, Lcom/venter/hopweb/AppConvertActivity;->isFullscreen:Z

    const-string v1, "isHideTitleBar"

    .line 94
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v1

    iput-boolean v1, v8, Lcom/venter/hopweb/AppConvertActivity;->isHideTitleBar:Z

    const-string v1, "titleBarBackgroundColor"

    .line 95
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "appConfigObject.get(\"tit\u2026ackgroundColor\").asString"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Lcom/venter/hopweb/AppConvertActivity;->setTitleBarBackgroundColor(Ljava/lang/String;)V

    const-string v1, "isAllowLongClick"

    .line 96
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v1

    iput-boolean v1, v8, Lcom/venter/hopweb/AppConvertActivity;->isAllowLongClick:Z

    const-string v1, "isShowLoadingUI"

    .line 97
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v1

    iput-boolean v1, v8, Lcom/venter/hopweb/AppConvertActivity;->isShowLoadingUI:Z

    const-string v1, "isAllowZoom"

    .line 98
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v1

    iput-boolean v1, v8, Lcom/venter/hopweb/AppConvertActivity;->isAllowZoom:Z

    const-string v1, "isPCMode"

    .line 99
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v1

    iput-boolean v1, v8, Lcom/venter/hopweb/AppConvertActivity;->isPCMode:Z

    const-string v1, "isAllowAutoplay"

    .line 100
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v1

    iput-boolean v1, v8, Lcom/venter/hopweb/AppConvertActivity;->isAutoplay:Z

    const-string v1, "homePage"

    .line 101
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "appConfigObject.get(\"homePage\").asString"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Lcom/venter/hopweb/AppConvertActivity;->setHomePage(Ljava/lang/String;)V

    const-string v1, "screenRotationMethod"

    .line 102
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result v1

    iput v1, v8, Lcom/venter/hopweb/AppConvertActivity;->screenRotation:I

    const-string/jumbo v1, "withPHPEnv"

    .line 103
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v1

    iput-boolean v1, v8, Lcom/venter/hopweb/AppConvertActivity;->withPHPEnv:Z

    const-string v1, "PHPPort"

    .line 104
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result v1

    iput v1, v8, Lcom/venter/hopweb/AppConvertActivity;->phpServerPort:I

    const-string v1, "isAllowSwipeRefresh"

    .line 105
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v1

    iput-boolean v1, v8, Lcom/venter/hopweb/AppConvertActivity;->isAllowSwipeRefresh:Z

    const-string v1, "isAllowCamera"

    .line 106
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v1

    iput-boolean v1, v8, Lcom/venter/hopweb/AppConvertActivity;->isAllowCamera:Z

    const-string v1, "isAllowMicrophone"

    .line 107
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v0

    iput-boolean v0, v8, Lcom/venter/hopweb/AppConvertActivity;->isAllowMicrophone:Z
    :try_end_1e8
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_1e8} :catch_692

    .line 117
    new-instance v0, Landroid/widget/ImageView;

    move-object v1, v8

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 118
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 119
    new-instance v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    new-instance v4, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getProjectFolder()Ljava/io/File;

    move-result-object v5

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getAppIconPath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    const-string v5, "decodeFile(File(projectFolder,appIconPath).path)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v4, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 120
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42480000    # 50.0f

    invoke-static {v1, v5}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v1, v5}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    iget-object v4, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v4, Landroid/graphics/Bitmap;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 122
    new-instance v4, Lcom/venter/hopweb/w/base/ObjectLayout;

    invoke-direct {v4, v1}, Lcom/venter/hopweb/w/base/ObjectLayout;-><init>(Landroid/content/Context;)V

    const v6, 0x7f100079

    const/4 v7, -0x1

    const/4 v15, 0x0

    .line 123
    invoke-virtual {v4, v7, v15, v6, v15}, Lcom/venter/hopweb/w/base/ObjectLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 124
    iget-object v6, v4, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    move-object v9, v0

    check-cast v9, Landroid/view/View;

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    new-instance v6, Lcom/venter/hopweb/w/base/FeedCup;

    invoke-direct {v6, v1}, Lcom/venter/hopweb/w/base/FeedCup;-><init>(Landroid/content/Context;)V

    .line 126
    check-cast v4, Landroid/view/View;

    invoke-virtual {v6, v4}, Lcom/venter/hopweb/w/base/FeedCup;->addView(Landroid/view/View;)V

    .line 127
    new-instance v4, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda3;

    invoke-direct {v4, v8, v3, v0}, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda3;-><init>(Lcom/venter/hopweb/AppConvertActivity;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/widget/ImageView;)V

    invoke-virtual {v6, v4}, Lcom/venter/hopweb/w/base/FeedCup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 152
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getBinding()Lcom/venter/hopweb/databinding/AppConvertBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/AppConvertBinding;->lyOptionsBowl:Landroid/widget/LinearLayout;

    check-cast v6, Landroid/view/View;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    new-instance v6, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-direct {v6, v1}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const v0, 0x7f10007b

    .line 155
    invoke-virtual {v6, v7, v15, v0, v15}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 156
    iget-object v0, v6, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getAppName()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 158
    new-instance v4, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-direct {v4, v1}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const v0, 0x7f10007c

    .line 159
    invoke-virtual {v4, v7, v15, v0, v15}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 160
    iget-object v0, v4, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getAppPackageName()Ljava/lang/String;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    invoke-virtual {v0, v9}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 162
    new-instance v0, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-direct {v0, v1}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const v9, 0x7f10007e

    .line 163
    invoke-virtual {v0, v7, v15, v9, v15}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 164
    iget-object v9, v0, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getVersionName()Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v9, v10}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 166
    new-instance v14, Lcom/venter/hopweb/w/base/NumLayout;

    invoke-direct {v14, v1}, Lcom/venter/hopweb/w/base/NumLayout;-><init>(Landroid/content/Context;)V

    const/16 v17, 0x0

    const/16 v18, -0x1

    const/16 v19, 0x0

    const v20, 0x7f10007d

    const/16 v21, 0x0

    move-object/from16 v16, v14

    .line 167
    invoke-virtual/range {v16 .. v21}, Lcom/venter/hopweb/w/base/NumLayout;->build(ZILjava/lang/String;ILjava/lang/Object;)V

    .line 168
    iget-object v9, v14, Lcom/venter/hopweb/w/base/NumLayout;->Acet:Landroid/widget/EditText;

    iget v10, v8, Lcom/venter/hopweb/AppConvertActivity;->versionCode:I

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v9, v10}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 170
    new-instance v9, Lcom/venter/hopweb/w/base/FeedCup;

    invoke-direct {v9, v1}, Lcom/venter/hopweb/w/base/FeedCup;-><init>(Landroid/content/Context;)V

    .line 171
    move-object v10, v6

    check-cast v10, Landroid/view/View;

    invoke-virtual {v9, v10}, Lcom/venter/hopweb/w/base/FeedCup;->addView(Landroid/view/View;)V

    .line 172
    move-object v10, v4

    check-cast v10, Landroid/view/View;

    invoke-virtual {v9, v10}, Lcom/venter/hopweb/w/base/FeedCup;->addView(Landroid/view/View;)V

    .line 173
    move-object v10, v0

    check-cast v10, Landroid/view/View;

    invoke-virtual {v9, v10}, Lcom/venter/hopweb/w/base/FeedCup;->addView(Landroid/view/View;)V

    .line 174
    move-object v10, v14

    check-cast v10, Landroid/view/View;

    invoke-virtual {v9, v10}, Lcom/venter/hopweb/w/base/FeedCup;->addView(Landroid/view/View;)V

    .line 175
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getBinding()Lcom/venter/hopweb/databinding/AppConvertBinding;

    move-result-object v10

    iget-object v10, v10, Lcom/venter/hopweb/databinding/AppConvertBinding;->lyOptionsBowl:Landroid/widget/LinearLayout;

    check-cast v9, Landroid/view/View;

    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 177
    new-instance v13, Lcom/venter/hopweb/w/base/ColorLayout;

    invoke-direct {v13, v1}, Lcom/venter/hopweb/w/base/ColorLayout;-><init>(Landroid/content/Context;)V

    const v9, 0x7f100263

    .line 178
    invoke-virtual {v13, v7, v15, v9, v15}, Lcom/venter/hopweb/w/base/ColorLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 179
    iget-object v9, v13, Lcom/venter/hopweb/w/base/ColorLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getTitleBarBackgroundColor()Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x1

    invoke-virtual {v10, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    const-string v11, "this as java.lang.String).substring(startIndex)"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v9, v10}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 181
    new-instance v11, Lcom/venter/hopweb/w/base/ChoiceLayout;

    invoke-direct {v11, v1}, Lcom/venter/hopweb/w/base/ChoiceLayout;-><init>(Landroid/content/Context;)V

    const v20, 0x7f100240

    const v9, 0x7f100084

    .line 183
    invoke-virtual {v8, v9}, Lcom/venter/hopweb/AppConvertActivity;->getString(I)Ljava/lang/String;

    move-result-object v9

    const v10, 0x7f100212

    invoke-virtual {v8, v10}, Lcom/venter/hopweb/AppConvertActivity;->getString(I)Ljava/lang/String;

    move-result-object v10

    const v12, 0x7f10016a

    invoke-virtual {v8, v12}, Lcom/venter/hopweb/AppConvertActivity;->getString(I)Ljava/lang/String;

    move-result-object v12

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string/jumbo v9, "|"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    move-object/from16 v16, v11

    .line 182
    invoke-virtual/range {v16 .. v21}, Lcom/venter/hopweb/w/base/ChoiceLayout;->build(ZILjava/lang/String;ILjava/lang/Object;)V

    .line 184
    iget-object v5, v11, Lcom/venter/hopweb/w/base/ChoiceLayout;->Acs:Landroid/widget/Spinner;

    iget v9, v8, Lcom/venter/hopweb/AppConvertActivity;->screenRotation:I

    const/4 v12, 0x0

    invoke-virtual {v5, v9, v12}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 186
    new-instance v5, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-direct {v5, v1}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const v9, 0x7f100078

    .line 187
    invoke-virtual {v5, v7, v15, v9, v15}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 188
    iget-object v9, v5, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getHomePage()Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v9, v10}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 190
    new-instance v9, Lcom/venter/hopweb/w/base/FeedCup;

    invoke-direct {v9, v1}, Lcom/venter/hopweb/w/base/FeedCup;-><init>(Landroid/content/Context;)V

    .line 191
    move-object v10, v13

    check-cast v10, Landroid/view/View;

    invoke-virtual {v9, v10}, Lcom/venter/hopweb/w/base/FeedCup;->addView(Landroid/view/View;)V

    .line 192
    move-object v10, v11

    check-cast v10, Landroid/view/View;

    invoke-virtual {v9, v10}, Lcom/venter/hopweb/w/base/FeedCup;->addView(Landroid/view/View;)V

    .line 193
    move-object v10, v5

    check-cast v10, Landroid/view/View;

    invoke-virtual {v9, v10}, Lcom/venter/hopweb/w/base/FeedCup;->addView(Landroid/view/View;)V

    .line 194
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getBinding()Lcom/venter/hopweb/databinding/AppConvertBinding;

    move-result-object v10

    iget-object v10, v10, Lcom/venter/hopweb/databinding/AppConvertBinding;->lyOptionsBowl:Landroid/widget/LinearLayout;

    check-cast v9, Landroid/view/View;

    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 196
    new-instance v10, Lcom/venter/hopweb/w/base/FeedSwitcher;

    const v9, 0x7f100289

    invoke-direct {v10, v1, v9}, Lcom/venter/hopweb/w/base/FeedSwitcher;-><init>(Landroid/content/Context;I)V

    .line 197
    invoke-virtual {v10, v15}, Lcom/venter/hopweb/w/base/FeedSwitcher;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 198
    invoke-virtual {v10}, Lcom/venter/hopweb/w/base/FeedSwitcher;->makeNoPaddings()V

    .line 199
    invoke-virtual {v10}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v9

    iget-boolean v12, v8, Lcom/venter/hopweb/AppConvertActivity;->withPHPEnv:Z

    invoke-virtual {v9, v12}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    .line 201
    new-instance v12, Lcom/venter/hopweb/w/base/NumLayout;

    invoke-direct {v12, v1}, Lcom/venter/hopweb/w/base/NumLayout;-><init>(Landroid/content/Context;)V

    const/16 v23, 0x0

    const/16 v24, -0x1

    const/16 v25, 0x0

    const v26, 0x7f100205

    const/16 v27, 0x0

    move-object/from16 v22, v12

    .line 202
    invoke-virtual/range {v22 .. v27}, Lcom/venter/hopweb/w/base/NumLayout;->build(ZILjava/lang/String;ILjava/lang/Object;)V

    .line 203
    iget-object v9, v12, Lcom/venter/hopweb/w/base/NumLayout;->Acet:Landroid/widget/EditText;

    iget v7, v8, Lcom/venter/hopweb/AppConvertActivity;->phpServerPort:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v9, v7}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 205
    new-instance v7, Lcom/venter/hopweb/w/base/FeedCup;

    invoke-direct {v7, v1}, Lcom/venter/hopweb/w/base/FeedCup;-><init>(Landroid/content/Context;)V

    .line 206
    new-instance v9, Lcom/venter/hopweb/w/base/ObjectLayout;

    invoke-direct {v9, v1}, Lcom/venter/hopweb/w/base/ObjectLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v21, v0

    const v0, 0x7f100204

    move-object/from16 v22, v4

    const/4 v4, -0x1

    .line 207
    invoke-virtual {v9, v4, v15, v0, v15}, Lcom/venter/hopweb/w/base/ObjectLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 208
    move-object v0, v10

    check-cast v0, Landroid/view/View;

    invoke-virtual {v9, v0}, Lcom/venter/hopweb/w/base/ObjectLayout;->addView(Landroid/view/View;)V

    .line 209
    move-object v0, v12

    check-cast v0, Landroid/view/View;

    invoke-virtual {v9, v0}, Lcom/venter/hopweb/w/base/ObjectLayout;->addView(Landroid/view/View;)V

    .line 210
    check-cast v9, Landroid/view/View;

    invoke-virtual {v7, v9}, Lcom/venter/hopweb/w/base/FeedCup;->addView(Landroid/view/View;)V

    .line 211
    sget-boolean v0, Lcom/venter/hopweb/u/Vers;->isArm64:Z

    if-eqz v0, :cond_3ff

    .line 212
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getBinding()Lcom/venter/hopweb/databinding/AppConvertBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/AppConvertBinding;->lyOptionsBowl:Landroid/widget/LinearLayout;

    check-cast v7, Landroid/view/View;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 214
    :cond_3ff
    new-instance v0, Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object v9, v0

    const v4, 0x7f100162

    invoke-direct {v0, v1, v4}, Lcom/venter/hopweb/w/base/FeedSwitcher;-><init>(Landroid/content/Context;I)V

    .line 215
    invoke-virtual {v0, v15}, Lcom/venter/hopweb/w/base/FeedSwitcher;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 216
    invoke-virtual {v0}, Lcom/venter/hopweb/w/base/FeedSwitcher;->makeNoPaddings()V

    .line 217
    invoke-virtual {v0}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v4

    iget-boolean v7, v8, Lcom/venter/hopweb/AppConvertActivity;->isFullscreen:Z

    invoke-virtual {v4, v7}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    .line 219
    new-instance v4, Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object v7, v10

    move-object v10, v4

    move-object/from16 v17, v11

    const v11, 0x7f100163

    invoke-direct {v4, v1, v11}, Lcom/venter/hopweb/w/base/FeedSwitcher;-><init>(Landroid/content/Context;I)V

    .line 220
    invoke-virtual {v4, v15}, Lcom/venter/hopweb/w/base/FeedSwitcher;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 221
    invoke-virtual {v4}, Lcom/venter/hopweb/w/base/FeedSwitcher;->makeNoPaddings()V

    .line 222
    invoke-virtual {v4}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v11

    iget-boolean v15, v8, Lcom/venter/hopweb/AppConvertActivity;->isHideTitleBar:Z

    invoke-virtual {v11, v15}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    .line 224
    new-instance v15, Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v23, v17

    move-object v11, v15

    move-object/from16 v17, v12

    const v12, 0x7f10015e

    invoke-direct {v15, v1, v12}, Lcom/venter/hopweb/w/base/FeedSwitcher;-><init>(Landroid/content/Context;I)V

    const/4 v12, 0x0

    .line 225
    invoke-virtual {v15, v12}, Lcom/venter/hopweb/w/base/FeedSwitcher;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 226
    invoke-virtual {v15}, Lcom/venter/hopweb/w/base/FeedSwitcher;->makeNoPaddings()V

    .line 227
    invoke-virtual {v15}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v12

    move-object/from16 v19, v13

    iget-boolean v13, v8, Lcom/venter/hopweb/AppConvertActivity;->isAllowLongClick:Z

    invoke-virtual {v12, v13}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    .line 229
    new-instance v13, Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 p1, v9

    move-object/from16 v16, v17

    const/4 v9, 0x0

    move-object v12, v13

    move-object/from16 v17, v14

    const v14, 0x7f100165

    invoke-direct {v13, v1, v14}, Lcom/venter/hopweb/w/base/FeedSwitcher;-><init>(Landroid/content/Context;I)V

    .line 230
    invoke-virtual {v13, v9}, Lcom/venter/hopweb/w/base/FeedSwitcher;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 231
    invoke-virtual {v13}, Lcom/venter/hopweb/w/base/FeedSwitcher;->makeNoPaddings()V

    .line 232
    invoke-virtual {v13}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v14

    iget-boolean v9, v8, Lcom/venter/hopweb/AppConvertActivity;->isShowLoadingUI:Z

    invoke-virtual {v14, v9}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    .line 234
    new-instance v9, Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v26, v13

    move-object/from16 v25, v19

    move-object v13, v9

    const v14, 0x7f100161

    invoke-direct {v9, v1, v14}, Lcom/venter/hopweb/w/base/FeedSwitcher;-><init>(Landroid/content/Context;I)V

    const/4 v14, 0x0

    .line 235
    invoke-virtual {v9, v14}, Lcom/venter/hopweb/w/base/FeedSwitcher;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 236
    invoke-virtual {v9}, Lcom/venter/hopweb/w/base/FeedSwitcher;->makeNoPaddings()V

    .line 237
    invoke-virtual {v9}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v14

    move-object/from16 v19, v15

    iget-boolean v15, v8, Lcom/venter/hopweb/AppConvertActivity;->isAllowZoom:Z

    invoke-virtual {v14, v15}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    .line 239
    new-instance v15, Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v28, v10

    move-object/from16 v27, v17

    const/4 v10, 0x0

    move-object v14, v15

    move-object/from16 v29, v11

    const v11, 0x7f100164

    invoke-direct {v15, v1, v11}, Lcom/venter/hopweb/w/base/FeedSwitcher;-><init>(Landroid/content/Context;I)V

    .line 240
    invoke-virtual {v15, v10}, Lcom/venter/hopweb/w/base/FeedSwitcher;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 241
    invoke-virtual {v15}, Lcom/venter/hopweb/w/base/FeedSwitcher;->makeNoPaddings()V

    .line 242
    invoke-virtual {v15}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v11

    iget-boolean v10, v8, Lcom/venter/hopweb/AppConvertActivity;->isPCMode:Z

    invoke-virtual {v11, v10}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    .line 244
    new-instance v10, Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v31, v12

    move-object/from16 v30, v15

    move-object/from16 v11, v19

    const/4 v12, 0x0

    move-object v15, v10

    move-object/from16 v32, v13

    const v13, 0x7f10015c

    invoke-direct {v10, v1, v13}, Lcom/venter/hopweb/w/base/FeedSwitcher;-><init>(Landroid/content/Context;I)V

    .line 245
    invoke-virtual {v10, v12}, Lcom/venter/hopweb/w/base/FeedSwitcher;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 246
    invoke-virtual {v10}, Lcom/venter/hopweb/w/base/FeedSwitcher;->makeNoPaddings()V

    .line 247
    invoke-virtual {v10}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v13

    iget-boolean v12, v8, Lcom/venter/hopweb/AppConvertActivity;->isAutoplay:Z

    invoke-virtual {v13, v12}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    .line 249
    new-instance v12, Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v17, v12

    const v13, 0x7f100160

    invoke-direct {v12, v1, v13}, Lcom/venter/hopweb/w/base/FeedSwitcher;-><init>(Landroid/content/Context;I)V

    const/4 v13, 0x0

    .line 250
    invoke-virtual {v12, v13}, Lcom/venter/hopweb/w/base/FeedSwitcher;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 251
    invoke-virtual {v12}, Lcom/venter/hopweb/w/base/FeedSwitcher;->makeNoPaddings()V

    .line 252
    invoke-virtual {v12}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v13

    move-object/from16 v34, v14

    iget-boolean v14, v8, Lcom/venter/hopweb/AppConvertActivity;->isAllowSwipeRefresh:Z

    invoke-virtual {v13, v14}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    .line 254
    new-instance v13, Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v18, v13

    const v14, 0x7f10015d

    invoke-direct {v13, v1, v14}, Lcom/venter/hopweb/w/base/FeedSwitcher;-><init>(Landroid/content/Context;I)V

    const/4 v14, 0x0

    .line 255
    invoke-virtual {v13, v14}, Lcom/venter/hopweb/w/base/FeedSwitcher;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 256
    invoke-virtual {v13}, Lcom/venter/hopweb/w/base/FeedSwitcher;->makeNoPaddings()V

    .line 257
    invoke-virtual {v13}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v14

    move-object/from16 v35, v15

    iget-boolean v15, v8, Lcom/venter/hopweb/AppConvertActivity;->isAllowCamera:Z

    invoke-virtual {v14, v15}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    .line 259
    new-instance v14, Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v19, v14

    const v15, 0x7f10015f

    invoke-direct {v14, v1, v15}, Lcom/venter/hopweb/w/base/FeedSwitcher;-><init>(Landroid/content/Context;I)V

    const/4 v15, 0x0

    .line 260
    invoke-virtual {v14, v15}, Lcom/venter/hopweb/w/base/FeedSwitcher;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 261
    invoke-virtual {v14}, Lcom/venter/hopweb/w/base/FeedSwitcher;->makeNoPaddings()V

    .line 262
    invoke-virtual {v14}, Lcom/venter/hopweb/w/base/FeedSwitcher;->getSwitchCompat()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v15

    move-object/from16 v36, v6

    iget-boolean v6, v8, Lcom/venter/hopweb/AppConvertActivity;->isAllowMicrophone:Z

    invoke-virtual {v15, v6}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    .line 264
    new-instance v6, Lcom/venter/hopweb/w/base/ObjectLayout;

    invoke-direct {v6, v1}, Lcom/venter/hopweb/w/base/ObjectLayout;-><init>(Landroid/content/Context;)V

    const v15, 0x7f1001f6

    move-object/from16 v38, v5

    move-object/from16 v37, v7

    const/4 v5, 0x0

    const/4 v7, -0x1

    .line 265
    invoke-virtual {v6, v7, v5, v15, v5}, Lcom/venter/hopweb/w/base/ObjectLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 267
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x428c0000    # 70.0f

    invoke-static {v1, v7}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v1, v7}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v5, v15, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 268
    new-instance v5, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getProjectFolder()Ljava/io/File;

    move-result-object v7

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getSplashPath()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v5, v7, v15}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 269
    new-instance v5, Lcom/venter/hopweb/w/base/ObjectLayout;

    invoke-direct {v5, v1}, Lcom/venter/hopweb/w/base/ObjectLayout;-><init>(Landroid/content/Context;)V

    const v7, 0x7f100145

    move-object/from16 v33, v14

    const/4 v14, 0x0

    const/4 v15, -0x1

    .line 270
    invoke-virtual {v5, v15, v14, v7, v14}, Lcom/venter/hopweb/w/base/ObjectLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 271
    iget-object v7, v5, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    move-object v14, v2

    check-cast v14, Landroid/view/View;

    invoke-virtual {v7, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 272
    new-instance v7, Lcom/venter/hopweb/w/base/FeedCup;

    invoke-direct {v7, v1}, Lcom/venter/hopweb/w/base/FeedCup;-><init>(Landroid/content/Context;)V

    .line 273
    check-cast v5, Landroid/view/View;

    invoke-virtual {v7, v5}, Lcom/venter/hopweb/w/base/FeedCup;->addView(Landroid/view/View;)V

    .line 274
    new-instance v5, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda4;

    invoke-direct {v5, v8, v2, v3}, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda4;-><init>(Lcom/venter/hopweb/AppConvertActivity;Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;)V

    invoke-virtual {v7, v5}, Lcom/venter/hopweb/w/base/FeedCup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 315
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getBinding()Lcom/venter/hopweb/databinding/AppConvertBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/venter/hopweb/databinding/AppConvertBinding;->lyOptionsBowl:Landroid/widget/LinearLayout;

    check-cast v7, Landroid/view/View;

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 317
    new-instance v2, Lcom/venter/hopweb/w/base/FeedCup;

    invoke-direct {v2, v1}, Lcom/venter/hopweb/w/base/FeedCup;-><init>(Landroid/content/Context;)V

    .line 318
    iget-object v3, v6, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    check-cast v0, Landroid/view/View;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 319
    iget-object v0, v6, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    check-cast v4, Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 320
    iget-object v0, v6, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    move-object v15, v11

    check-cast v15, Landroid/view/View;

    invoke-virtual {v0, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 321
    iget-object v0, v6, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    move-object/from16 v3, v26

    check-cast v3, Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 322
    iget-object v0, v6, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    check-cast v9, Landroid/view/View;

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 323
    iget-object v0, v6, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    move-object/from16 v15, v30

    check-cast v15, Landroid/view/View;

    invoke-virtual {v0, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 324
    iget-object v0, v6, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    check-cast v10, Landroid/view/View;

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 325
    iget-object v0, v6, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    check-cast v12, Landroid/view/View;

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 326
    iget-object v0, v6, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    check-cast v13, Landroid/view/View;

    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 327
    iget-object v0, v6, Lcom/venter/hopweb/w/base/ObjectLayout;->Ly:Landroid/widget/LinearLayout;

    move-object/from16 v14, v33

    check-cast v14, Landroid/view/View;

    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 329
    check-cast v6, Landroid/view/View;

    invoke-virtual {v2, v6}, Lcom/venter/hopweb/w/base/FeedCup;->addView(Landroid/view/View;)V

    .line 330
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getBinding()Lcom/venter/hopweb/databinding/AppConvertBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/AppConvertBinding;->lyOptionsBowl:Landroid/widget/LinearLayout;

    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 332
    new-instance v9, Landroid/widget/ImageView;

    invoke-direct {v9, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v0, 0x7f070127

    .line 333
    invoke-static {v1, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 334
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 335
    invoke-virtual {v9, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 336
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42480000    # 50.0f

    invoke-static {v1, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v9, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v0, 0x7f070092

    .line 337
    invoke-static {v1, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x1

    .line 338
    invoke-virtual {v9, v0}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 340
    move-object v10, v9

    check-cast v10, Landroid/view/View;

    const/high16 v0, 0x41200000    # 10.0f

    .line 341
    invoke-static {v1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    .line 342
    invoke-static {v1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    .line 343
    invoke-static {v1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    .line 344
    invoke-static {v1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    .line 339
    invoke-static {v10, v2, v3, v4, v0}, Lcom/venter/hopweb/u/Utils;->setMargin(Landroid/view/View;IIII)V

    .line 346
    new-instance v11, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;

    move-object/from16 v7, v21

    move-object v0, v11

    move-object/from16 v1, p0

    move-object/from16 v2, v38

    move-object/from16 v3, v25

    move-object/from16 v6, v22

    move-object/from16 v4, v37

    move-object/from16 v5, v36

    move-object/from16 v8, v27

    move-object/from16 v20, v23

    move-object/from16 v39, v9

    move-object/from16 v40, v10

    move-object/from16 v41, v11

    move-object/from16 v10, v28

    move-object/from16 v11, v29

    move-object/from16 v12, v31

    move-object/from16 v13, v32

    move-object/from16 v14, v34

    move-object/from16 v15, v35

    move-object/from16 v9, p1

    invoke-direct/range {v0 .. v20}, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;-><init>(Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/ColorLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;)V

    move-object/from16 v0, v39

    move-object/from16 v1, v41

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 454
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_686

    .line 456
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getBinding()Lcom/venter/hopweb/databinding/AppConvertBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/AppConvertBinding;->convertAppLimitationCardview:Landroidx/cardview/widget/CardView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/cardview/widget/CardView;->setVisibility(I)V

    goto :goto_691

    .line 460
    :cond_686
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getBinding()Lcom/venter/hopweb/databinding/AppConvertBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/AppConvertBinding;->lyOptionsBowl:Landroid/widget/LinearLayout;

    move-object/from16 v9, v40

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_691
    return-void

    .line 112
    :catch_692
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/AppConvertActivity;->getConfigFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-object/from16 v8, p0

    goto/16 :goto_45
.end method

.method public final setAllowCamera(Z)V
    .registers 2

    .line 54
    iput-boolean p1, p0, Lcom/venter/hopweb/AppConvertActivity;->isAllowCamera:Z

    return-void
.end method

.method public final setAllowLongClick(Z)V
    .registers 2

    .line 46
    iput-boolean p1, p0, Lcom/venter/hopweb/AppConvertActivity;->isAllowLongClick:Z

    return-void
.end method

.method public final setAllowMicrophone(Z)V
    .registers 2

    .line 55
    iput-boolean p1, p0, Lcom/venter/hopweb/AppConvertActivity;->isAllowMicrophone:Z

    return-void
.end method

.method public final setAllowSwipeRefresh(Z)V
    .registers 2

    .line 53
    iput-boolean p1, p0, Lcom/venter/hopweb/AppConvertActivity;->isAllowSwipeRefresh:Z

    return-void
.end method

.method public final setAllowZoom(Z)V
    .registers 2

    .line 48
    iput-boolean p1, p0, Lcom/venter/hopweb/AppConvertActivity;->isAllowZoom:Z

    return-void
.end method

.method public final setAppIconPath(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity;->appIconPath:Ljava/lang/String;

    return-void
.end method

.method public final setAppName(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity;->appName:Ljava/lang/String;

    return-void
.end method

.method public final setAppPackageName(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity;->appPackageName:Ljava/lang/String;

    return-void
.end method

.method public final setAutoplay(Z)V
    .registers 2

    .line 50
    iput-boolean p1, p0, Lcom/venter/hopweb/AppConvertActivity;->isAutoplay:Z

    return-void
.end method

.method public final setBinding(Lcom/venter/hopweb/databinding/AppConvertBinding;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity;->binding:Lcom/venter/hopweb/databinding/AppConvertBinding;

    return-void
.end method

.method public final setConfigFile(Ljava/io/File;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity;->configFile:Ljava/io/File;

    return-void
.end method

.method public final setFullscreen(Z)V
    .registers 2

    .line 43
    iput-boolean p1, p0, Lcom/venter/hopweb/AppConvertActivity;->isFullscreen:Z

    return-void
.end method

.method public final setHideTitleBar(Z)V
    .registers 2

    .line 44
    iput-boolean p1, p0, Lcom/venter/hopweb/AppConvertActivity;->isHideTitleBar:Z

    return-void
.end method

.method public final setHomePage(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity;->homePage:Ljava/lang/String;

    return-void
.end method

.method public final setPCMode(Z)V
    .registers 2

    .line 49
    iput-boolean p1, p0, Lcom/venter/hopweb/AppConvertActivity;->isPCMode:Z

    return-void
.end method

.method public final setPhpServerPort(I)V
    .registers 2

    .line 42
    iput p1, p0, Lcom/venter/hopweb/AppConvertActivity;->phpServerPort:I

    return-void
.end method

.method public final setProjectFolder(Ljava/io/File;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity;->projectFolder:Ljava/io/File;

    return-void
.end method

.method public final setScreenRotation(I)V
    .registers 2

    .line 52
    iput p1, p0, Lcom/venter/hopweb/AppConvertActivity;->screenRotation:I

    return-void
.end method

.method public final setShowLoadingUI(Z)V
    .registers 2

    .line 47
    iput-boolean p1, p0, Lcom/venter/hopweb/AppConvertActivity;->isShowLoadingUI:Z

    return-void
.end method

.method public final setSplashPath(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity;->splashPath:Ljava/lang/String;

    return-void
.end method

.method public final setTitleBarBackgroundColor(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity;->titleBarBackgroundColor:Ljava/lang/String;

    return-void
.end method

.method public final setVersionCode(I)V
    .registers 2

    .line 40
    iput p1, p0, Lcom/venter/hopweb/AppConvertActivity;->versionCode:I

    return-void
.end method

.method public final setVersionName(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity;->versionName:Ljava/lang/String;

    return-void
.end method

.method public final setWithPHPEnv(Z)V
    .registers 2

    .line 41
    iput-boolean p1, p0, Lcom/venter/hopweb/AppConvertActivity;->withPHPEnv:Z

    return-void
.end method

###### Class com.venter.hopweb.AppConvertActivity$$ExternalSyntheticLambda0 (com.venter.hopweb.AppConvertActivity$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$1:Lcom/venter/hopweb/AppConvertActivity;

.field public final synthetic f$10:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$11:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$12:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$13:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$14:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$15:Lcom/venter/hopweb/w/base/NumLayout;

.field public final synthetic f$16:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$17:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$18:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$19:Lcom/venter/hopweb/w/base/ChoiceLayout;

.field public final synthetic f$2:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$3:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$4:Lcom/venter/hopweb/w/base/NumLayout;

.field public final synthetic f$5:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$6:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$7:Lcom/venter/hopweb/w/base/ColorLayout;

.field public final synthetic f$8:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$9:Lcom/venter/hopweb/w/base/FeedSwitcher;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ColorLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;)V
    .registers 23

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/w/base/TextLayout;

    move-object v1, p2

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$1:Lcom/venter/hopweb/AppConvertActivity;

    move-object v1, p3

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$2:Lcom/venter/hopweb/w/base/TextLayout;

    move-object v1, p4

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$3:Lcom/venter/hopweb/w/base/TextLayout;

    move-object v1, p5

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$4:Lcom/venter/hopweb/w/base/NumLayout;

    move-object v1, p6

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$5:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object v1, p7

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$6:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object v1, p8

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$7:Lcom/venter/hopweb/w/base/ColorLayout;

    move-object v1, p9

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$8:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object v1, p10

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$9:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object v1, p11

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$10:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object v1, p12

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$11:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object v1, p13

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$12:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v1, p14

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$13:Lcom/venter/hopweb/w/base/TextLayout;

    move-object/from16 v1, p15

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$14:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$15:Lcom/venter/hopweb/w/base/NumLayout;

    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$16:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$17:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$18:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$19:Lcom/venter/hopweb/w/base/ChoiceLayout;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v21, p1

    move/from16 v22, p2

    iget-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v2, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$1:Lcom/venter/hopweb/AppConvertActivity;

    iget-object v3, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$2:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v4, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$3:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v5, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$4:Lcom/venter/hopweb/w/base/NumLayout;

    iget-object v6, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$5:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iget-object v7, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$6:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iget-object v8, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$7:Lcom/venter/hopweb/w/base/ColorLayout;

    iget-object v9, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$8:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iget-object v10, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$9:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iget-object v11, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$10:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iget-object v12, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$11:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iget-object v13, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$12:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iget-object v14, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$13:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v15, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$14:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 p1, v1

    iget-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$15:Lcom/venter/hopweb/w/base/NumLayout;

    move-object/from16 v16, v1

    iget-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$16:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v17, v1

    iget-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$17:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v18, v1

    iget-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$18:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v19, v1

    iget-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda0;->f$19:Lcom/venter/hopweb/w/base/ChoiceLayout;

    move-object/from16 v20, v1

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v22}, Lcom/venter/hopweb/AppConvertActivity;->$r8$lambda$_K_2xabbhc4IVEqZu6FvFWNGy3E(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ColorLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.AppConvertActivity$$ExternalSyntheticLambda1 (com.venter.hopweb.AppConvertActivity$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/AppConvertActivity;

.field public final synthetic f$1:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$2:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$3:Lcom/venter/hopweb/w/base/NumLayout;

.field public final synthetic f$4:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$5:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$6:Lcom/venter/hopweb/w/base/ChoiceLayout;

.field public final synthetic f$7:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$8:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$9:Lcom/venter/hopweb/w/base/FeedSwitcher;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/AppConvertActivity;

    iput-object p2, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$1:Lcom/venter/hopweb/w/base/TextLayout;

    iput-object p3, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$2:Lcom/venter/hopweb/w/base/TextLayout;

    iput-object p4, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$3:Lcom/venter/hopweb/w/base/NumLayout;

    iput-object p5, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$4:Lcom/venter/hopweb/w/base/TextLayout;

    iput-object p6, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$5:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iput-object p7, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$6:Lcom/venter/hopweb/w/base/ChoiceLayout;

    iput-object p8, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$7:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iput-object p9, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$8:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iput-object p10, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$9:Lcom/venter/hopweb/w/base/FeedSwitcher;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 11

    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/AppConvertActivity;

    iget-object v1, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$1:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v2, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$2:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v3, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$3:Lcom/venter/hopweb/w/base/NumLayout;

    iget-object v4, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$4:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v5, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$5:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iget-object v6, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$6:Lcom/venter/hopweb/w/base/ChoiceLayout;

    iget-object v7, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$7:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iget-object v8, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$8:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iget-object v9, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda1;->f$9:Lcom/venter/hopweb/w/base/FeedSwitcher;

    invoke-static/range {v0 .. v9}, Lcom/venter/hopweb/AppConvertActivity;->$r8$lambda$q2T22KSs0mw4uDhpHApACuixUzI(Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;)V

    return-void
.end method

###### Class com.venter.hopweb.AppConvertActivity$$ExternalSyntheticLambda2 (com.venter.hopweb.AppConvertActivity$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/ImageView;

.field public final synthetic f$1:Lkotlin/jvm/internal/Ref$ObjectRef;

.field public final synthetic f$2:Lcom/venter/hopweb/AppConvertActivity;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/venter/hopweb/AppConvertActivity;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda2;->f$0:Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda2;->f$1:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p3, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda2;->f$2:Lcom/venter/hopweb/AppConvertActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda2;->f$0:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda2;->f$1:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v2, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda2;->f$2:Lcom/venter/hopweb/AppConvertActivity;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/venter/hopweb/AppConvertActivity;->$r8$lambda$LHwoV0zIdTBfxU5LDdTwiVvocpE(Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/venter/hopweb/AppConvertActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.AppConvertActivity$$ExternalSyntheticLambda3 (com.venter.hopweb.AppConvertActivity$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/AppConvertActivity;

.field public final synthetic f$1:Lkotlin/jvm/internal/Ref$ObjectRef;

.field public final synthetic f$2:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/AppConvertActivity;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/widget/ImageView;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/AppConvertActivity;

    iput-object p2, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda3;->f$1:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p3, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda3;->f$2:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/AppConvertActivity;

    iget-object v1, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda3;->f$1:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v2, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda3;->f$2:Landroid/widget/ImageView;

    invoke-static {v0, v1, v2, p1}, Lcom/venter/hopweb/AppConvertActivity;->$r8$lambda$5NQ0QjIbOT4z3NfmGwwMCGRR1cE(Lcom/venter/hopweb/AppConvertActivity;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/widget/ImageView;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.AppConvertActivity$$ExternalSyntheticLambda4 (com.venter.hopweb.AppConvertActivity$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/AppConvertActivity;

.field public final synthetic f$1:Landroid/widget/ImageView;

.field public final synthetic f$2:Lkotlin/jvm/internal/Ref$ObjectRef;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/AppConvertActivity;Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda4;->f$0:Lcom/venter/hopweb/AppConvertActivity;

    iput-object p2, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda4;->f$1:Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda4;->f$2:Lkotlin/jvm/internal/Ref$ObjectRef;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda4;->f$0:Lcom/venter/hopweb/AppConvertActivity;

    iget-object v1, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda4;->f$1:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda4;->f$2:Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static {v0, v1, v2, p1}, Lcom/venter/hopweb/AppConvertActivity;->$r8$lambda$uh1PbDzO3VHQifb-b2uIYIncQo4(Lcom/venter/hopweb/AppConvertActivity;Landroid/widget/ImageView;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.AppConvertActivity$$ExternalSyntheticLambda5 (com.venter.hopweb.AppConvertActivity$$ExternalSyntheticLambda5)
.class public final synthetic Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/AppConvertActivity;

.field public final synthetic f$1:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$10:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$11:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$12:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$13:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$14:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$15:Lcom/venter/hopweb/w/base/NumLayout;

.field public final synthetic f$16:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$17:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$18:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$19:Lcom/venter/hopweb/w/base/ChoiceLayout;

.field public final synthetic f$2:Lcom/venter/hopweb/w/base/ColorLayout;

.field public final synthetic f$3:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$4:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$5:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$6:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$7:Lcom/venter/hopweb/w/base/NumLayout;

.field public final synthetic f$8:Lcom/venter/hopweb/w/base/FeedSwitcher;

.field public final synthetic f$9:Lcom/venter/hopweb/w/base/FeedSwitcher;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/ColorLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;)V
    .registers 23

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$0:Lcom/venter/hopweb/AppConvertActivity;

    move-object v1, p2

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$1:Lcom/venter/hopweb/w/base/TextLayout;

    move-object v1, p3

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$2:Lcom/venter/hopweb/w/base/ColorLayout;

    move-object v1, p4

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$3:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object v1, p5

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$4:Lcom/venter/hopweb/w/base/TextLayout;

    move-object v1, p6

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$5:Lcom/venter/hopweb/w/base/TextLayout;

    move-object v1, p7

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$6:Lcom/venter/hopweb/w/base/TextLayout;

    move-object v1, p8

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$7:Lcom/venter/hopweb/w/base/NumLayout;

    move-object v1, p9

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$8:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object v1, p10

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$9:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object v1, p11

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$10:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object v1, p12

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$11:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object v1, p13

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$12:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v1, p14

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$13:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v1, p15

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$14:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$15:Lcom/venter/hopweb/w/base/NumLayout;

    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$16:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$17:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$18:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$19:Lcom/venter/hopweb/w/base/ChoiceLayout;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 24

    move-object/from16 v0, p0

    move-object/from16 v21, p1

    iget-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$0:Lcom/venter/hopweb/AppConvertActivity;

    iget-object v2, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$1:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v3, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$2:Lcom/venter/hopweb/w/base/ColorLayout;

    iget-object v4, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$3:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iget-object v5, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$4:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v6, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$5:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v7, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$6:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v8, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$7:Lcom/venter/hopweb/w/base/NumLayout;

    iget-object v9, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$8:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iget-object v10, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$9:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iget-object v11, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$10:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iget-object v12, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$11:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iget-object v13, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$12:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iget-object v14, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$13:Lcom/venter/hopweb/w/base/FeedSwitcher;

    iget-object v15, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$14:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 p1, v1

    iget-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$15:Lcom/venter/hopweb/w/base/NumLayout;

    move-object/from16 v16, v1

    iget-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$16:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v17, v1

    iget-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$17:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v18, v1

    iget-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$18:Lcom/venter/hopweb/w/base/FeedSwitcher;

    move-object/from16 v19, v1

    iget-object v1, v0, Lcom/venter/hopweb/AppConvertActivity$$ExternalSyntheticLambda5;->f$19:Lcom/venter/hopweb/w/base/ChoiceLayout;

    move-object/from16 v20, v1

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v21}, Lcom/venter/hopweb/AppConvertActivity;->$r8$lambda$g4pi34iY8SLePFKnVu3szQYx294(Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/ColorLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.AppConvertActivity$onCreate$1$1 (com.venter.hopweb.AppConvertActivity$onCreate$1$1)
.class public final Lcom/venter/hopweb/AppConvertActivity$onCreate$1$1;
.super Ljava/lang/Object;
.source "AppConvertActivity.kt"

# interfaces
.implements Lcom/venter/filepicker/OnSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/AppConvertActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/venter/hopweb/AppConvertActivity$onCreate$1$1",
        "Lcom/venter/filepicker/OnSelectedListener;",
        "run",
        "",
        "dialog",
        "Landroidx/appcompat/app/AlertDialog;",
        "file",
        "Ljava/io/File;",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $appIconBitmap:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $iconView:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/venter/hopweb/AppConvertActivity;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/AppConvertActivity;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/widget/ImageView;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/venter/hopweb/AppConvertActivity;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Landroid/widget/ImageView;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$1$1;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    iput-object p2, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$1$1;->$appIconBitmap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p3, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$1$1;->$iconView:Landroid/widget/ImageView;

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 13

    const-string v0, "dialog"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "file"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 134
    invoke-static {p2}, Lcom/venter/hopweb/u/Utils;->isBitmapPicture(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_19

    .line 136
    iget-object p1, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$1$1;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    const p2, 0x7f1001ee

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/AppConvertActivity;->toast(I)V

    return-void

    .line 139
    :cond_19
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "file.path"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$1$1;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    invoke-virtual {v2}, Lcom/venter/hopweb/AppConvertActivity;->getProjectFolder()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static {v0, v2, v6, v4, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_51

    .line 141
    iget-object p1, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$1$1;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    const p2, 0x7f1001f0

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/AppConvertActivity;->toast(I)V

    return-void

    .line 144
    :cond_51
    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$1$1;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$1$1;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    invoke-virtual {p2}, Lcom/venter/hopweb/AppConvertActivity;->getProjectFolder()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, ""

    const/4 v7, 0x0

    const/4 v8, 0x4

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/venter/hopweb/AppConvertActivity;->setAppIconPath(Ljava/lang/String;)V

    .line 145
    iget-object p2, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$1$1;->$appIconBitmap:Lkotlin/jvm/internal/Ref$ObjectRef;

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$1$1;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    invoke-virtual {v1}, Lcom/venter/hopweb/AppConvertActivity;->getProjectFolder()Ljava/io/File;

    move-result-object v1

    iget-object v2, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$1$1;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    invoke-virtual {v2}, Lcom/venter/hopweb/AppConvertActivity;->getAppIconPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v1, "decodeFile(File(projectFolder,appIconPath).path)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 146
    iget-object p2, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$1$1;->$iconView:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$1$1;->$appIconBitmap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 148
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method

###### Class com.venter.hopweb.AppConvertActivity$onCreate$2$1$1 (com.venter.hopweb.AppConvertActivity$onCreate$2$1$1)
.class public final Lcom/venter/hopweb/AppConvertActivity$onCreate$2$1$1;
.super Ljava/lang/Object;
.source "AppConvertActivity.kt"

# interfaces
.implements Lcom/venter/filepicker/OnSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/AppConvertActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/venter/hopweb/AppConvertActivity$onCreate$2$1$1",
        "Lcom/venter/filepicker/OnSelectedListener;",
        "run",
        "",
        "dialog",
        "Landroidx/appcompat/app/AlertDialog;",
        "file",
        "Ljava/io/File;",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $splashView:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/venter/hopweb/AppConvertActivity;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/AppConvertActivity;Landroid/widget/ImageView;)V
    .registers 3

    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$2$1$1;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    iput-object p2, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$2$1$1;->$splashView:Landroid/widget/ImageView;

    .line 291
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 13

    const-string v0, "dialog"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "file"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 293
    invoke-static {p2}, Lcom/venter/hopweb/u/Utils;->isBitmapPicture(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_19

    .line 295
    iget-object p1, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$2$1$1;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    const p2, 0x7f1001ee

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/AppConvertActivity;->toast(I)V

    return-void

    .line 299
    :cond_19
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "file.path"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$2$1$1;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    invoke-virtual {v2}, Lcom/venter/hopweb/AppConvertActivity;->getProjectFolder()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static {v0, v2, v6, v4, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_51

    .line 301
    iget-object p1, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$2$1$1;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    const p2, 0x7f1001f0

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/AppConvertActivity;->toast(I)V

    return-void

    .line 305
    :cond_51
    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$2$1$1;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$2$1$1;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    invoke-virtual {p2}, Lcom/venter/hopweb/AppConvertActivity;->getProjectFolder()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, ""

    const/4 v7, 0x0

    const/4 v8, 0x4

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/venter/hopweb/AppConvertActivity;->setSplashPath(Ljava/lang/String;)V

    .line 306
    iget-object p2, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$2$1$1;->$splashView:Landroid/widget/ImageView;

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$2$1$1;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    invoke-virtual {v1}, Lcom/venter/hopweb/AppConvertActivity;->getProjectFolder()Ljava/io/File;

    move-result-object v1

    iget-object v2, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$2$1$1;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    invoke-virtual {v2}, Lcom/venter/hopweb/AppConvertActivity;->getSplashPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 307
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method
