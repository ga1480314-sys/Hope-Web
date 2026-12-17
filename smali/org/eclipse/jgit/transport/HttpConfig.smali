###### Class org.eclipse.jgit.transport.HttpConfig (org.eclipse.jgit.transport.HttpConfig)
.class public Lorg/eclipse/jgit/transport/HttpConfig;
.super Ljava/lang/Object;
.source "HttpConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;
    }
.end annotation


# static fields
.field public static final COOKIE_FILE_CACHE_LIMIT_KEY:Ljava/lang/String; = "cookieFileCacheLimit"

.field public static final COOKIE_FILE_KEY:Ljava/lang/String; = "cookieFile"

.field private static final DEFAULT_COOKIE_FILE_CACHE_LIMIT:I = 0xa

.field private static final DEFAULT_MAX_REDIRECTS:I = 0x5

.field private static final ENV_HTTP_USER_AGENT:Ljava/lang/String; = "GIT_HTTP_USER_AGENT"

.field public static final EXTRA_HEADER:Ljava/lang/String; = "extraHeader"

.field public static final FOLLOW_REDIRECTS_KEY:Ljava/lang/String; = "followRedirects"

.field private static final FTP:Ljava/lang/String; = "ftp"

.field public static final HTTP:Ljava/lang/String; = "http"

.field private static final LOG:Lorg/slf4j/Logger;

.field private static final MAX_REDIRECTS:I

.field public static final MAX_REDIRECTS_KEY:Ljava/lang/String; = "maxRedirects"

.field private static final MAX_REDIRECT_SYSTEM_PROPERTY:Ljava/lang/String; = "http.maxRedirects"

.field public static final POST_BUFFER_KEY:Ljava/lang/String; = "postBuffer"

.field public static final SAVE_COOKIES_KEY:Ljava/lang/String; = "saveCookies"

.field public static final SSL_VERIFY_KEY:Ljava/lang/String; = "sslVerify"

.field public static final USER_AGENT:Ljava/lang/String; = "userAgent"


# instance fields
.field private cookieFile:Ljava/lang/String;

.field private cookieFileCacheLimit:I

.field private extraHeaders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private followRedirects:Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

.field private maxRedirects:I

.field private postBuffer:I

.field private saveCookies:Z

.field private sslVerify:Z

.field private userAgent:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 43
    const-class v0, Lorg/eclipse/jgit/transport/HttpConfig;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/transport/HttpConfig;->LOG:Lorg/slf4j/Logger;

    .line 104
    new-instance v0, Lorg/eclipse/jgit/transport/HttpConfig$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/HttpConfig$1;-><init>()V

    .line 122
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/HttpConfig$1;->get()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 104
    sput v0, Lorg/eclipse/jgit/transport/HttpConfig;->MAX_REDIRECTS:I

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/transport/URIish;)V
    .registers 3

    .line 276
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 277
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/HttpConfig;->init(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/transport/URIish;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/transport/URIish;)V
    .registers 5

    .line 287
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 290
    :try_start_3
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->getUserConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_b} :catch_11
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_3 .. :try_end_b} :catch_f

    .line 297
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/transport/HttpConfig;->init(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/transport/URIish;)V

    return-void

    :catch_f
    move-exception v0

    goto :goto_12

    :catch_11
    move-exception v0

    .line 293
    :goto_12
    sget-object v1, Lorg/eclipse/jgit/transport/HttpConfig;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 294
    new-instance v0, Lorg/eclipse/jgit/lib/Config;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/Config;-><init>()V

    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/transport/HttpConfig;->init(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/transport/URIish;)V

    return-void
.end method

.method static synthetic access$0()Lorg/slf4j/Logger;
    .registers 1

    .line 43
    sget-object v0, Lorg/eclipse/jgit/transport/HttpConfig;->LOG:Lorg/slf4j/Logger;

    return-object v0
.end method

