###### Class org.eclipse.jgit.transport.TransportAmazonS3 (org.eclipse.jgit.transport.TransportAmazonS3)
.class public Lorg/eclipse/jgit/transport/TransportAmazonS3;
.super Lorg/eclipse/jgit/transport/HttpTransport;
.source "TransportAmazonS3.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/WalkTransport;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;
    }
.end annotation


# static fields
.field static final PROTO_S3:Lorg/eclipse/jgit/transport/TransportProtocol;

.field static final S3_SCHEME:Ljava/lang/String; = "amazon-s3"


# instance fields
.field final bucket:Ljava/lang/String;

.field private final keyPrefix:Ljava/lang/String;

.field final s3:Lorg/eclipse/jgit/transport/AmazonS3;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 72
    new-instance v0, Lorg/eclipse/jgit/transport/TransportAmazonS3$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/TransportAmazonS3$1;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->PROTO_S3:Lorg/eclipse/jgit/transport/TransportProtocol;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;
        }
    .end annotation

    .line 122
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/HttpTransport;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V

    .line 124
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/TransportAmazonS3;->loadProperties()Ljava/util/Properties;

    move-result-object v0

    .line 125
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object p1

    const-string v1, "tmpdir"

    .line 126
    invoke-virtual {v0, v1}, Ljava/util/Properties;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1c

    if-eqz p1, :cond_1c

    .line 127
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    :cond_1c
    new-instance p1, Lorg/eclipse/jgit/transport/AmazonS3;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/transport/AmazonS3;-><init>(Ljava/util/Properties;)V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->s3:Lorg/eclipse/jgit/transport/AmazonS3;

    .line 130
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->bucket:Ljava/lang/String;

    .line 132
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object p1

    const-string p2, "/"

    .line 133
    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3a

    .line 134
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 135
    :cond_3a
    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4a

    .line 136
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    sub-int/2addr p2, v1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 137
    :cond_4a
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->keyPrefix:Ljava/lang/String;

    return-void
.end method

