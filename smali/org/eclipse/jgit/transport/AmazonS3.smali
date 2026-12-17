###### Class org.eclipse.jgit.transport.AmazonS3 (org.eclipse.jgit.transport.AmazonS3)
.class public Lorg/eclipse/jgit/transport/AmazonS3;
.super Ljava/lang/Object;
.source "AmazonS3.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/AmazonS3$KeyInfo;,
        Lorg/eclipse/jgit/transport/AmazonS3$Keys;,
        Lorg/eclipse/jgit/transport/AmazonS3$ListParser;
    }
.end annotation


# static fields
.field private static final AWS_API_V2:Ljava/lang/String; = "2"

.field private static final AWS_API_V4:Ljava/lang/String; = "4"

.field private static final AWS_S3_SERVICE_NAME:Ljava/lang/String; = "s3"

.field private static final HMAC:Ljava/lang/String; = "HmacSHA1"

.field private static final SIGNED_HEADERS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final X_AMZ_ACL:Ljava/lang/String; = "x-amz-acl"

.field private static final X_AMZ_META:Ljava/lang/String; = "x-amz-meta-"


# instance fields
.field private final acl:Ljava/lang/String;

.field private final awsApiSignatureVersion:Ljava/lang/String;

.field private final domain:Ljava/lang/String;

.field private final encryption:Lorg/eclipse/jgit/transport/WalkEncryption;

.field final maxAttempts:I

.field private final proxySelector:Ljava/net/ProxySelector;

.field private final publicKey:Ljava/lang/String;

.field private final region:Ljava/lang/String;

