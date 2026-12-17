###### Class org.eclipse.jgit.nls.GlobalBundleCache (org.eclipse.jgit.nls.GlobalBundleCache)
.class Lorg/eclipse/jgit/nls/GlobalBundleCache;
.super Ljava/lang/Object;
.source "GlobalBundleCache.java"


# static fields
.field private static final cachedBundles:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/util/Locale;",
            "Ljava/util/Map<",
            "Ljava/lang/Class;",
            "Lorg/eclipse/jgit/nls/TranslationBundle;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 36
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 35
    sput-object v0, Lorg/eclipse/jgit/nls/GlobalBundleCache;->cachedBundles:Ljava/util/Map;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static clear()V
    .registers 1

    .line 75
    sget-object v0, Lorg/eclipse/jgit/nls/GlobalBundleCache;->cachedBundles:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method static declared-synchronized lookupBundle(Ljava/util/Locale;Ljava/lang/Class;)Lorg/eclipse/jgit/nls/TranslationBundle;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/eclipse/jgit/nls/TranslationBundle;",
            ">(",
            "Ljava/util/Locale;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    const-class v0, Lorg/eclipse/jgit/nls/GlobalBundleCache;

    monitor-enter v0

    .line 56
    :try_start_3
    sget-object v1, Lorg/eclipse/jgit/nls/GlobalBundleCache;->cachedBundles:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    if-nez v2, :cond_15

    .line 58
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 59
    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    :cond_15
    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/nls/TranslationBundle;

    if-nez v1, :cond_32

    const/4 v1, 0x0

    new-array v3, v1, [Ljava/lang/Class;

    .line 63
    invoke-virtual {p1, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/nls/TranslationBundle;

    .line 64
    invoke-virtual {v1, p0}, Lorg/eclipse/jgit/nls/TranslationBundle;->load(Ljava/util/Locale;)V

    .line 65
    invoke-interface {v2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_32
    .catch Ljava/lang/InstantiationException; {:try_start_3 .. :try_end_32} :catch_3c
    .catch Ljava/lang/IllegalAccessException; {:try_start_3 .. :try_end_32} :catch_3a
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_3 .. :try_end_32} :catch_38
    .catch Ljava/lang/NoSuchMethodException; {:try_start_3 .. :try_end_32} :catch_36
    .catchall {:try_start_3 .. :try_end_32} :catchall_34

    .line 67
    :cond_32
    monitor-exit v0

    return-object v1

    :catchall_34
    move-exception p0

    goto :goto_43

    :catch_36
    move-exception p0

    goto :goto_3d

    :catch_38
    move-exception p0

    goto :goto_3d

    :catch_3a
    move-exception p0

    goto :goto_3d

    :catch_3c
    move-exception p0

    .line 70
    :goto_3d
    :try_start_3d
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1, p0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw p1
    :try_end_43
    .catchall {:try_start_3d .. :try_end_43} :catchall_34

    :goto_43
    monitor-exit v0

    throw p0
.end method
