###### Class org.eclipse.jgit.internal.transport.http.NetscapeCookieFile (org.eclipse.jgit.internal.transport.http.NetscapeCookieFile)
.class public final Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;
.super Ljava/lang/Object;
.source "NetscapeCookieFile.java"


# static fields
.field private static final COLUMN_SEPARATOR:Ljava/lang/String; = "\t"

.field private static final HTTP_ONLY_PREAMBLE:Ljava/lang/String; = "#HttpOnly_"

.field private static final LINE_SEPARATOR:Ljava/lang/String; = "\n"

.field private static final LOCK_ACQUIRE_MAX_RETRY_COUNT:I = 0x4

.field private static final LOCK_ACQUIRE_RETRY_SLEEP:I = 0x1f4

.field private static final LOG:Lorg/slf4j/Logger;


# instance fields
.field private cookies:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/net/HttpCookie;",
            ">;"
        }
    .end annotation
.end field

.field private final createdAt:Ljava/time/Instant;

.field private hash:[B

.field private final path:Ljava/nio/file/Path;

.field private snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 102
    const-class v0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    .line 101
    sput-object v0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->LOG:Lorg/slf4j/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/nio/file/Path;)V
    .registers 3

    .line 109
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;-><init>(Ljava/nio/file/Path;Ljava/time/Instant;)V

    return-void
.end method

.method constructor <init>(Ljava/nio/file/Path;Ljava/time/Instant;)V
    .registers 4

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 99
    iput-object v0, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->cookies:Ljava/util/Set;

    .line 113
    iput-object p1, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->path:Ljava/nio/file/Path;

    .line 114
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->DIRTY:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    iput-object p1, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 115
    iput-object p2, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->createdAt:Ljava/time/Instant;

    return-void
.end method

