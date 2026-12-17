###### Class org.eclipse.jgit.transport.Transport (org.eclipse.jgit.transport.Transport)
.class public abstract Lorg/eclipse/jgit/transport/Transport;
.super Ljava/lang/Object;
.source "Transport.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/Transport$Operation;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$Transport$Operation:[I = null

.field public static final DEFAULT_FETCH_THIN:Z = true

.field public static final DEFAULT_PUSH_THIN:Z = false

.field public static final REFSPEC_PUSH_ALL:Lorg/eclipse/jgit/transport/RefSpec;

.field public static final REFSPEC_TAGS:Lorg/eclipse/jgit/transport/RefSpec;

.field private static final protocols:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Lorg/eclipse/jgit/transport/TransportProtocol;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field private credentialsProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

.field private dryRun:Z

.field private fetch:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;"
        }
    .end annotation
.end field

.field private fetchThin:Z

.field private filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

.field private hookOutRedirect:Ljava/io/PrintStream;

.field protected final local:Lorg/eclipse/jgit/lib/Repository;

.field private objectChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

.field private optionReceivePack:Ljava/lang/String;

.field private optionUploadPack:Ljava/lang/String;

.field private packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

.field private prePush:Lorg/eclipse/jgit/hooks/PrePushHook;

.field protocol:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation
.end field

.field private push:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;"
        }
    .end annotation
.end field

.field private pushAtomic:Z

.field private pushOptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private pushThin:Z

.field private removeDeletedRefs:Z

.field private tagopt:Lorg/eclipse/jgit/transport/TagOpt;

.field private timeout:I

