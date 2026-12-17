###### Class org.eclipse.jgit.lib.GpgSigner (org.eclipse.jgit.lib.GpgSigner)
.class public abstract Lorg/eclipse/jgit/lib/GpgSigner;
.super Ljava/lang/Object;
.source "GpgSigner.java"


# static fields
.field private static final LOG:Lorg/slf4j/Logger;

.field private static defaultSigner:Lorg/eclipse/jgit/lib/GpgSigner;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 29
    const-class v0, Lorg/eclipse/jgit/lib/GpgSigner;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/GpgSigner;->LOG:Lorg/slf4j/Logger;

    .line 31
    invoke-static {}, Lorg/eclipse/jgit/lib/GpgSigner;->loadGpgSigner()Lorg/eclipse/jgit/lib/GpgSigner;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/GpgSigner;->defaultSigner:Lorg/eclipse/jgit/lib/GpgSigner;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDefault()Lorg/eclipse/jgit/lib/GpgSigner;
    .registers 1

    .line 53
    sget-object v0, Lorg/eclipse/jgit/lib/GpgSigner;->defaultSigner:Lorg/eclipse/jgit/lib/GpgSigner;

    return-object v0
.end method

.method private static loadGpgSigner()Lorg/eclipse/jgit/lib/GpgSigner;
    .registers 3

    .line 36
    :try_start_0
    const-class v0, Lorg/eclipse/jgit/lib/GpgSigner;

    invoke-static {v0}, Ljava/util/ServiceLoader;->load(Ljava/lang/Class;)Ljava/util/ServiceLoader;

    move-result-object v0

    .line 37
    invoke-virtual {v0}, Ljava/util/ServiceLoader;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 38
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    .line 39
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/GpgSigner;
    :try_end_16
    .catch Ljava/util/ServiceConfigurationError; {:try_start_0 .. :try_end_16} :catch_17

    return-object v0

    :catch_17
    move-exception v0

    .line 42
    sget-object v1, Lorg/eclipse/jgit/lib/GpgSigner;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {v0}, Ljava/util/ServiceConfigurationError;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_21
    const/4 v0, 0x0

    return-object v0
.end method

.method public static setDefault(Lorg/eclipse/jgit/lib/GpgSigner;)V
    .registers 1

    .line 64
    sput-object p0, Lorg/eclipse/jgit/lib/GpgSigner;->defaultSigner:Lorg/eclipse/jgit/lib/GpgSigner;

    return-void
.end method


# virtual methods
.method public abstract canLocateSigningKey(Ljava/lang/String;Lorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/transport/CredentialsProvider;)Z
    .param p1    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/CanceledException;
        }
    .end annotation
.end method

.method public abstract sign(Lorg/eclipse/jgit/lib/CommitBuilder;Ljava/lang/String;Lorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/transport/CredentialsProvider;)V
    .param p2    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/CanceledException;
        }
    .end annotation
.end method
