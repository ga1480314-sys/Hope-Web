###### Class org.apache.tools.ant.types.resources.URLResource (org.apache.tools.ant.types.resources.URLResource)
.class public Lorg/apache/tools/ant/types/resources/URLResource;
.super Lorg/apache/tools/ant/types/Resource;
.source "URLResource.java"

# interfaces
.implements Lorg/apache/tools/ant/types/resources/URLProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/types/resources/URLResource$ConnectionUser;
    }
.end annotation


# static fields
.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

.field private static final NULL_URL:I


# instance fields
.field private baseURL:Ljava/net/URL;

.field private conn:Ljava/net/URLConnection;

.field private relPath:Ljava/lang/String;

.field private url:Ljava/net/URL;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 41
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/types/resources/URLResource;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    const-string v0, "null URL"

    .line 43
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/types/Resource;->getMagicNumber([B)I

    move-result v0

    sput v0, Lorg/apache/tools/ant/types/resources/URLResource;->NULL_URL:I

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 53
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Resource;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .registers 2

    .line 76
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Resource;-><init>()V

    .line 77
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/URLResource;->setFile(Ljava/io/File;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 86
    invoke-static {p1}, Lorg/apache/tools/ant/types/resources/URLResource;->newURL(Ljava/lang/String;)Ljava/net/URL;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/resources/URLResource;-><init>(Ljava/net/URL;)V

    return-void
.end method

.method public constructor <init>(Ljava/net/URL;)V
    .registers 2

    .line 60
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Resource;-><init>()V

    .line 61
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/URLResource;->setURL(Ljava/net/URL;)V

    return-void
.end method

.method public constructor <init>(Lorg/apache/tools/ant/types/resources/URLProvider;)V
    .registers 2

    .line 68
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Resource;-><init>()V

    .line 69
    invoke-interface {p1}, Lorg/apache/tools/ant/types/resources/URLProvider;->getURL()Ljava/net/URL;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/URLResource;->setURL(Ljava/net/URL;)V

    return-void
.end method

.method private declared-synchronized close()V
    .registers 3

    monitor-enter p0

    const/4 v0, 0x0

    .line 419
    :try_start_2
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/URLResource;->conn:Ljava/net/URLConnection;

    invoke-static {v1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/net/URLConnection;)V
    :try_end_7
    .catchall {:try_start_2 .. :try_end_7} :catchall_b

    .line 421
    :try_start_7
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->conn:Ljava/net/URLConnection;
    :try_end_9
    .catchall {:try_start_7 .. :try_end_9} :catchall_f

    .line 423
    monitor-exit p0

    return-void

    :catchall_b
    move-exception v1

    .line 421
    :try_start_c
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->conn:Ljava/net/URLConnection;

    .line 422
    throw v1
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_f

    :catchall_f
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized isExists(Z)Z
    .registers 6

    monitor-enter p0

    .line 228
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getURL()Ljava/net/URL;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_60

    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 229
    monitor-exit p0

    return v1

    :cond_a
    const/4 v0, 0x3

    .line 232
    :try_start_b
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/URLResource;->connect(I)V

    .line 233
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->conn:Ljava/net/URLConnection;

    instance-of v2, v0, Ljava/net/HttpURLConnection;

    const/4 v3, 0x1

    if-eqz v2, :cond_27

    .line 234
    check-cast v0, Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_1b} :catch_59
    .catchall {:try_start_b .. :try_end_1b} :catchall_52

    const/16 v2, 0x190

    if-ge v0, v2, :cond_20

    move v1, v3

    :cond_20
    if-eqz p1, :cond_25

    .line 251
    :try_start_22
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->close()V
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_60

    .line 236
    :cond_25
    monitor-exit p0

    return v1

    .line 237
    :cond_27
    :try_start_27
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->url:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ftp"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_33} :catch_59
    .catchall {:try_start_27 .. :try_end_33} :catchall_52

    if-eqz v0, :cond_4b

    .line 241
    :try_start_35
    iget-object p1, p0, Lorg/apache/tools/ant/types/resources/URLResource;->conn:Ljava/net/URLConnection;

    invoke-virtual {p1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1
    :try_end_3b
    .catchall {:try_start_35 .. :try_end_3b} :catchall_40

    .line 243
    :try_start_3b
    invoke-static {p1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    move p1, v3

    goto :goto_4b

    :catchall_40
    move-exception p1

    const/4 v0, 0x0

    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    .line 244
    throw p1
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_46} :catch_49
    .catchall {:try_start_3b .. :try_end_46} :catchall_46

    :catchall_46
    move-exception v0

    move p1, v3

    goto :goto_53

    :catch_49
    move p1, v3

    goto :goto_59

    :cond_4b
    :goto_4b
    if-eqz p1, :cond_50

    .line 251
    :try_start_4d
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->close()V
    :try_end_50
    .catchall {:try_start_4d .. :try_end_50} :catchall_60

    .line 246
    :cond_50
    monitor-exit p0

    return v3

    :catchall_52
    move-exception v0

    :goto_53
    if-eqz p1, :cond_58

    .line 251
    :try_start_55
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->close()V

    .line 253
    :cond_58
    throw v0

    :catch_59
    :goto_59
    if-eqz p1, :cond_5e

    .line 251
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->close()V
    :try_end_5e
    .catchall {:try_start_55 .. :try_end_5e} :catchall_60

    .line 248
    :cond_5e
    monitor-exit p0

    return v1

    :catchall_60
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private static newURL(Ljava/lang/String;)Ljava/net/URL;
    .registers 2

    .line 427
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_5} :catch_6

    return-object v0

    :catch_6
    move-exception p0

    .line 429
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private withConnection(Lorg/apache/tools/ant/types/resources/URLResource$ConnectionUser;J)J
    .registers 6

    .line 439
    :try_start_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->conn:Ljava/net/URLConnection;

    if-eqz v0, :cond_9

    .line 440
    invoke-interface {p1, v0}, Lorg/apache/tools/ant/types/resources/URLResource$ConnectionUser;->useConnection(Ljava/net/URLConnection;)J

    move-result-wide p1
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_1b

    return-wide p1

    .line 443
    :cond_9
    :try_start_9
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->connect()V

    .line 444
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->conn:Ljava/net/URLConnection;

    invoke-interface {p1, v0}, Lorg/apache/tools/ant/types/resources/URLResource$ConnectionUser;->useConnection(Ljava/net/URLConnection;)J

    move-result-wide v0
    :try_end_12
    .catchall {:try_start_9 .. :try_end_12} :catchall_16

    .line 446
    :try_start_12
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->close()V

    return-wide v0

    :catchall_16
    move-exception p1

    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->close()V

    .line 447
    throw p1
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_1b} :catch_1b

    :catch_1b
    return-wide p2
