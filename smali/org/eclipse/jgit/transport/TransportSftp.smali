###### Class org.eclipse.jgit.transport.TransportSftp (org.eclipse.jgit.transport.TransportSftp)
.class public Lorg/eclipse/jgit/transport/TransportSftp;
.super Lorg/eclipse/jgit/transport/SshTransport;
.source "TransportSftp.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/WalkTransport;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;
    }
.end annotation


# static fields
.field static final PROTO_SFTP:Lorg/eclipse/jgit/transport/TransportProtocol;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 68
    new-instance v0, Lorg/eclipse/jgit/transport/TransportSftp$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/TransportSftp$1;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/TransportSftp;->PROTO_SFTP:Lorg/eclipse/jgit/transport/TransportProtocol;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V
    .registers 3

    .line 104
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/SshTransport;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V

    return-void
.end method


# virtual methods
.method newSftp()Lorg/eclipse/jgit/transport/FtpChannel;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportSftp;->getSession()Lorg/eclipse/jgit/transport/RemoteSession;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/transport/RemoteSession;->getFtpChannel()Lorg/eclipse/jgit/transport/FtpChannel;

    move-result-object v0

    .line 127
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportSftp;->getTimeout()I

    move-result v1

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v1, v2}, Lorg/eclipse/jgit/transport/FtpChannel;->connect(ILjava/util/concurrent/TimeUnit;)V

    return-object v0
.end method

.method public openFetch()Lorg/eclipse/jgit/transport/FetchConnection;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 110
    new-instance v0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportSftp;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;-><init>(Lorg/eclipse/jgit/transport/TransportSftp;Ljava/lang/String;)V

    .line 111
    new-instance v1, Lorg/eclipse/jgit/transport/WalkFetchConnection;

    invoke-direct {v1, p0, v0}, Lorg/eclipse/jgit/transport/WalkFetchConnection;-><init>(Lorg/eclipse/jgit/transport/WalkTransport;Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;)V

    .line 112
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->readAdvertisedRefs()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->available(Ljava/util/Map;)V

    return-object v1
.end method

.method public openPush()Lorg/eclipse/jgit/transport/PushConnection;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 119
    new-instance v0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportSftp;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;-><init>(Lorg/eclipse/jgit/transport/TransportSftp;Ljava/lang/String;)V

    .line 120
    new-instance v1, Lorg/eclipse/jgit/transport/WalkPushConnection;

    invoke-direct {v1, p0, v0}, Lorg/eclipse/jgit/transport/WalkPushConnection;-><init>(Lorg/eclipse/jgit/transport/WalkTransport;Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;)V

    .line 121
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->readAdvertisedRefs()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/transport/WalkPushConnection;->available(Ljava/util/Map;)V

    return-object v1
.end method

###### Class org.eclipse.jgit.transport.TransportSftp.AnonymousClass1 (org.eclipse.jgit.transport.TransportSftp$1)
.class Lorg/eclipse/jgit/transport/TransportSftp$1;
.super Lorg/eclipse/jgit/transport/TransportProtocol;
.source "TransportSftp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportSftp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 68
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/TransportProtocol;-><init>()V

    return-void
.end method


# virtual methods
.method public getDefaultPort()I
    .registers 2

    const/16 v0, 0x16

    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 71
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->transportProtoSFTP:Ljava/lang/String;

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

    .line 87
    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->USER:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 88
    sget-object v1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PASS:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    sget-object v2, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PORT:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 87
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

    .line 81
    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->HOST:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 82
    sget-object v1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PATH:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 81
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

    const-string v0, "sftp"

    .line 76
    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public open(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;
        }
    .end annotation

    .line 99
    new-instance p3, Lorg/eclipse/jgit/transport/TransportSftp;

    invoke-direct {p3, p2, p1}, Lorg/eclipse/jgit/transport/TransportSftp;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V

    return-object p3
.end method

###### Class org.eclipse.jgit.transport.TransportSftp.SftpObjectDB (org.eclipse.jgit.transport.TransportSftp$SftpObjectDB)
.class Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;
.super Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;
.source "TransportSftp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportSftp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SftpObjectDB"
.end annotation


# instance fields
.field private ftp:Lorg/eclipse/jgit/transport/FtpChannel;

