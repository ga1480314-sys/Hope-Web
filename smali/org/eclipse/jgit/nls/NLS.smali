###### Class org.eclipse.jgit.nls.NLS (org.eclipse.jgit.nls.NLS)
.class public Lorg/eclipse/jgit/nls/NLS;
.super Ljava/lang/Object;
.source "NLS.java"


# static fields
.field public static final ROOT_LOCALE:Ljava/util/Locale;

.field private static final local:Ljava/lang/InheritableThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/InheritableThreadLocal<",
            "Lorg/eclipse/jgit/nls/NLS;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final locale:Ljava/util/Locale;

.field private final map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class;",
            "Lorg/eclipse/jgit/nls/TranslationBundle;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 43
    new-instance v0, Ljava/util/Locale;

    const-string v1, ""

    invoke-direct {v0, v1, v1, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/eclipse/jgit/nls/NLS;->ROOT_LOCALE:Ljava/util/Locale;

    .line 45
    new-instance v0, Ljava/lang/InheritableThreadLocal;

    invoke-direct {v0}, Ljava/lang/InheritableThreadLocal;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/nls/NLS;->local:Ljava/lang/InheritableThreadLocal;

    return-void
.end method

.method private constructor <init>(Ljava/util/Locale;)V
    .registers 3

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/nls/NLS;->map:Ljava/util/Map;

    .line 118
    iput-object p1, p0, Lorg/eclipse/jgit/nls/NLS;->locale:Ljava/util/Locale;

    return-void
.end method

.method public static clear()V
    .registers 1

    .line 109
    sget-object v0, Lorg/eclipse/jgit/nls/NLS;->local:Ljava/lang/InheritableThreadLocal;

    invoke-virtual {v0}, Ljava/lang/InheritableThreadLocal;->remove()V

    .line 110
    invoke-static {}, Lorg/eclipse/jgit/nls/GlobalBundleCache;->clear()V

    return-void
.end method

.method private get(Ljava/lang/Class;)Lorg/eclipse/jgit/nls/TranslationBundle;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/eclipse/jgit/nls/TranslationBundle;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 123
    iget-object v0, p0, Lorg/eclipse/jgit/nls/NLS;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/nls/TranslationBundle;

    if-nez v0, :cond_1b

    .line 125
    iget-object v0, p0, Lorg/eclipse/jgit/nls/NLS;->locale:Ljava/util/Locale;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/nls/GlobalBundleCache;->lookupBundle(Ljava/util/Locale;Ljava/lang/Class;)Lorg/eclipse/jgit/nls/TranslationBundle;

    move-result-object v0

    .line 128
    iget-object v1, p0, Lorg/eclipse/jgit/nls/NLS;->map:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/nls/TranslationBundle;

    if-eqz p1, :cond_1b

    move-object v0, p1

    :cond_1b
    return-object v0
.end method

.method public static getBundleFor(Ljava/lang/Class;)Lorg/eclipse/jgit/nls/TranslationBundle;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/eclipse/jgit/nls/TranslationBundle;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 97
    sget-object v0, Lorg/eclipse/jgit/nls/NLS;->local:Ljava/lang/InheritableThreadLocal;

    invoke-virtual {v0}, Ljava/lang/InheritableThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/nls/NLS;

    if-nez v0, :cond_e

    .line 99
    invoke-static {}, Lorg/eclipse/jgit/nls/NLS;->useJVMDefaultInternal()Lorg/eclipse/jgit/nls/NLS;

    move-result-object v0

    .line 101
    :cond_e
    invoke-direct {v0, p0}, Lorg/eclipse/jgit/nls/NLS;->get(Ljava/lang/Class;)Lorg/eclipse/jgit/nls/TranslationBundle;

    move-result-object p0

    return-object p0
.end method

.method public static setLocale(Ljava/util/Locale;)V
    .registers 3

    .line 59
    sget-object v0, Lorg/eclipse/jgit/nls/NLS;->local:Ljava/lang/InheritableThreadLocal;

    new-instance v1, Lorg/eclipse/jgit/nls/NLS;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/nls/NLS;-><init>(Ljava/util/Locale;)V

    invoke-virtual {v0, v1}, Ljava/lang/InheritableThreadLocal;->set(Ljava/lang/Object;)V

    return-void
.end method

.method private static useJVMDefaultInternal()Lorg/eclipse/jgit/nls/NLS;
    .registers 2

    .line 75
    new-instance v0, Lorg/eclipse/jgit/nls/NLS;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/nls/NLS;-><init>(Ljava/util/Locale;)V

    .line 76
    sget-object v1, Lorg/eclipse/jgit/nls/NLS;->local:Ljava/lang/InheritableThreadLocal;

    invoke-virtual {v1, v0}, Ljava/lang/InheritableThreadLocal;->set(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static useJVMDefaultLocale()V
    .registers 0

    .line 69
    invoke-static {}, Lorg/eclipse/jgit/nls/NLS;->useJVMDefaultInternal()Lorg/eclipse/jgit/nls/NLS;

    return-void
.end method