.end method


# virtual methods
.method protected connect()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 376
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/URLResource;->connect(I)V

    return-void
.end method

.method protected declared-synchronized connect(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 388
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getURL()Ljava/net/URL;

    move-result-object v0

    if-eqz v0, :cond_23

    .line 392
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/URLResource;->conn:Ljava/net/URLConnection;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_2b

    if-nez v1, :cond_21

    .line 394
    :try_start_b
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->conn:Ljava/net/URLConnection;

    .line 395
    invoke-virtual {v0}, Ljava/net/URLConnection;->connect()V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_14} :catch_15
    .catchall {:try_start_b .. :try_end_14} :catchall_2b

    goto :goto_21

    :catch_15
    move-exception v0

    .line 397
    :try_start_16
    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, p1}, Lorg/apache/tools/ant/types/resources/URLResource;->log(Ljava/lang/String;I)V

    const/4 p1, 0x0

    .line 398
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/URLResource;->conn:Ljava/net/URLConnection;

    .line 399
    throw v0
    :try_end_21
    .catchall {:try_start_16 .. :try_end_21} :catchall_2b

    .line 402
    :cond_21
    :goto_21
    monitor-exit p0

    return-void

    .line 390
    :cond_23
    :try_start_23
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "URL not set"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_2b

    :catchall_2b
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized equals(Ljava/lang/Object;)Z
    .registers 6

    monitor-enter p0

    const/4 v0, 0x1

    if-ne p0, p1, :cond_6

    .line 305
    monitor-exit p0

    return v0

    .line 307
    :cond_6
    :try_start_6
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->isReference()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 308
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getRef()Lorg/apache/tools/ant/types/resources/URLResource;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/URLResource;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_14
    .catchall {:try_start_6 .. :try_end_14} :catchall_45

    monitor-exit p0

    return p1

    :cond_16
    const/4 v1, 0x0

    if-eqz p1, :cond_43

    .line 310
    :try_start_19
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_24

    goto :goto_43

    .line 313
    :cond_24
    check-cast p1, Lorg/apache/tools/ant/types/resources/URLResource;

    .line 314
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getURL()Ljava/net/URL;

    move-result-object v2

    if-nez v2, :cond_35

    .line 315
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/resources/URLResource;->getURL()Ljava/net/URL;

    move-result-object p1

    if-nez p1, :cond_33

    goto :goto_41

    :cond_33
    move v0, v1

    goto :goto_41

    .line 316
    :cond_35
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getURL()Ljava/net/URL;

    move-result-object v0

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/resources/URLResource;->getURL()Ljava/net/URL;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/net/URL;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_41
    .catchall {:try_start_19 .. :try_end_41} :catchall_45

    .line 314
    :goto_41
    monitor-exit p0

    return v0

    .line 311
    :cond_43
    :goto_43
    monitor-exit p0

    return v1

    :catchall_45
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getInputStream()Ljava/io/InputStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 339
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 340
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getRef()Lorg/apache/tools/ant/types/resources/URLResource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/URLResource;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_23

    monitor-exit p0

    return-object v0

    .line 342
    :cond_11
    :try_start_11
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->connect()V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_23

    const/4 v0, 0x0

    .line 344
    :try_start_15
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/URLResource;->conn:Ljava/net/URLConnection;

    invoke-virtual {v1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_1b
    .catchall {:try_start_15 .. :try_end_1b} :catchall_1f

    .line 346
    :try_start_1b
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->conn:Ljava/net/URLConnection;
    :try_end_1d
    .catchall {:try_start_1b .. :try_end_1d} :catchall_23

    .line 344
    monitor-exit p0

    return-object v1

    :catchall_1f
    move-exception v1

    .line 346
    :try_start_20
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->conn:Ljava/net/URLConnection;

    .line 347
    throw v1
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_23

    :catchall_23
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getLastModified()J
    .registers 4

    monitor-enter p0

    .line 264
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 265
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getRef()Lorg/apache/tools/ant/types/resources/URLResource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/URLResource;->getLastModified()J

    move-result-wide v0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_27

    monitor-exit p0

    return-wide v0

    :cond_11
    const/4 v0, 0x0

    .line 267
    :try_start_12
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/types/resources/URLResource;->isExists(Z)Z

    move-result v0
    :try_end_16
    .catchall {:try_start_12 .. :try_end_16} :catchall_27

    const-wide/16 v1, 0x0

    if-nez v0, :cond_1c

    .line 268
    monitor-exit p0

    return-wide v1

    .line 270
    :cond_1c
    :try_start_1c
    new-instance v0, Lorg/apache/tools/ant/types/resources/URLResource$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/types/resources/URLResource$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/ant/types/resources/URLResource;)V

    invoke-direct {p0, v0, v1, v2}, Lorg/apache/tools/ant/types/resources/URLResource;->withConnection(Lorg/apache/tools/ant/types/resources/URLResource$ConnectionUser;J)J

    move-result-wide v0
    :try_end_25
    .catchall {:try_start_1c .. :try_end_25} :catchall_27

    monitor-exit p0

    return-wide v0

    :catchall_27
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getName()Ljava/lang/String;
    .registers 3

    monitor-enter p0

    .line 182
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 183
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getRef()Lorg/apache/tools/ant/types/resources/URLResource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/URLResource;->getName()Ljava/lang/String;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_27

    monitor-exit p0

    return-object v0

    .line 185
    :cond_11
    :try_start_11
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getURL()Ljava/net/URL;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URL;->getFile()Ljava/lang/String;

    move-result-object v0

    .line 186
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_20

    goto :goto_25

    :cond_20
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0
    :try_end_25
    .catchall {:try_start_11 .. :try_end_25} :catchall_27

    :goto_25
    monitor-exit p0

    return-object v0

    :catchall_27
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getOutputStream()Ljava/io/OutputStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 360
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 361
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getRef()Lorg/apache/tools/ant/types/resources/URLResource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/URLResource;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_23

    monitor-exit p0

    return-object v0

    .line 363
    :cond_11
    :try_start_11
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->connect()V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_23

    const/4 v0, 0x0

    .line 365
    :try_start_15
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/URLResource;->conn:Ljava/net/URLConnection;

    invoke-virtual {v1}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1
    :try_end_1b
    .catchall {:try_start_15 .. :try_end_1b} :catchall_1f

    .line 367
    :try_start_1b
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->conn:Ljava/net/URLConnection;
    :try_end_1d
    .catchall {:try_start_1b .. :try_end_1d} :catchall_23

    .line 365
    monitor-exit p0

    return-object v1

    :catchall_1f
    move-exception v1

    .line 367
    :try_start_20
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->conn:Ljava/net/URLConnection;

    .line 368
    throw v1
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_23

    :catchall_23
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected bridge synthetic getRef()Lorg/apache/tools/ant/types/Resource;
    .registers 2

    .line 40
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getRef()Lorg/apache/tools/ant/types/resources/URLResource;

    move-result-object v0

    return-object v0
