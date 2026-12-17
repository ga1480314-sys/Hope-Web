###### Class org.eclipse.jgit.lib.InflaterCache (org.eclipse.jgit.lib.InflaterCache)
.class public Lorg/eclipse/jgit/lib/InflaterCache;
.super Ljava/lang/Object;
.source "InflaterCache.java"


# static fields
.field private static final SZ:I = 0x4

.field private static final inflaterCache:[Ljava/util/zip/Inflater;

.field private static openInflaterCount:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/util/zip/Inflater;

    .line 27
    sput-object v0, Lorg/eclipse/jgit/lib/InflaterCache;->inflaterCache:[Ljava/util/zip/Inflater;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public static get()Ljava/util/zip/Inflater;
    .registers 2

    .line 39
    invoke-static {}, Lorg/eclipse/jgit/lib/InflaterCache;->getImpl()Ljava/util/zip/Inflater;

    move-result-object v0

    if-eqz v0, :cond_7

    goto :goto_d

    .line 40
    :cond_7
    new-instance v0, Ljava/util/zip/Inflater;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/zip/Inflater;-><init>(Z)V

    :goto_d
    return-object v0
.end method

.method private static declared-synchronized getImpl()Ljava/util/zip/Inflater;
    .registers 5

    const-class v0, Lorg/eclipse/jgit/lib/InflaterCache;

    monitor-enter v0

    .line 44
    :try_start_3
    sget v1, Lorg/eclipse/jgit/lib/InflaterCache;->openInflaterCount:I

    const/4 v2, 0x0

    if-lez v1, :cond_14

    .line 45
    sget-object v3, Lorg/eclipse/jgit/lib/InflaterCache;->inflaterCache:[Ljava/util/zip/Inflater;

    add-int/lit8 v1, v1, -0x1

    sput v1, Lorg/eclipse/jgit/lib/InflaterCache;->openInflaterCount:I

    aget-object v4, v3, v1

    .line 46
    aput-object v2, v3, v1
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_16

    .line 47
    monitor-exit v0

    return-object v4

    .line 49
    :cond_14
    monitor-exit v0

    return-object v2

    :catchall_16
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static release(Ljava/util/zip/Inflater;)V
    .registers 2

    if-eqz p0, :cond_e

    .line 61
    invoke-virtual {p0}, Ljava/util/zip/Inflater;->reset()V

    .line 62
    invoke-static {p0}, Lorg/eclipse/jgit/lib/InflaterCache;->releaseImpl(Ljava/util/zip/Inflater;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 63
    invoke-virtual {p0}, Ljava/util/zip/Inflater;->end()V

    :cond_e
    return-void
.end method

.method private static declared-synchronized releaseImpl(Ljava/util/zip/Inflater;)Z
    .registers 5

    const-class v0, Lorg/eclipse/jgit/lib/InflaterCache;

    monitor-enter v0

    .line 68
    :try_start_3
    sget v1, Lorg/eclipse/jgit/lib/InflaterCache;->openInflaterCount:I

    const/4 v2, 0x4

    if-ge v1, v2, :cond_13

    .line 69
    sget-object v2, Lorg/eclipse/jgit/lib/InflaterCache;->inflaterCache:[Ljava/util/zip/Inflater;

    add-int/lit8 v3, v1, 0x1

    sput v3, Lorg/eclipse/jgit/lib/InflaterCache;->openInflaterCount:I

    aput-object p0, v2, v1
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_16

    .line 70
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 72
    :cond_13
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_16
    move-exception p0

    monitor-exit v0

    throw p0
.end method
