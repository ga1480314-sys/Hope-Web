###### Class com.umeng.commonsdk.UMInnerManager (com.umeng.commonsdk.UMInnerManager)
.class public Lcom/umeng/commonsdk/UMInnerManager;
.super Ljava/lang/Object;
.source "UMInnerManager.java"


# static fields
.field private static innerImplClazz:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sendInternalMethod:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    :try_start_0
    const-string v0, "com.umeng.commonsdk.UMInnerImpl"

    .line 18
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 20
    sput-object v0, Lcom/umeng/commonsdk/UMInnerManager;->innerImplClazz:Ljava/lang/Class;

    const-string v1, "initAndSendInternal"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    .line 21
    const-class v3, Landroid/content/Context;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 23
    sput-object v0, Lcom/umeng/commonsdk/UMInnerManager;->sendInternalMethod:Ljava/lang/reflect/Method;
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1c

    :catchall_1c
    :cond_1c
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static sendInnerPackage(Landroid/content/Context;)V
    .registers 5

    if-eqz p0, :cond_21

    .line 34
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->isMainProgress(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 35
    sget v0, Lcom/umeng/commonsdk/statistics/SdkVersion;->SDK_TYPE:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1e

    .line 37
    sget-object v0, Lcom/umeng/commonsdk/UMInnerManager;->innerImplClazz:Ljava/lang/Class;

    if-eqz v0, :cond_21

    sget-object v2, Lcom/umeng/commonsdk/UMInnerManager;->sendInternalMethod:Ljava/lang/reflect/Method;

    if-eqz v2, :cond_21

    :try_start_15
    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v1, v3

    .line 39
    invoke-virtual {v2, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1d
    .catchall {:try_start_15 .. :try_end_1d} :catchall_21

    goto :goto_21

    .line 46
    :cond_1e
    invoke-static {p0}, Lcom/umeng/commonsdk/UMConfigureInternation;->sendInternal(Landroid/content/Context;)V

    :catchall_21
    :cond_21
    :goto_21
    return-void
.end method
