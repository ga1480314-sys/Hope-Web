###### Class org.eclipse.jgit.lib.GpgSignatureVerifierFactory (org.eclipse.jgit.lib.GpgSignatureVerifierFactory)
.class public abstract Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;
.super Ljava/lang/Object;
.source "GpgSignatureVerifierFactory.java"


# static fields
.field private static final LOG:Lorg/slf4j/Logger;

.field private static volatile defaultFactory:Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 27
    const-class v0, Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    .line 26
    sput-object v0, Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;->LOG:Lorg/slf4j/Logger;

    .line 29
    invoke-static {}, Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;->loadDefault()Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;->defaultFactory:Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDefault()Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;
    .registers 1

    .line 51
    sget-object v0, Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;->defaultFactory:Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;

    return-object v0
.end method

.method private static loadDefault()Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;
    .registers 3

    .line 34
    :try_start_0
    const-class v0, Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;

    invoke-static {v0}, Ljava/util/ServiceLoader;->load(Ljava/lang/Class;)Ljava/util/ServiceLoader;

    move-result-object v0

    .line 35
    invoke-virtual {v0}, Ljava/util/ServiceLoader;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 36
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    .line 37
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;
    :try_end_16
    .catch Ljava/util/ServiceConfigurationError; {:try_start_0 .. :try_end_16} :catch_17

    return-object v0

    :catch_17
    move-exception v0

    .line 40
    sget-object v1, Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {v0}, Ljava/util/ServiceConfigurationError;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_21
    const/4 v0, 0x0

    return-object v0
.end method

.method public static setDefault(Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;)V
    .registers 1

    .line 61
    sput-object p0, Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;->defaultFactory:Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;

    return-void
.end method


# virtual methods
.method public abstract getVerifier()Lorg/eclipse/jgit/lib/GpgSignatureVerifier;
.end method
