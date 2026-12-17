###### Class android.didikee.donate.WeiXinDonate (android.didikee.donate.WeiXinDonate)
.class public Landroid/didikee/donate/WeiXinDonate;
.super Ljava/lang/Object;
.source "WeiXinDonate.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "WeiXinDonate"

.field private static final TENCENT_ACTIVITY_BIZSHORTCUT:Ljava/lang/String; = "com.tencent.mm.action.BIZSHORTCUT"

.field private static final TENCENT_EXTRA_ACTIVITY_BIZSHORTCUT:Ljava/lang/String; = "LauncherUI.From.Scaner.Shortcut"

.field private static final TENCENT_PACKAGE_NAME:Ljava/lang/String; = "com.tencent.mm"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static donateViaWeiXin(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    if-eqz p0, :cond_10

    .line 86
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_10

    .line 91
    :cond_9
    invoke-static {p0, p1}, Landroid/didikee/donate/WeiXinDonate;->sendPictureStoredBroadcast(Landroid/content/Context;Ljava/lang/String;)V

    .line 92
    invoke-static {p0}, Landroid/didikee/donate/WeiXinDonate;->gotoWeChatQrScan(Landroid/app/Activity;)V

    return-void

    .line 88
    :cond_10
    :goto_10
    sget-object p0, Landroid/didikee/donate/WeiXinDonate;->TAG:Ljava/lang/String;

    const-string/jumbo p1, "\u53c2\u6570\u4e3anull"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static getWeiXinClientVersion(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 117
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    :try_start_4
    const-string v0, "com.tencent.mm"

    const/4 v1, 0x0

    .line 119
    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 120
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4 .. :try_end_d} :catch_e

    return-object p0

    :catch_e
    move-exception p0

    .line 122
    invoke-virtual {p0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static gotoWeChatQrScan(Landroid/app/Activity;)V
    .registers 4

    .line 40
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.tencent.mm.action.BIZSHORTCUT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.tencent.mm"

    .line 41
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "LauncherUI.From.Scaner.Shortcut"

    const/4 v2, 0x1

    .line 42
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const/high16 v1, 0x14800000

    .line 43
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 47
    :try_start_17
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1a
    .catch Landroid/content/ActivityNotFoundException; {:try_start_17 .. :try_end_1a} :catch_1b

    goto :goto_26

    :catch_1b
    const-string/jumbo v0, "\u4f60\u597d\u50cf\u6ca1\u6709\u5b89\u88c5\u5fae\u4fe1"

    const/4 v1, 0x0

    .line 49
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_26
    return-void
.end method

.method public static hasInstalledWeiXinClient(Landroid/content/Context;)Z
    .registers 3

    .line 101
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v0, 0x0

    :try_start_5
    const-string v1, "com.tencent.mm"

    .line 103
    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0
    :try_end_b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5 .. :try_end_b} :catch_f

    if-eqz p0, :cond_e

    const/4 v0, 0x1

    :cond_e
    return v0

    :catch_f
    move-exception p0

    .line 106
    invoke-virtual {p0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    return v0
.end method

.method public static saveDonateQrImage2SDCard(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .registers 4

    .line 65
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 66
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    .line 67
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_12

    .line 68
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 71
    :cond_12
    :try_start_12
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 72
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x64

    invoke-virtual {p1, v0, v1, p0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 73
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->flush()V

    .line 74
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_24} :catch_25

    goto :goto_29

    :catch_25
    move-exception p0

    .line 76
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :goto_29
    return-void
.end method

.method private static sendPictureStoredBroadcast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 54
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MEDIA_SCANNER_SCAN_FILE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 55
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 56
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 57
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method
