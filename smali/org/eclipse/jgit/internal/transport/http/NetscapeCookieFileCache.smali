###### Class org.eclipse.jgit.internal.transport.http.NetscapeCookieFileCache (org.eclipse.jgit.internal.transport.http.NetscapeCookieFileCache)
.class public Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFileCache;
.super Ljava/lang/Object;
.source "NetscapeCookieFileCache.java"


# static fields
.field private static instance:Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFileCache;


# instance fields
.field private final cookieFileMap:Lorg/eclipse/jgit/util/LRUMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/LRUMap<",
            "Ljava/nio/file/Path;",
            "Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/transport/HttpConfig;)V
    .registers 4

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Lorg/eclipse/jgit/util/LRUMap;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/HttpConfig;->getCookieFileCacheLimit()I

    move-result v1

    .line 38
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/HttpConfig;->getCookieFileCacheLimit()I

    move-result p1

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/util/LRUMap;-><init>(II)V

    .line 37
    iput-object v0, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFileCache;->cookieFileMap:Lorg/eclipse/jgit/util/LRUMap;

    return-void
.end method

.method public static getInstance(Lorg/eclipse/jgit/transport/HttpConfig;)Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFileCache;
    .registers 2

    .line 50
    sget-object v0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFileCache;->instance:Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFileCache;

    if-nez v0, :cond_9

    .line 51
    new-instance v0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFileCache;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFileCache;-><init>(Lorg/eclipse/jgit/transport/HttpConfig;)V

    :cond_9
    return-object v0
.end method


# virtual methods
.method public getEntry(Ljava/nio/file/Path;)Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;
    .registers 5

    .line 62
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFileCache;->cookieFileMap:Lorg/eclipse/jgit/util/LRUMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/LRUMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 63
    const-class v0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFileCache;

    monitor-enter v0

    .line 64
    :try_start_b
    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFileCache;->cookieFileMap:Lorg/eclipse/jgit/util/LRUMap;

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/util/LRUMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d

    .line 65
    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFileCache;->cookieFileMap:Lorg/eclipse/jgit/util/LRUMap;

    new-instance v2, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;

    invoke-direct {v2, p1}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;-><init>(Ljava/nio/file/Path;)V

    invoke-virtual {v1, p1, v2}, Lorg/eclipse/jgit/util/LRUMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    :cond_1d
    monitor-exit v0

    goto :goto_22

    :catchall_1f
    move-exception p1

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_b .. :try_end_21} :catchall_1f

    throw p1

    .line 69
    :cond_22
    :goto_22
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFileCache;->cookieFileMap:Lorg/eclipse/jgit/util/LRUMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/LRUMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;

    return-object p1
.end method