.field protected final uri:Lorg/eclipse/jgit/transport/URIish;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$Transport$Operation()[I
    .registers 3

    .line 70
    sget-object v0, Lorg/eclipse/jgit/transport/Transport;->$SWITCH_TABLE$org$eclipse$jgit$transport$Transport$Operation:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/transport/Transport$Operation;->values()[Lorg/eclipse/jgit/transport/Transport$Operation;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/transport/Transport$Operation;->FETCH:Lorg/eclipse/jgit/transport/Transport$Operation;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/Transport$Operation;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/transport/Transport$Operation;->PUSH:Lorg/eclipse/jgit/transport/Transport$Operation;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/Transport$Operation;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    sput-object v0, Lorg/eclipse/jgit/transport/Transport;->$SWITCH_TABLE$org$eclipse$jgit$transport$Transport$Operation:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 80
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    .line 79
    sput-object v0, Lorg/eclipse/jgit/transport/Transport;->protocols:Ljava/util/List;

    .line 84
    sget-object v0, Lorg/eclipse/jgit/transport/TransportLocal;->PROTO_LOCAL:Lorg/eclipse/jgit/transport/TransportProtocol;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/Transport;->register(Lorg/eclipse/jgit/transport/TransportProtocol;)V

    .line 85
    sget-object v0, Lorg/eclipse/jgit/transport/TransportBundleFile;->PROTO_BUNDLE:Lorg/eclipse/jgit/transport/TransportProtocol;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/Transport;->register(Lorg/eclipse/jgit/transport/TransportProtocol;)V

    .line 86
    sget-object v0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->PROTO_S3:Lorg/eclipse/jgit/transport/TransportProtocol;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/Transport;->register(Lorg/eclipse/jgit/transport/TransportProtocol;)V

    .line 87
    sget-object v0, Lorg/eclipse/jgit/transport/TransportGitAnon;->PROTO_GIT:Lorg/eclipse/jgit/transport/TransportProtocol;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/Transport;->register(Lorg/eclipse/jgit/transport/TransportProtocol;)V

    .line 88
    sget-object v0, Lorg/eclipse/jgit/transport/TransportSftp;->PROTO_SFTP:Lorg/eclipse/jgit/transport/TransportProtocol;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/Transport;->register(Lorg/eclipse/jgit/transport/TransportProtocol;)V

    .line 89
    sget-object v0, Lorg/eclipse/jgit/transport/TransportHttp;->PROTO_FTP:Lorg/eclipse/jgit/transport/TransportProtocol;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/Transport;->register(Lorg/eclipse/jgit/transport/TransportProtocol;)V

    .line 90
    sget-object v0, Lorg/eclipse/jgit/transport/TransportHttp;->PROTO_HTTP:Lorg/eclipse/jgit/transport/TransportProtocol;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/Transport;->register(Lorg/eclipse/jgit/transport/TransportProtocol;)V

    .line 91
    sget-object v0, Lorg/eclipse/jgit/transport/TransportGitSsh;->PROTO_SSH:Lorg/eclipse/jgit/transport/TransportProtocol;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/Transport;->register(Lorg/eclipse/jgit/transport/TransportProtocol;)V

    .line 93
    invoke-static {}, Lorg/eclipse/jgit/transport/Transport;->registerByService()V

    .line 704
    new-instance v0, Lorg/eclipse/jgit/transport/RefSpec;

    const-string v1, "refs/tags/*:refs/tags/*"

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/RefSpec;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/eclipse/jgit/transport/Transport;->REFSPEC_TAGS:Lorg/eclipse/jgit/transport/RefSpec;

    .line 711
    new-instance v0, Lorg/eclipse/jgit/transport/RefSpec;

    const-string v1, "refs/heads/*:refs/heads/*"

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/RefSpec;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/eclipse/jgit/transport/Transport;->REFSPEC_PUSH_ALL:Lorg/eclipse/jgit/transport/RefSpec;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V
    .registers 5

    .line 793
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "git-upload-pack"

    .line 721
    iput-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->optionUploadPack:Ljava/lang/String;

    .line 724
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->fetch:Ljava/util/List;

    .line 735
    sget-object v0, Lorg/eclipse/jgit/transport/TagOpt;->NO_TAGS:Lorg/eclipse/jgit/transport/TagOpt;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->tagopt:Lorg/eclipse/jgit/transport/TagOpt;

    const/4 v0, 0x1

    .line 738
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/Transport;->fetchThin:Z

    const-string v0, "git-receive-pack"

    .line 741
    iput-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->optionReceivePack:Ljava/lang/String;

    .line 744
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->push:Ljava/util/List;

    const/4 v0, 0x0

    .line 747
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/Transport;->pushThin:Z

    .line 761
    sget-object v0, Lorg/eclipse/jgit/transport/FilterSpec;->NO_FILTER:Lorg/eclipse/jgit/transport/FilterSpec;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    .line 794
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/transport/TransferConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/StoredConfig;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/TransferConfig;

    .line 795
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    .line 796
    iput-object p2, p0, Lorg/eclipse/jgit/transport/Transport;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 797
    iget-object p2, v0, Lorg/eclipse/jgit/transport/TransferConfig;->protocolVersion:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    iput-object p2, p0, Lorg/eclipse/jgit/transport/Transport;->protocol:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    .line 798
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransferConfig;->newObjectChecker()Lorg/eclipse/jgit/lib/ObjectChecker;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/transport/Transport;->objectChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    .line 799
    invoke-static {}, Lorg/eclipse/jgit/transport/CredentialsProvider;->getDefault()Lorg/eclipse/jgit/transport/CredentialsProvider;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/transport/Transport;->credentialsProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

    .line 800
    iget-object p2, p0, Lorg/eclipse/jgit/transport/Transport;->hookOutRedirect:Ljava/io/PrintStream;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/hooks/Hooks;->prePush(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;)Lorg/eclipse/jgit/hooks/PrePushHook;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/Transport;->prePush:Lorg/eclipse/jgit/hooks/PrePushHook;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/transport/URIish;)V
    .registers 3

    .line 809
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "git-upload-pack"

    .line 721
    iput-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->optionUploadPack:Ljava/lang/String;

    .line 724
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->fetch:Ljava/util/List;

    .line 735
    sget-object v0, Lorg/eclipse/jgit/transport/TagOpt;->NO_TAGS:Lorg/eclipse/jgit/transport/TagOpt;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->tagopt:Lorg/eclipse/jgit/transport/TagOpt;

    const/4 v0, 0x1

    .line 738
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/Transport;->fetchThin:Z

    const-string v0, "git-receive-pack"

    .line 741
    iput-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->optionReceivePack:Ljava/lang/String;

    .line 744
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->push:Ljava/util/List;

    const/4 v0, 0x0

    .line 747
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/Transport;->pushThin:Z

    .line 761
    sget-object v0, Lorg/eclipse/jgit/transport/FilterSpec;->NO_FILTER:Lorg/eclipse/jgit/transport/FilterSpec;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    .line 810
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Transport;->uri:Lorg/eclipse/jgit/transport/URIish;

    const/4 p1, 0x0

    .line 811
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    .line 812
    new-instance p1, Lorg/eclipse/jgit/lib/ObjectChecker;

    invoke-direct {p1}, Lorg/eclipse/jgit/lib/ObjectChecker;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/Transport;->objectChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    .line 813
    invoke-static {}, Lorg/eclipse/jgit/transport/CredentialsProvider;->getDefault()Lorg/eclipse/jgit/transport/CredentialsProvider;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/Transport;->credentialsProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

    return-void
.end method

.method private static catalogs(Ljava/lang/ClassLoader;)Ljava/util/Enumeration;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ClassLoader;",
            ")",
            "Ljava/util/Enumeration<",
            "Ljava/net/URL;",
            ">;"
        }
    .end annotation

    :try_start_0
    const-string v0, "META-INF/services/"

    .line 108
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v0, Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 109
    invoke-virtual {p0, v0}, Ljava/lang/ClassLoader;->getResources(Ljava/lang/String;)Ljava/util/Enumeration;

    move-result-object p0
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_19} :catch_1a

    return-object p0

    .line 111
    :catch_1a
    new-instance p0, Ljava/util/Vector;

    invoke-direct {p0}, Ljava/util/Vector;-><init>()V

    invoke-virtual {p0}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object p0

    return-object p0
.end method