.field private final secretKey:[C

.field private final secretKeySpec:Ljavax/crypto/spec/SecretKeySpec;

.field private final tmpDir:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 101
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/AmazonS3;->SIGNED_HEADERS:Ljava/util/Set;

    const-string v1, "content-type"

    .line 102
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "content-md5"

    .line 103
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "date"

    .line 104
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>(Ljava/util/Properties;)V
    .registers 7

    .line 231
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "aws.api.signature.version"

    const-string v1, "2"

    .line 233
    invoke-virtual {p1, v0, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 232
    iput-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3;->awsApiSignatureVersion:Ljava/lang/String;

    const-string v2, "4"

    .line 234
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2d

    const-string v0, "region"

    .line 235
    invoke-virtual {p1, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3;->region:Ljava/lang/String;

    if-eqz v0, :cond_21

    goto :goto_35

    .line 237
    :cond_21
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 238
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->missingAwsRegion:Ljava/lang/String;

    .line 237
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 240
    :cond_2d
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_103

    .line 241
    iput-object v3, p0, Lorg/eclipse/jgit/transport/AmazonS3;->region:Ljava/lang/String;

    :goto_35
    const-string v0, "domain"

    const-string v1, "s3.amazonaws.com"

    .line 248
    invoke-virtual {p1, v0, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3;->domain:Ljava/lang/String;

    const-string v0, "accesskey"

    .line 250
    invoke-virtual {p1, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3;->publicKey:Ljava/lang/String;

    if-eqz v0, :cond_f7

    const-string v0, "secretkey"

    .line 254
    invoke-virtual {p1, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_eb

    .line 258
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v2

    const-string v4, "HmacSHA1"

    invoke-direct {v1, v2, v4}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/AmazonS3;->secretKeySpec:Ljavax/crypto/spec/SecretKeySpec;

    .line 259
    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3;->secretKey:[C

    const-string v0, "acl"

    const-string v1, "PRIVATE"

    .line 261
    invoke-virtual {p1, v0, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 262
    invoke-static {v1, v0}, Lorg/eclipse/jgit/util/StringUtils;->equalsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_77

    const-string v0, "private"

    .line 263
    iput-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3;->acl:Ljava/lang/String;

    goto :goto_99

    :cond_77
    const-string v1, "PUBLIC"

    .line 264
    invoke-static {v1, v0}, Lorg/eclipse/jgit/util/StringUtils;->equalsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    const-string v2, "public-read"

    if-eqz v1, :cond_84

    .line 265
    iput-object v2, p0, Lorg/eclipse/jgit/transport/AmazonS3;->acl:Ljava/lang/String;

    goto :goto_99

    :cond_84
    const-string v1, "PUBLIC-READ"

    .line 266
    invoke-static {v1, v0}, Lorg/eclipse/jgit/util/StringUtils;->equalsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8f

    .line 267
    iput-object v2, p0, Lorg/eclipse/jgit/transport/AmazonS3;->acl:Ljava/lang/String;

    goto :goto_99

    :cond_8f
    const-string v1, "PUBLIC_READ"

    .line 268
    invoke-static {v1, v0}, Lorg/eclipse/jgit/util/StringUtils;->equalsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d6

    .line 269
    iput-object v2, p0, Lorg/eclipse/jgit/transport/AmazonS3;->acl:Ljava/lang/String;

    .line 274
    :goto_99
    :try_start_99
    invoke-static {p1}, Lorg/eclipse/jgit/transport/WalkEncryption;->instance(Ljava/util/Properties;)Lorg/eclipse/jgit/transport/WalkEncryption;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3;->encryption:Lorg/eclipse/jgit/transport/WalkEncryption;
    :try_end_9f
    .catch Ljava/security/GeneralSecurityException; {:try_start_99 .. :try_end_9f} :catch_c9

    const-string v0, "httpclient.retry-max"

    const-string v1, "3"

    .line 280
    invoke-virtual {p1, v0, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 279
    iput v0, p0, Lorg/eclipse/jgit/transport/AmazonS3;->maxAttempts:I

    .line 281
    invoke-static {}, Ljava/net/ProxySelector;->getDefault()Ljava/net/ProxySelector;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3;->proxySelector:Ljava/net/ProxySelector;

    const-string v0, "tmpdir"

    .line 283
    invoke-virtual {p1, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_c6

    .line 284
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_c6

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :cond_c6
    iput-object v3, p0, Lorg/eclipse/jgit/transport/AmazonS3;->tmpDir:Ljava/io/File;

    return-void

    :catch_c9
    move-exception p1

    .line 276
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidEncryption:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 271
    :cond_d6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid acl: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 256
    :cond_eb
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->missingSecretkey:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 252
    :cond_f7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->missingAccesskey:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 243
    :cond_103
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 244
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidAwsApiSignatureVersion:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    .line 243
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static httpNow()Ljava/lang/String;
    .registers 3

    .line 130
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "EEE, dd MMM yyyy HH:mm:ss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v1, "GMT"

    .line 131
    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 132
    new-instance v1, Ljava/lang/StringBuilder;

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " GMT"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static isSignedHeader(Ljava/lang/String;)Z
    .registers 2

    .line 108
    invoke-static {p0}, Lorg/eclipse/jgit/util/StringUtils;->toLowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 109
    sget-object v0, Lorg/eclipse/jgit/transport/AmazonS3;->SIGNED_HEADERS:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    const-string v0, "x-amz-"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_16

    const/4 p0, 0x0

    return p0

    :cond_16
    const/4 p0, 0x1

    return p0
.end method

.method private static newMD5()Ljava/security/MessageDigest;
    .registers 3

    :try_start_0
    const-string v0, "MD5"

    .line 137
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0
    :try_end_6
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    :catch_7
    move-exception v0

    .line 139
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->JRELacksMD5Implementation:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private open(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 584
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    .line 585
    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/eclipse/jgit/transport/AmazonS3;->open(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/net/HttpURLConnection;

    move-result-object p1

    return-object p1
.end method

.method static properties(Ljava/io/File;)Ljava/util/Properties;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 690
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    const/4 v1, 0x0

    .line 691
    :try_start_6
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_b
    .catchall {:try_start_6 .. :try_end_b} :catchall_17

    .line 692
    :try_start_b
    invoke-virtual {v0, v2}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_12

    .line 693
    :try_start_e
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    return-object v0

    :catchall_12
    move-exception v1

    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    throw v1
    :try_end_17
    .catchall {:try_start_e .. :try_end_17} :catchall_17

    :catchall_17
    move-exception p0

    if-eqz v1, :cond_20

    if-eq v1, p0, :cond_1f

    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1f
    move-object p0, v1

    :cond_20
    throw p0
.end method

.method private static remove(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 123
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_9

    goto :goto_b

    :cond_9
    const-string p0, ""

    :goto_b
    return-object p0
.end method

.method private static toCleanString(Ljava/util/List;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 114
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_14

    .line 119
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 114
    :cond_14
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 115
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_25

    const/16 v2, 0x2c

    .line 116
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_25
    const-string v2, "\n"

    const-string v3, ""

    .line 117
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9
.end method


# virtual methods
.method authorize(Ljava/net/HttpURLConnection;Ljava/util/Map;JLjava/lang/String;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/net/HttpURLConnection;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;J",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 633
    iget-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3;->awsApiSignatureVersion:Ljava/lang/String;

    const-string v1, "2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 634
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/AmazonS3;->authorizeV2(Ljava/net/HttpURLConnection;)V

    goto :goto_27

    .line 635
    :cond_e
    iget-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3;->awsApiSignatureVersion:Ljava/lang/String;

    const-string v1, "4"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    const-string v6, "s3"

    .line 637
    iget-object v7, p0, Lorg/eclipse/jgit/transport/AmazonS3;->region:Ljava/lang/String;

    iget-object v8, p0, Lorg/eclipse/jgit/transport/AmazonS3;->publicKey:Ljava/lang/String;

    iget-object v9, p0, Lorg/eclipse/jgit/transport/AmazonS3;->secretKey:[C

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    .line 636
    invoke-static/range {v1 .. v9}, Lorg/eclipse/jgit/transport/AwsRequestSignerV4;->sign(Ljava/net/HttpURLConnection;Ljava/util/Map;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[C)V

    :cond_27
    :goto_27
    return-void
.end method

.method authorizeV2(Ljava/net/HttpURLConnection;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "HmacSHA1"

    .line 642
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getRequestProperties()Ljava/util/Map;

    move-result-object v1

    .line 643
    new-instance v2, Ljava/util/TreeMap;

    invoke-direct {v2}, Ljava/util/TreeMap;-><init>()V

    .line 644
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_13
    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_11c

    .line 650
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 651
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getRequestMethod()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0xa

    .line 652
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "content-md5"

    .line 654
    invoke-static {v2, v1}, Lorg/eclipse/jgit/transport/AmazonS3;->remove(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 655
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "content-type"

    .line 657
    invoke-static {v2, v1}, Lorg/eclipse/jgit/transport/AmazonS3;->remove(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 658
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "date"

    .line 660
    invoke-static {v2, v1}, Lorg/eclipse/jgit/transport/AmazonS3;->remove(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 661
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 663
    invoke-interface {v2}, Ljava/util/SortedMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_56
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_fa

    .line 670
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x2f

    .line 671
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 672
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v4, p0, Lorg/eclipse/jgit/transport/AmazonS3;->domain:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v2, v4

    const/4 v4, 0x1

    sub-int/2addr v2, v4

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 673
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 677
    :try_start_89
    invoke-static {v0}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v1

    .line 678
    iget-object v2, p0, Lorg/eclipse/jgit/transport/AmazonS3;->secretKeySpec:Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {v1, v2}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 679
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/util/Base64;->encodeBytes([B)Ljava/lang/String;

    move-result-object v0
    :try_end_a4
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_89 .. :try_end_a4} :catch_de
    .catch Ljava/security/InvalidKeyException; {:try_start_89 .. :try_end_a4} :catch_c5

    .line 685
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AWS "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/eclipse/jgit/transport/AmazonS3;->publicKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Authorization"

    invoke-virtual {p1, v1, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_c5
    move-exception p1

    .line 683
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidKey:Ljava/lang/String;

    new-array v2, v4, [Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/security/InvalidKeyException;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v5

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_de
    move-exception p1

    .line 681
    new-instance v1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->noHMACsupport:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v5

    invoke-virtual {p1}, Ljava/security/NoSuchAlgorithmException;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v4

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 663
    :cond_fa
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 664
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x3a

    .line 665
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 666
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 667
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_56

    .line 644
    :cond_11c
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 645
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 646
    invoke-static {v4}, Lorg/eclipse/jgit/transport/AmazonS3;->isSignedHeader(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_13

    .line 647
    invoke-static {v4}, Lorg/eclipse/jgit/util/StringUtils;->toLowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v3}, Lorg/eclipse/jgit/transport/AmazonS3;->toCleanString(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v4, v3}, Ljava/util/SortedMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_13
.end method

.method public beginPut(Ljava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/String;)Ljava/io/OutputStream;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 490
    invoke-static {}, Lorg/eclipse/jgit/transport/AmazonS3;->newMD5()Ljava/security/MessageDigest;

    move-result-object v8

    .line 491
    new-instance v9, Lorg/eclipse/jgit/transport/AmazonS3$1;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/AmazonS3;->tmpDir:Ljava/io/File;

    move-object v0, v9

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, v8

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lorg/eclipse/jgit/transport/AmazonS3$1;-><init>(Lorg/eclipse/jgit/transport/AmazonS3;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/security/MessageDigest;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/String;)V

    .line 503
    iget-object p1, p0, Lorg/eclipse/jgit/transport/AmazonS3;->encryption:Lorg/eclipse/jgit/transport/WalkEncryption;

    new-instance p2, Ljava/security/DigestOutputStream;

    invoke-direct {p2, v9, v8}, Ljava/security/DigestOutputStream;-><init>(Ljava/io/OutputStream;Ljava/security/MessageDigest;)V

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/WalkEncryption;->encrypt(Ljava/io/OutputStream;)Ljava/io/OutputStream;

    move-result-object p1

    return-object p1
.end method

.method public decrypt(Ljava/net/URLConnection;)Ljava/io/InputStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 330
    iget-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3;->encryption:Lorg/eclipse/jgit/transport/WalkEncryption;

    invoke-virtual {p1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/WalkEncryption;->decrypt(Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method public delete(Ljava/lang/String;Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 383
    :goto_1
    iget v1, p0, Lorg/eclipse/jgit/transport/AmazonS3;->maxAttempts:I

    if-ge v0, v1, :cond_32

    const-string v1, "DELETE"

    .line 384
    invoke-direct {p0, v1, p1, p2}, Lorg/eclipse/jgit/transport/AmazonS3;->open(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v1

    .line 385
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v4

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, v1

    invoke-virtual/range {v2 .. v7}, Lorg/eclipse/jgit/transport/AmazonS3;->authorize(Ljava/net/HttpURLConnection;Ljava/util/Map;JLjava/lang/String;)V

    .line 386
    invoke-static {v1}, Lorg/eclipse/jgit/util/HttpSupport;->response(Ljava/net/HttpURLConnection;)I

    move-result v2

    const/16 v3, 0xcc

    if-eq v2, v3, :cond_31

    const/16 v3, 0x1f4

    if-ne v2, v3, :cond_26

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 392
    :cond_26
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->s3ActionDeletion:Ljava/lang/String;

    invoke-virtual {p0, p1, p2, v1}, Lorg/eclipse/jgit/transport/AmazonS3;->error(Ljava/lang/String;Ljava/lang/String;Ljava/net/HttpURLConnection;)Ljava/io/IOException;

    move-result-object p1

    throw p1

    :cond_31
    return-void

    .line 395
    :cond_32
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->s3ActionDeletion:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/transport/AmazonS3;->maxAttempts(Ljava/lang/String;Ljava/lang/String;)Ljava/io/IOException;

    move-result-object p1

    throw p1
.end method

.method error(Ljava/lang/String;Ljava/lang/String;Ljava/net/HttpURLConnection;)Ljava/io/IOException;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 548
    new-instance v0, Ljava/io/IOException;

    .line 549
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->amazonS3ActionFailed:Ljava/lang/String;

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    aput-object p2, v2, p1

    .line 550
    invoke-static {p3}, Lorg/eclipse/jgit/util/HttpSupport;->response(Ljava/net/HttpURLConnection;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v2, p2

    const/4 p1, 0x3

    .line 551
    invoke-virtual {p3}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v2, p1

    .line 548
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 552
    invoke-virtual {p3}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p1

    if-nez p1, :cond_31

    return-object v0

    :cond_31
    const/4 p1, 0x0

    .line 556
    :try_start_32
    invoke-virtual {p3}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2
    :try_end_36
    .catchall {:try_start_32 .. :try_end_36} :catchall_7d

    .line 557
    :try_start_36
    new-instance p3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x800

    new-array v1, v1, [B

    .line 560
    :cond_3f
    :goto_3f
    invoke-virtual {p2, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-gez v2, :cond_70

    .line 568
    invoke-virtual {p3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p3

    .line 569
    array-length v1, p3

    if-lez v1, :cond_6a

    .line 570
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, p3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {v1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/io/IOException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    :try_end_6a
    .catchall {:try_start_36 .. :try_end_6a} :catchall_76

    :cond_6a
    if-eqz p2, :cond_6f

    .line 572
    :try_start_6c
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_6f
    .catchall {:try_start_6c .. :try_end_6f} :catchall_7d

    :cond_6f
    return-object v0

    :cond_70
    if-lez v2, :cond_3f

    .line 565
    :try_start_72
    invoke-virtual {p3, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_75
    .catchall {:try_start_72 .. :try_end_75} :catchall_76

    goto :goto_3f

    :catchall_76
    move-exception p1

    if-eqz p2, :cond_7c

    .line 572
    :try_start_79
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    :cond_7c
    throw p1
    :try_end_7d
    .catchall {:try_start_79 .. :try_end_7d} :catchall_7d

    :catchall_7d
    move-exception p2

    if-eqz p1, :cond_86

    if-eq p1, p2, :cond_87

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_87

    :cond_86
    move-object p1, p2

    :cond_87
    :goto_87
    throw p1
.end method

.method public get(Ljava/lang/String;Ljava/lang/String;)Ljava/net/URLConnection;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 302
    :goto_1
    iget v1, p0, Lorg/eclipse/jgit/transport/AmazonS3;->maxAttempts:I

    if-ge v0, v1, :cond_43

    const-string v1, "GET"

    .line 303
    invoke-direct {p0, v1, p1, p2}, Lorg/eclipse/jgit/transport/AmazonS3;->open(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v1

    .line 304
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v4

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, v1

    invoke-virtual/range {v2 .. v7}, Lorg/eclipse/jgit/transport/AmazonS3;->authorize(Ljava/net/HttpURLConnection;Ljava/util/Map;JLjava/lang/String;)V

    .line 305
    invoke-static {v1}, Lorg/eclipse/jgit/util/HttpSupport;->response(Ljava/net/HttpURLConnection;)I

    move-result v2

    const/16 v3, 0xc8

    if-eq v2, v3, :cond_3b

    const/16 v3, 0x194

    if-eq v2, v3, :cond_35

    const/16 v3, 0x1f4

    if-ne v2, v3, :cond_2a

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 314
    :cond_2a
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->s3ActionReading:Ljava/lang/String;

    invoke-virtual {p0, p1, p2, v1}, Lorg/eclipse/jgit/transport/AmazonS3;->error(Ljava/lang/String;Ljava/lang/String;Ljava/net/HttpURLConnection;)Ljava/io/IOException;

    move-result-object p1

    throw p1

    .line 310
    :cond_35
    new-instance p1, Ljava/io/FileNotFoundException;

    invoke-direct {p1, p2}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 307
    :cond_3b
    iget-object p1, p0, Lorg/eclipse/jgit/transport/AmazonS3;->encryption:Lorg/eclipse/jgit/transport/WalkEncryption;

    const-string p2, "x-amz-meta-"

    invoke-virtual {p1, v1, p2}, Lorg/eclipse/jgit/transport/WalkEncryption;->validate(Ljava/net/HttpURLConnection;Ljava/lang/String;)V

    return-object v1

    .line 317
    :cond_43
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->s3ActionReading:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/transport/AmazonS3;->maxAttempts(Ljava/lang/String;Ljava/lang/String;)Ljava/io/IOException;

    move-result-object p1

    throw p1
.end method

.method public list(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 357
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1f

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1f

    .line 358
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 359
    :cond_1f
    new-instance v0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;-><init>(Lorg/eclipse/jgit/transport/AmazonS3;Ljava/lang/String;Ljava/lang/String;)V

    .line 361
    :cond_24
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->list()V

    .line 362
    iget-boolean p1, v0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->truncated:Z

    if-nez p1, :cond_24

    .line 364
    new-instance p1, Lorg/eclipse/jgit/transport/AmazonS3$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lorg/eclipse/jgit/transport/AmazonS3$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object p1

    .line 365
    iget-object p2, v0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->entries:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    invoke-interface {p1}, Ljava/util/Comparator;->reversed()Ljava/util/Comparator;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 366
    new-instance p2, Lorg/eclipse/jgit/transport/AmazonS3$$ExternalSyntheticLambda1;

    invoke-direct {p2}, Lorg/eclipse/jgit/transport/AmazonS3$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method maxAttempts(Ljava/lang/String;Ljava/lang/String;)Ljava/io/IOException;
    .registers 7

    .line 577
    new-instance v0, Ljava/io/IOException;

    .line 578
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->amazonS3ActionFailedGivingUp:Ljava/lang/String;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    aput-object p2, v2, p1

    .line 579
    iget p1, p0, Lorg/eclipse/jgit/transport/AmazonS3;->maxAttempts:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v2, p2

    .line 577
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method open(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/net/HttpURLConnection;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/net/HttpURLConnection;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 591
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://"

    .line 592
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 593
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p2, 0x2e

    .line 594
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 595
    iget-object p2, p0, Lorg/eclipse/jgit/transport/AmazonS3;->domain:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p2, 0x2f

    .line 596
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 597
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_3d

    .line 598
    iget-object p2, p0, Lorg/eclipse/jgit/transport/AmazonS3;->awsApiSignatureVersion:Ljava/lang/String;

    const-string v1, "2"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_30

    .line 599
    invoke-static {v0, p3}, Lorg/eclipse/jgit/util/HttpSupport;->encode(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    goto :goto_3d

    .line 600
    :cond_30
    iget-object p2, p0, Lorg/eclipse/jgit/transport/AmazonS3;->awsApiSignatureVersion:Ljava/lang/String;

    const-string v1, "4"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3d

    .line 601
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 604
    :cond_3d
    :goto_3d
    invoke-interface {p4}, Ljava/util/Map;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_80

    const/16 p2, 0x3f

    .line 607
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 608
    invoke-interface {p4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 609
    :cond_50
    :goto_50
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-nez p3, :cond_57

    goto :goto_80

    .line 610
    :cond_57
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Map$Entry;

    .line 611
    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p4, 0x3d

    .line 612
    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 613
    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-static {v0, p3}, Lorg/eclipse/jgit/util/HttpSupport;->encode(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 614
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_50

    const/16 p3, 0x26

    .line 615
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_50

    .line 619
    :cond_80
    :goto_80
    new-instance p2, Ljava/net/URL;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 620
    iget-object p3, p0, Lorg/eclipse/jgit/transport/AmazonS3;->proxySelector:Ljava/net/ProxySelector;

    invoke-static {p3, p2}, Lorg/eclipse/jgit/util/HttpSupport;->proxyFor(Ljava/net/ProxySelector;Ljava/net/URL;)Ljava/net/Proxy;

    move-result-object p3

    .line 623
    invoke-virtual {p2, p3}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object p2

    check-cast p2, Ljava/net/HttpURLConnection;

    .line 624
    invoke-virtual {p2, p1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string p1, "User-Agent"

    const-string p3, "jgit/1.0"

    .line 625
    invoke-virtual {p2, p1, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "Date"

    .line 626
    invoke-static {}, Lorg/eclipse/jgit/transport/AmazonS3;->httpNow()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2
.end method

.method public put(Ljava/lang/String;Ljava/lang/String;[B)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 420
    iget-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3;->encryption:Lorg/eclipse/jgit/transport/WalkEncryption;

    sget-object v1, Lorg/eclipse/jgit/transport/WalkEncryption;->NONE:Lorg/eclipse/jgit/transport/WalkEncryption;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_25

    .line 424
    :try_start_7
    invoke-virtual {p0, p1, p2, v2, v2}, Lorg/eclipse/jgit/transport/AmazonS3;->beginPut(Ljava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_1b

    .line 425
    :try_start_b
    invoke-virtual {p1, p3}, Ljava/io/OutputStream;->write([B)V
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_14

    if-eqz p1, :cond_13

    .line 426
    :try_start_10
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    :cond_13
    return-void

    :catchall_14
    move-exception v2

    if-eqz p1, :cond_1a

    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    :cond_1a
    throw v2
    :try_end_1b
    .catchall {:try_start_10 .. :try_end_1b} :catchall_1b

    :catchall_1b
    move-exception p1

    if-eqz v2, :cond_24

    if-eq v2, p1, :cond_23

    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_23
    move-object p1, v2

    :cond_24
    throw p1

    .line 430
    :cond_25
    invoke-static {}, Lorg/eclipse/jgit/transport/AmazonS3;->newMD5()Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/util/Base64;->encodeBytes([B)Ljava/lang/String;

    move-result-object v0

    .line 431
    iget-object v1, p0, Lorg/eclipse/jgit/transport/AmazonS3;->awsApiSignatureVersion:Ljava/lang/String;

    const-string v3, "4"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40

    .line 432
    invoke-static {p3}, Lorg/eclipse/jgit/transport/AwsRequestSignerV4;->calculateBodyHash([B)Ljava/lang/String;

    move-result-object v1

    goto :goto_41

    :cond_40
    move-object v1, v2

    .line 434
    :goto_41
    array-length v3, p3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    const/4 v3, 0x0

    move v10, v3

    .line 435
    :goto_48
    iget v3, p0, Lorg/eclipse/jgit/transport/AmazonS3;->maxAttempts:I

    if-ge v10, v3, :cond_af

    const-string v3, "PUT"

    .line 436
    invoke-direct {p0, v3, p1, p2}, Lorg/eclipse/jgit/transport/AmazonS3;->open(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v11

    const-string v3, "Content-Length"

    .line 437
    invoke-virtual {v11, v3, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "Content-MD5"

    .line 438
    invoke-virtual {v11, v3, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "x-amz-acl"

    .line 439
    iget-object v4, p0, Lorg/eclipse/jgit/transport/AmazonS3;->acl:Ljava/lang/String;

    invoke-virtual {v11, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 440
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v5

    array-length v3, p3

    int-to-long v6, v3

    move-object v3, p0

    move-object v4, v11

    move-object v8, v1

    invoke-virtual/range {v3 .. v8}, Lorg/eclipse/jgit/transport/AmazonS3;->authorize(Ljava/net/HttpURLConnection;Ljava/util/Map;JLjava/lang/String;)V

    const/4 v3, 0x1

    .line 441
    invoke-virtual {v11, v3}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 442
    array-length v3, p3

    invoke-virtual {v11, v3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 443
    :try_start_77
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3
    :try_end_7b
    .catchall {:try_start_77 .. :try_end_7b} :catchall_a5

    .line 444
    :try_start_7b
    invoke-virtual {v3, p3}, Ljava/io/OutputStream;->write([B)V
    :try_end_7e
    .catchall {:try_start_7b .. :try_end_7e} :catchall_9e

    if-eqz v3, :cond_83

    .line 445
    :try_start_80
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_83
    .catchall {:try_start_80 .. :try_end_83} :catchall_a5

    .line 447
    :cond_83
    invoke-static {v11}, Lorg/eclipse/jgit/util/HttpSupport;->response(Ljava/net/HttpURLConnection;)I

    move-result v3

    const/16 v4, 0xc8

    if-eq v3, v4, :cond_9d

    const/16 v4, 0x1f4

    if-ne v3, v4, :cond_92

    add-int/lit8 v10, v10, 0x1

    goto :goto_48

    .line 453
    :cond_92
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->s3ActionWriting:Ljava/lang/String;

    invoke-virtual {p0, p1, p2, v11}, Lorg/eclipse/jgit/transport/AmazonS3;->error(Ljava/lang/String;Ljava/lang/String;Ljava/net/HttpURLConnection;)Ljava/io/IOException;

    move-result-object p1

    throw p1

    :cond_9d
    return-void

    :catchall_9e
    move-exception v2

    if-eqz v3, :cond_a4

    .line 445
    :try_start_a1
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    :cond_a4
    throw v2
    :try_end_a5
    .catchall {:try_start_a1 .. :try_end_a5} :catchall_a5

    :catchall_a5
    move-exception p1

    if-eqz v2, :cond_ae

    if-eq v2, p1, :cond_ad

    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_ad
    move-object p1, v2

    :cond_ae
    throw p1

    .line 456
    :cond_af
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->s3ActionWriting:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/transport/AmazonS3;->maxAttempts(Ljava/lang/String;Ljava/lang/String;)Ljava/io/IOException;

    move-result-object p1

    throw p1
.end method

.method putImpl(Ljava/lang/String;Ljava/lang/String;[BLorg/eclipse/jgit/util/TemporaryBuffer;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/String;)V
    .registers 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v7, p0

    move-object/from16 v0, p2

    if-nez p5, :cond_a

    .line 510
    sget-object v1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    move-object v8, v1

    goto :goto_c

    :cond_a
    move-object/from16 v8, p5

    :goto_c
    const/4 v1, 0x0

    const/4 v9, 0x1

    if-nez p6, :cond_20

    .line 512
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->progressMonUploading:Ljava/lang/String;

    new-array v3, v9, [Ljava/lang/Object;

    aput-object v0, v3, v1

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    move-object v10, v2

    goto :goto_22

    :cond_20
    move-object/from16 v10, p6

    .line 514
    :goto_22
    invoke-static/range {p3 .. p3}, Lorg/eclipse/jgit/util/Base64;->encodeBytes([B)Ljava/lang/String;

    move-result-object v11

    .line 515
    iget-object v2, v7, Lorg/eclipse/jgit/transport/AmazonS3;->awsApiSignatureVersion:Ljava/lang/String;

    const-string v3, "4"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 516
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/util/TemporaryBuffer;->toByteArray()[B

    move-result-object v2

    invoke-static {v2}, Lorg/eclipse/jgit/transport/AwsRequestSignerV4;->calculateBodyHash([B)Ljava/lang/String;

    move-result-object v2

    move-object v13, v2

    goto :goto_3b

    :cond_3a
    const/4 v13, 0x0

    .line 518
    :goto_3b
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/util/TemporaryBuffer;->length()J

    move-result-wide v14

    move v6, v1

    .line 519
    :goto_40
    iget v1, v7, Lorg/eclipse/jgit/transport/AmazonS3;->maxAttempts:I

    if-ge v6, v1, :cond_c3

    const-string v1, "PUT"

    move-object/from16 v4, p1

    .line 520
    invoke-direct {v7, v1, v4, v0}, Lorg/eclipse/jgit/transport/AmazonS3;->open(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v5

    .line 521
    invoke-virtual {v5, v14, v15}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(J)V

    const-string v1, "Content-MD5"

    .line 522
    invoke-virtual {v5, v1, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "x-amz-acl"

    .line 523
    iget-object v2, v7, Lorg/eclipse/jgit/transport/AmazonS3;->acl:Ljava/lang/String;

    invoke-virtual {v5, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 524
    iget-object v1, v7, Lorg/eclipse/jgit/transport/AmazonS3;->encryption:Lorg/eclipse/jgit/transport/WalkEncryption;

    const-string v2, "x-amz-meta-"

    invoke-virtual {v1, v5, v2}, Lorg/eclipse/jgit/transport/WalkEncryption;->request(Ljava/net/HttpURLConnection;Ljava/lang/String;)V

    .line 525
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v3

    move-object/from16 v1, p0

    move-object v2, v5

    move-object v12, v5

    move-wide v4, v14

    move/from16 v16, v6

    move-object v6, v13

    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/transport/AmazonS3;->authorize(Ljava/net/HttpURLConnection;Ljava/util/Map;JLjava/lang/String;)V

    .line 526
    invoke-virtual {v12, v9}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const-wide/16 v1, 0x400

    .line 527
    div-long v1, v14, v1

    long-to-int v1, v1

    invoke-interface {v8, v10, v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 528
    :try_start_7c
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1
    :try_end_80
    .catchall {:try_start_7c .. :try_end_80} :catchall_b2

    move-object/from16 v2, p4

    .line 529
    :try_start_82
    invoke-virtual {v2, v1, v8}, Lorg/eclipse/jgit/util/TemporaryBuffer;->writeTo(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    :try_end_85
    .catchall {:try_start_82 .. :try_end_85} :catchall_a8

    if-eqz v1, :cond_8a

    .line 530
    :try_start_87
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_8a
    .catchall {:try_start_87 .. :try_end_8a} :catchall_b2

    .line 531
    :cond_8a
    invoke-interface {v8}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 534
    invoke-static {v12}, Lorg/eclipse/jgit/util/HttpSupport;->response(Ljava/net/HttpURLConnection;)I

    move-result v1

    const/16 v3, 0xc8

    if-eq v1, v3, :cond_a7

    const/16 v3, 0x1f4

    if-ne v1, v3, :cond_9c

    add-int/lit8 v6, v16, 0x1

    goto :goto_40

    .line 540
    :cond_9c
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->s3ActionWriting:Ljava/lang/String;

    invoke-virtual {v7, v1, v0, v12}, Lorg/eclipse/jgit/transport/AmazonS3;->error(Ljava/lang/String;Ljava/lang/String;Ljava/net/HttpURLConnection;)Ljava/io/IOException;

    move-result-object v0

    throw v0

    :cond_a7
    return-void

    :catchall_a8
    move-exception v0

    move-object v12, v0

    if-eqz v1, :cond_af

    .line 530
    :try_start_ac
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    :cond_af
    throw v12
    :try_end_b0
    .catchall {:try_start_ac .. :try_end_b0} :catchall_b0

    :catchall_b0
    move-exception v0

    goto :goto_b4

    :catchall_b2
    move-exception v0

    const/4 v12, 0x0

    :goto_b4
    if-eqz v12, :cond_bc

    if-eq v12, v0, :cond_bd

    :try_start_b8
    invoke-virtual {v12, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_bd

    :cond_bc
    move-object v12, v0

    :cond_bd
    :goto_bd
    throw v12
    :try_end_be
    .catchall {:try_start_b8 .. :try_end_be} :catchall_be

    :catchall_be
    move-exception v0

    .line 531
    invoke-interface {v8}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 532
    throw v0

    .line 543
    :cond_c3
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->s3ActionWriting:Ljava/lang/String;

    invoke-virtual {v7, v1, v0}, Lorg/eclipse/jgit/transport/AmazonS3;->maxAttempts(Ljava/lang/String;Ljava/lang/String;)Ljava/io/IOException;

    move-result-object v0

    throw v0
.end method

###### Class org.eclipse.jgit.transport.AmazonS3.AnonymousClass1 (org.eclipse.jgit.transport.AmazonS3$1)
.class Lorg/eclipse/jgit/transport/AmazonS3$1;
.super Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;
.source "AmazonS3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/AmazonS3;->beginPut(Ljava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/String;)Ljava/io/OutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/AmazonS3;

.field private final synthetic val$bucket:Ljava/lang/String;

.field private final synthetic val$key:Ljava/lang/String;

.field private final synthetic val$md5:Ljava/security/MessageDigest;

.field private final synthetic val$monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private final synthetic val$monitorTask:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/AmazonS3;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/security/MessageDigest;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/String;)V
    .registers 8

    .line 491
    iput-object p1, p0, Lorg/eclipse/jgit/transport/AmazonS3$1;->this$0:Lorg/eclipse/jgit/transport/AmazonS3;

    iput-object p3, p0, Lorg/eclipse/jgit/transport/AmazonS3$1;->val$bucket:Ljava/lang/String;

    iput-object p4, p0, Lorg/eclipse/jgit/transport/AmazonS3$1;->val$key:Ljava/lang/String;

    iput-object p5, p0, Lorg/eclipse/jgit/transport/AmazonS3$1;->val$md5:Ljava/security/MessageDigest;

    iput-object p6, p0, Lorg/eclipse/jgit/transport/AmazonS3$1;->val$monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    iput-object p7, p0, Lorg/eclipse/jgit/transport/AmazonS3$1;->val$monitorTask:Ljava/lang/String;

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;-><init>(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 494
    invoke-super {p0}, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->close()V

    .line 496
    :try_start_3
    iget-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3$1;->this$0:Lorg/eclipse/jgit/transport/AmazonS3;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/AmazonS3$1;->val$bucket:Ljava/lang/String;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/AmazonS3$1;->val$key:Ljava/lang/String;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/AmazonS3$1;->val$md5:Ljava/security/MessageDigest;

    invoke-virtual {v3}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v3

    iget-object v5, p0, Lorg/eclipse/jgit/transport/AmazonS3$1;->val$monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    .line 497
    iget-object v6, p0, Lorg/eclipse/jgit/transport/AmazonS3$1;->val$monitorTask:Ljava/lang/String;

    move-object v4, p0

    .line 496
    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/transport/AmazonS3;->putImpl(Ljava/lang/String;Ljava/lang/String;[BLorg/eclipse/jgit/util/TemporaryBuffer;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/String;)V
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_1b

    .line 499
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/AmazonS3$1;->destroy()V

    return-void

    :catchall_1b
    move-exception v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/AmazonS3$1;->destroy()V

    .line 500
    throw v0
.end method

###### Class org.eclipse.jgit.transport.AmazonS3.KeyInfo (org.eclipse.jgit.transport.AmazonS3$KeyInfo)
.class final Lorg/eclipse/jgit/transport/AmazonS3$KeyInfo;
.super Ljava/lang/Object;
.source "AmazonS3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/AmazonS3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "KeyInfo"
.end annotation


# instance fields
.field private final lastModifiedSecs:J

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;J)V
    .registers 4

    .line 703
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 704
    iput-object p1, p0, Lorg/eclipse/jgit/transport/AmazonS3$KeyInfo;->name:Ljava/lang/String;

    .line 705
    iput-wide p2, p0, Lorg/eclipse/jgit/transport/AmazonS3$KeyInfo;->lastModifiedSecs:J

    return-void
.end method


# virtual methods
.method public getLastModifiedSecs()J
    .registers 3

    .line 711
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/AmazonS3$KeyInfo;->lastModifiedSecs:J

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 708
    iget-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3$KeyInfo;->name:Ljava/lang/String;

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.AmazonS3.Keys (org.eclipse.jgit.transport.AmazonS3$Keys)
.class interface abstract Lorg/eclipse/jgit/transport/AmazonS3$Keys;
.super Ljava/lang/Object;
.source "AmazonS3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/AmazonS3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Keys"
.end annotation


# static fields
.field public static final ACCESS_KEY:Ljava/lang/String; = "accesskey"

.field public static final ACL:Ljava/lang/String; = "acl"

.field public static final AWS_API_SIGNATURE_VERSION:Ljava/lang/String; = "aws.api.signature.version"

.field public static final CRYPTO_ALG:Ljava/lang/String; = "crypto.algorithm"

.field public static final CRYPTO_VER:Ljava/lang/String; = "crypto.version"

.field public static final DOMAIN:Ljava/lang/String; = "domain"

.field public static final HTTP_RETRY:Ljava/lang/String; = "httpclient.retry-max"

.field public static final PASSWORD:Ljava/lang/String; = "password"

.field public static final REGION:Ljava/lang/String; = "region"

.field public static final SECRET_KEY:Ljava/lang/String; = "secretkey"

.field public static final TMP_DIR:Ljava/lang/String; = "tmpdir"

###### Class org.eclipse.jgit.transport.AmazonS3.ListParser (org.eclipse.jgit.transport.AmazonS3$ListParser)
.class final Lorg/eclipse/jgit/transport/AmazonS3$ListParser;
.super Lorg/xml/sax/helpers/DefaultHandler;
.source "AmazonS3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/AmazonS3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ListParser"
.end annotation


# instance fields
.field private final bucket:Ljava/lang/String;

.field private data:Ljava/lang/StringBuilder;

.field final entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/AmazonS3$KeyInfo;",
            ">;"
        }
    .end annotation
.end field

.field private keyLastModified:Ljava/time/Instant;

.field private keyName:Ljava/lang/String;

.field private final prefix:Ljava/lang/String;

.field final synthetic this$0:Lorg/eclipse/jgit/transport/AmazonS3;

.field truncated:Z


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/AmazonS3;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 728
    iput-object p1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->this$0:Lorg/eclipse/jgit/transport/AmazonS3;

    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    .line 716
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->entries:Ljava/util/List;

    .line 729
    iput-object p2, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->bucket:Ljava/lang/String;

    .line 730
    iput-object p3, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->prefix:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 801
    iget-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->data:Ljava/lang/StringBuilder;

    if-eqz v0, :cond_7

    .line 802
    invoke-virtual {v0, p1, p2, p3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    :cond_7
    return-void
.end method

.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const-string p1, "Key"

    .line 808
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 809
    iget-object p1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->data:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->prefix:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->keyName:Ljava/lang/String;

    goto :goto_61

    :cond_1b
    const-string p1, "IsTruncated"

    .line 810
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_32

    .line 811
    iget-object p1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->data:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "true"

    invoke-static {p2, p1}, Lorg/eclipse/jgit/util/StringUtils;->equalsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->truncated:Z

    goto :goto_61

    :cond_32
    const-string p1, "LastModified"

    .line 812
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_47

    .line 813
    iget-object p1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->data:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/time/Instant;->parse(Ljava/lang/CharSequence;)Ljava/time/Instant;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->keyLastModified:Ljava/time/Instant;

    goto :goto_61

    :cond_47
    const-string p1, "Contents"

    .line 814
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_61

    .line 815
    iget-object p1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->entries:Ljava/util/List;

    new-instance p2, Lorg/eclipse/jgit/transport/AmazonS3$KeyInfo;

    iget-object p3, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->keyName:Ljava/lang/String;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->keyLastModified:Ljava/time/Instant;

    invoke-virtual {v0}, Ljava/time/Instant;->getEpochSecond()J

    move-result-wide v0

    invoke-direct {p2, p3, v0, v1}, Lorg/eclipse/jgit/transport/AmazonS3$KeyInfo;-><init>(Ljava/lang/String;J)V

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_61
    :goto_61
    const/4 p1, 0x0

    .line 818
    iput-object p1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->data:Ljava/lang/StringBuilder;

    return-void
.end method

.method public ignorableWhitespace([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 794
    iget-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->data:Ljava/lang/StringBuilder;

    if-eqz v0, :cond_7

    .line 795
    invoke-virtual {v0, p1, p2, p3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    :cond_7
    return-void
.end method

.method list()V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 734
    new-instance v6, Ljava/util/TreeMap;

    invoke-direct {v6}, Ljava/util/TreeMap;-><init>()V

    .line 735
    iget-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->prefix:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_14

    const-string v0, "prefix"

    .line 736
    iget-object v1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->prefix:Ljava/lang/String;

    invoke-interface {v6, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 737
    :cond_14
    iget-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v7, 0x1

    if-nez v0, :cond_46

    .line 738
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->prefix:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->entries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v7

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/AmazonS3$KeyInfo;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/AmazonS3$KeyInfo;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "marker"

    invoke-interface {v6, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_46
    const/4 v8, 0x0

    move v9, v8

    .line 740
    :goto_48
    iget-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->this$0:Lorg/eclipse/jgit/transport/AmazonS3;

    iget v0, v0, Lorg/eclipse/jgit/transport/AmazonS3;->maxAttempts:I

    const-string v10, "Listing"

    if-ge v9, v0, :cond_d6

    .line 741
    iget-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->this$0:Lorg/eclipse/jgit/transport/AmazonS3;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->bucket:Ljava/lang/String;

    const-string v2, ""

    const-string v3, "GET"

    invoke-virtual {v0, v3, v1, v2, v6}, Lorg/eclipse/jgit/transport/AmazonS3;->open(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/net/HttpURLConnection;

    move-result-object v11

    .line 742
    iget-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->this$0:Lorg/eclipse/jgit/transport/AmazonS3;

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    move-object v1, v11

    move-object v2, v6

    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/transport/AmazonS3;->authorize(Ljava/net/HttpURLConnection;Ljava/util/Map;JLjava/lang/String;)V

    .line 743
    invoke-static {v11}, Lorg/eclipse/jgit/util/HttpSupport;->response(Ljava/net/HttpURLConnection;)I

    move-result v0

    const/16 v1, 0xc8

    if-eq v0, v1, :cond_7e

    const/16 v1, 0x1f4

    if-ne v0, v1, :cond_75

    add-int/lit8 v9, v9, 0x1

    goto :goto_48

    .line 772
    :cond_75
    iget-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->this$0:Lorg/eclipse/jgit/transport/AmazonS3;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->prefix:Ljava/lang/String;

    invoke-virtual {v0, v10, v1, v11}, Lorg/eclipse/jgit/transport/AmazonS3;->error(Ljava/lang/String;Ljava/lang/String;Ljava/net/HttpURLConnection;)Ljava/io/IOException;

    move-result-object v0

    throw v0

    .line 745
    :cond_7e
    iput-boolean v8, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->truncated:Z

    const/4 v0, 0x0

    .line 746
    iput-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->data:Ljava/lang/StringBuilder;

    .line 747
    iput-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->keyName:Ljava/lang/String;

    .line 748
    iput-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->keyLastModified:Ljava/time/Instant;

    .line 752
    :try_start_87
    invoke-static {}, Lorg/xml/sax/helpers/XMLReaderFactory;->createXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v1
    :try_end_8b
    .catch Lorg/xml/sax/SAXException; {:try_start_87 .. :try_end_8b} :catch_c9

    .line 757
    invoke-interface {v1, p0}, Lorg/xml/sax/XMLReader;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    .line 758
    :try_start_8e
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_92
    .catchall {:try_start_8e .. :try_end_92} :catchall_a7

    .line 759
    :try_start_92
    new-instance v3, Lorg/xml/sax/InputSource;

    invoke-direct {v3, v2}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/InputStream;)V

    invoke-interface {v1, v3}, Lorg/xml/sax/XMLReader;->parse(Lorg/xml/sax/InputSource;)V
    :try_end_9a
    .catchall {:try_start_92 .. :try_end_9a} :catchall_a0

    if-eqz v2, :cond_9f

    .line 760
    :try_start_9c
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    :cond_9f
    return-void

    :catchall_a0
    move-exception v0

    if-eqz v2, :cond_a6

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    :cond_a6
    throw v0
    :try_end_a7
    .catchall {:try_start_9c .. :try_end_a7} :catchall_a7

    :catchall_a7
    move-exception v1

    if-eqz v0, :cond_b0

    if-eq v0, v1, :cond_b1

    :try_start_ac
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_b1

    :cond_b0
    move-object v0, v1

    :cond_b1
    :goto_b1
    throw v0
    :try_end_b2
    .catch Lorg/xml/sax/SAXException; {:try_start_ac .. :try_end_b2} :catch_b2

    :catch_b2
    move-exception v0

    .line 761
    new-instance v1, Ljava/io/IOException;

    .line 763
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->errorListing:Ljava/lang/String;

    new-array v3, v7, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->prefix:Ljava/lang/String;

    aput-object v4, v3, v8

    .line 762
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 761
    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_c9
    move-exception v0

    .line 754
    new-instance v1, Ljava/io/IOException;

    .line 755
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->noXMLParserAvailable:Ljava/lang/String;

    .line 754
    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 775
    :cond_d6
    iget-object v0, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->this$0:Lorg/eclipse/jgit/transport/AmazonS3;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->prefix:Ljava/lang/String;

    invoke-virtual {v0, v10, v1}, Lorg/eclipse/jgit/transport/AmazonS3;->maxAttempts(Ljava/lang/String;Ljava/lang/String;)Ljava/io/IOException;

    move-result-object v0

    throw v0
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const-string p1, "Key"

    .line 782
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_18

    const-string p1, "IsTruncated"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_18

    const-string p1, "LastModified"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 783
    :cond_18
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->data:Ljava/lang/StringBuilder;

    :cond_1f
    const-string p1, "Contents"

    .line 785
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2c

    const/4 p1, 0x0

    .line 786
    iput-object p1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->keyName:Ljava/lang/String;

    .line 787
    iput-object p1, p0, Lorg/eclipse/jgit/transport/AmazonS3$ListParser;->keyLastModified:Ljava/time/Instant;

    :cond_2c
    return-void
.end method

###### Class org.eclipse.jgit.transport.AmazonS3$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.AmazonS3$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/AmazonS3$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToLongFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsLong(Ljava/lang/Object;)J
    .registers 4

    check-cast p1, Lorg/eclipse/jgit/transport/AmazonS3$KeyInfo;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/AmazonS3$KeyInfo;->getLastModifiedSecs()J

    move-result-wide v0

    return-wide v0
.end method

###### Class org.eclipse.jgit.transport.AmazonS3$$ExternalSyntheticLambda1 (org.eclipse.jgit.transport.AmazonS3$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/transport/AmazonS3$$ExternalSyntheticLambda1;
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

    check-cast p1, Lorg/eclipse/jgit/transport/AmazonS3$KeyInfo;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/AmazonS3$KeyInfo;->getName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