.method private getFileContentIfModified()[B
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 271
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->getPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-interface {v0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v0

    .line 272
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_2a

    .line 273
    sget-object v1, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->LOG:Lorg/slf4j/Logger;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->missingCookieFile:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    .line 274
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v3

    .line 273
    invoke-static {v4, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    new-array v0, v3, [B

    return-object v0

    :cond_2a
    move v1, v3

    .line 278
    :goto_2b
    iget-object v4, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 279
    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v5

    .line 281
    :try_start_31
    invoke-static {v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/File;)[B

    move-result-object v6

    .line 282
    invoke-static {v6}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->hash([B)[B

    move-result-object v7

    .line 283
    iget-object v8, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->hash:[B

    invoke-static {v8, v7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v8

    if-eqz v8, :cond_4e

    .line 284
    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->equals(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;)Z

    move-result v7

    if-eqz v7, :cond_4b

    .line 285
    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->setClean(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;)V

    goto :goto_52

    .line 287
    :cond_4b
    iput-object v5, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    goto :goto_52

    .line 290
    :cond_4e
    iput-object v5, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 291
    iput-object v7, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->hash:[B
    :try_end_52
    .catch Ljava/io/FileNotFoundException; {:try_start_31 .. :try_end_52} :catch_95
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_52} :catch_53

    :goto_52
    return-object v6

    :catch_53
    move-exception v4

    .line 297
    invoke-static {v4}, Lorg/eclipse/jgit/util/FileUtils;->isStaleFileHandle(Ljava/io/IOException;)Z

    move-result v5

    if-eqz v5, :cond_7d

    const/4 v5, 0x5

    if-ge v1, v5, :cond_7d

    .line 299
    sget-object v5, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->LOG:Lorg/slf4j/Logger;

    invoke-interface {v5}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result v6

    if-eqz v6, :cond_7a

    .line 301
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->configHandleIsStale:Ljava/lang/String;

    new-array v7, v2, [Ljava/lang/Object;

    .line 302
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v3

    .line 300
    invoke-static {v6, v7}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6, v4}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_7a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    .line 307
    :cond_7d
    new-instance v0, Ljava/io/IOException;

    .line 308
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotReadFile:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->getPath()Ljava/nio/file/Path;

    move-result-object v5

    aput-object v5, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 307
    invoke-direct {v0, v1, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_95
    move-exception v0

    .line 295
    throw v0
.end method

.method private static hash([B)[B
    .registers 2

    .line 315
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    return-object p0
.end method

.method static mergeCookies(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;
    .registers 3
    .param p1    # Ljava/util/Set;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/net/HttpCookie;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/net/HttpCookie;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/net/HttpCookie;",
            ">;"
        }
    .end annotation

    .line 455
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0, p0}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    if-eqz p1, :cond_a

    .line 457
    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_a
    return-object v0
.end method

.method private static parseCookieFile([BLjava/time/Instant;)Ljava/util/Set;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/time/Instant;",
            ")",
            "Ljava/util/Set<",
            "Ljava/net/HttpCookie;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 188
    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-static {v0, p0}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[B)Ljava/lang/String;

    move-result-object p0

    .line 190
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    const/4 v1, 0x0

    .line 191
    :try_start_c
    new-instance v2, Ljava/io/BufferedReader;

    .line 192
    new-instance v3, Ljava/io/StringReader;

    invoke-direct {v3, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    .line 191
    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_16
    .catchall {:try_start_c .. :try_end_16} :catchall_30

    .line 194
    :cond_16
    :goto_16
    :try_start_16
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0
    :try_end_1a
    .catchall {:try_start_16 .. :try_end_1a} :catchall_2a

    if-nez p0, :cond_20

    .line 200
    :try_start_1c
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_30

    return-object v0

    .line 195
    :cond_20
    :try_start_20
    invoke-static {p0, p1}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->parseLine(Ljava/lang/String;Ljava/time/Instant;)Ljava/net/HttpCookie;

    move-result-object p0

    if-eqz p0, :cond_16

    .line 197
    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_29
    .catchall {:try_start_20 .. :try_end_29} :catchall_2a

    goto :goto_16

    :catchall_2a
    move-exception p0

    move-object v1, p0

    .line 200
    :try_start_2c
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    throw v1
    :try_end_30
    .catchall {:try_start_2c .. :try_end_30} :catchall_30

    :catchall_30
    move-exception p0

    if-eqz v1, :cond_39

    if-eq v1, p0, :cond_38

    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_38
    move-object p0, v1

    :cond_39
    throw p0
.end method

.method private static parseLine(Ljava/lang/String;Ljava/time/Instant;)Ljava/net/HttpCookie;
    .registers 10

    .line 206
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_b8

    const-string v0, "#"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v2, "#HttpOnly_"

    if-eqz v0, :cond_19

    .line 207
    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_19

    goto/16 :goto_b8

    :cond_19
    const-string v0, "\t"

    const/4 v3, 0x7

    .line 210
    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v0, :cond_a4

    .line 215
    array-length v6, v0

    const/4 v7, 0x2

    if-lt v6, v3, :cond_89

    const/4 p0, 0x5

    .line 220
    aget-object p0, v0, p0

    const/4 v3, 0x6

    .line 221
    aget-object v3, v0, v3

    .line 222
    new-instance v6, Ljava/net/HttpCookie;

    invoke-direct {v6, p0, v3}, Ljava/net/HttpCookie;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    aget-object p0, v0, v4

    .line 225
    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_44

    .line 226
    invoke-virtual {v6, v5}, Ljava/net/HttpCookie;->setHttpOnly(Z)V

    const/16 v2, 0xa

    .line 227
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_44
    const-string v2, "."

    .line 231
    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_50

    .line 232
    invoke-virtual {p0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 234
    :cond_50
    invoke-virtual {v6, p0}, Ljava/net/HttpCookie;->setDomain(Ljava/lang/String;)V

    .line 237
    aget-object p0, v0, v7

    invoke-virtual {v6, p0}, Ljava/net/HttpCookie;->setPath(Ljava/lang/String;)V

    const/4 p0, 0x3

    .line 238
    aget-object p0, v0, p0

    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-virtual {v6, p0}, Ljava/net/HttpCookie;->setSecure(Z)V

    const/4 p0, 0x4

    .line 240
    aget-object v2, v0, p0

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 243
    aget-object p0, v0, p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v0, 0xd

    if-ne p0, v0, :cond_79

    .line 244
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v2, v3}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide v2

    .line 246
    :cond_79
    invoke-virtual {p1}, Ljava/time/Instant;->getEpochSecond()J

    move-result-wide p0

    sub-long/2addr v2, p0

    const-wide/16 p0, 0x0

    cmp-long p0, v2, p0

    if-gtz p0, :cond_85

    return-object v1

    .line 250
    :cond_85
    invoke-virtual {v6, v2, v3}, Ljava/net/HttpCookie;->setMaxAge(J)V

    return-object v6

    .line 216
    :cond_89
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 217
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->couldNotFindSixTabsInLine:Ljava/lang/String;

    new-array v2, v7, [Ljava/lang/Object;

    .line 218
    array-length v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v4

    aput-object p0, v2, v5

    .line 216
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 212
    :cond_a4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 213
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->couldNotFindTabInLine:Ljava/lang/String;

    new-array v1, v5, [Ljava/lang/Object;

    aput-object p0, v1, v4

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 212
    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_b8
    :goto_b8
    return-object v1
.end method

.method static write(Ljava/io/Writer;Ljava/util/Collection;Ljava/net/URL;Ljava/time/Instant;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/Writer;",
            "Ljava/util/Collection<",
            "Ljava/net/HttpCookie;",
            ">;",
            "Ljava/net/URL;",
            "Ljava/time/Instant;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 396
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/HttpCookie;

    .line 397
    invoke-static {p0, v0, p2, p3}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->writeCookie(Ljava/io/Writer;Ljava/net/HttpCookie;Ljava/net/URL;Ljava/time/Instant;)V

    goto :goto_4
.end method

.method private static writeCookie(Ljava/io/Writer;Ljava/net/HttpCookie;Ljava/net/URL;Ljava/time/Instant;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 404
    invoke-virtual {p1}, Ljava/net/HttpCookie;->getMaxAge()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_b

    return-void

    .line 408
    :cond_b
    invoke-virtual {p1}, Ljava/net/HttpCookie;->isHttpOnly()Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "#HttpOnly_"

    goto :goto_16

    :cond_14
    const-string v0, ""

    .line 411
    :goto_16
    invoke-virtual {p1}, Ljava/net/HttpCookie;->getDomain()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2e

    .line 412
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/HttpCookie;->getDomain()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3f

    .line 414
    :cond_2e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 416
    :goto_3f
    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v0, "\t"

    .line 417
    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v1, "TRUE"

    .line 418
    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 419
    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 420
    invoke-virtual {p1}, Ljava/net/HttpCookie;->getPath()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_59

    .line 422
    invoke-virtual {p2}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 424
    :cond_59
    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 425
    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 426
    invoke-virtual {p1}, Ljava/net/HttpCookie;->getSecure()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 427
    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 431
    invoke-virtual {p3}, Ljava/time/Instant;->getEpochSecond()J

    move-result-wide p2

    invoke-virtual {p1}, Ljava/net/HttpCookie;->getMaxAge()J

    move-result-wide v1

    add-long/2addr p2, v1

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    .line 432
    invoke-virtual {p0, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 433
    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 434
    invoke-virtual {p1}, Ljava/net/HttpCookie;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 435
    invoke-virtual {p0, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 436
    invoke-virtual {p1}, Ljava/net/HttpCookie;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string p1, "\n"

    .line 437
    invoke-virtual {p0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getCookies(Z)Ljava/util/Set;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/Set<",
            "Ljava/net/HttpCookie;",
            ">;"
        }
    .end annotation

    .line 144
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->cookies:Ljava/util/Set;

    if-eqz v0, :cond_6

    if-eqz p1, :cond_45

    .line 146
    :cond_6
    :try_start_6
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->getFileContentIfModified()[B

    move-result-object p1

    .line 147
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->createdAt:Ljava/time/Instant;

    invoke-static {p1, v0}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->parseCookieFile([BLjava/time/Instant;)Ljava/util/Set;

    move-result-object p1

    .line 148
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->cookies:Ljava/util/Set;

    if-eqz v0, :cond_1b

    .line 149
    invoke-static {p1, v0}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->mergeCookies(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->cookies:Ljava/util/Set;

    goto :goto_1d

    .line 151
    :cond_1b
    iput-object p1, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->cookies:Ljava/util/Set;

    .line 153
    :goto_1d
    iget-object p1, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->cookies:Ljava/util/Set;
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_1f} :catch_22
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_1f} :catch_20

    return-object p1

    :catch_20
    move-exception p1

    goto :goto_23

    :catch_22
    move-exception p1

    .line 155
    :goto_23
    sget-object v0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->LOG:Lorg/slf4j/Logger;

    .line 157
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->couldNotReadCookieFile:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->path:Ljava/nio/file/Path;

    aput-object v4, v2, v3

    .line 156
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 155
    invoke-interface {v0, v1, p1}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 159
    iget-object p1, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->cookies:Ljava/util/Set;

    if-nez p1, :cond_45

    .line 160
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->cookies:Ljava/util/Set;

    .line 164
    :cond_45
    iget-object p1, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->cookies:Ljava/util/Set;

    return-object p1
.end method

.method public getPath()Ljava/nio/file/Path;
    .registers 2

    .line 124
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->path:Ljava/nio/file/Path;

    return-object v0
.end method

.method public write(Ljava/net/URL;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 335
    :try_start_0
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->getFileContentIfModified()[B

    move-result-object v0

    if-eqz v0, :cond_1d

    .line 337
    sget-object v1, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->LOG:Lorg/slf4j/Logger;

    const-string v2, "Reading the underlying cookie file \'{}\' as it has been modified since the last access"

    .line 340
    iget-object v3, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->path:Ljava/nio/file/Path;

    .line 337
    invoke-interface {v1, v2, v3}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;)V

    .line 343
    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->createdAt:Ljava/time/Instant;

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->parseCookieFile([BLjava/time/Instant;)Ljava/util/Set;

    move-result-object v0

    .line 344
    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->cookies:Ljava/util/Set;

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->mergeCookies(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->cookies:Ljava/util/Set;
    :try_end_1d
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_1d} :catch_1d

    .line 350
    :catch_1d
    :cond_1d
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v1, 0x0

    .line 351
    :try_start_23
    new-instance v2, Ljava/io/OutputStreamWriter;

    .line 352
    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    .line 351
    invoke-direct {v2, v0, v3}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
    :try_end_2a
    .catchall {:try_start_23 .. :try_end_2a} :catchall_9c

    .line 353
    :try_start_2a
    iget-object v3, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->cookies:Ljava/util/Set;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->createdAt:Ljava/time/Instant;

    invoke-static {v2, v3, p1, v4}, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->write(Ljava/io/Writer;Ljava/util/Collection;Ljava/net/URL;Ljava/time/Instant;)V
    :try_end_31
    .catchall {:try_start_2a .. :try_end_31} :catchall_96

    .line 354
    :try_start_31
    invoke-virtual {v2}, Ljava/io/Writer;->close()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_9c

    .line 355
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->path:Ljava/nio/file/Path;

    invoke-interface {v1}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v1

    invoke-direct {p1, v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;-><init>(Ljava/io/File;)V

    const/4 v1, 0x0

    move v2, v1

    :goto_41
    const/4 v3, 0x4

    const/4 v4, 0x1

    if-ge v2, v3, :cond_82

    .line 357
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lock()Z

    move-result v3

    if-eqz v3, :cond_7a

    .line 359
    :try_start_4b
    invoke-virtual {p1, v4}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->setNeedSnapshot(Z)V

    .line 360
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->write([B)V

    .line 361
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->commit()Z

    move-result v0
    :try_end_59
    .catchall {:try_start_4b .. :try_end_59} :catchall_75

    if-eqz v0, :cond_5f

    .line 366
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    return-void

    .line 362
    :cond_5f
    :try_start_5f
    new-instance v0, Ljava/io/IOException;

    .line 363
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotCommitWriteTo:Ljava/lang/String;

    new-array v3, v4, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/transport/http/NetscapeCookieFile;->path:Ljava/nio/file/Path;

    aput-object v4, v3, v1

    .line 362
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_75
    .catchall {:try_start_5f .. :try_end_75} :catchall_75

    :catchall_75
    move-exception v0

    .line 366
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 367
    throw v0

    :cond_7a
    const-wide/16 v3, 0x1f4

    .line 370
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_41

    .line 372
    :cond_82
    new-instance v0, Ljava/io/IOException;

    .line 373
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotLock:Ljava/lang/String;

    new-array v3, v4, [Ljava/lang/Object;

    aput-object p1, v3, v1

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 372
    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_96
    move-exception p1

    move-object v1, p1

    .line 354
    :try_start_98
    invoke-virtual {v2}, Ljava/io/Writer;->close()V

    throw v1
    :try_end_9c
    .catchall {:try_start_98 .. :try_end_9c} :catchall_9c

    :catchall_9c
    move-exception p1

    if-eqz v1, :cond_a5

    if-eq v1, p1, :cond_a4

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a4
    move-object p1, v1

    :cond_a5
    throw p1
.end method
