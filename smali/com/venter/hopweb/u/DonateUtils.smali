###### Class com.venter.hopweb.u.DonateUtils (com.venter.hopweb.u.DonateUtils)
.class public final Lcom/venter/hopweb/u/DonateUtils;
.super Ljava/lang/Object;
.source "DonateUtils.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010\u0007\u001a\u00020\u0008H\u0002J\u0006\u0010\t\u001a\u00020\u0008R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/venter/hopweb/u/DonateUtils;",
        "",
        "activity",
        "Landroid/app/Activity;",
        "(Landroid/app/Activity;)V",
        "getActivity",
        "()Landroid/app/Activity;",
        "donateWeixin",
        "",
        "showDialog",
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
.field private final activity:Landroid/app/Activity;


# direct methods
.method public static synthetic $r8$lambda$2nM10yUABCUZE_ZvDfXMCfCMfvc(Lcom/venter/hopweb/u/DonateUtils;Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/hopweb/u/DonateUtils;->showDialog$lambda$0(Lcom/venter/hopweb/u/DonateUtils;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .registers 3

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/u/DonateUtils;->activity:Landroid/app/Activity;

    return-void
.end method

.method private final donateWeixin()V
    .registers 5

    .line 29
    iget-object v0, p0, Lcom/venter/hopweb/u/DonateUtils;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string/jumbo v1, "weixin_pay.png"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const-string v2, "activity.assets.open(\"weixin_pay.png\")"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    new-instance v2, Ljava/io/File;

    sget-object v3, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-static {v3}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 32
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "File(Environment.getExte\u2026   \"weixin_pay.png\").path"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/didikee/donate/WeiXinDonate;->saveDonateQrImage2SDCard(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    .line 34
    iget-object v0, p0, Lcom/venter/hopweb/u/DonateUtils;->activity:Landroid/app/Activity;

    invoke-static {v0, v1}, Landroid/didikee/donate/WeiXinDonate;->donateViaWeiXin(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method private static final showDialog$lambda$0(Lcom/venter/hopweb/u/DonateUtils;Landroid/content/DialogInterface;I)V
    .registers 3

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    iget-object p1, p0, Lcom/venter/hopweb/u/DonateUtils;->activity:Landroid/app/Activity;

    check-cast p1, Landroid/content/Context;

    const p2, 0x7f100284

    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    .line 21
    invoke-direct {p0}, Lcom/venter/hopweb/u/DonateUtils;->donateWeixin()V

    return-void
.end method


# virtual methods
.method public final getActivity()Landroid/app/Activity;
    .registers 2

    .line 13
    iget-object v0, p0, Lcom/venter/hopweb/u/DonateUtils;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method public final showDialog()V
    .registers 5

    .line 16
    new-instance v0, Lcom/venter/hopweb/w/Dl;

    iget-object v1, p0, Lcom/venter/hopweb/u/DonateUtils;->activity:Landroid/app/Activity;

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 17
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f100100

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x7f1000ff

    .line 18
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 19
    new-instance v2, Lcom/venter/hopweb/u/DonateUtils$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/venter/hopweb/u/DonateUtils$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/u/DonateUtils;)V

    const v3, 0x7f100283

    invoke-virtual {v1, v3, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const/high16 v2, 0x1040000

    const/4 v3, 0x0

    .line 23
    invoke-virtual {v1, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const/4 v2, 0x0

    .line 24
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 25
    invoke-virtual {v0}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

###### Class com.venter.hopweb.u.DonateUtils$$ExternalSyntheticLambda0 (com.venter.hopweb.u.DonateUtils$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/u/DonateUtils$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/u/DonateUtils;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/u/DonateUtils;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/u/DonateUtils$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/u/DonateUtils;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/u/DonateUtils$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/u/DonateUtils;

    invoke-static {v0, p1, p2}, Lcom/venter/hopweb/u/DonateUtils;->$r8$lambda$2nM10yUABCUZE_ZvDfXMCfCMfvc(Lcom/venter/hopweb/u/DonateUtils;Landroid/content/DialogInterface;I)V

    return-void
.end method
