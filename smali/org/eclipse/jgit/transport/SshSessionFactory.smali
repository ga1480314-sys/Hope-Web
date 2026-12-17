###### Class org.eclipse.jgit.transport.SshSessionFactory (org.eclipse.jgit.transport.SshSessionFactory)
.class public abstract Lorg/eclipse/jgit/transport/SshSessionFactory;
.super Ljava/lang/Object;
.source "SshSessionFactory.java"


# static fields
.field private static INSTANCE:Lorg/eclipse/jgit/transport/SshSessionFactory;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 39
    invoke-static {}, Lorg/eclipse/jgit/transport/SshSessionFactory;->loadSshSessionFactory()Lorg/eclipse/jgit/transport/SshSessionFactory;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/transport/SshSessionFactory;->INSTANCE:Lorg/eclipse/jgit/transport/SshSessionFactory;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lorg/eclipse/jgit/transport/SshSessionFactory;
    .registers 1

    .line 60
    sget-object v0, Lorg/eclipse/jgit/transport/SshSessionFactory;->INSTANCE:Lorg/eclipse/jgit/transport/SshSessionFactory;

    return-object v0
.end method

.method public static getLocalUserName()Ljava/lang/String;
    .registers 1

    .line 87
    new-instance v0, Lorg/eclipse/jgit/transport/SshSessionFactory$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/SshSessionFactory$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method static synthetic lambda$0()Ljava/lang/String;
    .registers 2

    .line 88
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    const-string v1, "user.name"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/SystemReader;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static loadSshSessionFactory()Lorg/eclipse/jgit/transport/SshSessionFactory;
    .registers 2

    .line 42
    const-class v0, Lorg/eclipse/jgit/transport/SshSessionFactory;

    invoke-static {v0}, Ljava/util/ServiceLoader;->load(Ljava/lang/Class;)Ljava/util/ServiceLoader;

    move-result-object v0

    .line 43
    invoke-virtual {v0}, Ljava/util/ServiceLoader;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 44
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 45
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/SshSessionFactory;

    return-object v0

    :cond_17
    const/4 v0, 0x0

    return-object v0
.end method

.method public static setInstance(Lorg/eclipse/jgit/transport/SshSessionFactory;)V
    .registers 1

    if-eqz p0, :cond_5

    .line 72
    sput-object p0, Lorg/eclipse/jgit/transport/SshSessionFactory;->INSTANCE:Lorg/eclipse/jgit/transport/SshSessionFactory;

    goto :goto_b

    .line 74
    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/transport/SshSessionFactory;->loadSshSessionFactory()Lorg/eclipse/jgit/transport/SshSessionFactory;

    move-result-object p0

    sput-object p0, Lorg/eclipse/jgit/transport/SshSessionFactory;->INSTANCE:Lorg/eclipse/jgit/transport/SshSessionFactory;

    :goto_b
    return-void
.end method


# virtual methods
.method public abstract getSession(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/transport/CredentialsProvider;Lorg/eclipse/jgit/util/FS;I)Lorg/eclipse/jgit/transport/RemoteSession;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation
.end method

.method public abstract getType()Ljava/lang/String;
.end method

.method public releaseSession(Lorg/eclipse/jgit/transport/RemoteSession;)V
    .registers 2

    .line 132
    invoke-interface {p1}, Lorg/eclipse/jgit/transport/RemoteSession;->disconnect()V

    return-void
.end method

###### Class org.eclipse.jgit.transport.SshSessionFactory$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.SshSessionFactory$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/SshSessionFactory$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/security/PrivilegedAction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 2

    invoke-static {}, Lorg/eclipse/jgit/transport/SshSessionFactory;->lambda$0()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
