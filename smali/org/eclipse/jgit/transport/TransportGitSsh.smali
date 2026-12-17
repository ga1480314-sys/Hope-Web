###### Class org.eclipse.jgit.transport.TransportGitSsh (org.eclipse.jgit.transport.TransportGitSsh)
.class public Lorg/eclipse/jgit/transport/TransportGitSsh;
.super Lorg/eclipse/jgit/transport/SshTransport;
.source "TransportGitSsh.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/PackTransport;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/TransportGitSsh$ExtSession;,
        Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;,
        Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;
    }
.end annotation


# static fields
.field private static final EXT:Ljava/lang/String; = "ext"

.field static final PROTO_SSH:Lorg/eclipse/jgit/transport/TransportProtocol;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 57
    new-instance v0, Lorg/eclipse/jgit/transport/TransportGitSsh$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/TransportGitSsh$1;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/TransportGitSsh;->PROTO_SSH:Lorg/eclipse/jgit/transport/TransportProtocol;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V
    .registers 3

    .line 116
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/SshTransport;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V

    .line 117
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/TransportGitSsh;->initSshSessionFactory()V

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/transport/URIish;)V
    .registers 2

    .line 121
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/SshTransport;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    .line 122
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/TransportGitSsh;->initSshSessionFactory()V

    return-void
.end method

.method private initSshSessionFactory()V
    .registers 2

    .line 126
    invoke-static {}, Lorg/eclipse/jgit/transport/TransportGitSsh;->useExtSession()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 127
    new-instance v0, Lorg/eclipse/jgit/transport/TransportGitSsh$2;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/TransportGitSsh$2;-><init>(Lorg/eclipse/jgit/transport/TransportGitSsh;)V

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/TransportGitSsh;->setSshSessionFactory(Lorg/eclipse/jgit/transport/SshSessionFactory;)V

    :cond_e
    return-void
.end method