.end method

.method protected getRef()Lorg/apache/tools/ant/types/resources/URLResource;
    .registers 2

    .line 406
    const-class v0, Lorg/apache/tools/ant/types/resources/URLResource;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/URLResource;->getCheckedRef(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/URLResource;

    return-object v0
.end method

.method public declared-synchronized getSize()J
    .registers 4

    monitor-enter p0

    .line 289
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 290
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getRef()Lorg/apache/tools/ant/types/resources/URLResource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/URLResource;->getSize()J

    move-result-wide v0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_29

    monitor-exit p0

    return-wide v0

    :cond_11
    const/4 v0, 0x0

    .line 292
    :try_start_12
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/types/resources/URLResource;->isExists(Z)Z

    move-result v0
    :try_end_16
    .catchall {:try_start_12 .. :try_end_16} :catchall_29

    if-nez v0, :cond_1c

    .line 293
    monitor-exit p0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 295
    :cond_1c
    :try_start_1c
    new-instance v0, Lorg/apache/tools/ant/types/resources/URLResource$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/types/resources/URLResource$$ExternalSyntheticLambda1;-><init>(Lorg/apache/tools/ant/types/resources/URLResource;)V

    const-wide/16 v1, -0x1

    invoke-direct {p0, v0, v1, v2}, Lorg/apache/tools/ant/types/resources/URLResource;->withConnection(Lorg/apache/tools/ant/types/resources/URLResource$ConnectionUser;J)J

    move-result-wide v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_29

    monitor-exit p0

    return-wide v0

    :catchall_29
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getURL()Ljava/net/URL;
    .registers 4

    monitor-enter p0

    .line 145
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 146
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getRef()Lorg/apache/tools/ant/types/resources/URLResource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/URLResource;->getURL()Ljava/net/URL;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_3c

    monitor-exit p0

    return-object v0

    .line 148
    :cond_11
    :try_start_11
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->url:Ljava/net/URL;

    if-nez v0, :cond_38

    .line 149
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->baseURL:Ljava/net/URL;

    if-eqz v0, :cond_38

    .line 150
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->relPath:Ljava/lang/String;
    :try_end_1b
    .catchall {:try_start_11 .. :try_end_1b} :catchall_3c

    if-eqz v0, :cond_30

    .line 155
    :try_start_1d
    new-instance v0, Ljava/net/URL;

    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/URLResource;->baseURL:Ljava/net/URL;

    iget-object v2, p0, Lorg/apache/tools/ant/types/resources/URLResource;->relPath:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->url:Ljava/net/URL;
    :try_end_28
    .catch Ljava/net/MalformedURLException; {:try_start_1d .. :try_end_28} :catch_29
    .catchall {:try_start_1d .. :try_end_28} :catchall_3c

    goto :goto_38

    :catch_29
    move-exception v0

    .line 157
    :try_start_2a
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 151
    :cond_30
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "must provide relativePath attribute when using baseURL."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 161
    :cond_38
    :goto_38
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->url:Ljava/net/URL;
    :try_end_3a
    .catchall {:try_start_2a .. :try_end_3a} :catchall_3c

    monitor-exit p0

    return-object v0

    :catchall_3c
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized hashCode()I
    .registers 3

    monitor-enter p0

    .line 324
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 325
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getRef()Lorg/apache/tools/ant/types/resources/URLResource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/URLResource;->hashCode()I

    move-result v0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_27

    monitor-exit p0

    return v0

    .line 327
    :cond_11
    :try_start_11
    sget v0, Lorg/apache/tools/ant/types/resources/URLResource;->MAGIC:I

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getURL()Ljava/net/URL;

    move-result-object v1

    if-nez v1, :cond_1c

    sget v1, Lorg/apache/tools/ant/types/resources/URLResource;->NULL_URL:I

    goto :goto_24

    :cond_1c
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getURL()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URL;->hashCode()I

    move-result v1
    :try_end_24
    .catchall {:try_start_11 .. :try_end_24} :catchall_27

    :goto_24
    mul-int/2addr v0, v1

    monitor-exit p0

    return v0

    :catchall_27
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized isDirectory()Z
    .registers 3

    monitor-enter p0

    .line 278
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 279
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getRef()Lorg/apache/tools/ant/types/resources/URLResource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/URLResource;->isDirectory()Z

    move-result v0

    goto :goto_1a

    .line 280
    :cond_10
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_1c

    .line 278
    :goto_1a
    monitor-exit p0

    return v0

    :catchall_1c
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized isExists()Z
    .registers 2

    monitor-enter p0

    .line 203
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 204
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getRef()Lorg/apache/tools/ant/types/resources/URLResource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/URLResource;->isExists()Z

    move-result v0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_18

    monitor-exit p0

    return v0

    :cond_11
    const/4 v0, 0x0

    .line 206
    :try_start_12
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/types/resources/URLResource;->isExists(Z)Z

    move-result v0
    :try_end_16
    .catchall {:try_start_12 .. :try_end_16} :catchall_18

    monitor-exit p0

    return v0

    :catchall_18
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method synthetic lambda$getLastModified$0$org-apache-tools-ant-types-resources-URLResource(Ljava/net/URLConnection;)J
    .registers 4

    .line 270
    iget-object p1, p0, Lorg/apache/tools/ant/types/resources/URLResource;->conn:Ljava/net/URLConnection;

    invoke-virtual {p1}, Ljava/net/URLConnection;->getLastModified()J

    move-result-wide v0

    return-wide v0
.end method

.method synthetic lambda$getSize$1$org-apache-tools-ant-types-resources-URLResource(Ljava/net/URLConnection;)J
    .registers 4

    .line 295
    iget-object p1, p0, Lorg/apache/tools/ant/types/resources/URLResource;->conn:Ljava/net/URLConnection;

    invoke-virtual {p1}, Ljava/net/URLConnection;->getContentLength()I

    move-result p1

    int-to-long v0, p1

    return-wide v0
.end method

.method public declared-synchronized setBaseURL(Ljava/net/URL;)V
    .registers 3

    monitor-enter p0

    .line 117
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->checkAttributesAllowed()V

    .line 118
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->url:Ljava/net/URL;

    if-nez v0, :cond_c

    .line 121
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/URLResource;->baseURL:Ljava/net/URL;
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_14

    .line 122
    monitor-exit p0

    return-void

    .line 119
    :cond_c
    :try_start_c
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "can\'t define URL and baseURL attribute"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_14
    .catchall {:try_start_c .. :try_end_14} :catchall_14

    :catchall_14
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setFile(Ljava/io/File;)V
    .registers 3

    monitor-enter p0

    .line 104
    :try_start_1
    sget-object v0, Lorg/apache/tools/ant/types/resources/URLResource;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/util/FileUtils;->getFileURL(Ljava/io/File;)Ljava/net/URL;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/URLResource;->setURL(Ljava/net/URL;)V
    :try_end_a
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_a} :catch_e
    .catchall {:try_start_1 .. :try_end_a} :catchall_c

    .line 108
    monitor-exit p0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_15

    :catch_e
    move-exception p1

    .line 106
    :try_start_f
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v0
    :try_end_15
    .catchall {:try_start_f .. :try_end_15} :catchall_c

    :goto_15
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setRefid(Lorg/apache/tools/ant/types/Reference;)V
    .registers 3

    monitor-enter p0

    .line 170
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->url:Ljava/net/URL;

    if-nez v0, :cond_12

    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->baseURL:Ljava/net/URL;

    if-nez v0, :cond_12

    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->relPath:Ljava/lang/String;

    if-nez v0, :cond_12

    .line 173
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/Resource;->setRefid(Lorg/apache/tools/ant/types/Reference;)V
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_17

    .line 174
    monitor-exit p0

    return-void

    .line 171
    :cond_12
    :try_start_12
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
    :try_end_17
    .catchall {:try_start_12 .. :try_end_17} :catchall_17

    :catchall_17
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setRelativePath(Ljava/lang/String;)V
    .registers 3

    monitor-enter p0

    .line 131
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->checkAttributesAllowed()V

    .line 132
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource;->url:Ljava/net/URL;

    if-nez v0, :cond_c

    .line 136
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/URLResource;->relPath:Ljava/lang/String;
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_14

    .line 137
    monitor-exit p0

    return-void

    .line 133
    :cond_c
    :try_start_c
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "can\'t define URL and relativePath attribute"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_14
    .catchall {:try_start_c .. :try_end_14} :catchall_14

    :catchall_14
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setURL(Ljava/net/URL;)V
    .registers 2

    monitor-enter p0

    .line 94
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->checkAttributesAllowed()V

    .line 95
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/URLResource;->url:Ljava/net/URL;
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 96
    monitor-exit p0

    return-void

    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized toString()Ljava/lang/String;
    .registers 2

    monitor-enter p0

    .line 194
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 195
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getRef()Lorg/apache/tools/ant/types/resources/URLResource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/URLResource;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_18

    :cond_10
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/URLResource;->getURL()Ljava/net/URL;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_1a

    .line 194
    :goto_18
    monitor-exit p0

    return-object v0

    :catchall_1a
    move-exception v0

    monitor-exit p0

    throw v0