.method private static doesNotExist(Lorg/eclipse/jgit/transport/RemoteConfig;)Z
    .registers 2

    .line 474
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getURIs()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getPushURIs()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private static expandPushWildcardsFor(Lorg/eclipse/jgit/lib/Repository;Ljava/util/Collection;)Ljava/util/Collection;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Repository;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;)",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 659
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object p0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs()Ljava/util/List;

    move-result-object p0

    .line 660
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 662
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_18

    return-object v0

    :cond_18
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/RefSpec;

    .line 663
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard()Z

    move-result v2

    if-eqz v2, :cond_43

    .line 664
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_28
    :goto_28
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_2f

    goto :goto_11

    :cond_2f
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/Ref;

    .line 665
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/transport/RefSpec;->matchSource(Lorg/eclipse/jgit/lib/Ref;)Z

    move-result v4

    if-eqz v4, :cond_28

    .line 666
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/transport/RefSpec;->expandFromSource(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_28

    .line 669
    :cond_43
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_11
.end method

.method public static findRemoteRefUpdatesFor(Lorg/eclipse/jgit/lib/Repository;Ljava/util/Collection;Ljava/util/Collection;)Ljava/util/Collection;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Repository;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;)",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 652
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    invoke-static {p0, p1, v0, p2}, Lorg/eclipse/jgit/transport/Transport;->findRemoteRefUpdatesFor(Lorg/eclipse/jgit/lib/Repository;Ljava/util/Collection;Ljava/util/Map;Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public static findRemoteRefUpdatesFor(Lorg/eclipse/jgit/lib/Repository;Ljava/util/Collection;Ljava/util/Map;Ljava/util/Collection;)Ljava/util/Collection;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Repository;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/RefLeaseSpec;",
            ">;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;)",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p3, :cond_6

    .line 588
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p3

    .line 589
    :cond_6
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 590
    invoke-static {p0, p1}, Lorg/eclipse/jgit/transport/Transport;->expandPushWildcardsFor(Lorg/eclipse/jgit/lib/Repository;Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object p1

    .line 592
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_13
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1a

    return-object v0

    :cond_1a
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/RefSpec;

    .line 593
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RefSpec;->getSource()Ljava/lang/String;

    move-result-object v2

    .line 594
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/lib/Repository;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v3

    if-eqz v3, :cond_2e

    .line 596
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    :cond_2e
    move-object v6, v2

    .line 598
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_36

    move-object v2, v6

    :cond_36
    if-eqz v3, :cond_63

    const-string v4, "refs/"

    .line 605
    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_63

    .line 610
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x2f

    const/4 v5, 0x5

    .line 611
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    .line 612
    new-instance v5, Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    const/4 v7, 0x0

    invoke-virtual {v3, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_63
    move-object v7, v2

    .line 615
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RefSpec;->isForceUpdate()Z

    move-result v8

    .line 616
    invoke-static {v7, p3}, Lorg/eclipse/jgit/transport/Transport;->findTrackingRefName(Ljava/lang/String;Ljava/util/Collection;)Ljava/lang/String;

    move-result-object v9

    .line 617
    invoke-interface {p2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/RefLeaseSpec;

    if-nez v1, :cond_76

    const/4 v1, 0x0

    goto :goto_7e

    .line 619
    :cond_76
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RefLeaseSpec;->getExpected()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    :goto_7e
    move-object v10, v1

    .line 620
    new-instance v1, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    move-object v4, v1

    move-object v5, p0

    invoke-direct/range {v4 .. v10}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 622
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13
.end method

.method private static findTrackingRefName(Ljava/lang/String;Ljava/util/Collection;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 678
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 p0, 0x0

    return-object p0

    :cond_c
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/RefSpec;

    .line 679
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/transport/RefSpec;->matchSource(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 680
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard()Z

    move-result p1

    if-eqz p1, :cond_27

    .line 681
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/transport/RefSpec;->expandFromSource(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object p0

    .line 682
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 684
    :cond_27
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getTransportProtocols()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/TransportProtocol;",
            ">;"
        }
    .end annotation

    .line 208
    sget-object v0, Lorg/eclipse/jgit/transport/Transport;->protocols:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 209
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 210
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1a

    .line 217
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 210
    :cond_1a
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 211
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/transport/TransportProtocol;

    if-eqz v3, :cond_2c

    .line 213
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 215
    :cond_2c
    sget-object v3, Lorg/eclipse/jgit/transport/Transport;->protocols:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_f
.end method

.method private static getURIs(Lorg/eclipse/jgit/transport/RemoteConfig;Lorg/eclipse/jgit/transport/Transport$Operation;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/RemoteConfig;",
            "Lorg/eclipse/jgit/transport/Transport$Operation;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/URIish;",
            ">;"
        }
    .end annotation

    .line 459
    invoke-static {}, Lorg/eclipse/jgit/transport/Transport;->$SWITCH_TABLE$org$eclipse$jgit$transport$Transport$Operation()[I

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/Transport$Operation;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_29

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1f

    .line 463
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getPushURIs()Ljava/util/List;

    move-result-object p1

    .line 464
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 465
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getURIs()Ljava/util/List;

    move-result-object p1

    :cond_1e
    return-object p1

    .line 469
    :cond_1f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/Transport$Operation;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 461
    :cond_29
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getURIs()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static load(Ljava/lang/ClassLoader;Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x0

    .line 138
    :try_start_1
    invoke-static {p1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0
    :try_end_5
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_5} :catch_33

    .line 145
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object p0

    array-length p1, p0

    :goto_a
    if-lt v0, p1, :cond_d

    return-void

    :cond_d
    aget-object v1, p0, v0

    .line 146
    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v2

    const/16 v3, 0x8

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_30

    .line 147
    const-class v2, Lorg/eclipse/jgit/transport/TransportProtocol;

    invoke-virtual {v1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_30

    const/4 v2, 0x0

    .line 150
    :try_start_25
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/TransportProtocol;
    :try_end_2b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_25 .. :try_end_2b} :catch_30
    .catch Ljava/lang/IllegalAccessException; {:try_start_25 .. :try_end_2b} :catch_30

    if-eqz v1, :cond_30

    .line 156
    invoke-static {v1}, Lorg/eclipse/jgit/transport/Transport;->register(Lorg/eclipse/jgit/transport/TransportProtocol;)V

    :catch_30
    :cond_30
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :catch_33
    return-void
.end method

.method public static open(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Ljava/net/URISyntaxException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 244
    sget-object v0, Lorg/eclipse/jgit/transport/Transport$Operation;->FETCH:Lorg/eclipse/jgit/transport/Transport$Operation;

    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/transport/Transport;->open(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/transport/Transport$Operation;)Lorg/eclipse/jgit/transport/Transport;

    move-result-object p0

    return-object p0
.end method

.method public static open(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/transport/Transport$Operation;)Lorg/eclipse/jgit/transport/Transport;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Ljava/net/URISyntaxException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    if-eqz p0, :cond_21

    .line 272
    new-instance v0, Lorg/eclipse/jgit/transport/RemoteConfig;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/transport/RemoteConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V

    .line 273
    invoke-static {v0}, Lorg/eclipse/jgit/transport/Transport;->doesNotExist(Lorg/eclipse/jgit/transport/RemoteConfig;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 274
    new-instance p2, Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {p2, p1}, Lorg/eclipse/jgit/transport/URIish;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {p0, p2, p1}, Lorg/eclipse/jgit/transport/Transport;->open(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;

    move-result-object p0

    return-object p0

    .line 276
    :cond_1c
    invoke-static {p0, v0, p2}, Lorg/eclipse/jgit/transport/Transport;->open(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/RemoteConfig;Lorg/eclipse/jgit/transport/Transport$Operation;)Lorg/eclipse/jgit/transport/Transport;

    move-result-object p0

    return-object p0

    .line 278
    :cond_21
    new-instance p0, Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/URIish;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/eclipse/jgit/transport/Transport;->open(Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/transport/Transport;

    move-result-object p0

    return-object p0
.end method

.method public static open(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/RemoteConfig;)Lorg/eclipse/jgit/transport/Transport;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 366
    sget-object v0, Lorg/eclipse/jgit/transport/Transport$Operation;->FETCH:Lorg/eclipse/jgit/transport/Transport$Operation;

    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/transport/Transport;->open(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/RemoteConfig;Lorg/eclipse/jgit/transport/Transport$Operation;)Lorg/eclipse/jgit/transport/Transport;

    move-result-object p0

    return-object p0
.end method

.method public static open(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/RemoteConfig;Lorg/eclipse/jgit/transport/Transport$Operation;)Lorg/eclipse/jgit/transport/Transport;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 393
    invoke-static {p1, p2}, Lorg/eclipse/jgit/transport/Transport;->getURIs(Lorg/eclipse/jgit/transport/RemoteConfig;Lorg/eclipse/jgit/transport/Transport$Operation;)Ljava/util/List;

    move-result-object p2

    .line 394
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1d

    .line 397
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RemoteConfig;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p2, v0}, Lorg/eclipse/jgit/transport/Transport;->open(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;

    move-result-object p0

    .line 398
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/Transport;->applyConfig(Lorg/eclipse/jgit/transport/RemoteConfig;)V

    return-object p0

    .line 395
    :cond_1d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 396
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->remoteConfigHasNoURIAssociated:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RemoteConfig;->getName()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    .line 395
    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static open(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/transport/Transport;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 492
    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/transport/Transport;->open(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;

    move-result-object p0

    return-object p0
.end method

.method public static open(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 513
    sget-object v0, Lorg/eclipse/jgit/transport/Transport;->protocols:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 514
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/TransportProtocol;

    if-nez v2, :cond_20

    .line 516
    sget-object v2, Lorg/eclipse/jgit/transport/Transport;->protocols:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_6

    .line 520
    :cond_20
    invoke-virtual {v2, p1, p0, p2}, Lorg/eclipse/jgit/transport/TransportProtocol;->canHandle(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 521
    invoke-virtual {v2, p1, p0, p2}, Lorg/eclipse/jgit/transport/TransportProtocol;->open(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;

    move-result-object v0

    .line 522
    iget-object v1, v0, Lorg/eclipse/jgit/transport/Transport;->hookOutRedirect:Ljava/io/PrintStream;

    invoke-static {p0, v1}, Lorg/eclipse/jgit/hooks/Hooks;->prePush(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;)Lorg/eclipse/jgit/hooks/PrePushHook;

    move-result-object p0

    iput-object p0, v0, Lorg/eclipse/jgit/transport/Transport;->prePush:Lorg/eclipse/jgit/hooks/PrePushHook;

    .line 523
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/hooks/PrePushHook;->setRemoteLocation(Ljava/lang/String;)V

    .line 524
    iget-object p0, v0, Lorg/eclipse/jgit/transport/Transport;->prePush:Lorg/eclipse/jgit/hooks/PrePushHook;

    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/hooks/PrePushHook;->setRemoteName(Ljava/lang/String;)V

    return-object v0

    .line 529
    :cond_3f
    new-instance p0, Lorg/eclipse/jgit/errors/NotSupportedException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->URINotSupported:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/errors/NotSupportedException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static open(Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/transport/Transport;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 544
    sget-object v0, Lorg/eclipse/jgit/transport/Transport;->protocols:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 545
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/TransportProtocol;

    if-nez v2, :cond_20

    .line 547
    sget-object v2, Lorg/eclipse/jgit/transport/Transport;->protocols:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_20
    const/4 v1, 0x0

    .line 551
    invoke-virtual {v2, p0, v1, v1}, Lorg/eclipse/jgit/transport/TransportProtocol;->canHandle(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 552
    invoke-virtual {v2, p0}, Lorg/eclipse/jgit/transport/TransportProtocol;->open(Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/transport/Transport;

    move-result-object p0

    return-object p0

    .line 555
    :cond_2c
    new-instance v0, Lorg/eclipse/jgit/errors/NotSupportedException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->URINotSupported:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/errors/NotSupportedException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static openAll(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Repository;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/Transport;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Ljava/net/URISyntaxException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 306
    sget-object v0, Lorg/eclipse/jgit/transport/Transport$Operation;->FETCH:Lorg/eclipse/jgit/transport/Transport$Operation;

    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/transport/Transport;->openAll(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/transport/Transport$Operation;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static openAll(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/transport/Transport$Operation;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Repository;",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/Transport$Operation;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/Transport;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Ljava/net/URISyntaxException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 334
    new-instance v0, Lorg/eclipse/jgit/transport/RemoteConfig;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/transport/RemoteConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V

    .line 335
    invoke-static {v0}, Lorg/eclipse/jgit/transport/Transport;->doesNotExist(Lorg/eclipse/jgit/transport/RemoteConfig;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 336
    new-instance p2, Ljava/util/ArrayList;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 337
    new-instance v0, Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/URIish;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {p0, v0, p1}, Lorg/eclipse/jgit/transport/Transport;->open(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p2

    .line 340
    :cond_23
    invoke-static {p0, v0, p2}, Lorg/eclipse/jgit/transport/Transport;->openAll(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/RemoteConfig;Lorg/eclipse/jgit/transport/Transport$Operation;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static openAll(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/RemoteConfig;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Repository;",
            "Lorg/eclipse/jgit/transport/RemoteConfig;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/Transport;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 423
    sget-object v0, Lorg/eclipse/jgit/transport/Transport$Operation;->FETCH:Lorg/eclipse/jgit/transport/Transport$Operation;

    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/transport/Transport;->openAll(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/RemoteConfig;Lorg/eclipse/jgit/transport/Transport$Operation;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static openAll(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/RemoteConfig;Lorg/eclipse/jgit/transport/Transport$Operation;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Repository;",
            "Lorg/eclipse/jgit/transport/RemoteConfig;",
            "Lorg/eclipse/jgit/transport/Transport$Operation;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/Transport;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 447
    invoke-static {p1, p2}, Lorg/eclipse/jgit/transport/Transport;->getURIs(Lorg/eclipse/jgit/transport/RemoteConfig;Lorg/eclipse/jgit/transport/Transport$Operation;)Ljava/util/List;

    move-result-object p2

    .line 448
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 449
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_11
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_18

    return-object v0

    :cond_18
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/URIish;

    .line 450
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RemoteConfig;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Lorg/eclipse/jgit/transport/Transport;->open(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;

    move-result-object v1

    .line 451
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/transport/Transport;->applyConfig(Lorg/eclipse/jgit/transport/RemoteConfig;)V

    .line 452
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11
.end method

.method public static register(Lorg/eclipse/jgit/transport/TransportProtocol;)V
    .registers 3

    .line 179
    sget-object v0, Lorg/eclipse/jgit/transport/Transport;->protocols:Ljava/util/List;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    const/4 p0, 0x0

    invoke-interface {v0, p0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-void
.end method

.method private static registerByService()V
    .registers 3

    .line 97
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    if-nez v0, :cond_10

    .line 99
    const-class v0, Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 100
    :cond_10
    invoke-static {v0}, Lorg/eclipse/jgit/transport/Transport;->catalogs(Ljava/lang/ClassLoader;)Ljava/util/Enumeration;

    move-result-object v1

    .line 101
    :goto_14
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-nez v2, :cond_1b

    return-void

    .line 102
    :cond_1b
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/URL;

    invoke-static {v0, v2}, Lorg/eclipse/jgit/transport/Transport;->scan(Ljava/lang/ClassLoader;Ljava/net/URL;)V

    goto :goto_14
.end method

.method private static scan(Ljava/lang/ClassLoader;Ljava/net/URL;)V
    .registers 6

    const/4 v0, 0x0

    .line 116
    :try_start_1
    new-instance v1, Ljava/io/BufferedReader;

    .line 117
    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object p1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p1, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    .line 116
    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_45

    .line 119
    :goto_11
    :try_start_11
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1
    :try_end_15
    .catchall {:try_start_11 .. :try_end_15} :catchall_3f

    if-nez p1, :cond_1b

    .line 130
    :try_start_17
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_45

    goto :goto_4f

    .line 120
    :cond_1b
    :try_start_1b
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 121
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_26

    goto :goto_11

    :cond_26
    const/16 v2, 0x23

    .line 123
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-nez v2, :cond_2f

    goto :goto_11

    :cond_2f
    const/4 v3, -0x1

    if-eq v2, v3, :cond_3b

    const/4 v3, 0x0

    .line 127
    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 128
    :cond_3b
    invoke-static {p0, p1}, Lorg/eclipse/jgit/transport/Transport;->load(Ljava/lang/ClassLoader;Ljava/lang/String;)V
    :try_end_3e
    .catchall {:try_start_1b .. :try_end_3e} :catchall_3f

    goto :goto_11

    :catchall_3f
    move-exception p0

    move-object v0, p0

    .line 130
    :try_start_41
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    throw v0
    :try_end_45
    .catchall {:try_start_41 .. :try_end_45} :catchall_45

    :catchall_45
    move-exception p0

    if-eqz v0, :cond_4e

    if-eq v0, p0, :cond_4d

    :try_start_4a
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4d
    move-object p0, v0

    :cond_4e
    throw p0
    :try_end_4f
    .catch Ljava/io/IOException; {:try_start_4a .. :try_end_4f} :catch_4f

    :catch_4f
    :goto_4f
    return-void
.end method

.method public static unregister(Lorg/eclipse/jgit/transport/TransportProtocol;)V
    .registers 4

    .line 195
    sget-object v0, Lorg/eclipse/jgit/transport/Transport;->protocols:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 196
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/TransportProtocol;

    if-eqz v2, :cond_1d

    if-ne v2, p0, :cond_6

    .line 198
    :cond_1d
    sget-object v2, Lorg/eclipse/jgit/transport/Transport;->protocols:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_6
.end method


# virtual methods
.method public applyConfig(Lorg/eclipse/jgit/transport/RemoteConfig;)V
    .registers 3

    .line 1088
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RemoteConfig;->getUploadPack()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/Transport;->setOptionUploadPack(Ljava/lang/String;)V

    .line 1089
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RemoteConfig;->getReceivePack()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/Transport;->setOptionReceivePack(Ljava/lang/String;)V

    .line 1090
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RemoteConfig;->getTagOpt()Lorg/eclipse/jgit/transport/TagOpt;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/Transport;->setTagOpt(Lorg/eclipse/jgit/transport/TagOpt;)V

    .line 1091
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RemoteConfig;->getFetchRefSpecs()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->fetch:Ljava/util/List;

    .line 1092
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RemoteConfig;->getPushRefSpecs()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->push:Ljava/util/List;

    .line 1093
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RemoteConfig;->getTimeout()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/transport/Transport;->timeout:I

    return-void
.end method

.method public abstract close()V
.end method

.method public fetch(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;)Lorg/eclipse/jgit/transport/FetchResult;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;)",
            "Lorg/eclipse/jgit/transport/FetchResult;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1239
    invoke-virtual {p0, p1, p2, v0}, Lorg/eclipse/jgit/transport/Transport;->fetch(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchResult;

    move-result-object p1

    return-object p1
.end method

.method public fetch(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchResult;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lorg/eclipse/jgit/transport/FetchResult;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    if-eqz p2, :cond_53

    .line 1281
    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_53

    .line 1287
    :cond_9
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->fetch:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5d

    .line 1293
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1294
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_22

    move-object p2, v0

    goto :goto_5d

    :cond_22
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/transport/RefSpec;

    .line 1295
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/RefSpec;->getSource()Ljava/lang/String;

    move-result-object v2

    .line 1296
    iget-object p2, p0, Lorg/eclipse/jgit/transport/Transport;->fetch:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_32
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_39

    goto :goto_1a

    :cond_39
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/transport/RefSpec;

    .line 1297
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/RefSpec;->getSource()Ljava/lang/String;

    move-result-object v4

    .line 1298
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object v5

    .line 1299
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_32

    if-eqz v5, :cond_32

    .line 1300
    invoke-interface {v0, p2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    .line 1284
    :cond_53
    :goto_53
    iget-object p2, p0, Lorg/eclipse/jgit/transport/Transport;->fetch:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_70

    .line 1286
    iget-object p2, p0, Lorg/eclipse/jgit/transport/Transport;->fetch:Ljava/util/List;

    .line 1308
    :cond_5d
    :goto_5d
    new-instance v0, Lorg/eclipse/jgit/transport/FetchResult;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/FetchResult;-><init>()V

    .line 1309
    new-instance v1, Lorg/eclipse/jgit/transport/FetchProcess;

    invoke-direct {v1, p0, p2}, Lorg/eclipse/jgit/transport/FetchProcess;-><init>(Lorg/eclipse/jgit/transport/Transport;Ljava/util/Collection;)V

    invoke-virtual {v1, p1, v0, p3}, Lorg/eclipse/jgit/transport/FetchProcess;->execute(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/transport/FetchResult;Ljava/lang/String;)V

    .line 1311
    iget-object p2, p0, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/lib/Repository;->autoGC(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    return-object v0

    .line 1285
    :cond_70
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->nothingToFetch:Ljava/lang/String;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public findRemoteRefUpdatesFor(Ljava/util/Collection;)Ljava/util/Collection;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;)",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1455
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    .line 1456
    iget-object v2, p0, Lorg/eclipse/jgit/transport/Transport;->fetch:Ljava/util/List;

    .line 1455
    invoke-static {v0, p1, v1, v2}, Lorg/eclipse/jgit/transport/Transport;->findRemoteRefUpdatesFor(Lorg/eclipse/jgit/lib/Repository;Ljava/util/Collection;Ljava/util/Map;Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object p1

    return-object p1
.end method

.method public findRemoteRefUpdatesFor(Ljava/util/Collection;Ljava/util/Map;)Ljava/util/Collection;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/RefLeaseSpec;",
            ">;)",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1485
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    .line 1486
    iget-object v1, p0, Lorg/eclipse/jgit/transport/Transport;->fetch:Ljava/util/List;

    .line 1485
    invoke-static {v0, p1, p2, v1}, Lorg/eclipse/jgit/transport/Transport;->findRemoteRefUpdatesFor(Lorg/eclipse/jgit/lib/Repository;Ljava/util/Collection;Ljava/util/Map;Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object p1

    return-object p1
.end method

.method public getCredentialsProvider()Lorg/eclipse/jgit/transport/CredentialsProvider;
    .registers 2

    .line 1184
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->credentialsProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

    return-object v0
.end method

.method public final getFilterBlobLimit()J
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1051
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FilterSpec;->getBlobLimit()J

    move-result-wide v0

    return-wide v0
.end method

.method public final getFilterSpec()Lorg/eclipse/jgit/transport/FilterSpec;
    .registers 2

    .line 1070
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    return-object v0
.end method

.method public getObjectChecker()Lorg/eclipse/jgit/lib/ObjectChecker;
    .registers 2

    .line 925
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->objectChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    return-object v0
.end method

.method public getOptionReceivePack()Ljava/lang/String;
    .registers 2

    .line 949
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->optionReceivePack:Ljava/lang/String;

    return-object v0
.end method

.method public getOptionUploadPack()Ljava/lang/String;
    .registers 2

    .line 833
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->optionUploadPack:Ljava/lang/String;

    return-object v0
.end method

.method public getPackConfig()Lorg/eclipse/jgit/storage/pack/PackConfig;
    .registers 3

    .line 1151
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    if-nez v0, :cond_d

    .line 1152
    new-instance v0, Lorg/eclipse/jgit/storage/pack/PackConfig;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/storage/pack/PackConfig;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    .line 1153
    :cond_d
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    return-object v0
.end method

.method public getPushOptions()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1194
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->pushOptions:Ljava/util/List;

    return-object v0
.end method

.method public getTagOpt()Lorg/eclipse/jgit/transport/TagOpt;
    .registers 2

    .line 855
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->tagopt:Lorg/eclipse/jgit/transport/TagOpt;

    return-object v0
.end method

.method public getTimeout()I
    .registers 2

    .line 1126
    iget v0, p0, Lorg/eclipse/jgit/transport/Transport;->timeout:I

    return v0
.end method

.method public getURI()Lorg/eclipse/jgit/transport/URIish;
    .registers 2

    .line 824
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->uri:Lorg/eclipse/jgit/transport/URIish;

    return-object v0
.end method

.method public isCheckFetchedObjects()Z
    .registers 2

    .line 900
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/Transport;->getObjectChecker()Lorg/eclipse/jgit/lib/ObjectChecker;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public isDryRun()Z
    .registers 2

    .line 1105
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/Transport;->dryRun:Z

    return v0
.end method

.method public isFetchThin()Z
    .registers 2

    .line 876
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/Transport;->fetchThin:Z

    return v0
.end method

.method public isPushAtomic()Z
    .registers 2

    .line 997
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/Transport;->pushAtomic:Z

    return v0
.end method

.method public isPushThin()Z
    .registers 2

    .line 974
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/Transport;->pushThin:Z

    return v0
.end method

.method public isRemoveDeletedRefs()Z
    .registers 2

    .line 1023
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/Transport;->removeDeletedRefs:Z

    return v0
.end method

.method public abstract openFetch()Lorg/eclipse/jgit/transport/FetchConnection;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation
.end method

.method public varargs openFetch(Ljava/util/Collection;[Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchConnection;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;[",
            "Ljava/lang/String;",
            ")",
            "Lorg/eclipse/jgit/transport/FetchConnection;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 1538
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/Transport;->openFetch()Lorg/eclipse/jgit/transport/FetchConnection;

    move-result-object p1

    return-object p1
.end method

.method public abstract openPush()Lorg/eclipse/jgit/transport/PushConnection;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation
.end method

.method public push(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;)Lorg/eclipse/jgit/transport/PushResult;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;)",
            "Lorg/eclipse/jgit/transport/PushResult;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1430
    invoke-virtual {p0, p1, p2, v0}, Lorg/eclipse/jgit/transport/Transport;->push(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;Ljava/io/OutputStream;)Lorg/eclipse/jgit/transport/PushResult;

    move-result-object p1

    return-object p1
.end method

.method public push(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;Ljava/io/OutputStream;)Lorg/eclipse/jgit/transport/PushResult;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;",
            "Ljava/io/OutputStream;",
            ")",
            "Lorg/eclipse/jgit/transport/PushResult;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    if-eqz p2, :cond_8

    .line 1363
    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1366
    :cond_8
    :try_start_8
    iget-object p2, p0, Lorg/eclipse/jgit/transport/Transport;->push:Ljava/util/List;

    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/transport/Transport;->findRemoteRefUpdatesFor(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object p2
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_e} :catch_44

    .line 1371
    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_38

    .line 1374
    :cond_14
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->prePush:Lorg/eclipse/jgit/hooks/PrePushHook;

    if-eqz v0, :cond_2e

    .line 1376
    :try_start_18
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/hooks/PrePushHook;->setRefs(Ljava/util/Collection;)V

    .line 1377
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->prePush:Lorg/eclipse/jgit/hooks/PrePushHook;

    invoke-virtual {v0}, Lorg/eclipse/jgit/hooks/PrePushHook;->call()Ljava/lang/String;
    :try_end_20
    .catch Lorg/eclipse/jgit/api/errors/AbortedByHookException; {:try_start_18 .. :try_end_20} :catch_23
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_20} :catch_21

    goto :goto_2e

    :catch_21
    move-exception p1

    goto :goto_24

    :catch_23
    move-exception p1

    .line 1379
    :goto_24
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 1383
    :cond_2e
    :goto_2e
    new-instance v0, Lorg/eclipse/jgit/transport/PushProcess;

    invoke-direct {v0, p0, p2, p3}, Lorg/eclipse/jgit/transport/PushProcess;-><init>(Lorg/eclipse/jgit/transport/Transport;Ljava/util/Collection;Ljava/io/OutputStream;)V

    .line 1384
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/PushProcess;->execute(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/transport/PushResult;

    move-result-object p1

    return-object p1

    .line 1372
    :cond_38
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->nothingToPush:Ljava/lang/String;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_44
    move-exception p1

    .line 1368
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    .line 1369
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->problemWithResolvingPushRefSpecsLocally:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 1368
    invoke-static {p3, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public setCheckFetchedObjects(Z)V
    .registers 3

    if-eqz p1, :cond_f

    .line 912
    iget-object v0, p0, Lorg/eclipse/jgit/transport/Transport;->objectChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    if-nez v0, :cond_f

    .line 913
    new-instance p1, Lorg/eclipse/jgit/lib/ObjectChecker;

    invoke-direct {p1}, Lorg/eclipse/jgit/lib/ObjectChecker;-><init>()V

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/Transport;->setObjectChecker(Lorg/eclipse/jgit/lib/ObjectChecker;)V

    goto :goto_19

    :cond_f
    if-nez p1, :cond_19

    .line 914
    iget-object p1, p0, Lorg/eclipse/jgit/transport/Transport;->objectChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    if-eqz p1, :cond_19

    const/4 p1, 0x0

    .line 915
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/Transport;->setObjectChecker(Lorg/eclipse/jgit/lib/ObjectChecker;)V

    :cond_19
    :goto_19
    return-void
.end method

.method public setCredentialsProvider(Lorg/eclipse/jgit/transport/CredentialsProvider;)V
    .registers 2

    .line 1174
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Transport;->credentialsProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

    return-void
.end method

.method public setDryRun(Z)V
    .registers 2

    .line 1117
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/Transport;->dryRun:Z

    return-void
.end method

.method public setFetchThin(Z)V
    .registers 2

    .line 889
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/Transport;->fetchThin:Z

    return-void
.end method

.method public final setFilterBlobLimit(J)V
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1061
    invoke-static {p1, p2}, Lorg/eclipse/jgit/transport/FilterSpec;->withBlobLimit(J)Lorg/eclipse/jgit/transport/FilterSpec;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/Transport;->setFilterSpec(Lorg/eclipse/jgit/transport/FilterSpec;)V

    return-void
.end method

.method public final setFilterSpec(Lorg/eclipse/jgit/transport/FilterSpec;)V
    .registers 2

    .line 1078
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/FilterSpec;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/Transport;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    return-void
.end method

.method public setObjectChecker(Lorg/eclipse/jgit/lib/ObjectChecker;)V
    .registers 2

    .line 937
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Transport;->objectChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    return-void
.end method

.method public setOptionReceivePack(Ljava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_b

    .line 961
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_b

    .line 962
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Transport;->optionReceivePack:Ljava/lang/String;

    goto :goto_f

    :cond_b
    const-string p1, "git-receive-pack"

    .line 964
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Transport;->optionReceivePack:Ljava/lang/String;

    :goto_f
    return-void
.end method

.method public setOptionUploadPack(Ljava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_b

    .line 843
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_b

    .line 844
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Transport;->optionUploadPack:Ljava/lang/String;

    goto :goto_f

    :cond_b
    const-string p1, "git-upload-pack"

    .line 846
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Transport;->optionUploadPack:Ljava/lang/String;

    :goto_f
    return-void
.end method

.method public setPackConfig(Lorg/eclipse/jgit/storage/pack/PackConfig;)V
    .registers 2

    .line 1164
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Transport;->packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    return-void
.end method

.method public setPushAtomic(Z)V
    .registers 2

    .line 1012
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/Transport;->pushAtomic:Z

    return-void
.end method

.method public setPushOptions(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1205
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Transport;->pushOptions:Ljava/util/List;

    return-void
.end method

.method public setPushThin(Z)V
    .registers 2

    .line 987
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/Transport;->pushThin:Z

    return-void
.end method

.method public setRemoveDeletedRefs(Z)V
    .registers 2

    .line 1039
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/Transport;->removeDeletedRefs:Z

    return-void
.end method

.method public setTagOpt(Lorg/eclipse/jgit/transport/TagOpt;)V
    .registers 2

    if-eqz p1, :cond_3

    goto :goto_5

    .line 865
    :cond_3
    sget-object p1, Lorg/eclipse/jgit/transport/TagOpt;->AUTO_FOLLOW:Lorg/eclipse/jgit/transport/TagOpt;

    :goto_5
    iput-object p1, p0, Lorg/eclipse/jgit/transport/Transport;->tagopt:Lorg/eclipse/jgit/transport/TagOpt;

    return-void
.end method

.method public setTimeout(I)V
    .registers 2

    .line 1138
    iput p1, p0, Lorg/eclipse/jgit/transport/Transport;->timeout:I

    return-void
.end method

###### Class org.eclipse.jgit.transport.Transport.Operation (org.eclipse.jgit.transport.Transport$Operation)
.class public final enum Lorg/eclipse/jgit/transport/Transport$Operation;
.super Ljava/lang/Enum;
.source "Transport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/Transport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Operation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/Transport$Operation;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/Transport$Operation;

.field public static final enum FETCH:Lorg/eclipse/jgit/transport/Transport$Operation;

.field public static final enum PUSH:Lorg/eclipse/jgit/transport/Transport$Operation;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 73
    new-instance v0, Lorg/eclipse/jgit/transport/Transport$Operation;

    const-string v1, "FETCH"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/Transport$Operation;-><init>(Ljava/lang/String;I)V

    .line 74
    sput-object v0, Lorg/eclipse/jgit/transport/Transport$Operation;->FETCH:Lorg/eclipse/jgit/transport/Transport$Operation;

    .line 75
    new-instance v1, Lorg/eclipse/jgit/transport/Transport$Operation;

    const-string v3, "PUSH"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/transport/Transport$Operation;-><init>(Ljava/lang/String;I)V

    .line 76
    sput-object v1, Lorg/eclipse/jgit/transport/Transport$Operation;->PUSH:Lorg/eclipse/jgit/transport/Transport$Operation;

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/eclipse/jgit/transport/Transport$Operation;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 72
    sput-object v3, Lorg/eclipse/jgit/transport/Transport$Operation;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/Transport$Operation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 72
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport$Operation;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/Transport$Operation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/Transport$Operation;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/Transport$Operation;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/Transport$Operation;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/Transport$Operation;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/Transport$Operation;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
