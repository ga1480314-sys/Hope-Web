###### Class com.venter.venterweaver.AppInfModel (com.venter.venterweaver.AppInfModel)
.class public final Lcom/venter/venterweaver/AppInfModel;
.super Ljava/lang/Object;
.source "AppInfModel.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0008\n\u0002\u0010\u0008\n\u0002\u0008\u0008\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u001a\u0010\t\u001a\u00020\nX\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000eR\u001a\u0010\u000f\u001a\u00020\nX\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\u000c\"\u0004\u0008\u0011\u0010\u000eR\u001a\u0010\u0012\u001a\u00020\u0013X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015\"\u0004\u0008\u0016\u0010\u0017R\u001a\u0010\u0018\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0019\u0010\u000c\"\u0004\u0008\u001a\u0010\u000e\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/venter/venterweaver/AppInfModel;",
        "",
        "()V",
        "appIconFile",
        "Ljava/io/File;",
        "getAppIconFile",
        "()Ljava/io/File;",
        "setAppIconFile",
        "(Ljava/io/File;)V",
        "appName",
        "",
        "getAppName",
        "()Ljava/lang/String;",
        "setAppName",
        "(Ljava/lang/String;)V",
        "packageName",
        "getPackageName",
        "setPackageName",
        "versionCode",
        "",
        "getVersionCode",
        "()I",
        "setVersionCode",
        "(I)V",
        "versionName",
        "getVersionName",
        "setVersionName",
        "VenterWeaver_release"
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
.field public appIconFile:Ljava/io/File;

.field public appName:Ljava/lang/String;

.field public packageName:Ljava/lang/String;

.field private versionCode:I

.field private versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "1.0.0"

    .line 9
    iput-object v0, p0, Lcom/venter/venterweaver/AppInfModel;->versionName:Ljava/lang/String;

    const/4 v0, 0x1

    .line 10
    iput v0, p0, Lcom/venter/venterweaver/AppInfModel;->versionCode:I

    return-void
.end method


# virtual methods
.method public final getAppIconFile()Ljava/io/File;
    .registers 2

    .line 6
    iget-object v0, p0, Lcom/venter/venterweaver/AppInfModel;->appIconFile:Ljava/io/File;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "appIconFile"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getAppName()Ljava/lang/String;
    .registers 2

    .line 7
    iget-object v0, p0, Lcom/venter/venterweaver/AppInfModel;->appName:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "appName"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getPackageName()Ljava/lang/String;
    .registers 2

    .line 8
    iget-object v0, p0, Lcom/venter/venterweaver/AppInfModel;->packageName:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "packageName"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getVersionCode()I
    .registers 2

    .line 10
    iget v0, p0, Lcom/venter/venterweaver/AppInfModel;->versionCode:I

    return v0
.end method

.method public final getVersionName()Ljava/lang/String;
    .registers 2

    .line 9
    iget-object v0, p0, Lcom/venter/venterweaver/AppInfModel;->versionName:Ljava/lang/String;

    return-object v0
.end method

.method public final setAppIconFile(Ljava/io/File;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    iput-object p1, p0, Lcom/venter/venterweaver/AppInfModel;->appIconFile:Ljava/io/File;

    return-void
.end method

.method public final setAppName(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    iput-object p1, p0, Lcom/venter/venterweaver/AppInfModel;->appName:Ljava/lang/String;

    return-void
.end method

.method public final setPackageName(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    iput-object p1, p0, Lcom/venter/venterweaver/AppInfModel;->packageName:Ljava/lang/String;

    return-void
.end method

.method public final setVersionCode(I)V
    .registers 2

    .line 10
    iput p1, p0, Lcom/venter/venterweaver/AppInfModel;->versionCode:I

    return-void
.end method

.method public final setVersionName(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    iput-object p1, p0, Lcom/venter/venterweaver/AppInfModel;->versionName:Ljava/lang/String;

    return-void
.end method
