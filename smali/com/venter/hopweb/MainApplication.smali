###### Class com.venter.hopweb.MainApplication (com.venter.hopweb.MainApplication)
.class public final Lcom/venter/hopweb/MainApplication;
.super Landroid/app/Application;
.source "MainApplication.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0003\u001a\u00020\u0004H\u0016\u00a8\u0006\u0005"
    }
    d2 = {
        "Lcom/venter/hopweb/MainApplication;",
        "Landroid/app/Application;",
        "()V",
        "onCreate",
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


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .registers 4

    .line 11
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 13
    sget-boolean v0, Lcom/venter/hopweb/u/Vers;->isForPlay:Z

    if-eqz v0, :cond_a

    const-string v0, "Google Play"

    goto :goto_13

    .line 15
    :cond_a
    sget-boolean v0, Lcom/venter/hopweb/u/Vers;->isGlobal:Z

    if-eqz v0, :cond_11

    const-string v0, "Galaxy Store"

    goto :goto_13

    :cond_11
    const-string v0, "ChinaMainland"

    .line 17
    :goto_13
    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-string v2, "63c196ffba6a5259c4eaa7e0"

    invoke-static {v1, v2, v0}, Lcom/umeng/commonsdk/UMConfigure;->preInit(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "CcEWJ1ZTVNQUVItfOneTsuyP-MdYXbMMI"

    const-string v2, "https://server.venter.top"

    .line 19
    invoke-static {v1, v0, v2}, Lcn/leancloud/LeanCloud;->initializeSecurely(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
