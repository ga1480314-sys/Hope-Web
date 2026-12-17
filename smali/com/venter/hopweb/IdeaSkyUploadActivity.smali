###### Class com.venter.hopweb.IdeaSkyUploadActivity (com.venter.hopweb.IdeaSkyUploadActivity)
.class public final Lcom/venter/hopweb/IdeaSkyUploadActivity;
.super Lcom/venter/hopweb/BaseActivity;
.source "IdeaSkyUploadActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;,
        Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;,
        Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nIdeaSkyUploadActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 IdeaSkyUploadActivity.kt\ncom/venter/hopweb/IdeaSkyUploadActivity\n+ 2 ActivityViewModelLazy.kt\nandroidx/activity/ActivityViewModelLazyKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 4 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n+ 5 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,416:1\n75#2,13:417\n75#2,13:430\n13579#3,2:443\n37#4,2:445\n37#4,2:447\n1864#5,3:449\n*S KotlinDebug\n*F\n+ 1 IdeaSkyUploadActivity.kt\ncom/venter/hopweb/IdeaSkyUploadActivity\n*L\n69#1:417,13\n289#1:430,13\n123#1:443,2\n129#1:445,2\n194#1:447,2\n198#1:449,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000`\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\u0018\u00002\u00020\u0001:\u0003$%&B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u001d\u001a\u00020\u001e2\u0008\u0010\u001f\u001a\u0004\u0018\u00010 H\u0014J\u0010\u0010!\u001a\u00020\u001e2\u0006\u0010\"\u001a\u00020 H\u0014J\u0008\u0010#\u001a\u00020\u001eH\u0002R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010\r\u001a\u0010\u0012\u000c\u0012\n \u0010*\u0004\u0018\u00010\u000f0\u000f0\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0013\u001a\u00020\u00148BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0015\u0010\u0016R.\u0010\u0017\u001a\"\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u0019\u0018\u00010\u0018j\u0010\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u0019\u0018\u0001`\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u001cX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\'\u00b2\u0006\n\u0010(\u001a\u00020)X\u008a\u0084\u0002\u00b2\u0006\n\u0010(\u001a\u00020)X\u008a\u0084\u0002"
    }
    d2 = {
        "Lcom/venter/hopweb/IdeaSkyUploadActivity;",
        "Lcom/venter/hopweb/BaseActivity;",
        "()V",
        "binding",
        "Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;",
        "getBinding",
        "()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;",
        "setBinding",
        "(Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;)V",
        "isGlobal",
        "",
        "pendingScreenshotCardView",
        "Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;",
        "pickImageLauncher",
        "Landroidx/activity/result/ActivityResultLauncher;",
        "Landroid/content/Intent;",
        "kotlin.jvm.PlatformType",
        "pidNumber",
        "",
        "screenshotCardViewOnClickListener",
        "Landroid/view/View$OnClickListener;",
        "getScreenshotCardViewOnClickListener",
        "()Landroid/view/View$OnClickListener;",
        "screenshotsBitmapMap",
        "Ljava/util/HashMap;",
        "Landroid/graphics/Bitmap;",
        "Lkotlin/collections/HashMap;",
        "selectedProjFolder",
        "Ljava/io/File;",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onSaveInstanceState",
        "outState",
        "stepToInfInterface",
        "ScreenshotCardView",
        "UiState",
        "UploaderViewModel",
        "app_release",
        "viewModel",
        "Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;"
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
.field public binding:Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

.field private isGlobal:Z

.field private pendingScreenshotCardView:Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;

.field private final pickImageLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation
.end field

.field private pidNumber:I

.field private screenshotsBitmapMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private selectedProjFolder:Ljava/io/File;


# direct methods
.method public static synthetic $r8$lambda$-_rdZ-S_xdrIo78ZC6x8nR7GApA(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->onCreate$lambda$4(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$0x3nXFzdqxChNFPJRHmbHoEHes0(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->stepToInfInterface$lambda$19(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V

    return-void
.end method

.method public static synthetic $r8$lambda$1IgcCVhqNmC4PZPMh_s3fBLPfWg(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->onCreate$lambda$14$lambda$13$lambda$10(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V

    return-void
.end method

.method public static synthetic $r8$lambda$2k0VTJ48QzcMgv-g1yixQ2YgzE0(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroidx/activity/result/ActivityResult;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->pickImageLauncher$lambda$23(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroidx/activity/result/ActivityResult;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9dMm698wmfX52GNF1YvHOiG0Vy4(Lcom/venter/hopweb/IdeaSkyUploadActivity;Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;Landroid/content/DialogInterface;I)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->_get_screenshotCardViewOnClickListener_$lambda$21$lambda$20(Lcom/venter/hopweb/IdeaSkyUploadActivity;Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$AGq1WUZR7i-WxGjACy7djNEQQuI(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->onCreate$lambda$7(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$OyvI-LkLsKeI1cBcj9FqaufSpP8(Lcom/venter/hopweb/IdeaSkyUploadActivity;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->onCreate$lambda$3$lambda$2(Lcom/venter/hopweb/IdeaSkyUploadActivity;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Pa67pMUYsf3N_alIOeEvsXBzVsc(Lcom/venter/hopweb/IdeaSkyUploadActivity;Ljava/lang/Exception;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->onCreate$lambda$14$lambda$13$lambda$11(Lcom/venter/hopweb/IdeaSkyUploadActivity;Ljava/lang/Exception;)V

    return-void
.end method

.method public static synthetic $r8$lambda$SfzbpnU8DgjpMXT_QaT0nj7ohHM(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->_get_screenshotCardViewOnClickListener_$lambda$21(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UHFuIc5ywKCUW0ht-siH6ZpIa1E(Lcom/venter/hopweb/IdeaSkyUploadActivity;[Lcom/venter/hopweb/ProjectAdapter$DataBean;Landroid/content/DialogInterface;I)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->onCreate$lambda$7$lambda$6(Lcom/venter/hopweb/IdeaSkyUploadActivity;[Lcom/venter/hopweb/ProjectAdapter$DataBean;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$UyUQLkh4JK8UwGbU-RRKbNq9lxE()V
    .registers 0

    invoke-static {}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->onCreate$lambda$14$lambda$13$lambda$12()V

    return-void
.end method

.method public static synthetic $r8$lambda$WhGDPaZeu-vTSK55uGTiNchj560(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->onCreate$lambda$14$lambda$13$lambda$9(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iD9iqOil1VJP6Cuebm1UEsSnPL4(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->onCreate$lambda$3(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ipNegxo-h_ThquDgkj1Vr3O0jmM(Lcom/venter/hopweb/IdeaSkyUploadActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    invoke-static/range {p0 .. p5}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->onCreate$lambda$14$lambda$13(Lcom/venter/hopweb/IdeaSkyUploadActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pkYq0BTzz7nrwYyjU-8xV7MAeSk(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->onCreate$lambda$14(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sxQ_yQrjcOJ_uJyz0HQNNKCdB98()V
    .registers 0

    invoke-static {}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->stepToInfInterface$lambda$19$lambda$18()V

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 44
    invoke-direct {p0}, Lcom/venter/hopweb/BaseActivity;-><init>()V

    .line 343
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;-><init>()V

    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;

    .line 342
    new-instance v1, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda9;-><init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    const-string v1, "registerForActivityResul\u2026        }\n        }\n    }"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->pickImageLauncher:Landroidx/activity/result/ActivityResultLauncher;

    return-void
.end method

.method private static final _get_screenshotCardViewOnClickListener_$lambda$21(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroid/view/View;)V
    .registers 5

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "null cannot be cast to non-null type com.venter.hopweb.IdeaSkyUploadActivity.ScreenshotCardView"

    .line 313
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;

    .line 314
    invoke-virtual {p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_39

    .line 315
    new-instance v0, Lcom/venter/hopweb/w/Dl;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 316
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f100157

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 317
    new-instance v2, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda6;-><init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;)V

    const p0, 0x104000a

    invoke-virtual {v1, p0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const/high16 p1, 0x1040000

    const/4 v1, 0x0

    .line 325
    invoke-virtual {p0, p1, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 326
    invoke-virtual {v0}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    goto :goto_5f

    .line 328
    :cond_39
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->screenshotsBitmapMap:Ljava/util/HashMap;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_4c

    const p1, 0x7f100242

    .line 330
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->toast(I)V

    return-void

    .line 333
    :cond_4c
    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->pendingScreenshotCardView:Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;

    .line 334
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.PICK"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "image/*"

    .line 335
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 337
    iget-object p0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->pickImageLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {p0, p1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    :goto_5f
    return-void
.end method

.method private static final _get_screenshotCardViewOnClickListener_$lambda$21$lambda$20(Lcom/venter/hopweb/IdeaSkyUploadActivity;Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;Landroid/content/DialogInterface;I)V
    .registers 4

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "$screenshotCardView"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 318
    iget-object p2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->screenshotsBitmapMap:Ljava/util/HashMap;

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->getPid()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    iget-object p2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->screenshotsBitmapMap:Ljava/util/HashMap;

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p2}, Ljava/util/HashMap;->size()I

    move-result p2

    if-nez p2, :cond_30

    .line 321
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->posterTipTextView:Landroid/widget/TextView;

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 323
    :cond_30
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->screenshotsLayout:Landroid/widget/LinearLayout;

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    return-void
.end method

.method private final getScreenshotCardViewOnClickListener()Landroid/view/View$OnClickListener;
    .registers 2

    .line 312
    new-instance v0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda8;-><init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V

    return-object v0
.end method

.method private static final onCreate$lambda$0(Lkotlin/Lazy;)Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/Lazy<",
            "Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;",
            ">;)",
            "Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;"
        }
    .end annotation

    .line 69
    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;

    return-object p0
.end method

.method private static final onCreate$lambda$14(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroid/view/View;)V
    .registers 11

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 140
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->projectChooseLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_16

    .line 141
    invoke-direct {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->stepToInfInterface()V

    goto/16 :goto_e0

    .line 145
    :cond_16
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->titleEditText:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 146
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->descriptionEditText:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 147
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->longDescriptionEditText:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 148
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->authorEditText:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 149
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->websiteEditText:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    const-string p1, ""

    .line 151
    invoke-static {v2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e1

    invoke-static {v3, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e1

    invoke-static {v5, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e1

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->screenshotsBitmapMap:Ljava/util/HashMap;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    if-nez v0, :cond_a9

    goto :goto_e1

    .line 156
    :cond_a9
    invoke-static {v6, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const/4 v7, 0x0

    if-nez p1, :cond_d3

    const-string p1, "http://"

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 157
    invoke-static {v6, p1, v7, v0, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d3

    const-string p1, "https://"

    invoke-static {v6, p1, v7, v0, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d3

    .line 159
    new-instance p1, Lcom/venter/hopweb/w/Dl;

    check-cast p0, Landroid/content/Context;

    const v0, 0x7f100282

    const v1, 0x104000a

    const v2, 0x7f10015b

    invoke-direct {p1, p0, v2, v0, v1}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;III)V

    goto :goto_e0

    .line 163
    :cond_d3
    move-object p1, p0

    check-cast p1, Landroid/app/Activity;

    new-instance v8, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda5;

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda5;-><init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v7, p1, v8}, Lcom/venter/hopweb/u/Utils;->showWaitAndRunInThread(ZLandroid/app/Activity;Ljava/lang/Runnable;)V

    :goto_e0
    return-void

    :cond_e1
    :goto_e1
    const p1, 0x7f100067

    .line 153
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->toast(I)V

    return-void
.end method

.method private static final onCreate$lambda$14$lambda$13(Lcom/venter/hopweb/IdeaSkyUploadActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 13

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$description"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$longDescription"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$author"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$website"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 164
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "upload_cache"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 165
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/venter/hopweb/u/Utils;->delete(Ljava/lang/String;)Z

    .line 167
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 169
    new-instance v1, Lcom/google/gson/JsonObject;

    invoke-direct {v1}, Lcom/google/gson/JsonObject;-><init>()V

    const-string v2, "title"

    .line 170
    invoke-virtual {v1, v2, p1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "description"

    .line 171
    invoke-virtual {v1, v2, p2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, ""

    .line 172
    invoke-static {p3, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4f

    const-string v3, "long_description"

    .line 173
    invoke-virtual {v1, v3, p3}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4f
    const-string v3, "author"

    .line 174
    invoke-virtual {v1, v3, p4}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    invoke-static {p5, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_60

    const-string/jumbo v2, "website"

    .line 176
    invoke-virtual {v1, v2, p5}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    :cond_60
    iget-object p5, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->screenshotsBitmapMap:Ljava/util/HashMap;

    invoke-static {p5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p5}, Ljava/util/HashMap;->size()I

    move-result p5

    const/4 v2, 0x1

    if-le p5, v2, :cond_81

    .line 179
    iget-object p5, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->screenshotsBitmapMap:Ljava/util/HashMap;

    invoke-static {p5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p5}, Ljava/util/HashMap;->size()I

    move-result p5

    sub-int/2addr p5, v2

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    check-cast p5, Ljava/lang/Number;

    const-string v3, "screenshots_number"

    .line 178
    invoke-virtual {v1, v3, p5}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    :cond_81
    const-string/jumbo p5, "yyyy-M-dd"

    .line 180
    invoke-static {p5}, Lcom/venter/hopweb/u/Utils;->getTimeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    const-string v3, "time"

    invoke-virtual {v1, v3, p5}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    new-instance p5, Ljava/io/File;

    const-string v3, "source.zip"

    invoke-direct {p5, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 184
    new-instance v3, Ljava/io/File;

    const-string v4, "inf.json"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 186
    new-instance v4, Ljava/io/File;

    const-string v5, "poster.png"

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 188
    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z

    .line 189
    invoke-virtual {v1}, Lcom/google/gson/JsonObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lcom/venter/hopweb/u/Utils;->write(Ljava/lang/String;Ljava/io/File;)V

    .line 191
    :try_start_ac
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 192
    iget-object p5, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->selectedProjFolder:Ljava/io/File;

    invoke-static {p5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p5

    check-cast v1, Ljava/io/OutputStream;

    invoke-static {p5, v1, v2}, Lcom/venter/hopweb/u/ZipUtil;->toZip(Ljava/lang/String;Ljava/io/OutputStream;Z)V

    .line 194
    iget-object p5, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->screenshotsBitmapMap:Ljava/util/HashMap;

    invoke-static {p5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p5}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p5

    const-string v1, "screenshotsBitmapMap!!.values"

    invoke-static {p5, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    new-array v3, v1, [Landroid/graphics/Bitmap;

    .line 448
    invoke-interface {p5, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p5

    .line 194
    check-cast p5, [Landroid/graphics/Bitmap;

    .line 196
    aget-object v3, p5, v1

    invoke-static {v3, v4}, Lcom/venter/hopweb/u/Utils;->saveBitmapAsPng(Landroid/graphics/Bitmap;Ljava/io/File;)V

    .line 198
    invoke-static {p5, v2}, Lkotlin/collections/ArraysKt;->drop([Ljava/lang/Object;I)Ljava/util/List;

    move-result-object p5

    check-cast p5, Ljava/lang/Iterable;

    .line 450
    invoke-interface {p5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p5

    :goto_e5
    invoke-interface {p5}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_115

    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v4, v1, 0x1

    if-gez v1, :cond_f6

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_f6
    check-cast v3, Landroid/graphics/Bitmap;

    .line 199
    new-instance v1, Ljava/io/File;

    .line 200
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".png"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 199
    invoke-direct {v1, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3, v1}, Lcom/venter/hopweb/u/Utils;->saveBitmapAsPng(Landroid/graphics/Bitmap;Ljava/io/File;)V

    move v1, v4

    goto :goto_e5

    .line 203
    :cond_115
    new-instance p5, Ljava/io/File;

    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v3, "res.zip"

    invoke-direct {p5, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 205
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 206
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    check-cast v1, Ljava/io/OutputStream;

    invoke-static {v0, v1, v2}, Lcom/venter/hopweb/u/ZipUtil;->toZip(Ljava/lang/String;Ljava/io/OutputStream;Z)V

    .line 208
    sget-object v0, Lcom/venter/hopweb/u/MailStation;->Companion:Lcom/venter/hopweb/u/MailStation$Companion;

    .line 209
    iget-boolean v1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->isGlobal:Z

    if-eqz v1, :cond_137

    const-string v1, "[ideaSky Global]"

    goto :goto_139

    :cond_137
    const-string v1, "[ideaSky]"

    .line 213
    :goto_139
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 214
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Author: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v1, "<br>Description: "

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p4, "<br>Long Description: "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 208
    invoke-virtual {v0, p1, p2, p5}, Lcom/venter/hopweb/u/MailStation$Companion;->sendMail(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V

    .line 217
    invoke-virtual {p5}, Ljava/io/File;->delete()Z

    .line 219
    new-instance p1, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda11;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda11;-><init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_17f
    .catch Ljavax/mail/MessagingException; {:try_start_ac .. :try_end_17f} :catch_196
    .catch Ljava/lang/Exception; {:try_start_ac .. :try_end_17f} :catch_187
    .catchall {:try_start_ac .. :try_end_17f} :catchall_185

    .line 235
    new-instance p1, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda12;

    invoke-direct {p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda12;-><init>()V

    goto :goto_1a3

    :catchall_185
    move-exception p1

    goto :goto_1a7

    :catch_187
    move-exception p1

    .line 233
    :try_start_188
    new-instance p2, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda14;

    invoke-direct {p2, p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda14;-><init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, p2}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_190
    .catchall {:try_start_188 .. :try_end_190} :catchall_185

    .line 235
    new-instance p1, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda12;

    invoke-direct {p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda12;-><init>()V

    goto :goto_1a3

    .line 224
    :catch_196
    :try_start_196
    new-instance p1, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda13;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda13;-><init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_19e
    .catchall {:try_start_196 .. :try_end_19e} :catchall_185

    .line 235
    new-instance p1, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda12;

    invoke-direct {p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda12;-><init>()V

    :goto_1a3
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :goto_1a7
    new-instance p2, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda12;

    invoke-direct {p2}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda12;-><init>()V

    invoke-virtual {p0, p2}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    throw p1
.end method

.method private static final onCreate$lambda$14$lambda$13$lambda$10(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V
    .registers 4

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 225
    new-instance v0, Lcom/venter/hopweb/w/Dl;

    check-cast p0, Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 226
    iget-object p0, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f10026b

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const v1, 0x7f10019d

    .line 227
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const/4 v1, 0x0

    .line 228
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const v1, 0x7f10012e

    const/4 v2, 0x0

    .line 229
    invoke-virtual {p0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 230
    invoke-virtual {v0}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final onCreate$lambda$14$lambda$13$lambda$11(Lcom/venter/hopweb/IdeaSkyUploadActivity;Ljava/lang/Exception;)V
    .registers 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 233
    check-cast p0, Landroid/content/Context;

    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    return-void
.end method

.method private static final onCreate$lambda$14$lambda$13$lambda$12()V
    .registers 0

    .line 235
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    return-void
.end method

.method private static final onCreate$lambda$14$lambda$13$lambda$9(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V
    .registers 4

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 220
    new-instance v0, Landroid/content/Intent;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-class v2, Lcom/venter/hopweb/IdeaSkyUploadFinishActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->startActivity(Landroid/content/Intent;)V

    .line 221
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->finish()V

    return-void
.end method

.method private static final onCreate$lambda$3(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V
    .registers 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    :try_start_5
    sget-object v0, Lcom/venter/hopweb/ideasky/ServerHelper;->Companion:Lcom/venter/hopweb/ideasky/ServerHelper$Companion;

    iget-boolean v1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->isGlobal:Z

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/ideasky/ServerHelper$Companion;->getUploadInformation(Z)Ljava/lang/String;

    move-result-object v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_d} :catch_e

    goto :goto_1b

    :catch_e
    const v0, 0x7f10012f

    .line 93
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "{\n                    ge\u2026cident)\n                }"

    .line 92
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 95
    :goto_1b
    new-instance v1, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, v0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda15;-><init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static final onCreate$lambda$3$lambda$2(Lcom/venter/hopweb/IdeaSkyUploadActivity;Ljava/lang/String;)V
    .registers 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$inf"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 96
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->infTextView:Landroid/widget/TextView;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->progressBar:Landroid/widget/ProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 98
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->infTextView:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 99
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->infHiderCardView:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {p0, v0}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    return-void
.end method

.method private static final onCreate$lambda$4(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroid/view/View;)V
    .registers 3

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 104
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->infTextView:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_29

    .line 105
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->infTextView:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 106
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->infHiderTextView:Landroid/widget/TextView;

    const p1, 0x7f1000f3

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_3f

    .line 108
    :cond_29
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->infTextView:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 109
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->infHiderTextView:Landroid/widget/TextView;

    const p1, 0x7f100134

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(I)V

    :goto_3f
    return-void
.end method

.method private static final onCreate$lambda$7(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroid/view/View;)V
    .registers 8

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 114
    sget-object p1, Lcom/venter/hopweb/u/ProjectHelper;->Companion:Lcom/venter/hopweb/u/ProjectHelper$Companion;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/venter/hopweb/u/ProjectHelper$Companion;->getAllDataBeanArray(Landroid/content/Context;)[Lcom/venter/hopweb/ProjectAdapter$DataBean;

    move-result-object p1

    .line 116
    array-length v1, p1

    const/4 v2, 0x0

    if-nez v1, :cond_14

    const/4 v1, 0x1

    goto :goto_15

    :cond_14
    move v1, v2

    :goto_15
    if-eqz v1, :cond_1e

    const p1, 0x7f1001ea

    .line 117
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->toast(I)V

    return-void

    .line 121
    :cond_1e
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 443
    array-length v3, p1

    move v4, v2

    :goto_27
    if-ge v4, v3, :cond_35

    aget-object v5, p1, v4

    .line 124
    invoke-virtual {v5}, Lcom/venter/hopweb/ProjectAdapter$DataBean;->getTitle()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_27

    .line 127
    :cond_35
    new-instance v3, Lcom/venter/hopweb/w/Dl;

    invoke-direct {v3, v0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 128
    iget-object v0, v3, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v4, 0x7f1000b0

    invoke-virtual {v0, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 129
    check-cast v1, Ljava/util/Collection;

    new-array v2, v2, [Ljava/lang/String;

    .line 446
    invoke-interface {v1, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/CharSequence;

    .line 129
    new-instance v2, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;[Lcom/venter/hopweb/ProjectAdapter$DataBean;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 136
    invoke-virtual {v3}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final onCreate$lambda$7$lambda$6(Lcom/venter/hopweb/IdeaSkyUploadActivity;[Lcom/venter/hopweb/ProjectAdapter$DataBean;Landroid/content/DialogInterface;I)V
    .registers 5

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "$projectsDataBeanArray"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 130
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->projIconImageView:Landroid/widget/ImageView;

    aget-object v0, p1, p3

    invoke-virtual {v0}, Lcom/venter/hopweb/ProjectAdapter$DataBean;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 131
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->projNameTextView:Landroid/widget/TextView;

    aget-object v0, p1, p3

    invoke-virtual {v0}, Lcom/venter/hopweb/ProjectAdapter$DataBean;->getTitle()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 132
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p2

    iget-object p2, p2, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->projIconImageView:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 133
    aget-object p1, p1, p3

    invoke-virtual {p1}, Lcom/venter/hopweb/ProjectAdapter$DataBean;->getFile()Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->selectedProjFolder:Ljava/io/File;

    .line 134
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->ivOk:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method private static final onSaveInstanceState$lambda$16(Lkotlin/Lazy;)Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/Lazy<",
            "Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;",
            ">;)",
            "Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;"
        }
    .end annotation

    .line 289
    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;

    return-object p0
.end method

.method private static final pickImageLauncher$lambda$23(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroidx/activity/result/ActivityResult;)V
    .registers 5

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 344
    invoke-virtual {p1}, Landroidx/activity/result/ActivityResult;->getData()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_10

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    goto :goto_11

    :cond_10
    const/4 p1, 0x0

    :goto_11
    if-eqz p1, :cond_85

    .line 346
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->pendingScreenshotCardView:Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;

    if-eqz v0, :cond_85

    .line 348
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 349
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->pendingScreenshotCardView:Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v1, "bitmap"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->setImage(Landroid/graphics/Bitmap;)V

    .line 351
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->screenshotsBitmapMap:Ljava/util/HashMap;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Ljava/util/Map;

    iget-object v1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->pendingScreenshotCardView:Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->getPid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 353
    iget-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->screenshotsBitmapMap:Ljava/util/HashMap;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result p1

    if-lez p1, :cond_5c

    .line 355
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->posterTipTextView:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 358
    :cond_5c
    new-instance p1, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    iget v1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->pidNumber:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->pidNumber:I

    invoke-direct {p1, v0, v1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;-><init>(Landroid/content/Context;I)V

    .line 360
    invoke-direct {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getScreenshotCardViewOnClickListener()Landroid/view/View$OnClickListener;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 362
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->screenshotsLayout:Landroid/widget/LinearLayout;

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p0, 0x41200000    # 10.0f

    .line 364
    invoke-static {v0, p0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result p0

    invoke-static {p1, p0}, Lcom/venter/hopweb/u/Utils;->setMargins(Landroid/view/View;I)V

    :cond_85
    return-void
.end method

.method private final stepToInfInterface()V
    .registers 5

    .line 299
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->ivOk:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 300
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->titleEditText:Lcom/google/android/material/textfield/TextInputEditText;

    iget-object v1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->selectedProjFolder:Ljava/io/File;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 301
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->projectChooseLayout:Landroid/widget/LinearLayout;

    check-cast v0, Landroid/view/View;

    new-instance v1, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda7;-><init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V

    const/4 v2, 0x1

    const/16 v3, 0x1f4

    invoke-static {v0, v2, v3, v1}, Lcom/venter/hopweb/u/Utils;->setAlphaAnimation(Landroid/view/View;ZILjava/lang/Runnable;)V

    return-void
.end method

.method private static final stepToInfInterface$lambda$19(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V
    .registers 4

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 302
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->projectChooseLayout:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 303
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->resInfLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 304
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->resInfLayout:Landroid/widget/LinearLayout;

    check-cast p0, Landroid/view/View;

    new-instance v0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda10;-><init>()V

    const/16 v2, 0x1f4

    invoke-static {p0, v1, v2, v0}, Lcom/venter/hopweb/u/Utils;->setAlphaAnimation(Landroid/view/View;ZILjava/lang/Runnable;)V

    return-void
.end method

.method private static final stepToInfInterface$lambda$19$lambda$18()V
    .registers 0

    return-void
.end method


# virtual methods
.method public final getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;
    .registers 2

    .line 55
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->binding:Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "binding"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 8

    .line 63
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 65
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-static {p1}, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p1

    const-string v0, "inflate(layoutInflater)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->setBinding(Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;)V

    .line 67
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->setContentView(Landroid/view/View;)V

    .line 69
    move-object p1, p0

    check-cast p1, Landroidx/activity/ComponentActivity;

    .line 421
    new-instance v0, Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$1;

    invoke-direct {v0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$1;-><init>(Landroidx/activity/ComponentActivity;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    .line 425
    new-instance v1, Landroidx/lifecycle/ViewModelLazy;

    const-class v2, Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v2

    .line 427
    new-instance v3, Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$2;

    invoke-direct {v3, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$2;-><init>(Landroidx/activity/ComponentActivity;)V

    check-cast v3, Lkotlin/jvm/functions/Function0;

    .line 429
    new-instance v4, Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$3;

    const/4 v5, 0x0

    invoke-direct {v4, v5, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$3;-><init>(Lkotlin/jvm/functions/Function0;Landroidx/activity/ComponentActivity;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    .line 425
    invoke-direct {v1, v2, v3, v0, v4}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lkotlin/reflect/KClass;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    check-cast v1, Lkotlin/Lazy;

    .line 70
    invoke-static {v1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->onCreate$lambda$0(Lkotlin/Lazy;)Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;->getUiState()Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;

    move-result-object p1

    .line 71
    invoke-virtual {p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->getScreenshotsBitmapMap()Ljava/util/HashMap;

    move-result-object v0

    if-nez v0, :cond_59

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    :cond_59
    iput-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->screenshotsBitmapMap:Ljava/util/HashMap;

    .line 72
    invoke-virtual {p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->getPidNumber()I

    move-result v0

    iput v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->pidNumber:I

    .line 73
    invoke-virtual {p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->getSelectedProjFolder()Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->selectedProjFolder:Ljava/io/File;

    .line 76
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "isGlobal"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->isGlobal:Z

    .line 78
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "projPath"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_96

    iget-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->selectedProjFolder:Ljava/io/File;

    if-nez p1, :cond_96

    .line 80
    new-instance p1, Ljava/io/File;

    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->selectedProjFolder:Ljava/io/File;

    .line 83
    :cond_96
    iget-boolean p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->isGlobal:Z

    if-eqz p1, :cond_a6

    .line 85
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->ideaskyBrandImageView:Landroid/widget/ImageView;

    const v0, 0x7f0700d5

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 88
    :cond_a6
    new-instance p1, Ljava/lang/Thread;

    .line 101
    new-instance v0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V

    .line 88
    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 101
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 103
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->infHiderCardView:Lcom/google/android/material/card/MaterialCardView;

    new-instance v0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda2;-><init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V

    invoke-virtual {p1, v0}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 113
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->chooseProjCardView:Lcom/google/android/material/card/MaterialCardView;

    new-instance v0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda3;-><init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V

    invoke-virtual {p1, v0}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->ivOk:Landroid/widget/ImageView;

    new-instance v0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda4;-><init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 242
    iget-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->selectedProjFolder:Ljava/io/File;

    if-eqz p1, :cond_e4

    .line 243
    invoke-direct {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->stepToInfInterface()V

    .line 245
    :cond_e4
    iget-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->screenshotsBitmapMap:Ljava/util/HashMap;

    const/high16 v0, 0x41200000    # 10.0f

    if-nez p1, :cond_113

    .line 247
    new-instance p1, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    iget v2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->pidNumber:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->pidNumber:I

    invoke-direct {p1, v1, v2}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;-><init>(Landroid/content/Context;I)V

    .line 249
    invoke-direct {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getScreenshotCardViewOnClickListener()Landroid/view/View$OnClickListener;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 251
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->screenshotsLayout:Landroid/widget/LinearLayout;

    check-cast p1, Landroid/view/View;

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 253
    invoke-static {v1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->setMargins(Landroid/view/View;I)V

    goto/16 :goto_18f

    .line 257
    :cond_113
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 258
    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Lkotlin/collections/MapsKt;->toList(Ljava/util/Map;)Ljava/util/List;

    move-result-object p1

    .line 259
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_120
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_16a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlin/Pair;

    .line 261
    invoke-virtual {v2}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 262
    invoke-virtual {v2}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    .line 264
    new-instance v4, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;

    move-object v5, p0

    check-cast v5, Landroid/content/Context;

    invoke-direct {v4, v5, v3}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;-><init>(Landroid/content/Context;I)V

    .line 265
    invoke-virtual {v4, v2}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->setImage(Landroid/graphics/Bitmap;)V

    .line 267
    invoke-direct {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getScreenshotCardViewOnClickListener()Landroid/view/View$OnClickListener;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 269
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->screenshotsLayout:Landroid/widget/LinearLayout;

    check-cast v4, Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 271
    invoke-static {v5, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v4, v2}, Lcom/venter/hopweb/u/Utils;->setMargins(Landroid/view/View;I)V

    .line 273
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->posterTipTextView:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_120

    .line 276
    :cond_16a
    new-instance p1, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    iget v2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->pidNumber:I

    add-int/lit8 v2, v2, -0x1

    invoke-direct {p1, v1, v2}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;-><init>(Landroid/content/Context;I)V

    .line 278
    invoke-direct {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getScreenshotCardViewOnClickListener()Landroid/view/View$OnClickListener;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 280
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;->screenshotsLayout:Landroid/widget/LinearLayout;

    check-cast p1, Landroid/view/View;

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 282
    invoke-static {v1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->setMargins(Landroid/view/View;I)V

    :goto_18f
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 8

    const-string v0, "outState"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 288
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 289
    move-object p1, p0

    check-cast p1, Landroidx/activity/ComponentActivity;

    .line 434
    new-instance v0, Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$1;

    invoke-direct {v0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$1;-><init>(Landroidx/activity/ComponentActivity;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    .line 438
    new-instance v1, Landroidx/lifecycle/ViewModelLazy;

    const-class v2, Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v2

    .line 440
    new-instance v3, Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$2;

    invoke-direct {v3, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$2;-><init>(Landroidx/activity/ComponentActivity;)V

    check-cast v3, Lkotlin/jvm/functions/Function0;

    .line 442
    new-instance v4, Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$3;

    const/4 v5, 0x0

    invoke-direct {v4, v5, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$3;-><init>(Lkotlin/jvm/functions/Function0;Landroidx/activity/ComponentActivity;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    .line 438
    invoke-direct {v1, v2, v3, v0, v4}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lkotlin/reflect/KClass;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    check-cast v1, Lkotlin/Lazy;

    .line 290
    invoke-static {v1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->onSaveInstanceState$lambda$16(Lkotlin/Lazy;)Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;->getUiState()Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;

    move-result-object p1

    .line 291
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->screenshotsBitmapMap:Ljava/util/HashMap;

    invoke-virtual {p1, v0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->setScreenshotsBitmapMap(Ljava/util/HashMap;)V

    .line 292
    iget v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->pidNumber:I

    invoke-virtual {p1, v0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->setPidNumber(I)V

    .line 293
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->selectedProjFolder:Ljava/io/File;

    invoke-virtual {p1, v0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->setSelectedProjFolder(Ljava/io/File;)V

    return-void
.end method

.method public final setBinding(Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity;->binding:Lcom/venter/hopweb/databinding/IdeaSkyUploadBinding;

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity.ScreenshotCardView (com.venter.hopweb.IdeaSkyUploadActivity$ScreenshotCardView)
.class public final Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;
.super Lcom/google/android/material/card/MaterialCardView;
.source "IdeaSkyUploadActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/IdeaSkyUploadActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ScreenshotCardView"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nIdeaSkyUploadActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 IdeaSkyUploadActivity.kt\ncom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView\n+ 2 View.kt\nandroidx/core/view/ViewKt\n*L\n1#1,416:1\n177#2,2:417\n177#2,2:419\n*S KotlinDebug\n*F\n+ 1 IdeaSkyUploadActivity.kt\ncom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView\n*L\n391#1:417,2\n407#1:419,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u000e\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0016R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u001a\u0010\u000b\u001a\u00020\u000cX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0010\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;",
        "Lcom/google/android/material/card/MaterialCardView;",
        "context",
        "Landroid/content/Context;",
        "pid_",
        "",
        "(Landroid/content/Context;I)V",
        "imageView",
        "Landroid/widget/ImageView;",
        "getImageView",
        "()Landroid/widget/ImageView;",
        "isAdded",
        "",
        "()Z",
        "setAdded",
        "(Z)V",
        "pid",
        "getPid",
        "()I",
        "setImage",
        "",
        "img",
        "Landroid/graphics/Bitmap;",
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
.field private final imageView:Landroid/widget/ImageView;

.field private isAdded:Z

.field private final pid:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 8

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 370
    invoke-direct {p0, p1}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    .line 372
    iput p2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->pid:I

    const p2, 0x7f0502ea

    .line 376
    invoke-static {p1, p2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->setStrokeColor(I)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 377
    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->setStrokeWidth(I)V

    const/high16 v0, 0x41a00000    # 20.0f

    .line 378
    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0, v1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->setRadius(F)V

    const/4 v1, 0x0

    .line 379
    invoke-virtual {p0, v1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->setCardElevation(F)V

    const v1, 0x7f05001f

    .line 380
    invoke-static {p1, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->setCardBackgroundColor(I)V

    .line 381
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p0, v1}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 386
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->imageView:Landroid/widget/ImageView;

    .line 387
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x43160000    # 150.0f

    .line 388
    invoke-static {p1, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    .line 387
    invoke-direct {v2, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 391
    move-object v2, v1

    check-cast v2, Landroid/view/View;

    invoke-static {p1, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    .line 417
    invoke-virtual {v2, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 392
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 393
    move-object v0, v1

    check-cast v0, Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->addView(Landroid/view/View;)V

    const v0, 0x7f07007a

    .line 395
    invoke-static {p1, v0}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 396
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 397
    invoke-static {p1, p2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 399
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method public final getImageView()Landroid/widget/ImageView;
    .registers 2

    .line 373
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->imageView:Landroid/widget/ImageView;

    return-object v0
.end method

.method public final getPid()I
    .registers 2

    .line 372
    iget v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->pid:I

    return v0
.end method

.method public final isAdded()Z
    .registers 2

    .line 371
    iget-boolean v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->isAdded:Z

    return v0
.end method

.method public final setAdded(Z)V
    .registers 2

    .line 371
    iput-boolean p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->isAdded:Z

    return-void
.end method

.method public final setImage(Landroid/graphics/Bitmap;)V
    .registers 6

    const-string v0, "img"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 403
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->imageView:Landroid/widget/ImageView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 407
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->imageView:Landroid/widget/ImageView;

    check-cast v0, Landroid/view/View;

    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    .line 419
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 409
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 410
    invoke-virtual {v0, p1}, Lcom/bumptech/glide/RequestManager;->load(Landroid/graphics/Bitmap;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p1

    .line 411
    invoke-static {}, Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;->withCrossFade()Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/TransitionOptions;

    invoke-virtual {p1, v0}, Lcom/bumptech/glide/RequestBuilder;->transition(Lcom/bumptech/glide/TransitionOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p1

    .line 412
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    const/4 p1, 0x1

    .line 413
    iput-boolean p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;->isAdded:Z

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity.UiState (com.venter.hopweb.IdeaSkyUploadActivity$UiState)
.class public final Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;
.super Ljava/lang/Object;
.source "IdeaSkyUploadActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/IdeaSkyUploadActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "UiState"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0012\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001BE\u0012(\u0008\u0002\u0010\u0002\u001a\"\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0003j\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0018\u0001`\u0006\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0004\u0012\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\t\u00a2\u0006\u0002\u0010\nJ)\u0010\u0017\u001a\"\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0003j\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0018\u0001`\u0006H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0004H\u00c6\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\tH\u00c6\u0003JI\u0010\u001a\u001a\u00020\u00002(\u0008\u0002\u0010\u0002\u001a\"\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0003j\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0018\u0001`\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00042\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\tH\u00c6\u0001J\u0013\u0010\u001b\u001a\u00020\u001c2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001e\u001a\u00020\u0004H\u00d6\u0001J\t\u0010\u001f\u001a\u00020 H\u00d6\u0001R\u001a\u0010\u0007\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000eR:\u0010\u0002\u001a\"\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0003j\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0018\u0001`\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u001c\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\"\u0004\u0008\u0015\u0010\u0016\u00a8\u0006!"
    }
    d2 = {
        "Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;",
        "",
        "screenshotsBitmapMap",
        "Ljava/util/HashMap;",
        "",
        "Landroid/graphics/Bitmap;",
        "Lkotlin/collections/HashMap;",
        "pidNumber",
        "selectedProjFolder",
        "Ljava/io/File;",
        "(Ljava/util/HashMap;ILjava/io/File;)V",
        "getPidNumber",
        "()I",
        "setPidNumber",
        "(I)V",
        "getScreenshotsBitmapMap",
        "()Ljava/util/HashMap;",
        "setScreenshotsBitmapMap",
        "(Ljava/util/HashMap;)V",
        "getSelectedProjFolder",
        "()Ljava/io/File;",
        "setSelectedProjFolder",
        "(Ljava/io/File;)V",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "",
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
.field private pidNumber:I

.field private screenshotsBitmapMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private selectedProjFolder:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .registers 7

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;-><init>(Ljava/util/HashMap;ILjava/io/File;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/HashMap;ILjava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;I",
            "Ljava/io/File;",
            ")V"
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->screenshotsBitmapMap:Ljava/util/HashMap;

    .line 47
    iput p2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->pidNumber:I

    .line 48
    iput-object p3, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->selectedProjFolder:Ljava/io/File;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/HashMap;ILjava/io/File;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 7

    and-int/lit8 p5, p4, 0x1

    const/4 v0, 0x0

    if-eqz p5, :cond_6

    move-object p1, v0

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_b

    const/4 p2, 0x0

    :cond_b
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_10

    move-object p3, v0

    .line 45
    :cond_10
    invoke-direct {p0, p1, p2, p3}, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;-><init>(Ljava/util/HashMap;ILjava/io/File;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;Ljava/util/HashMap;ILjava/io/File;ILjava/lang/Object;)Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->screenshotsBitmapMap:Ljava/util/HashMap;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget p2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->pidNumber:I

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->selectedProjFolder:Ljava/io/File;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->copy(Ljava/util/HashMap;ILjava/io/File;)Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->screenshotsBitmapMap:Ljava/util/HashMap;

    return-object v0
.end method

.method public final component2()I
    .registers 2

    iget v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->pidNumber:I

    return v0
.end method

.method public final component3()Ljava/io/File;
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->selectedProjFolder:Ljava/io/File;

    return-object v0
.end method

.method public final copy(Ljava/util/HashMap;ILjava/io/File;)Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;I",
            "Ljava/io/File;",
            ")",
            "Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;"
        }
    .end annotation

    new-instance v0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;

    invoke-direct {v0, p1, p2, p3}, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;-><init>(Ljava/util/HashMap;ILjava/io/File;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;

    iget-object v1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->screenshotsBitmapMap:Ljava/util/HashMap;

    iget-object v3, p1, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->screenshotsBitmapMap:Ljava/util/HashMap;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget v1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->pidNumber:I

    iget v3, p1, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->pidNumber:I

    if-eq v1, v3, :cond_1e

    return v2

    :cond_1e
    iget-object v1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->selectedProjFolder:Ljava/io/File;

    iget-object p1, p1, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->selectedProjFolder:Ljava/io/File;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    return v2

    :cond_29
    return v0
.end method

.method public final getPidNumber()I
    .registers 2

    .line 47
    iget v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->pidNumber:I

    return v0
.end method

.method public final getScreenshotsBitmapMap()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->screenshotsBitmapMap:Ljava/util/HashMap;

    return-object v0
.end method

.method public final getSelectedProjFolder()Ljava/io/File;
    .registers 2

    .line 48
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->selectedProjFolder:Ljava/io/File;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->screenshotsBitmapMap:Ljava/util/HashMap;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/util/HashMap;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget v2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->pidNumber:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->selectedProjFolder:Ljava/io/File;

    if-nez v2, :cond_1b

    goto :goto_1f

    :cond_1b
    invoke-virtual {v2}, Ljava/io/File;->hashCode()I

    move-result v1

    :goto_1f
    add-int/2addr v0, v1

    return v0
.end method

.method public final setPidNumber(I)V
    .registers 2

    .line 47
    iput p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->pidNumber:I

    return-void
.end method

.method public final setScreenshotsBitmapMap(Ljava/util/HashMap;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    .line 46
    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->screenshotsBitmapMap:Ljava/util/HashMap;

    return-void
.end method

.method public final setSelectedProjFolder(Ljava/io/File;)V
    .registers 2

    .line 48
    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->selectedProjFolder:Ljava/io/File;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->screenshotsBitmapMap:Ljava/util/HashMap;

    iget v1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->pidNumber:I

    iget-object v2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;->selectedProjFolder:Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "UiState(screenshotsBitmapMap="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", pidNumber="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", selectedProjFolder="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity.UploaderViewModel (com.venter.hopweb.IdeaSkyUploadActivity$UploaderViewModel)
.class public final Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;
.super Landroidx/lifecycle/ViewModel;
.source "IdeaSkyUploadActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/IdeaSkyUploadActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "UploaderViewModel"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;",
        "Landroidx/lifecycle/ViewModel;",
        "()V",
        "uiState",
        "Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;",
        "getUiState",
        "()Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;",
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
.field private final uiState:Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;


# direct methods
.method public constructor <init>()V
    .registers 8

    .line 51
    invoke-direct {p0}, Landroidx/lifecycle/ViewModel;-><init>()V

    .line 52
    new-instance v6, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;-><init>(Ljava/util/HashMap;ILjava/io/File;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v6, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;->uiState:Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;

    return-void
.end method


# virtual methods
.method public final getUiState()Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;
    .registers 2

    .line 52
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$UploaderViewModel;->uiState:Lcom/venter/hopweb/IdeaSkyUploadActivity$UiState;

    return-object v0
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda0 (com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

.field public final synthetic f$1:[Lcom/venter/hopweb/ProjectAdapter$DataBean;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;[Lcom/venter/hopweb/ProjectAdapter$DataBean;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    iput-object p2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda0;->f$1:[Lcom/venter/hopweb/ProjectAdapter$DataBean;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    iget-object v1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda0;->f$1:[Lcom/venter/hopweb/ProjectAdapter$DataBean;

    invoke-static {v0, v1, p1, p2}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->$r8$lambda$UHFuIc5ywKCUW0ht-siH6ZpIa1E(Lcom/venter/hopweb/IdeaSkyUploadActivity;[Lcom/venter/hopweb/ProjectAdapter$DataBean;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda1 (com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    invoke-static {v0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->$r8$lambda$iD9iqOil1VJP6Cuebm1UEsSnPL4(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda10 (com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda10)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    invoke-static {}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->$r8$lambda$sxQ_yQrjcOJ_uJyz0HQNNKCdB98()V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda11 (com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda11)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda11;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda11;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    invoke-static {v0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->$r8$lambda$WhGDPaZeu-vTSK55uGTiNchj560(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda12 (com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda12)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    invoke-static {}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->$r8$lambda$UyUQLkh4JK8UwGbU-RRKbNq9lxE()V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda13 (com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda13)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda13;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda13;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    invoke-static {v0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->$r8$lambda$1IgcCVhqNmC4PZPMh_s3fBLPfWg(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda14 (com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda14)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

.field public final synthetic f$1:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;Ljava/lang/Exception;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda14;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    iput-object p2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda14;->f$1:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda14;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    iget-object v1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda14;->f$1:Ljava/lang/Exception;

    invoke-static {v0, v1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->$r8$lambda$Pa67pMUYsf3N_alIOeEvsXBzVsc(Lcom/venter/hopweb/IdeaSkyUploadActivity;Ljava/lang/Exception;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda15 (com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda15)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda15;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    iput-object p2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda15;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda15;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    iget-object v1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda15;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->$r8$lambda$OyvI-LkLsKeI1cBcj9FqaufSpP8(Lcom/venter/hopweb/IdeaSkyUploadActivity;Ljava/lang/String;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda2 (com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->$r8$lambda$-_rdZ-S_xdrIo78ZC6x8nR7GApA(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda3 (com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->$r8$lambda$AGq1WUZR7i-WxGjACy7djNEQQuI(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda4 (com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda4;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda4;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->$r8$lambda$pkYq0BTzz7nrwYyjU-8xV7MAeSk(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda5 (com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda5)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda5;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    iput-object p2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda5;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda5;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda5;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    iget-object v1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda5;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda5;->f$5:Ljava/lang/String;

    invoke-static/range {v0 .. v5}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->$r8$lambda$ipNegxo-h_ThquDgkj1Vr3O0jmM(Lcom/venter/hopweb/IdeaSkyUploadActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda6 (com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda6)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

.field public final synthetic f$1:Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda6;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    iput-object p2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda6;->f$1:Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda6;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    iget-object v1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda6;->f$1:Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;

    invoke-static {v0, v1, p1, p2}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->$r8$lambda$9dMm698wmfX52GNF1YvHOiG0Vy4(Lcom/venter/hopweb/IdeaSkyUploadActivity;Lcom/venter/hopweb/IdeaSkyUploadActivity$ScreenshotCardView;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda7 (com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda7)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda7;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda7;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    invoke-static {v0}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->$r8$lambda$0x3nXFzdqxChNFPJRHmbHoEHes0(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda8 (com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda8)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda8;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda8;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->$r8$lambda$SfzbpnU8DgjpMXT_QaT0nj7ohHM(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda9 (com.venter.hopweb.IdeaSkyUploadActivity$$ExternalSyntheticLambda9)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/activity/result/ActivityResultCallback;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyUploadActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda9;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    return-void
.end method


# virtual methods
.method public final onActivityResult(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$$ExternalSyntheticLambda9;->f$0:Lcom/venter/hopweb/IdeaSkyUploadActivity;

    check-cast p1, Landroidx/activity/result/ActivityResult;

    invoke-static {v0, p1}, Lcom/venter/hopweb/IdeaSkyUploadActivity;->$r8$lambda$2k0VTJ48QzcMgv-g1yixQ2YgzE0(Lcom/venter/hopweb/IdeaSkyUploadActivity;Landroidx/activity/result/ActivityResult;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$1 (com.venter.hopweb.IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$1)
.class public final Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ActivityViewModelLazy.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/IdeaSkyUploadActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Landroidx/lifecycle/ViewModelProvider$Factory;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nActivityViewModelLazy.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ActivityViewModelLazy.kt\nandroidx/activity/ActivityViewModelLazyKt$viewModels$factoryPromise$2\n*L\n1#1,90:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001\"\n\u0008\u0000\u0010\u0002\u0018\u0001*\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "<anonymous>",
        "Landroidx/lifecycle/ViewModelProvider$Factory;",
        "VM",
        "Landroidx/lifecycle/ViewModel;",
        "invoke",
        "androidx/activity/ActivityViewModelLazyKt$viewModels$factoryPromise$2"
    }
    k = 0x3
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $this_viewModels:Landroidx/activity/ComponentActivity;


# direct methods
.method public constructor <init>(Landroidx/activity/ComponentActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$1;->$this_viewModels:Landroidx/activity/ComponentActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroidx/lifecycle/ViewModelProvider$Factory;
    .registers 3

    .line 80
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$1;->$this_viewModels:Landroidx/activity/ComponentActivity;

    invoke-virtual {v0}, Landroidx/activity/ComponentActivity;->getDefaultViewModelProviderFactory()Landroidx/lifecycle/ViewModelProvider$Factory;

    move-result-object v0

    const-string v1, "defaultViewModelProviderFactory"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 79
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$1;->invoke()Landroidx/lifecycle/ViewModelProvider$Factory;

    move-result-object v0

    return-object v0
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$2 (com.venter.hopweb.IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$2)
.class public final Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$2;
.super Lkotlin/jvm/internal/Lambda;
.source "ActivityViewModelLazy.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/IdeaSkyUploadActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Landroidx/lifecycle/ViewModelStore;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nActivityViewModelLazy.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ActivityViewModelLazy.kt\nandroidx/activity/ActivityViewModelLazyKt$viewModels$3\n*L\n1#1,90:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001\"\n\u0008\u0000\u0010\u0002\u0018\u0001*\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "<anonymous>",
        "Landroidx/lifecycle/ViewModelStore;",
        "VM",
        "Landroidx/lifecycle/ViewModel;",
        "invoke",
        "androidx/activity/ActivityViewModelLazyKt$viewModels$3"
    }
    k = 0x3
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $this_viewModels:Landroidx/activity/ComponentActivity;


# direct methods
.method public constructor <init>(Landroidx/activity/ComponentActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$2;->$this_viewModels:Landroidx/activity/ComponentActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroidx/lifecycle/ViewModelStore;
    .registers 3

    .line 85
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$2;->$this_viewModels:Landroidx/activity/ComponentActivity;

    invoke-virtual {v0}, Landroidx/activity/ComponentActivity;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object v0

    const-string/jumbo v1, "viewModelStore"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 85
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$2;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object v0

    return-object v0
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$3 (com.venter.hopweb.IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$3)
.class public final Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$3;
.super Lkotlin/jvm/internal/Lambda;
.source "ActivityViewModelLazy.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/IdeaSkyUploadActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Landroidx/lifecycle/viewmodel/CreationExtras;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nActivityViewModelLazy.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ActivityViewModelLazy.kt\nandroidx/activity/ActivityViewModelLazyKt$viewModels$4\n*L\n1#1,90:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001\"\n\u0008\u0000\u0010\u0002\u0018\u0001*\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "<anonymous>",
        "Landroidx/lifecycle/viewmodel/CreationExtras;",
        "VM",
        "Landroidx/lifecycle/ViewModel;",
        "invoke",
        "androidx/activity/ActivityViewModelLazyKt$viewModels$4"
    }
    k = 0x3
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $extrasProducer:Lkotlin/jvm/functions/Function0;

.field final synthetic $this_viewModels:Landroidx/activity/ComponentActivity;


# direct methods
.method public constructor <init>(Lkotlin/jvm/functions/Function0;Landroidx/activity/ComponentActivity;)V
    .registers 3

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$3;->$extrasProducer:Lkotlin/jvm/functions/Function0;

    iput-object p2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$3;->$this_viewModels:Landroidx/activity/ComponentActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroidx/lifecycle/viewmodel/CreationExtras;
    .registers 3

    .line 87
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$3;->$extrasProducer:Lkotlin/jvm/functions/Function0;

    if-eqz v0, :cond_c

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/lifecycle/viewmodel/CreationExtras;

    if-nez v0, :cond_17

    :cond_c
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$3;->$this_viewModels:Landroidx/activity/ComponentActivity;

    invoke-virtual {v0}, Landroidx/activity/ComponentActivity;->getDefaultViewModelCreationExtras()Landroidx/lifecycle/viewmodel/CreationExtras;

    move-result-object v0

    const-string v1, "this.defaultViewModelCreationExtras"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_17
    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 87
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$onCreate$$inlined$viewModels$default$3;->invoke()Landroidx/lifecycle/viewmodel/CreationExtras;

    move-result-object v0

    return-object v0
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$1 (com.venter.hopweb.IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$1)
.class public final Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ActivityViewModelLazy.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/IdeaSkyUploadActivity;->onSaveInstanceState(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Landroidx/lifecycle/ViewModelProvider$Factory;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nActivityViewModelLazy.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ActivityViewModelLazy.kt\nandroidx/activity/ActivityViewModelLazyKt$viewModels$factoryPromise$2\n*L\n1#1,90:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001\"\n\u0008\u0000\u0010\u0002\u0018\u0001*\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "<anonymous>",
        "Landroidx/lifecycle/ViewModelProvider$Factory;",
        "VM",
        "Landroidx/lifecycle/ViewModel;",
        "invoke",
        "androidx/activity/ActivityViewModelLazyKt$viewModels$factoryPromise$2"
    }
    k = 0x3
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $this_viewModels:Landroidx/activity/ComponentActivity;


# direct methods
.method public constructor <init>(Landroidx/activity/ComponentActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$1;->$this_viewModels:Landroidx/activity/ComponentActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroidx/lifecycle/ViewModelProvider$Factory;
    .registers 3

    .line 80
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$1;->$this_viewModels:Landroidx/activity/ComponentActivity;

    invoke-virtual {v0}, Landroidx/activity/ComponentActivity;->getDefaultViewModelProviderFactory()Landroidx/lifecycle/ViewModelProvider$Factory;

    move-result-object v0

    const-string v1, "defaultViewModelProviderFactory"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 79
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$1;->invoke()Landroidx/lifecycle/ViewModelProvider$Factory;

    move-result-object v0

    return-object v0
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$2 (com.venter.hopweb.IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$2)
.class public final Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$2;
.super Lkotlin/jvm/internal/Lambda;
.source "ActivityViewModelLazy.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/IdeaSkyUploadActivity;->onSaveInstanceState(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Landroidx/lifecycle/ViewModelStore;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nActivityViewModelLazy.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ActivityViewModelLazy.kt\nandroidx/activity/ActivityViewModelLazyKt$viewModels$3\n*L\n1#1,90:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001\"\n\u0008\u0000\u0010\u0002\u0018\u0001*\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "<anonymous>",
        "Landroidx/lifecycle/ViewModelStore;",
        "VM",
        "Landroidx/lifecycle/ViewModel;",
        "invoke",
        "androidx/activity/ActivityViewModelLazyKt$viewModels$3"
    }
    k = 0x3
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $this_viewModels:Landroidx/activity/ComponentActivity;


# direct methods
.method public constructor <init>(Landroidx/activity/ComponentActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$2;->$this_viewModels:Landroidx/activity/ComponentActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroidx/lifecycle/ViewModelStore;
    .registers 3

    .line 85
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$2;->$this_viewModels:Landroidx/activity/ComponentActivity;

    invoke-virtual {v0}, Landroidx/activity/ComponentActivity;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object v0

    const-string/jumbo v1, "viewModelStore"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 85
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$2;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object v0

    return-object v0
.end method

###### Class com.venter.hopweb.IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$3 (com.venter.hopweb.IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$3)
.class public final Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$3;
.super Lkotlin/jvm/internal/Lambda;
.source "ActivityViewModelLazy.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/IdeaSkyUploadActivity;->onSaveInstanceState(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Landroidx/lifecycle/viewmodel/CreationExtras;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nActivityViewModelLazy.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ActivityViewModelLazy.kt\nandroidx/activity/ActivityViewModelLazyKt$viewModels$4\n*L\n1#1,90:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001\"\n\u0008\u0000\u0010\u0002\u0018\u0001*\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "<anonymous>",
        "Landroidx/lifecycle/viewmodel/CreationExtras;",
        "VM",
        "Landroidx/lifecycle/ViewModel;",
        "invoke",
        "androidx/activity/ActivityViewModelLazyKt$viewModels$4"
    }
    k = 0x3
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $extrasProducer:Lkotlin/jvm/functions/Function0;

.field final synthetic $this_viewModels:Landroidx/activity/ComponentActivity;


# direct methods
.method public constructor <init>(Lkotlin/jvm/functions/Function0;Landroidx/activity/ComponentActivity;)V
    .registers 3

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$3;->$extrasProducer:Lkotlin/jvm/functions/Function0;

    iput-object p2, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$3;->$this_viewModels:Landroidx/activity/ComponentActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroidx/lifecycle/viewmodel/CreationExtras;
    .registers 3

    .line 87
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$3;->$extrasProducer:Lkotlin/jvm/functions/Function0;

    if-eqz v0, :cond_c

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/lifecycle/viewmodel/CreationExtras;

    if-nez v0, :cond_17

    :cond_c
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$3;->$this_viewModels:Landroidx/activity/ComponentActivity;

    invoke-virtual {v0}, Landroidx/activity/ComponentActivity;->getDefaultViewModelCreationExtras()Landroidx/lifecycle/viewmodel/CreationExtras;

    move-result-object v0

    const-string v1, "this.defaultViewModelCreationExtras"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_17
    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 87
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyUploadActivity$onSaveInstanceState$$inlined$viewModels$default$3;->invoke()Landroidx/lifecycle/viewmodel/CreationExtras;

    move-result-object v0

    return-object v0
.end method