.field private final objectsPath:Ljava/lang/String;

.field final synthetic this$0:Lorg/eclipse/jgit/transport/TransportSftp;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransportSftp;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 136
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->this$0:Lorg/eclipse/jgit/transport/TransportSftp;

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;-><init>()V

    const-string v0, "/~"

    .line 137
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_12

    .line 138
    invoke-virtual {p2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    :cond_12
    const-string v0, "~/"

    .line 139
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x2

    if-eqz v0, :cond_1f

    .line 140
    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 142
    :cond_1f
    :try_start_1f
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportSftp;->newSftp()Lorg/eclipse/jgit/transport/FtpChannel;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    .line 143
    invoke-interface {v0, p2}, Lorg/eclipse/jgit/transport/FtpChannel;->cd(Ljava/lang/String;)V

    .line 144
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    const-string v3, "objects"

    invoke-interface {v0, v3}, Lorg/eclipse/jgit/transport/FtpChannel;->cd(Ljava/lang/String;)V

    .line 145
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    invoke-interface {v0}, Lorg/eclipse/jgit/transport/FtpChannel;->pwd()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->objectsPath:Ljava/lang/String;
    :try_end_37
    .catch Lorg/eclipse/jgit/transport/FtpChannel$FtpException; {:try_start_1f .. :try_end_37} :catch_48
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_37} :catch_38

    return-void

    :catch_38
    move-exception p2

    .line 151
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->close()V

    .line 152
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p1, p1, Lorg/eclipse/jgit/transport/TransportSftp;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_48
    move-exception p1

    .line 147
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    .line 148
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->cannotEnterObjectsPath:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p2, v2, v4

    .line 149
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/FtpChannel$FtpException;->getMessage()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v2, v1

    .line 147
    invoke-static {v3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method constructor <init>(Lorg/eclipse/jgit/transport/TransportSftp;Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 157
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->this$0:Lorg/eclipse/jgit/transport/TransportSftp;

    .line 156
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;-><init>()V

    .line 159
    :try_start_5
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransportSftp;->newSftp()Lorg/eclipse/jgit/transport/FtpChannel;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    .line 160
    iget-object v1, p2, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->objectsPath:Ljava/lang/String;

    invoke-interface {v0, v1}, Lorg/eclipse/jgit/transport/FtpChannel;->cd(Ljava/lang/String;)V

    .line 161
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    invoke-interface {v0, p3}, Lorg/eclipse/jgit/transport/FtpChannel;->cd(Ljava/lang/String;)V

    .line 162
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    invoke-interface {v0}, Lorg/eclipse/jgit/transport/FtpChannel;->pwd()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->objectsPath:Ljava/lang/String;
    :try_end_1d
    .catch Lorg/eclipse/jgit/transport/FtpChannel$FtpException; {:try_start_5 .. :try_end_1d} :catch_2e
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p2

    .line 168
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->close()V

    .line 169
    new-instance p3, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p1, p1, Lorg/eclipse/jgit/transport/TransportSftp;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p3, p1, v0, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3

    :catch_2e
    move-exception p1

    .line 164
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    .line 165
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotEnterPathFromParent:Ljava/lang/String;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p3, v2, v3

    const/4 p3, 0x1

    .line 166
    iget-object p2, p2, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->objectsPath:Ljava/lang/String;

    aput-object p2, v2, p3

    const/4 p2, 0x2

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/FtpChannel$FtpException;->getMessage()Ljava/lang/String;

    move-result-object p3

    aput-object p3, v2, p2

    .line 164
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method static synthetic lambda$1(Ljava/util/HashMap;Ljava/lang/String;Ljava/lang/String;)I
    .registers 3

    .line 217
    invoke-virtual {p0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p2, p0}, Ljava/lang/Long;->compareTo(Ljava/lang/Long;)I

    move-result p0

    return p0
.end method

.method private loose(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref$Storage;
    .registers 3

    if-eqz p1, :cond_d

    .line 427
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object p1

    sget-object v0, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    if-ne p1, v0, :cond_d

    .line 428
    sget-object p1, Lorg/eclipse/jgit/lib/Ref$Storage;->LOOSE_PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    return-object p1

    .line 430
    :cond_d
    sget-object p1, Lorg/eclipse/jgit/lib/Ref$Storage;->LOOSE:Lorg/eclipse/jgit/lib/Ref$Storage;

    return-object p1
.end method

.method private mkdir_p(Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x2f

    .line 322
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-gtz v0, :cond_9

    return-void

    :cond_9
    const/4 v1, 0x0

    .line 326
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x2

    .line 329
    :try_start_f
    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    invoke-interface {v2, p1}, Lorg/eclipse/jgit/transport/FtpChannel;->mkdir(Ljava/lang/String;)V
    :try_end_14
    .catch Ljava/io/FileNotFoundException; {:try_start_f .. :try_end_14} :catch_20
    .catch Lorg/eclipse/jgit/transport/FtpChannel$FtpException; {:try_start_f .. :try_end_14} :catch_15

    return-void

    :catch_15
    move-exception v2

    .line 334
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/FtpChannel$FtpException;->getStatus()I

    move-result v3

    if-ne v3, v0, :cond_24

    .line 335
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->mkdir_p(Ljava/lang/String;)V

    goto :goto_23

    .line 332
    :catch_20
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->mkdir_p(Ljava/lang/String;)V

    :goto_23
    const/4 v2, 0x0

    :cond_24
    if-nez v2, :cond_2d

    .line 342
    :try_start_26
    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    invoke-interface {v2, p1}, Lorg/eclipse/jgit/transport/FtpChannel;->mkdir(Ljava/lang/String;)V
    :try_end_2b
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_2b} :catch_2c

    return-void

    :catch_2c
    move-exception v2

    .line 348
    :cond_2d
    new-instance v3, Lorg/eclipse/jgit/errors/TransportException;

    .line 349
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->cannotMkdirObjectPath:Ljava/lang/String;

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v6, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->objectsPath:Ljava/lang/String;

    aput-object v6, v5, v1

    const/4 v1, 0x1

    aput-object p1, v5, v1

    .line 350
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v5, v0

    .line 348
    invoke-static {v4, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1, v2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

.method private readLooseRefs(Ljava/util/TreeMap;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/TreeMap<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 365
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    invoke-interface {v0, p2}, Lorg/eclipse/jgit/transport/FtpChannel;->ls(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_6} :catch_77

    .line 372
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_11

    return-void

    :cond_11
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/FtpChannel$DirEntry;

    .line 373
    invoke-interface {v1}, Lorg/eclipse/jgit/transport/FtpChannel$DirEntry;->getFilename()Ljava/lang/String;

    move-result-object v2

    const-string v3, "."

    .line 374
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    const-string v3, ".."

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    goto :goto_a

    .line 377
    :cond_2c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 378
    invoke-interface {v1}, Lorg/eclipse/jgit/transport/FtpChannel$DirEntry;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_62

    .line 379
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v3, v1}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->readLooseRefs(Ljava/util/TreeMap;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a

    .line 381
    :cond_62
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v3, v1}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->readRef(Ljava/util/TreeMap;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    goto :goto_a

    :catch_77
    move-exception p1

    .line 367
    new-instance p3, Lorg/eclipse/jgit/errors/TransportException;

    .line 368
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->cannotListObjectsPath:Ljava/lang/String;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->objectsPath:Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object p2, v1, v2

    const/4 p2, 0x2

    .line 369
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, p2

    .line 367
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p3, p2, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3
.end method

.method private readRef(Ljava/util/TreeMap;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/TreeMap<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lorg/eclipse/jgit/lib/Ref;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 389
    :try_start_4
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->openReader(Ljava/lang/String;)Ljava/io/BufferedReader;

    move-result-object v4
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_a8

    .line 390
    :try_start_8
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_9c

    if-eqz v4, :cond_11

    .line 391
    :try_start_e
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_a8

    :cond_11
    if-eqz v5, :cond_88

    const-string p2, "ref: "

    .line 403
    invoke-virtual {v5, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_51

    const/4 p2, 0x5

    .line 404
    invoke-virtual {v5, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 405
    invoke-virtual {p1, p2}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/Ref;

    if-nez v0, :cond_3b

    .line 407
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "../"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0, p2}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->readRef(Ljava/util/TreeMap;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    :cond_3b
    if-nez v0, :cond_44

    .line 409
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v1, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {v0, v1, p2, v3}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 410
    :cond_44
    new-instance p2, Lorg/eclipse/jgit/lib/SymbolicRef;

    invoke-direct {p2, p3, v0}, Lorg/eclipse/jgit/lib/SymbolicRef;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;)V

    .line 411
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3, p2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2

    .line 415
    :cond_51
    invoke-static {v5}, Lorg/eclipse/jgit/lib/ObjectId;->isId(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_72

    .line 416
    new-instance p2, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    invoke-virtual {p1, p3}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/Ref;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->loose(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v0

    .line 417
    invoke-static {v5}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    .line 416
    invoke-direct {p2, v0, p3, v1}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 418
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3, p2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2

    .line 422
    :cond_72
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    .line 423
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->badRef:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p3, v0, v2

    aput-object v5, v0, v1

    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 422
    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 400
    :cond_88
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    .line 401
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->emptyRef:Ljava/lang/String;

    new-array v0, v1, [Ljava/lang/Object;

    aput-object p3, v0, v2

    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 400
    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_9c
    move-exception p1

    if-eqz v4, :cond_a2

    .line 391
    :try_start_9f
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    :cond_a2
    throw p1
    :try_end_a3
    .catchall {:try_start_9f .. :try_end_a3} :catchall_a3

    :catchall_a3
    move-exception p3

    move-object v6, p3

    move-object p3, p1

    move-object p1, v6

    goto :goto_aa

    :catchall_a8
    move-exception p1

    move-object p3, v3

    :goto_aa
    if-eqz p3, :cond_b2

    if-eq p3, p1, :cond_b1

    :try_start_ae
    invoke-virtual {p3, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b1
    move-object p1, p3

    :cond_b2
    throw p1
    :try_end_b3
    .catch Ljava/io/FileNotFoundException; {:try_start_ae .. :try_end_b3} :catch_d3
    .catch Ljava/io/IOException; {:try_start_ae .. :try_end_b3} :catch_b3

    :catch_b3
    move-exception p1

    .line 394
    new-instance p3, Lorg/eclipse/jgit/errors/TransportException;

    .line 395
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->cannotReadObjectsPath:Ljava/lang/String;

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->objectsPath:Ljava/lang/String;

    aput-object v5, v4, v2

    aput-object p2, v4, v1

    .line 396
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v4, v0

    .line 394
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p3, p2, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3

    :catch_d3
    return-object v3
.end method


# virtual methods
.method close()V
    .registers 3

    .line 435
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    if-eqz v0, :cond_17

    const/4 v1, 0x0

    .line 437
    :try_start_5
    invoke-interface {v0}, Lorg/eclipse/jgit/transport/FtpChannel;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 438
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    invoke-interface {v0}, Lorg/eclipse/jgit/transport/FtpChannel;->disconnect()V
    :try_end_10
    .catchall {:try_start_5 .. :try_end_10} :catchall_13

    .line 441
    :cond_10
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    goto :goto_17

    :catchall_13
    move-exception v0

    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    .line 442
    throw v0

    :cond_17
    :goto_17
    return-void
.end method

.method deleteFile(Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 244
    :try_start_1
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    invoke-interface {v1, p1}, Lorg/eclipse/jgit/transport/FtpChannel;->delete(Ljava/lang/String;)V
    :try_end_6
    .catch Lorg/eclipse/jgit/transport/FtpChannel$FtpException; {:try_start_1 .. :try_end_6} :catch_1e

    const/16 v1, 0x2f

    .line 254
    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    :goto_c
    if-gtz v2, :cond_f

    goto :goto_1d

    .line 257
    :cond_f
    :try_start_f
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 258
    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    invoke-interface {v2, p1}, Lorg/eclipse/jgit/transport/FtpChannel;->rmdir(Ljava/lang/String;)V

    .line 259
    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_1c} :catch_1d

    goto :goto_c

    :catch_1d
    :goto_1d
    return-void

    :catch_1e
    move-exception v1

    .line 246
    new-instance v2, Lorg/eclipse/jgit/errors/TransportException;

    .line 247
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->cannotDeleteObjectsPath:Ljava/lang/String;

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->objectsPath:Ljava/lang/String;

    aput-object v5, v4, v0

    const/4 v0, 0x1

    aput-object p1, v4, v0

    const/4 p1, 0x2

    .line 248
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/FtpChannel$FtpException;->getMessage()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, p1

    .line 246
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1, v1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method getAlternates()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    const-string v0, "info/alternates"

    .line 181
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->readAlternates(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v0
    :try_end_6
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    :catch_7
    const/4 v0, 0x0

    return-object v0
.end method

.method getPackNames()Ljava/util/Collection;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 195
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 197
    :try_start_6
    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    const-string v3, "pack"

    invoke-interface {v2, v3}, Lorg/eclipse/jgit/transport/FtpChannel;->ls(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v2

    .line 198
    invoke-interface {v2}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    .line 199
    new-instance v4, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 200
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    .line 201
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 203
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2e
    :goto_2e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_3d

    .line 217
    new-instance v2, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB$$ExternalSyntheticLambda1;

    invoke-direct {v2, v4}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB$$ExternalSyntheticLambda1;-><init>(Ljava/util/HashMap;)V

    .line 216
    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0

    .line 203
    :cond_3d
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/transport/FtpChannel$DirEntry;

    .line 204
    invoke-interface {v5}, Lorg/eclipse/jgit/transport/FtpChannel$DirEntry;->getFilename()Ljava/lang/String;

    move-result-object v6

    const-string v7, "pack-"

    .line 205
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2e

    const-string v7, ".pack"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_58

    goto :goto_2e

    .line 208
    :cond_58
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, -0x5

    invoke-virtual {v6, v1, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, ".idx"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 209
    invoke-interface {v3, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7c

    goto :goto_2e

    .line 212
    :cond_7c
    invoke-interface {v5}, Lorg/eclipse/jgit/transport/FtpChannel$DirEntry;->getModifiedTime()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 213
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_8a
    .catch Lorg/eclipse/jgit/transport/FtpChannel$FtpException; {:try_start_6 .. :try_end_8a} :catch_8b

    goto :goto_2e

    :catch_8b
    move-exception v0

    .line 219
    new-instance v2, Lorg/eclipse/jgit/errors/TransportException;

    .line 220
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->cannotListPackPath:Ljava/lang/String;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    .line 221
    iget-object v5, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->objectsPath:Ljava/lang/String;

    aput-object v5, v4, v1

    const/4 v1, 0x1

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FtpChannel$FtpException;->getMessage()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v1

    .line 220
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 219
    invoke-direct {v2, v1, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method getURI()Lorg/eclipse/jgit/transport/URIish;
    .registers 3

    .line 175
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->this$0:Lorg/eclipse/jgit/transport/TransportSftp;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/TransportSftp;->uri:Lorg/eclipse/jgit/transport/URIish;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->objectsPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/URIish;->setPath(Ljava/lang/String;)Lorg/eclipse/jgit/transport/URIish;

    move-result-object v0

    return-object v0
.end method

.method open(Ljava/lang/String;)Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 230
    :try_start_0
    new-instance v0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    invoke-interface {v1, p1}, Lorg/eclipse/jgit/transport/FtpChannel;->get(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;-><init>(Ljava/io/InputStream;)V
    :try_end_b
    .catch Lorg/eclipse/jgit/transport/FtpChannel$FtpException; {:try_start_0 .. :try_end_b} :catch_c

    return-object v0

    :catch_c
    move-exception v0

    .line 232
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FtpChannel$FtpException;->getStatus()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1a

    .line 233
    new-instance v0, Ljava/io/FileNotFoundException;

    invoke-direct {v0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 235
    :cond_1a
    new-instance v1, Lorg/eclipse/jgit/errors/TransportException;

    .line 236
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->cannotGetObjectsPath:Ljava/lang/String;

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    iget-object v6, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->objectsPath:Ljava/lang/String;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    aput-object p1, v4, v5

    .line 237
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FtpChannel$FtpException;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v4, v2

    .line 235
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method openAlternate(Ljava/lang/String;)Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 190
    new-instance v0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->this$0:Lorg/eclipse/jgit/transport/TransportSftp;

    invoke-direct {v0, v1, p0, p1}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;-><init>(Lorg/eclipse/jgit/transport/TransportSftp;Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;Ljava/lang/String;)V

    return-object v0
.end method

.method readAdvertisedRefs()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 354
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 355
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->readPackedRefs(Ljava/util/Map;)V

    const-string v1, "../HEAD"

    const-string v2, "HEAD"

    .line 356
    invoke-direct {p0, v0, v1, v2}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->readRef(Ljava/util/TreeMap;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    const-string v1, "../refs"

    const-string v2, "refs/"

    .line 357
    invoke-direct {p0, v0, v1, v2}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->readLooseRefs(Ljava/util/TreeMap;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method writeFile(Ljava/lang/String;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/String;)Ljava/io/OutputStream;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p2, 0x2

    .line 275
    :try_start_1
    iget-object p3, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    invoke-interface {p3, p1}, Lorg/eclipse/jgit/transport/FtpChannel;->put(Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_7
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_7} :catch_13
    .catch Lorg/eclipse/jgit/transport/FtpChannel$FtpException; {:try_start_1 .. :try_end_7} :catch_8

    return-object p1

    :catch_8
    move-exception p3

    .line 279
    invoke-virtual {p3}, Lorg/eclipse/jgit/transport/FtpChannel$FtpException;->getStatus()I

    move-result v0

    if-ne v0, p2, :cond_17

    .line 280
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->mkdir_p(Ljava/lang/String;)V

    goto :goto_16

    .line 277
    :catch_13
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->mkdir_p(Ljava/lang/String;)V

    :goto_16
    const/4 p3, 0x0

    :cond_17
    if-nez p3, :cond_21

    .line 287
    :try_start_19
    iget-object p3, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    invoke-interface {p3, p1}, Lorg/eclipse/jgit/transport/FtpChannel;->put(Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_1f} :catch_20

    return-object p1

    :catch_20
    move-exception p3

    .line 292
    :cond_21
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    .line 293
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotWriteObjectsPath:Ljava/lang/String;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 294
    iget-object v4, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->objectsPath:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    aput-object p1, v2, v3

    invoke-virtual {p3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, p2

    .line 293
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 292
    invoke-direct {v0, p1, p3}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method writeFile(Ljava/lang/String;[B)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 300
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".lock"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 302
    :try_start_13
    invoke-super {p0, v0, p2}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->writeFile(Ljava/lang/String;[B)V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_16} :catch_3f

    .line 304
    :try_start_16
    iget-object p2, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    invoke-interface {p2, v0, p1}, Lorg/eclipse/jgit/transport/FtpChannel;->rename(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_1b} :catch_1c

    return-void

    :catch_1c
    move-exception p2

    .line 306
    :try_start_1d
    new-instance v1, Lorg/eclipse/jgit/errors/TransportException;

    .line 307
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotWriteObjectsPath:Ljava/lang/String;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->objectsPath:Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const/4 v4, 0x1

    aput-object p1, v3, v4

    .line 308
    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x2

    aput-object p1, v3, v4

    .line 306
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_3f
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_3f} :catch_3f

    :catch_3f
    move-exception p1

    .line 312
    :try_start_40
    iget-object p2, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->ftp:Lorg/eclipse/jgit/transport/FtpChannel;

    invoke-interface {p2, v0}, Lorg/eclipse/jgit/transport/FtpChannel;->rm(Ljava/lang/String;)V
    :try_end_45
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_45} :catch_45

    .line 317
    :catch_45
    throw p1
.end method

###### Class org.eclipse.jgit.transport.TransportSftp$SftpObjectDB$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.TransportSftp$SftpObjectDB$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lorg/eclipse/jgit/transport/FtpChannel$DirEntry;

    invoke-interface {p1}, Lorg/eclipse/jgit/transport/FtpChannel$DirEntry;->getFilename()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.transport.TransportSftp$SftpObjectDB$$ExternalSyntheticLambda1 (org.eclipse.jgit.transport.TransportSftp$SftpObjectDB$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Ljava/util/HashMap;


# direct methods
.method public synthetic constructor <init>(Ljava/util/HashMap;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB$$ExternalSyntheticLambda1;->f$0:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB$$ExternalSyntheticLambda1;->f$0:Ljava/util/HashMap;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/String;

    invoke-static {v0, p1, p2}, Lorg/eclipse/jgit/transport/TransportSftp$SftpObjectDB;->lambda$1(Ljava/util/HashMap;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method
