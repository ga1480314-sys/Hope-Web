###### Class android.didikee.donate.AlipayDonate (android.didikee.donate.AlipayDonate)
.class public Landroid/didikee/donate/AlipayDonate;
.super Ljava/lang/Object;
.source "AlipayDonate.java"


# static fields
.field private static final ALIPAY_PACKAGE_NAME:Ljava/lang/String; = "com.eg.android.AlipayGphone"

.field private static final INTENT_URL_FORMAT:Ljava/lang/String; = "intent://platformapi/startapp?saId=10000007&clientVersion=3.7.0.0718&qrcode=https%3A%2F%2Fqr.alipay.com%2F{payCode}%3F_s%3Dweb-other&_t=1472443966571#Intent;scheme=alipayqr;package=com.eg.android.AlipayGphone;end"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAlipayClientVersion(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 89
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    :try_start_4
    const-string v0, "com.eg.android.AlipayGphone"

    const/4 v1, 0x0

    .line 91
    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 92
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4 .. :try_end_d} :catch_e

    return-object p0

    :catch_e
    move-exception p0

    .line 94
    invoke-virtual {p0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static hasInstalledAlipayClient(Landroid/content/Context;)Z
    .registers 3

    .line 73
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v0, 0x0

    :try_start_5
    const-string v1, "com.eg.android.AlipayGphone"

    .line 75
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

    .line 78
    invoke-virtual {p0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    return v0
.end method

.method public static openAlipayBarcode(Landroid/content/Context;)Z
    .registers 4

    :try_start_0
    const-string v0, "alipayqr://platformapi/startapp?saId=20000056"

    .line 128
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 129
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 130
    instance-of v0, p0, Landroid/service/quicksettings/TileService;

    if-eqz v0, :cond_17

    .line 132
    check-cast p0, Landroid/service/quicksettings/TileService;

    invoke-virtual {p0, v1}, Landroid/service/quicksettings/TileService;->startActivityAndCollapse(Landroid/content/Intent;)V

    goto :goto_1a

    .line 135
    :cond_17
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1a} :catch_1c

    :goto_1a
    const/4 p0, 0x1

    return p0

    :catch_1c
    const/4 p0, 0x0

    return p0
.end method

.method public static openAlipayScan(Landroid/content/Context;)Z
    .registers 4

    :try_start_0
    const-string v0, "alipayqr://platformapi/startapp?saId=10000007"

    .line 106
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 107
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 108
    instance-of v0, p0, Landroid/service/quicksettings/TileService;

    if-eqz v0, :cond_17

    .line 110
    check-cast p0, Landroid/service/quicksettings/TileService;

    invoke-virtual {p0, v1}, Landroid/service/quicksettings/TileService;->startActivityAndCollapse(Landroid/content/Intent;)V

    goto :goto_1a

    .line 113
    :cond_17
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1a} :catch_1c

    :goto_1a
    const/4 p0, 0x1

    return p0

    :catch_1c
    const/4 p0, 0x0

    return p0
.end method

.method public static startAlipayClient(Landroid/app/Activity;Ljava/lang/String;)Z
    .registers 4

    const-string v0, "intent://platformapi/startapp?saId=10000007&clientVersion=3.7.0.0718&qrcode=https%3A%2F%2Fqr.alipay.com%2F{payCode}%3F_s%3Dweb-other&_t=1472443966571#Intent;scheme=alipayqr;package=com.eg.android.AlipayGphone;end"

    const-string/jumbo v1, "{payCode}"

    .line 40
    invoke-virtual {v0, v1, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/didikee/donate/AlipayDonate;->startIntentUrl(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static startIntentUrl(Landroid/app/Activity;Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 52
    :try_start_2
    invoke-static {p1, v1}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    .line 56
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_9
    .catch Ljava/net/URISyntaxException; {:try_start_2 .. :try_end_9} :catch_f
    .catch Landroid/content/ActivityNotFoundException; {:try_start_2 .. :try_end_9} :catch_a

    return v1

    :catch_a
    move-exception p0

    .line 62
    invoke-virtual {p0}, Landroid/content/ActivityNotFoundException;->printStackTrace()V

    return v0

    :catch_f
    move-exception p0

    .line 59
    invoke-virtual {p0}, Ljava/net/URISyntaxException;->printStackTrace()V

    return v0
.end method