.method private compare(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    if-nez p1, :cond_8

    if-nez p2, :cond_6

    const/4 p1, 0x1

    return p1

    :cond_6
    const/4 p1, 0x0

    return p1

    .line 472
    :cond_8
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private defaultedPort(ILjava/lang/String;)I
    .registers 3

    if-ltz p1, :cond_3

    return p1

    :cond_3
    const-string p1, "ftp"

    .line 479
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_e

    const/16 p1, 0x15

    return p1

    :cond_e
    const-string p1, "http"

    .line 481
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_19

    const/16 p1, 0x50

    return p1

    :cond_19
    const/16 p1, 0x1bb

    return p1
.end method

.method private findLastEmpty([Ljava/lang/String;)I
    .registers 4

    .line 381
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    :goto_3
    if-gez v0, :cond_7

    const/4 p1, -0x1

    return p1

    .line 382
    :cond_7
    aget-object v1, p1, v0

    if-nez v1, :cond_c

    return v0

    :cond_c
    add-int/lit8 v0, v0, -0x1

    goto :goto_3
.end method

.method private findMatch(Ljava/util/Set;Lorg/eclipse/jgit/transport/URIish;)Ljava/lang/String;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/eclipse/jgit/transport/URIish;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 404
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 405
    invoke-static {v0}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    const/4 v3, 0x0

    if-eqz v1, :cond_14

    .line 407
    invoke-static {v0}, Lorg/eclipse/jgit/transport/HttpConfig;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_14

    return-object v3

    .line 413
    :cond_14
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v4, -0x1

    const/4 v5, 0x0

    move v6, v5

    :cond_1b
    :goto_1b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_22

    return-object v3

    :cond_22
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 415
    :try_start_28
    new-instance v8, Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {v8, v7}, Lorg/eclipse/jgit/transport/URIish;-><init>(Ljava/lang/String;)V

    .line 417
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object v10

    invoke-direct {p0, v9, v10}, Lorg/eclipse/jgit/transport/HttpConfig;->compare(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1b

    .line 418
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object v10

    invoke-direct {p0, v9, v10}, Lorg/eclipse/jgit/transport/HttpConfig;->compare(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_4a

    goto :goto_1b

    .line 422
    :cond_4a
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result v9

    .line 423
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object v10

    .line 422
    invoke-direct {p0, v9, v10}, Lorg/eclipse/jgit/transport/HttpConfig;->defaultedPort(ILjava/lang/String;)I

    move-result v9

    .line 423
    invoke-virtual {v8}, Lorg/eclipse/jgit/transport/URIish;->getPort()I

    move-result v10

    .line 424
    invoke-virtual {v8}, Lorg/eclipse/jgit/transport/URIish;->getScheme()Ljava/lang/String;

    move-result-object v11

    .line 423
    invoke-direct {p0, v10, v11}, Lorg/eclipse/jgit/transport/HttpConfig;->defaultedPort(ILjava/lang/String;)I

    move-result v10

    if-eq v9, v10, :cond_65

    goto :goto_1b

    .line 429
    :cond_65
    invoke-virtual {v8}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_7c

    .line 430
    invoke-virtual {v8}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7a

    goto :goto_1b

    :cond_7a
    move v9, v2

    goto :goto_7d

    :cond_7c
    move v9, v5

    .line 436
    :goto_7d
    invoke-virtual {v8}, Lorg/eclipse/jgit/transport/URIish;->getPath()Ljava/lang/String;

    move-result-object v8

    .line 438
    invoke-static {v8}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_89

    move v8, v5

    goto :goto_93

    :cond_89
    if-nez v1, :cond_8c

    goto :goto_1b

    .line 445
    :cond_8c
    invoke-static {v0, v8}, Lorg/eclipse/jgit/transport/HttpConfig;->segmentCompare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v8
    :try_end_90
    .catch Ljava/net/URISyntaxException; {:try_start_28 .. :try_end_90} :catch_a2

    if-gez v8, :cond_93

    goto :goto_1b

    :cond_93
    :goto_93
    if-gt v8, v4, :cond_9d

    if-nez v6, :cond_1b

    if-eqz v9, :cond_1b

    if-ltz v8, :cond_1b

    if-ne v8, v4, :cond_1b

    :cond_9d
    move-object v3, v7

    move v4, v8

    move v6, v9

    goto/16 :goto_1b

    .line 461
    :catch_a2
    sget-object v8, Lorg/eclipse/jgit/transport/HttpConfig;->LOG:Lorg/slf4j/Logger;

    .line 462
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v9

    iget-object v9, v9, Lorg/eclipse/jgit/internal/JGitText;->httpConfigInvalidURL:Ljava/lang/String;

    new-array v10, v2, [Ljava/lang/Object;

    aput-object v7, v10, v5

    invoke-static {v9, v10}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 461
    invoke-interface {v8, v7}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    goto/16 :goto_1b
.end method

.method private init(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/transport/URIish;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    const/high16 v1, 0x100000

    const-string v8, "http"

    const-string v9, "postBuffer"

    .line 302
    invoke-virtual {v7, v8, v9, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v10

    const-string v11, "sslVerify"

    const/4 v12, 0x1

    .line 304
    invoke-virtual {v7, v8, v11, v12}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v13

    .line 306
    invoke-static {}, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;->values()[Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    move-result-object v2

    const-string v3, "http"

    const/4 v4, 0x0

    const-string v5, "followRedirects"

    .line 307
    sget-object v6, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;->INITIAL:Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    move-object/from16 v1, p1

    .line 305
    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/lib/Config;->getEnum([Ljava/lang/Enum;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    .line 309
    sget v1, Lorg/eclipse/jgit/transport/HttpConfig;->MAX_REDIRECTS:I

    const-string v14, "maxRedirects"

    .line 308
    invoke-virtual {v7, v8, v14, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    if-gez v2, :cond_35

    move v15, v1

    goto :goto_36

    :cond_35
    move v15, v2

    :goto_36
    const/4 v1, 0x0

    const-string v5, "userAgent"

    .line 313
    invoke-virtual {v7, v8, v1, v5}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_43

    .line 315
    invoke-static {v2}, Lorg/eclipse/jgit/transport/UserAgent;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 317
    :cond_43
    iput-object v2, v0, Lorg/eclipse/jgit/transport/HttpConfig;->userAgent:Ljava/lang/String;

    const-string v4, "extraHeader"

    .line 318
    invoke-virtual {v7, v8, v1, v4}, Lorg/eclipse/jgit/lib/Config;->getStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 321
    invoke-direct {v0, v2}, Lorg/eclipse/jgit/transport/HttpConfig;->findLastEmpty([Ljava/lang/String;)I

    move-result v3

    add-int/2addr v3, v12

    if-lez v3, :cond_59

    .line 323
    array-length v12, v2

    invoke-static {v2, v3, v12}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 325
    :cond_59
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lorg/eclipse/jgit/transport/HttpConfig;->extraHeaders:Ljava/util/List;

    const-string v12, "cookieFile"

    .line 326
    invoke-virtual {v7, v8, v1, v12}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/eclipse/jgit/transport/HttpConfig;->cookieFile:Ljava/lang/String;

    const/4 v1, 0x0

    const-string v3, "saveCookies"

    .line 327
    invoke-virtual {v7, v8, v3, v1}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lorg/eclipse/jgit/transport/HttpConfig;->saveCookies:Z

    const-string v1, "cookieFileCacheLimit"

    const/16 v2, 0xa

    .line 328
    invoke-virtual {v7, v8, v1, v2}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lorg/eclipse/jgit/transport/HttpConfig;->cookieFileCacheLimit:I

    .line 330
    invoke-virtual {v7, v8}, Lorg/eclipse/jgit/lib/Config;->getSubsections(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    move-object/from16 v2, p2

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/HttpConfig;->findMatch(Ljava/util/Set;Lorg/eclipse/jgit/transport/URIish;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_ef

    .line 334
    invoke-virtual {v7, v8, v2, v9, v10}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v10

    .line 336
    invoke-virtual {v7, v8, v2, v11, v13}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v13

    .line 338
    invoke-static {}, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;->values()[Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    move-result-object v9

    const-string v11, "http"

    const-string v16, "followRedirects"

    move-object/from16 v1, p1

    move-object/from16 p2, v2

    move-object v2, v9

    move-object v9, v3

    move-object v3, v11

    move-object v11, v4

    move-object/from16 v4, p2

    move/from16 v17, v10

    move-object v10, v5

    move-object/from16 v5, v16

    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/lib/Config;->getEnum([Ljava/lang/Enum;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    move-object/from16 v1, p2

    .line 340
    invoke-virtual {v7, v8, v1, v14, v15}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    if-ltz v2, :cond_b5

    move v15, v2

    .line 345
    :cond_b5
    invoke-virtual {v7, v8, v1, v10}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_c1

    .line 348
    invoke-static {v2}, Lorg/eclipse/jgit/transport/UserAgent;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lorg/eclipse/jgit/transport/HttpConfig;->userAgent:Ljava/lang/String;

    .line 350
    :cond_c1
    invoke-virtual {v7, v8, v1, v11}, Lorg/eclipse/jgit/lib/Config;->getStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 352
    array-length v3, v2

    if-lez v3, :cond_dd

    .line 353
    invoke-direct {v0, v2}, Lorg/eclipse/jgit/transport/HttpConfig;->findLastEmpty([Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    if-lez v3, :cond_d7

    .line 357
    array-length v4, v2

    .line 355
    invoke-static {v2, v3, v4}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 359
    :cond_d7
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lorg/eclipse/jgit/transport/HttpConfig;->extraHeaders:Ljava/util/List;

    .line 361
    :cond_dd
    invoke-virtual {v7, v8, v1, v12}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_e5

    .line 364
    iput-object v2, v0, Lorg/eclipse/jgit/transport/HttpConfig;->cookieFile:Ljava/lang/String;

    .line 367
    :cond_e5
    iget-boolean v2, v0, Lorg/eclipse/jgit/transport/HttpConfig;->saveCookies:Z

    .line 366
    invoke-virtual {v7, v8, v1, v9, v2}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lorg/eclipse/jgit/transport/HttpConfig;->saveCookies:Z

    move/from16 v10, v17

    .line 370
    :cond_ef
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v1

    const-string v2, "GIT_HTTP_USER_AGENT"

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/util/SystemReader;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 371
    invoke-static {v1}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_105

    .line 372
    invoke-static {v1}, Lorg/eclipse/jgit/transport/UserAgent;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/eclipse/jgit/transport/HttpConfig;->userAgent:Ljava/lang/String;

    .line 374
    :cond_105
    iput v10, v0, Lorg/eclipse/jgit/transport/HttpConfig;->postBuffer:I

    .line 375
    iput-boolean v13, v0, Lorg/eclipse/jgit/transport/HttpConfig;->sslVerify:Z

    .line 376
    iput-object v6, v0, Lorg/eclipse/jgit/transport/HttpConfig;->followRedirects:Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    .line 377
    iput v15, v0, Lorg/eclipse/jgit/transport/HttpConfig;->maxRedirects:I

    return-void
.end method

.method static normalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    .line 510
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 511
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/16 v2, 0x2f

    .line 512
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v0, :cond_1a

    .line 513
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-ne v5, v2, :cond_1a

    move v5, v3

    goto :goto_1b

    :cond_1a
    move v5, v4

    :goto_1b
    if-lt v5, v0, :cond_44

    .line 542
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-le v4, v3, :cond_3f

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v4

    if-ne v4, v2, :cond_3f

    if-lez v0, :cond_3f

    sub-int/2addr v0, v3

    .line 543
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    if-eq p0, v2, :cond_3f

    .line 546
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    sub-int/2addr p0, v3

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 548
    :cond_3f
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 517
    :cond_44
    invoke-virtual {p0, v2, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v6

    if-gez v6, :cond_4b

    move v6, v0

    :cond_4b
    if-eq v6, v5, :cond_a1

    add-int/lit8 v7, v5, 0x1

    const/16 v8, 0x2e

    if-ne v6, v7, :cond_59

    .line 521
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-eq v9, v8, :cond_a1

    :cond_59
    add-int/lit8 v9, v5, 0x2

    if-ne v6, v9, :cond_98

    .line 523
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-ne v9, v8, :cond_98

    .line 524
    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v8, :cond_98

    .line 526
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x2

    :goto_6f
    if-ltz v5, :cond_7b

    .line 527
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v7

    if-ne v7, v2, :cond_78

    goto :goto_7b

    :cond_78
    add-int/lit8 v5, v5, -0x1

    goto :goto_6f

    :cond_7b
    :goto_7b
    if-gez v5, :cond_92

    .line 531
    sget-object v0, Lorg/eclipse/jgit/transport/HttpConfig;->LOG:Lorg/slf4j/Logger;

    .line 532
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->httpConfigCannotNormalizeURL:Ljava/lang/String;

    new-array v2, v3, [Ljava/lang/Object;

    aput-object p0, v2, v4

    .line 531
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_92
    add-int/lit8 v5, v5, 0x1

    .line 535
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_a1

    :cond_98
    add-int/lit8 v7, v6, 0x1

    .line 538
    invoke-static {v0, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-virtual {v1, p0, v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    :cond_a1
    :goto_a1
    add-int/lit8 v5, v6, 0x1

    goto/16 :goto_1b
.end method

.method static segmentCompare(Ljava/lang/String;Ljava/lang/String;)I
    .registers 6

    .line 491
    invoke-static {p1}, Lorg/eclipse/jgit/transport/HttpConfig;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, -0x1

    if-eqz p1, :cond_2d

    .line 492
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_2d

    .line 498
    :cond_e
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 499
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-eq v2, v1, :cond_2c

    add-int/lit8 v3, v2, -0x1

    .line 500
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v3, 0x2f

    if-eq p1, v3, :cond_2c

    if-ge v2, v1, :cond_2b

    .line 501
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result p0

    if-ne p0, v3, :cond_2b

    goto :goto_2c

    :cond_2b
    return v0

    :cond_2c
    :goto_2c
    return v2

    :cond_2d
    :goto_2d
    return v0
.end method


# virtual methods
.method public getCookieFile()Ljava/lang/String;
    .registers 2

    .line 241
    iget-object v0, p0, Lorg/eclipse/jgit/transport/HttpConfig;->cookieFile:Ljava/lang/String;

    return-object v0
.end method

.method public getCookieFileCacheLimit()I
    .registers 2

    .line 264
    iget v0, p0, Lorg/eclipse/jgit/transport/HttpConfig;->cookieFileCacheLimit:I

    return v0
.end method

.method public getExtraHeaders()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 230
    iget-object v0, p0, Lorg/eclipse/jgit/transport/HttpConfig;->extraHeaders:Ljava/util/List;

    if-nez v0, :cond_8

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :cond_8
    return-object v0
.end method

.method public getFollowRedirects()Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;
    .registers 2

    .line 200
    iget-object v0, p0, Lorg/eclipse/jgit/transport/HttpConfig;->followRedirects:Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    return-object v0
.end method

.method public getMaxRedirects()I
    .registers 2

    .line 209
    iget v0, p0, Lorg/eclipse/jgit/transport/HttpConfig;->maxRedirects:I

    return v0
.end method

.method public getPostBuffer()I
    .registers 2

    .line 182
    iget v0, p0, Lorg/eclipse/jgit/transport/HttpConfig;->postBuffer:I

    return v0
.end method

.method public getSaveCookies()Z
    .registers 2

    .line 252
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/HttpConfig;->saveCookies:Z

    return v0
.end method

.method public getUserAgent()Ljava/lang/String;
    .registers 2

    .line 219
    iget-object v0, p0, Lorg/eclipse/jgit/transport/HttpConfig;->userAgent:Ljava/lang/String;

    return-object v0
.end method

.method public isSslVerify()Z
    .registers 2

    .line 191
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/HttpConfig;->sslVerify:Z

    return v0
.end method

###### Class org.eclipse.jgit.transport.HttpConfig.AnonymousClass1 (org.eclipse.jgit.transport.HttpConfig$1)
.class Lorg/eclipse/jgit/transport/HttpConfig$1;
.super Ljava/lang/Object;
.source "HttpConfig.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/HttpConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/Integer;
    .registers 8

    .line 108
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    const-string v1, "http.maxRedirects"

    .line 109
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/SystemReader;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x5

    .line 110
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v0, :cond_37

    .line 113
    :try_start_11
    invoke-static {v0}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m$1(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2
    :try_end_19
    .catch Ljava/lang/NumberFormatException; {:try_start_11 .. :try_end_19} :catch_1a

    goto :goto_37

    .line 115
    :catch_1a
    invoke-static {}, Lorg/eclipse/jgit/transport/HttpConfig;->access$0()Lorg/slf4j/Logger;

    move-result-object v3

    .line 116
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->invalidSystemProperty:Ljava/lang/String;

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v1, v5, v6

    const/4 v1, 0x1

    aput-object v0, v5, v1

    const/4 v0, 0x2

    aput-object v2, v5, v0

    .line 115
    invoke-static {v4, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    :cond_37
    :goto_37
    return-object v2
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/HttpConfig$1;->get()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.HttpConfig.HttpRedirectMode (org.eclipse.jgit.transport.HttpConfig$HttpRedirectMode)
.class public final enum Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;
.super Ljava/lang/Enum;
.source "HttpConfig.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/Config$ConfigEnum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/HttpConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "HttpRedirectMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;",
        ">;",
        "Lorg/eclipse/jgit/lib/Config$ConfigEnum;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

.field public static final enum FALSE:Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

.field public static final enum INITIAL:Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

.field public static final enum TRUE:Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;


# instance fields
.field private final configValue:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 131
    new-instance v0, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    const-string v1, "true"

    const-string v2, "TRUE"

    const/4 v3, 0x0

    .line 132
    invoke-direct {v0, v2, v3, v1}, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;->TRUE:Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    .line 137
    new-instance v1, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    const-string v2, "initial"

    const-string v4, "INITIAL"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;->INITIAL:Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    .line 139
    new-instance v2, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    const-string v4, "false"

    const-string v6, "FALSE"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;->FALSE:Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    const/4 v4, 0x3

    new-array v4, v4, [Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    aput-object v0, v4, v3

    aput-object v1, v4, v5

    aput-object v2, v4, v7

    .line 129
    sput-object v4, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    .line 143
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 144
    iput-object p3, p0, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;->configValue:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public matchConfigValue(Ljava/lang/String;)Z
    .registers 3

    .line 154
    iget-object v0, p0, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;->configValue:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public toConfigValue()Ljava/lang/String;
    .registers 2

    .line 149
    iget-object v0, p0, Lorg/eclipse/jgit/transport/HttpConfig$HttpRedirectMode;->configValue:Ljava/lang/String;

    return-object v0
.end method