.method private loadProperties()Ljava/util/Properties;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;
        }
    .end annotation

    .line 141
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 142
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 143
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_24

    .line 144
    invoke-static {v0}, Lorg/eclipse/jgit/transport/TransportAmazonS3;->loadPropertiesFile(Ljava/io/File;)Ljava/util/Properties;

    move-result-object v0

    return-object v0

    .line 147
    :cond_24
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/FS;->userHome()Ljava/io/File;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 148
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_44

    .line 149
    invoke-static {v0}, Lorg/eclipse/jgit/transport/TransportAmazonS3;->loadPropertiesFile(Ljava/io/File;)Ljava/util/Properties;

    move-result-object v0

    return-object v0

    .line 151
    :cond_44
    new-instance v1, Ljava/util/Properties;

    invoke-direct {v1}, Ljava/util/Properties;-><init>()V

    .line 152
    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object v2

    .line 153
    iget-object v3, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/URIish;->getPass()Ljava/lang/String;

    move-result-object v3

    if-eqz v2, :cond_64

    if-eqz v3, :cond_64

    const-string v0, "accesskey"

    .line 155
    invoke-virtual {v1, v0, v2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "secretkey"

    .line 156
    invoke-virtual {v1, v0, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    return-object v1

    .line 158
    :cond_64
    new-instance v1, Lorg/eclipse/jgit/errors/NotSupportedException;

    .line 159
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotReadFile:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    .line 158
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/errors/NotSupportedException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static loadPropertiesFile(Ljava/io/File;)Ljava/util/Properties;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;
        }
    .end annotation

    .line 166
    :try_start_0
    invoke-static {p0}, Lorg/eclipse/jgit/transport/AmazonS3;->properties(Ljava/io/File;)Ljava/util/Properties;

    move-result-object p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception v0

    .line 168
    new-instance v1, Lorg/eclipse/jgit/errors/NotSupportedException;

    .line 169
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotReadFile:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p0, v3, v4

    .line 168
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Lorg/eclipse/jgit/errors/NotSupportedException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method public openFetch()Lorg/eclipse/jgit/transport/FetchConnection;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 176
    new-instance v0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->bucket:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->keyPrefix:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "/objects"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, p0, v1, v2}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;-><init>(Lorg/eclipse/jgit/transport/TransportAmazonS3;Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    new-instance v1, Lorg/eclipse/jgit/transport/WalkFetchConnection;

    invoke-direct {v1, p0, v0}, Lorg/eclipse/jgit/transport/WalkFetchConnection;-><init>(Lorg/eclipse/jgit/transport/WalkTransport;Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;)V

    .line 178
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->readAdvertisedRefs()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/transport/WalkFetchConnection;->available(Ljava/util/Map;)V

    return-object v1
.end method

.method public openPush()Lorg/eclipse/jgit/transport/PushConnection;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 185
    new-instance v0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->bucket:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->keyPrefix:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "/objects"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, p0, v1, v2}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;-><init>(Lorg/eclipse/jgit/transport/TransportAmazonS3;Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    new-instance v1, Lorg/eclipse/jgit/transport/WalkPushConnection;

    invoke-direct {v1, p0, v0}, Lorg/eclipse/jgit/transport/WalkPushConnection;-><init>(Lorg/eclipse/jgit/transport/WalkTransport;Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;)V

    .line 187
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->readAdvertisedRefs()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/transport/WalkPushConnection;->available(Ljava/util/Map;)V

    return-object v1
.end method

###### Class org.eclipse.jgit.transport.TransportAmazonS3.AnonymousClass1 (org.eclipse.jgit.transport.TransportAmazonS3$1)
.class Lorg/eclipse/jgit/transport/TransportAmazonS3$1;
.super Lorg/eclipse/jgit/transport/TransportProtocol;
.source "TransportAmazonS3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportAmazonS3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 72
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/TransportProtocol;-><init>()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    const-string v0, "Amazon S3"

    return-object v0
.end method

.method public getOptionalFields()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;",
            ">;"
        }
    .end annotation

    .line 91
    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PASS:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    invoke-static {v0}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getRequiredFields()Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;",
            ">;"
        }
    .end annotation

    .line 85
    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->USER:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 86
    sget-object v1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->HOST:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    sget-object v2, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PATH:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    .line 85
    invoke-static {v0, v1, v2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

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

    const-string v0, "amazon-s3"

    .line 80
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

    .line 97
    new-instance p3, Lorg/eclipse/jgit/transport/TransportAmazonS3;

    invoke-direct {p3, p2, p1}, Lorg/eclipse/jgit/transport/TransportAmazonS3;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V

    return-object p3
.end method

###### Class org.eclipse.jgit.transport.TransportAmazonS3.DatabaseS3 (org.eclipse.jgit.transport.TransportAmazonS3$DatabaseS3)
.class Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;
.super Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;
.source "TransportAmazonS3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransportAmazonS3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DatabaseS3"
.end annotation


# instance fields
.field private final bucketName:Ljava/lang/String;

.field private final objectsKey:Ljava/lang/String;

.field final synthetic this$0:Lorg/eclipse/jgit/transport/TransportAmazonS3;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransportAmazonS3;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 202
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->this$0:Lorg/eclipse/jgit/transport/TransportAmazonS3;

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;-><init>()V

    .line 203
    iput-object p2, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->bucketName:Ljava/lang/String;

    .line 204
    iput-object p3, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->objectsKey:Ljava/lang/String;

    return-void
.end method

.method private loose(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref$Storage;
    .registers 3

    if-eqz p1, :cond_d

    .line 349
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object p1

    sget-object v0, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    if-ne p1, v0, :cond_d

    .line 350
    sget-object p1, Lorg/eclipse/jgit/lib/Ref$Storage;->LOOSE_PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    return-object p1

    .line 351
    :cond_d
    sget-object p1, Lorg/eclipse/jgit/lib/Ref$Storage;->LOOSE:Lorg/eclipse/jgit/lib/Ref$Storage;

    return-object p1
.end method

.method private readLooseRefs(Ljava/util/TreeMap;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/TreeMap<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 300
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->this$0:Lorg/eclipse/jgit/transport/TransportAmazonS3;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->s3:Lorg/eclipse/jgit/transport/AmazonS3;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->this$0:Lorg/eclipse/jgit/transport/TransportAmazonS3;

    iget-object v1, v1, Lorg/eclipse/jgit/transport/TransportAmazonS3;->bucket:Ljava/lang/String;

    const-string v2, "../refs"

    invoke-direct {p0, v2}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->resolveKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/transport/AmazonS3;->list(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1d

    return-void

    :cond_1d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 302
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "refs/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->readRef(Ljava/util/TreeMap;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;
    :try_end_35
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_35} :catch_36

    goto :goto_16

    :catch_36
    move-exception p1

    .line 304
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->getURI()Lorg/eclipse/jgit/transport/URIish;

    move-result-object v1

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotListRefs:Ljava/lang/String;

    invoke-direct {v0, v1, v2, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private readRef(Ljava/util/TreeMap;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/TreeMap<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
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

    .line 311
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "../"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 313
    :try_start_12
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->openReader(Ljava/lang/String;)Ljava/io/BufferedReader;

    move-result-object v4
    :try_end_16
    .catchall {:try_start_12 .. :try_end_16} :catchall_b0

    .line 314
    :try_start_16
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5
    :try_end_1a
    .catchall {:try_start_16 .. :try_end_1a} :catchall_a4

    if-eqz v4, :cond_1f

    .line 315
    :try_start_1c
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_b0

    :cond_1f
    if-eqz v5, :cond_8c

    const-string v0, "ref: "

    .line 326
    invoke-virtual {v5, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_50

    const/4 v0, 0x5

    .line 327
    invoke-virtual {v5, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 328
    invoke-virtual {p1, v0}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    if-nez v1, :cond_3a

    .line 330
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->readRef(Ljava/util/TreeMap;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    :cond_3a
    if-nez v1, :cond_43

    .line 332
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v2, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {v1, v2, v0, v3}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 333
    :cond_43
    new-instance v0, Lorg/eclipse/jgit/lib/SymbolicRef;

    invoke-direct {v0, p2, v1}, Lorg/eclipse/jgit/lib/SymbolicRef;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;)V

    .line 334
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 338
    :cond_50
    invoke-static {v5}, Lorg/eclipse/jgit/lib/ObjectId;->isId(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_71

    .line 339
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    invoke-virtual {p1, p2}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->loose(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v1

    .line 340
    invoke-static {v5}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    .line 339
    invoke-direct {v0, v1, p2, v2}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 341
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 345
    :cond_71
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->getURI()Lorg/eclipse/jgit/transport/URIish;

    move-result-object v0

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->transportExceptionBadRef:Ljava/lang/String;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p2, v4, v1

    aput-object v5, v4, v2

    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, v0, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p1

    .line 324
    :cond_8c
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->getURI()Lorg/eclipse/jgit/transport/URIish;

    move-result-object v0

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->transportExceptionEmptyRef:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p2, v2, v1

    invoke-static {v3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, v0, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p1

    :catchall_a4
    move-exception p1

    if-eqz v4, :cond_aa

    .line 315
    :try_start_a7
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    :cond_aa
    throw p1
    :try_end_ab
    .catchall {:try_start_a7 .. :try_end_ab} :catchall_ab

    :catchall_ab
    move-exception p2

    move-object v6, p2

    move-object p2, p1

    move-object p1, v6

    goto :goto_b2

    :catchall_b0
    move-exception p1

    move-object p2, v3

    :goto_b2
    if-eqz p2, :cond_ba

    if-eq p2, p1, :cond_b9

    :try_start_b6
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b9
    move-object p1, p2

    :cond_ba
    throw p1
    :try_end_bb
    .catch Ljava/io/FileNotFoundException; {:try_start_b6 .. :try_end_bb} :catch_d4
    .catch Ljava/io/IOException; {:try_start_b6 .. :try_end_bb} :catch_bb

    :catch_bb
    move-exception p1

    .line 319
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->getURI()Lorg/eclipse/jgit/transport/URIish;

    move-result-object v3

    .line 320
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->transportExceptionReadRef:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v1

    .line 319
    invoke-static {v4, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v3, v0, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_d4
    return-object v3
.end method

.method private resolveKey(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-string v0, "/"

    .line 208
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_13

    .line 209
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 210
    :cond_13
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->objectsKey:Ljava/lang/String;

    :goto_15
    const-string v3, "../"

    .line 211
    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_33

    .line 215
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_33
    const/16 v3, 0x2f

    .line 212
    invoke-virtual {v1, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x3

    .line 213
    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_15
.end method


# virtual methods
.method close()V
    .registers 1

    return-void
.end method

.method deleteFile(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 274
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->this$0:Lorg/eclipse/jgit/transport/TransportAmazonS3;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->s3:Lorg/eclipse/jgit/transport/AmazonS3;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->this$0:Lorg/eclipse/jgit/transport/TransportAmazonS3;

    iget-object v1, v1, Lorg/eclipse/jgit/transport/TransportAmazonS3;->bucket:Ljava/lang/String;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->resolveKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/eclipse/jgit/transport/AmazonS3;->delete(Ljava/lang/String;Ljava/lang/String;)V

    return-void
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

    .line 230
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->readAlternates(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v0
    :try_end_6
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    :catch_7
    const/4 v0, 0x0

    return-object v0
.end method

.method getPackNames()Ljava/util/Collection;
    .registers 8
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

    .line 247
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->this$0:Lorg/eclipse/jgit/transport/TransportAmazonS3;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->s3:Lorg/eclipse/jgit/transport/AmazonS3;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->this$0:Lorg/eclipse/jgit/transport/TransportAmazonS3;

    iget-object v1, v1, Lorg/eclipse/jgit/transport/TransportAmazonS3;->bucket:Ljava/lang/String;

    const-string v2, "pack"

    invoke-direct {p0, v2}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->resolveKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/transport/AmazonS3;->list(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 248
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 249
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 251
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 252
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_23
    :goto_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_2a

    return-object v2

    :cond_2a
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "pack-"

    .line 253
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_23

    const-string v4, ".pack"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_41

    goto :goto_23

    .line 256
    :cond_41
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x5

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, ".idx"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 257
    invoke-virtual {v1, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_23

    .line 258
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_23
.end method

.method getURI()Lorg/eclipse/jgit/transport/URIish;
    .registers 4

    .line 220
    new-instance v0, Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/URIish;-><init>()V

    const-string v1, "amazon-s3"

    .line 221
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/URIish;->setScheme(Ljava/lang/String;)Lorg/eclipse/jgit/transport/URIish;

    move-result-object v0

    .line 222
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->bucketName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/URIish;->setHost(Ljava/lang/String;)Lorg/eclipse/jgit/transport/URIish;

    move-result-object v0

    .line 223
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->objectsKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/URIish;->setPath(Ljava/lang/String;)Lorg/eclipse/jgit/transport/URIish;

    move-result-object v0

    return-object v0
.end method

.method open(Ljava/lang/String;)Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 265
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->this$0:Lorg/eclipse/jgit/transport/TransportAmazonS3;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->s3:Lorg/eclipse/jgit/transport/AmazonS3;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->this$0:Lorg/eclipse/jgit/transport/TransportAmazonS3;

    iget-object v1, v1, Lorg/eclipse/jgit/transport/TransportAmazonS3;->bucket:Ljava/lang/String;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->resolveKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/eclipse/jgit/transport/AmazonS3;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/net/URLConnection;

    move-result-object p1

    .line 266
    invoke-virtual {p1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 267
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->this$0:Lorg/eclipse/jgit/transport/TransportAmazonS3;

    iget-object v1, v1, Lorg/eclipse/jgit/transport/TransportAmazonS3;->s3:Lorg/eclipse/jgit/transport/AmazonS3;

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/transport/AmazonS3;->decrypt(Ljava/net/URLConnection;)Ljava/io/InputStream;

    move-result-object v1

    .line 268
    invoke-virtual {p1}, Ljava/net/URLConnection;->getContentLength()I

    move-result p1

    .line 269
    new-instance v2, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;

    if-ne v0, v1, :cond_25

    goto :goto_26

    :cond_25
    const/4 p1, -0x1

    :goto_26
    int-to-long v3, p1

    invoke-direct {v2, v1, v3, v4}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;-><init>(Ljava/io/InputStream;J)V

    return-object v2
.end method

.method openAlternate(Ljava/lang/String;)Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 240
    new-instance v0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->this$0:Lorg/eclipse/jgit/transport/TransportAmazonS3;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->bucketName:Ljava/lang/String;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->resolveKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, v2, p1}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;-><init>(Lorg/eclipse/jgit/transport/TransportAmazonS3;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method readAdvertisedRefs()Ljava/util/Map;
    .registers 3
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

    .line 290
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 291
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->readPackedRefs(Ljava/util/Map;)V

    .line 292
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->readLooseRefs(Ljava/util/TreeMap;)V

    const-string v1, "HEAD"

    .line 293
    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->readRef(Ljava/util/TreeMap;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    return-object v0
.end method

.method writeFile(Ljava/lang/String;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/String;)Ljava/io/OutputStream;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 281
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->this$0:Lorg/eclipse/jgit/transport/TransportAmazonS3;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->s3:Lorg/eclipse/jgit/transport/AmazonS3;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->this$0:Lorg/eclipse/jgit/transport/TransportAmazonS3;

    iget-object v1, v1, Lorg/eclipse/jgit/transport/TransportAmazonS3;->bucket:Ljava/lang/String;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->resolveKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1, p2, p3}, Lorg/eclipse/jgit/transport/AmazonS3;->beginPut(Ljava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1

    return-object p1
.end method

.method writeFile(Ljava/lang/String;[B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 286
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->this$0:Lorg/eclipse/jgit/transport/TransportAmazonS3;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/TransportAmazonS3;->s3:Lorg/eclipse/jgit/transport/AmazonS3;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->this$0:Lorg/eclipse/jgit/transport/TransportAmazonS3;

    iget-object v1, v1, Lorg/eclipse/jgit/transport/TransportAmazonS3;->bucket:Ljava/lang/String;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransportAmazonS3$DatabaseS3;->resolveKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1, p2}, Lorg/eclipse/jgit/transport/AmazonS3;->put(Ljava/lang/String;Ljava/lang/String;[B)V

    return-void
.end method