.end method

###### Class org.apache.tools.ant.types.resources.URLResource.ConnectionUser (org.apache.tools.ant.types.resources.URLResource$ConnectionUser)
.class interface abstract Lorg/apache/tools/ant/types/resources/URLResource$ConnectionUser;
.super Ljava/lang/Object;
.source "URLResource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/resources/URLResource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "ConnectionUser"
.end annotation


# virtual methods
.method public abstract useConnection(Ljava/net/URLConnection;)J
.end method

###### Class org.apache.tools.ant.types.resources.URLResource$$ExternalSyntheticLambda0 (org.apache.tools.ant.types.resources.URLResource$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/types/resources/URLResource$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/apache/tools/ant/types/resources/URLResource$ConnectionUser;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/types/resources/URLResource;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/types/resources/URLResource;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/URLResource$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/types/resources/URLResource;

    return-void
.end method


# virtual methods
.method public final useConnection(Ljava/net/URLConnection;)J
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/types/resources/URLResource;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/URLResource;->lambda$getLastModified$0$org-apache-tools-ant-types-resources-URLResource(Ljava/net/URLConnection;)J

    move-result-wide v0

    return-wide v0
.end method

###### Class org.apache.tools.ant.types.resources.URLResource$$ExternalSyntheticLambda1 (org.apache.tools.ant.types.resources.URLResource$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/types/resources/URLResource$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/apache/tools/ant/types/resources/URLResource$ConnectionUser;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/types/resources/URLResource;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/types/resources/URLResource;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/URLResource$$ExternalSyntheticLambda1;->f$0:Lorg/apache/tools/ant/types/resources/URLResource;

    return-void
.end method


# virtual methods
.method public final useConnection(Ljava/net/URLConnection;)J
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/URLResource$$ExternalSyntheticLambda1;->f$0:Lorg/apache/tools/ant/types/resources/URLResource;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/URLResource;->lambda$getSize$1$org-apache-tools-ant-types-resources-URLResource(Ljava/net/URLConnection;)J

    move-result-wide v0

    return-wide v0
.end method