.method private static useExtSession()Z
    .registers 2

    .line 205
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    const-string v1, "GIT_SSH"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/SystemReader;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method checkExecFailure(ILjava/lang/String;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const/16 v0, 0x7f

    if-ne p1, v0, :cond_2f

    if-eqz p3, :cond_12

    .line 178
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_12

    .line 179
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    .line 180
    :goto_13
    new-instance p3, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 181
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotExecute:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/transport/TransportGitSsh;->commandFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v2, v3

    .line 180
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p3, v0, p2, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3

    :cond_2f
    return-void
.end method

.method cleanNotFound(Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;Ljava/lang/String;)Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;
    .registers 5

    if-eqz p2, :cond_61

    .line 187
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_61

    .line 190
    :cond_9
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportGitSsh;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 191
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/~"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 192
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportGitSsh;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 194
    :cond_30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fatal: "

    .line 195
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    sget-object v1, Lorg/eclipse/jgit/util/QuotedString;->BOURNE:Lorg/eclipse/jgit/util/QuotedString$BourneStyle;

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/util/QuotedString$BourneStyle;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    .line 197
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5a

    .line 199
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 201
    :cond_5a
    new-instance p1, Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {p1, v0, p2}, Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    :cond_61
    :goto_61
    return-object p1
.end method

.method commandFor(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 163
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 164
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitSsh;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_27

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitSsh;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "/~"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 165
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 167
    :cond_27
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 168
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x20

    .line 169
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 170
    sget-object p1, Lorg/eclipse/jgit/util/QuotedString;->BOURNE:Lorg/eclipse/jgit/util/QuotedString$BourneStyle;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/QuotedString$BourneStyle;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public openFetch()Lorg/eclipse/jgit/transport/FetchConnection;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 146
    new-instance v0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;-><init>(Lorg/eclipse/jgit/transport/TransportGitSsh;)V

    return-object v0
.end method

.method public varargs openFetch(Ljava/util/Collection;[Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchConnection;
    .registers 4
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

    .line 153
    new-instance v0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;-><init>(Lorg/eclipse/jgit/transport/TransportGitSsh;Ljava/util/Collection;[Ljava/lang/String;)V

    return-object v0
.end method

.method public openPush()Lorg/eclipse/jgit/transport/PushConnection;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 159
    new-instance v0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;-><init>(Lorg/eclipse/jgit/transport/TransportGitSsh;)V

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.TransportGitSsh.AnonymousClass1 (org.eclipse.jgit.transport.TransportGitSsh$1)
.class Lorg/eclipse/jgit/transport/TransportGitSsh$1;
.super Lorg/eclipse/jgit/transport/TransportProtocol;
.source "TransportGitSsh.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportGitSsh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final schemeNames:[Ljava/lang/String;

.field private final schemeSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .registers 4

    .line 57
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/TransportProtocol;-><init>()V

    const-string v0, "ssh+git"

    const-string v1, "git+ssh"

    const-string v2, "ssh"

    .line 58
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$1;->schemeNames:[Ljava/lang/String;

    .line 61
    new-instance v1, Ljava/util/LinkedHashSet;

    .line 62
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 61
    invoke-direct {v1, v0}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$1;->schemeSet:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public canHandle(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Z
    .registers 5

    .line 93
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2a

    .line 95
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_28

    .line 96
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_28

    .line 97
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-eqz p2, :cond_28

    .line 98
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_28

    const/4 p1, 0x1

    return p1

    :cond_28
    const/4 p1, 0x0

    return p1

    .line 100
    :cond_2a
    invoke-super {p0, p1, p2, p3}, Lorg/eclipse/jgit/transport/TransportProtocol;->canHandle(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getDefaultPort()I
    .registers 2

    const/16 v0, 0x16

    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 66
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->transportProtoSSH:Ljava/lang/String;

    return-object v0
.end method

.method public getOptionalFields()Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;",
            ">;"
        }
    .end annotation

    .line 82
    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->USER:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 83
    sget-object v1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PASS:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    sget-object v2, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PORT:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 82
    invoke-static {v0, v1, v2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getRequiredFields()Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;",
            ">;"
        }
    .end annotation

    .line 76
    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->HOST:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 77
    sget-object v1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PATH:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 76
    invoke-static {v0, v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getSchemes()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$1;->schemeSet:Ljava/util/Set;

    return-object v0
.end method

.method public open(Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/transport/Transport;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 111
    new-instance v0, Lorg/eclipse/jgit/transport/TransportGitSsh;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/TransportGitSsh;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    return-object v0
.end method

.method public open(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;
        }
    .end annotation

    .line 106
    new-instance p3, Lorg/eclipse/jgit/transport/TransportGitSsh;

    invoke-direct {p3, p2, p1}, Lorg/eclipse/jgit/transport/TransportGitSsh;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V

    return-object p3
.end method

###### Class org.eclipse.jgit.transport.TransportGitSsh.AnonymousClass2 (org.eclipse.jgit.transport.TransportGitSsh$2)
.class Lorg/eclipse/jgit/transport/TransportGitSsh$2;
.super Lorg/eclipse/jgit/transport/SshSessionFactory;
.source "TransportGitSsh.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/TransportGitSsh;->initSshSessionFactory()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/TransportGitSsh;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransportGitSsh;)V
    .registers 2

    .line 127
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$2;->this$0:Lorg/eclipse/jgit/transport/TransportGitSsh;

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/SshSessionFactory;-><init>()V

    return-void
.end method


# virtual methods
.method public getSession(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/transport/CredentialsProvider;Lorg/eclipse/jgit/util/FS;I)Lorg/eclipse/jgit/transport/RemoteSession;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 132
    new-instance p1, Lorg/eclipse/jgit/transport/TransportGitSsh$ExtSession;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$2;->this$0:Lorg/eclipse/jgit/transport/TransportGitSsh;

    const/4 p3, 0x0

    invoke-direct {p1, p2, p3}, Lorg/eclipse/jgit/transport/TransportGitSsh$ExtSession;-><init>(Lorg/eclipse/jgit/transport/TransportGitSsh;Lorg/eclipse/jgit/transport/TransportGitSsh$ExtSession;)V

    return-object p1
.end method

.method public getType()Ljava/lang/String;
    .registers 2

    const-string v0, "ext"

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.TransportGitSsh.ExtSession (org.eclipse.jgit.transport.TransportGitSsh$ExtSession)
.class Lorg/eclipse/jgit/transport/TransportGitSsh$ExtSession;
.super Ljava/lang/Object;
.source "TransportGitSsh.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/RemoteSession2;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportGitSsh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ExtSession"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/TransportGitSsh;


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/transport/TransportGitSsh;)V
    .registers 2

    .line 208
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$ExtSession;->this$0:Lorg/eclipse/jgit/transport/TransportGitSsh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/transport/TransportGitSsh;Lorg/eclipse/jgit/transport/TransportGitSsh$ExtSession;)V
    .registers 3

    .line 208
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportGitSsh$ExtSession;-><init>(Lorg/eclipse/jgit/transport/TransportGitSsh;)V

    return-void
.end method

.method private createProcess(Ljava/util/List;Ljava/util/Map;)Ljava/lang/ProcessBuilder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/ProcessBuilder;"
        }
    .end annotation

    .line 249
    new-instance v0, Ljava/lang/ProcessBuilder;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 250
    invoke-virtual {v0, p1}, Ljava/lang/ProcessBuilder;->command(Ljava/util/List;)Ljava/lang/ProcessBuilder;

    if-eqz p2, :cond_14

    .line 252
    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 254
    :cond_14
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$ExtSession;->this$0:Lorg/eclipse/jgit/transport/TransportGitSsh;

    iget-object p1, p1, Lorg/eclipse/jgit/transport/TransportGitSsh;->local:Lorg/eclipse/jgit/lib/Repository;

    if-eqz p1, :cond_23

    iget-object p1, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$ExtSession;->this$0:Lorg/eclipse/jgit/transport/TransportGitSsh;

    iget-object p1, p1, Lorg/eclipse/jgit/transport/TransportGitSsh;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object p1

    goto :goto_24

    :cond_23
    const/4 p1, 0x0

    :goto_24
    if-eqz p1, :cond_33

    .line 256
    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object p2

    const-string v1, "GIT_DIR"

    .line 257
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 256
    invoke-interface {p2, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_33
    return-object v0
.end method


# virtual methods
.method public disconnect()V
    .registers 1

    return-void
.end method

.method public exec(Ljava/lang/String;I)Ljava/lang/Process;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 213
    invoke-virtual {p0, p1, v0, p2}, Lorg/eclipse/jgit/transport/TransportGitSsh$ExtSession;->exec(Ljava/lang/String;Ljava/util/Map;I)Ljava/lang/Process;

    move-result-object p1

    return-object p1
.end method

.method public exec(Ljava/lang/String;Ljava/util/Map;I)Ljava/lang/Process;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;I)",
            "Ljava/lang/Process;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 219
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object p3

    const-string v0, "GIT_SSH"

    invoke-virtual {p3, v0}, Lorg/eclipse/jgit/util/SystemReader;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 220
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p3, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "plink"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    .line 222
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 223
    invoke-interface {v1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v0, :cond_33

    .line 224
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p3, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    const-string v2, "tortoiseplink"

    .line 225
    invoke-virtual {p3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_33

    const-string p3, "-batch"

    .line 226
    invoke-interface {v1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 228
    :cond_33
    iget-object p3, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$ExtSession;->this$0:Lorg/eclipse/jgit/transport/TransportGitSsh;

    invoke-virtual {p3}, Lorg/eclipse/jgit/transport/TransportGitSsh;->getURI()Lorg/eclipse/jgit/transport/URIish;

    move-result-object p3

    invoke-virtual {p3}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result p3

    if-lez p3, :cond_5a

    if-eqz v0, :cond_44

    const-string p3, "-P"

    goto :goto_46

    :cond_44
    const-string p3, "-p"

    .line 229
    :goto_46
    invoke-interface {v1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 230
    iget-object p3, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$ExtSession;->this$0:Lorg/eclipse/jgit/transport/TransportGitSsh;

    invoke-virtual {p3}, Lorg/eclipse/jgit/transport/TransportGitSsh;->getURI()Lorg/eclipse/jgit/transport/URIish;

    move-result-object p3

    invoke-virtual {p3}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result p3

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-interface {v1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 232
    :cond_5a
    iget-object p3, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$ExtSession;->this$0:Lorg/eclipse/jgit/transport/TransportGitSsh;

    invoke-virtual {p3}, Lorg/eclipse/jgit/transport/TransportGitSsh;->getURI()Lorg/eclipse/jgit/transport/URIish;

    move-result-object p3

    invoke-virtual {p3}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_95

    .line 233
    new-instance p3, Ljava/lang/StringBuilder;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$ExtSession;->this$0:Lorg/eclipse/jgit/transport/TransportGitSsh;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransportGitSsh;->getURI()Lorg/eclipse/jgit/transport/URIish;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "@"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$ExtSession;->this$0:Lorg/eclipse/jgit/transport/TransportGitSsh;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransportGitSsh;->getURI()Lorg/eclipse/jgit/transport/URIish;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {v1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a2

    .line 235
    :cond_95
    iget-object p3, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$ExtSession;->this$0:Lorg/eclipse/jgit/transport/TransportGitSsh;

    invoke-virtual {p3}, Lorg/eclipse/jgit/transport/TransportGitSsh;->getURI()Lorg/eclipse/jgit/transport/URIish;

    move-result-object p3

    invoke-virtual {p3}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object p3

    invoke-interface {v1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 237
    :goto_a2
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 239
    invoke-direct {p0, v1, p2}, Lorg/eclipse/jgit/transport/TransportGitSsh$ExtSession;->createProcess(Ljava/util/List;Ljava/util/Map;)Ljava/lang/ProcessBuilder;

    move-result-object p1

    .line 241
    :try_start_a9
    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1
    :try_end_ad
    .catch Ljava/io/IOException; {:try_start_a9 .. :try_end_ad} :catch_ae

    return-object p1

    :catch_ae
    move-exception p1

    .line 243
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

###### Class org.eclipse.jgit.transport.TransportGitSsh.SshFetchConnection (org.eclipse.jgit.transport.TransportGitSsh$SshFetchConnection)
.class Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;
.super Lorg/eclipse/jgit/transport/BasePackFetchConnection;
.source "TransportGitSsh.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportGitSsh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SshFetchConnection"
.end annotation


# instance fields
.field private errorThread:Lorg/eclipse/jgit/util/io/StreamCopyThread;

.field private final process:Ljava/lang/Process;

.field final synthetic this$0:Lorg/eclipse/jgit/transport/TransportGitSsh;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransportGitSsh;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 274
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-direct {p0, p1, v0, v1}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;-><init>(Lorg/eclipse/jgit/transport/TransportGitSsh;Ljava/util/Collection;[Ljava/lang/String;)V

    return-void
.end method

.method varargs constructor <init>(Lorg/eclipse/jgit/transport/TransportGitSsh;Ljava/util/Collection;[Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 278
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->this$0:Lorg/eclipse/jgit/transport/TransportGitSsh;

    .line 279
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;)V

    .line 281
    :try_start_5
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportGitSsh;->getSession()Lorg/eclipse/jgit/transport/RemoteSession;

    move-result-object v0

    .line 282
    iget-object v1, p1, Lorg/eclipse/jgit/transport/TransportGitSsh;->protocol:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    if-nez v1, :cond_f

    .line 284
    sget-object v1, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V2:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    .line 286
    :cond_f
    instance-of v2, v0, Lorg/eclipse/jgit/transport/RemoteSession2;

    if-eqz v2, :cond_38

    .line 287
    sget-object v2, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V2:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    .line 288
    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_38

    .line 289
    check-cast v0, Lorg/eclipse/jgit/transport/RemoteSession2;

    .line 290
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportGitSsh;->getOptionUploadPack()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/transport/TransportGitSsh;->commandFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "GIT_PROTOCOL"

    const-string v3, "version=2"

    .line 291
    invoke-static {v2, v3}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    .line 294
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportGitSsh;->getTimeout()I

    move-result v3

    .line 289
    invoke-interface {v0, v1, v2, v3}, Lorg/eclipse/jgit/transport/RemoteSession2;->exec(Ljava/lang/String;Ljava/util/Map;I)Ljava/lang/Process;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->process:Ljava/lang/Process;

    goto :goto_4a

    .line 296
    :cond_38
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportGitSsh;->getOptionUploadPack()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/transport/TransportGitSsh;->commandFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 297
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportGitSsh;->getTimeout()I

    move-result v2

    .line 296
    invoke-interface {v0, v1, v2}, Lorg/eclipse/jgit/transport/RemoteSession;->exec(Ljava/lang/String;I)Ljava/lang/Process;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->process:Ljava/lang/Process;

    .line 299
    :goto_4a
    new-instance v0, Lorg/eclipse/jgit/util/io/MessageWriter;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/io/MessageWriter;-><init>()V

    .line 300
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->setMessageWriter(Ljava/io/Writer;)V

    .line 302
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->process:Ljava/lang/Process;

    invoke-virtual {v1}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v1

    .line 303
    new-instance v2, Lorg/eclipse/jgit/util/io/StreamCopyThread;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/MessageWriter;->getRawStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-direct {v2, v1, v0}, Lorg/eclipse/jgit/util/io/StreamCopyThread;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    iput-object v2, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->errorThread:Lorg/eclipse/jgit/util/io/StreamCopyThread;

    .line 304
    invoke-virtual {v2}, Lorg/eclipse/jgit/util/io/StreamCopyThread;->start()V

    .line 306
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->process:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->process:Ljava/lang/Process;

    invoke-virtual {v1}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->init(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_75
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_5 .. :try_end_75} :catch_a8
    .catchall {:try_start_5 .. :try_end_75} :catchall_96

    .line 318
    :try_start_75
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->readAdvertisedRefs()Z

    move-result v0

    if-nez v0, :cond_7e

    .line 319
    invoke-virtual {p0, p2, p3}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->lsRefs(Ljava/util/Collection;[Ljava/lang/String;)V
    :try_end_7e
    .catch Lorg/eclipse/jgit/errors/NoRemoteRepositoryException; {:try_start_75 .. :try_end_7e} :catch_7f

    :cond_7e
    return-void

    :catch_7f
    move-exception p2

    .line 322
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->getMessages()Ljava/lang/String;

    move-result-object p3

    .line 323
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->process:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->exitValue()I

    move-result v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportGitSsh;->getOptionUploadPack()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1, p3}, Lorg/eclipse/jgit/transport/TransportGitSsh;->checkExecFailure(ILjava/lang/String;Ljava/lang/String;)V

    .line 325
    invoke-virtual {p1, p2, p3}, Lorg/eclipse/jgit/transport/TransportGitSsh;->cleanNotFound(Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;Ljava/lang/String;)Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;

    move-result-object p1

    throw p1

    :catchall_96
    move-exception p1

    .line 312
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->close()V

    .line 313
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p3, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 314
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->remoteHungUpUnexpectedly:Ljava/lang/String;

    .line 313
    invoke-direct {p2, p3, v0, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_a8
    move-exception p1

    .line 309
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->close()V

    .line 310
    throw p1
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 331
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->endOut()V

    .line 333
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->process:Ljava/lang/Process;

    if-eqz v0, :cond_a

    .line 334
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 336
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->errorThread:Lorg/eclipse/jgit/util/io/StreamCopyThread;

    if-eqz v0, :cond_19

    const/4 v1, 0x0

    .line 338
    :try_start_f
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/StreamCopyThread;->halt()V
    :try_end_12
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_12} :catch_17
    .catchall {:try_start_f .. :try_end_12} :catchall_13

    goto :goto_17

    :catchall_13
    move-exception v0

    .line 342
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->errorThread:Lorg/eclipse/jgit/util/io/StreamCopyThread;

    .line 343
    throw v0

    .line 342
    :catch_17
    :goto_17
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshFetchConnection;->errorThread:Lorg/eclipse/jgit/util/io/StreamCopyThread;

    .line 346
    :cond_19
    invoke-super {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->close()V

    return-void
.end method

###### Class org.eclipse.jgit.transport.TransportGitSsh.SshPushConnection (org.eclipse.jgit.transport.TransportGitSsh$SshPushConnection)
.class Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;
.super Lorg/eclipse/jgit/transport/BasePackPushConnection;
.source "TransportGitSsh.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportGitSsh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SshPushConnection"
.end annotation


# instance fields
.field private errorThread:Lorg/eclipse/jgit/util/io/StreamCopyThread;

.field private final process:Ljava/lang/Process;

.field final synthetic this$0:Lorg/eclipse/jgit/transport/TransportGitSsh;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransportGitSsh;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 355
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;->this$0:Lorg/eclipse/jgit/transport/TransportGitSsh;

    .line 356
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/BasePackPushConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;)V

    .line 358
    :try_start_5
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportGitSsh;->getSession()Lorg/eclipse/jgit/transport/RemoteSession;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportGitSsh;->getOptionReceivePack()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/transport/TransportGitSsh;->commandFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 359
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportGitSsh;->getTimeout()I

    move-result v2

    .line 358
    invoke-interface {v0, v1, v2}, Lorg/eclipse/jgit/transport/RemoteSession;->exec(Ljava/lang/String;I)Ljava/lang/Process;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;->process:Ljava/lang/Process;

    .line 360
    new-instance v1, Lorg/eclipse/jgit/util/io/MessageWriter;

    invoke-direct {v1}, Lorg/eclipse/jgit/util/io/MessageWriter;-><init>()V

    .line 361
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;->setMessageWriter(Ljava/io/Writer;)V

    .line 363
    invoke-virtual {v0}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v2

    .line 364
    new-instance v3, Lorg/eclipse/jgit/util/io/StreamCopyThread;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/MessageWriter;->getRawStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-direct {v3, v2, v1}, Lorg/eclipse/jgit/util/io/StreamCopyThread;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    iput-object v3, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;->errorThread:Lorg/eclipse/jgit/util/io/StreamCopyThread;

    .line 365
    invoke-virtual {v3}, Lorg/eclipse/jgit/util/io/StreamCopyThread;->start()V

    .line 367
    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;->init(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_40
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_5 .. :try_end_40} :catch_6d
    .catchall {:try_start_5 .. :try_end_40} :catchall_5b

    .line 387
    :try_start_40
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;->readAdvertisedRefs()Z
    :try_end_43
    .catch Lorg/eclipse/jgit/errors/NoRemoteRepositoryException; {:try_start_40 .. :try_end_43} :catch_44

    return-void

    :catch_44
    move-exception v0

    .line 389
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;->getMessages()Ljava/lang/String;

    move-result-object v1

    .line 390
    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;->process:Ljava/lang/Process;

    invoke-virtual {v2}, Ljava/lang/Process;->exitValue()I

    move-result v2

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportGitSsh;->getOptionReceivePack()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v2, v3, v1}, Lorg/eclipse/jgit/transport/TransportGitSsh;->checkExecFailure(ILjava/lang/String;Ljava/lang/String;)V

    .line 392
    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/transport/TransportGitSsh;->cleanNotFound(Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;Ljava/lang/String;)Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;

    move-result-object p1

    throw p1

    :catchall_5b
    move-exception p1

    .line 378
    :try_start_5c
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;->close()V
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_5f} :catch_5f

    .line 382
    :catch_5f
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 383
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->remoteHungUpUnexpectedly:Ljava/lang/String;

    .line 382
    invoke-direct {v0, v1, v2, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_6d
    move-exception p1

    .line 371
    :try_start_6e
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;->close()V
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_6e .. :try_end_71} :catch_71

    .line 375
    :catch_71
    throw p1
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 398
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;->endOut()V

    .line 400
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;->process:Ljava/lang/Process;

    if-eqz v0, :cond_a

    .line 401
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 403
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;->errorThread:Lorg/eclipse/jgit/util/io/StreamCopyThread;

    if-eqz v0, :cond_19

    const/4 v1, 0x0

    .line 405
    :try_start_f
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/StreamCopyThread;->halt()V
    :try_end_12
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_12} :catch_17
    .catchall {:try_start_f .. :try_end_12} :catchall_13

    goto :goto_17

    :catchall_13
    move-exception v0

    .line 409
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;->errorThread:Lorg/eclipse/jgit/util/io/StreamCopyThread;

    .line 410
    throw v0

    .line 409
    :catch_17
    :goto_17
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportGitSsh$SshPushConnection;->errorThread:Lorg/eclipse/jgit/util/io/StreamCopyThread;

    .line 413
    :cond_19
    invoke-super {p0}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->close()V

    return-void
.end method
