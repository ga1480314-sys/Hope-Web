###### Class org.eclipse.jgit.transport.PacketLineIn (org.eclipse.jgit.transport.PacketLineIn)
.class public Lorg/eclipse/jgit/transport/PacketLineIn;
.super Ljava/lang/Object;
.source "PacketLineIn.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;,
        Lorg/eclipse/jgit/transport/PacketLineIn$InputOverLimitIOException;,
        Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;
    }
.end annotation


# static fields
.field public static final DELIM:Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final END:Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final log:Lorg/slf4j/Logger;


# instance fields
.field private final in:Ljava/io/InputStream;

.field private limit:J

.field private final lineBuffer:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 42
    const-class v0, Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/transport/PacketLineIn;->log:Lorg/slf4j/Logger;

    .line 53
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0}, Ljava/lang/String;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/PacketLineIn;->END:Ljava/lang/String;

    .line 63
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0}, Ljava/lang/String;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/PacketLineIn;->DELIM:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .registers 4

    const-wide/16 v0, 0x0

    .line 89
    invoke-direct {p0, p1, v0, v1}, Lorg/eclipse/jgit/transport/PacketLineIn;-><init>(Ljava/io/InputStream;J)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;J)V
    .registers 5

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x3e8

    new-array v0, v0, [B

    .line 78
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->lineBuffer:[B

    .line 102
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->in:Ljava/io/InputStream;

    .line 103
    iput-wide p2, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->limit:J

    return-void
.end method

.method static delimiter()Ljava/lang/String;
    .registers 1

    .line 278
    sget-object v0, Lorg/eclipse/jgit/transport/PacketLineIn;->DELIM:Ljava/lang/String;

    return-object v0
.end method

.method static end()Ljava/lang/String;
    .registers 1

    .line 289
    sget-object v0, Lorg/eclipse/jgit/transport/PacketLineIn;->END:Ljava/lang/String;

    return-object v0
.end method

.method private invalidHeader()Ljava/io/IOException;
    .registers 8

    .line 350
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidPacketLineHeader:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    .line 351
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->lineBuffer:[B

    const/4 v6, 0x0

    aget-byte v5, v5, v6

    int-to-char v5, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->lineBuffer:[B

    aget-byte v2, v5, v2

    int-to-char v2, v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 352
    iget-object v4, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->lineBuffer:[B

    const/4 v5, 0x2

    aget-byte v4, v4, v5

    int-to-char v4, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->lineBuffer:[B

    const/4 v5, 0x3

    aget-byte v4, v4, v5

    int-to-char v4, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 351
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v6

    .line 350
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private invalidHeader(Ljava/lang/Throwable;)Ljava/io/IOException;
    .registers 3

    .line 356
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PacketLineIn;->invalidHeader()Ljava/io/IOException;

    move-result-object v0

    .line 357
    invoke-virtual {v0, p1}, Ljava/io/IOException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    return-object v0
.end method

.method public static isDelimiter(Ljava/lang/String;)Z
    .registers 2

    .line 267
    sget-object v0, Lorg/eclipse/jgit/transport/PacketLineIn;->DELIM:Ljava/lang/String;

    if-ne p0, v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public static isEnd(Ljava/lang/String;)Z
    .registers 2

    .line 302
    sget-object v0, Lorg/eclipse/jgit/transport/PacketLineIn;->END:Ljava/lang/String;

    if-ne p0, v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method static parseACKv2(Ljava/lang/String;Lorg/eclipse/jgit/lib/MutableObjectId;)Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "NAK"

    .line 121
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 122
    sget-object p0, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->NAK:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    return-object p0

    :cond_b
    const-string v0, "ACK "

    .line 124
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_26

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x2c

    if-ne v0, v2, :cond_26

    .line 125
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromString(Ljava/lang/String;)V

    .line 126
    sget-object p0, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ACK_COMMON:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    return-object p0

    :cond_26
    const-string p1, "ready"

    .line 128
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_31

    .line 129
    sget-object p0, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ACK_READY:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    return-object p0

    :cond_31
    const-string p1, "ERR "

    .line 131
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_43

    .line 132
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 134
    :cond_43
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 135
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->expectedACKNAKGot:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 134
    invoke-direct {p1, p0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method discardUntilEnd()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 307
    :goto_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PacketLineIn;->readLength()I

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 311
    :cond_7
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->in:Ljava/io/InputStream;

    add-int/lit8 v0, v0, -0x4

    int-to-long v2, v0

    invoke-static {v1, v2, v3}, Lorg/eclipse/jgit/util/IO;->skipFully(Ljava/io/InputStream;J)V

    goto :goto_0
.end method

.method readACK(Lorg/eclipse/jgit/lib/MutableObjectId;)Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 139
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object v0

    .line 140
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_94

    const-string v1, "NAK"

    .line 142
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 143
    sget-object p1, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->NAK:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    return-object p1

    :cond_15
    const-string v1, "ACK "

    .line 144
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x4

    if-eqz v1, :cond_6c

    const/16 v1, 0x2c

    .line 145
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromString(Ljava/lang/String;)V

    .line 146
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    if-ne p1, v1, :cond_30

    .line 147
    sget-object p1, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ACK:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    return-object p1

    .line 149
    :cond_30
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 150
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v3, 0x3d10ed83

    if-eq v1, v3, :cond_60

    const v3, 0x4c06920b    # 3.5276844E7f

    if-eq v1, v3, :cond_54

    const v3, 0x66bf0cc7

    if-eq v1, v3, :cond_48

    goto :goto_6c

    :cond_48
    const-string v1, " continue"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_51

    goto :goto_6c

    .line 152
    :cond_51
    sget-object p1, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ACK_CONTINUE:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    return-object p1

    :cond_54
    const-string v1, " common"

    .line 150
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5d

    goto :goto_6c

    .line 154
    :cond_5d
    sget-object p1, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ACK_COMMON:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    return-object p1

    :cond_60
    const-string v1, " ready"

    .line 150
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_69

    goto :goto_6c

    .line 156
    :cond_69
    sget-object p1, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ACK_READY:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    return-object p1

    :cond_6c
    :goto_6c
    const-string p1, "ERR "

    .line 161
    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7e

    .line 162
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 163
    :cond_7e
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->expectedACKNAKGot:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 141
    :cond_94
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->expectedACKNAKFoundEOF:Ljava/lang/String;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method readLength()I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 316
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->in:Ljava/io/InputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->lineBuffer:[B

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-static {v0, v1, v2, v3}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 319
    :try_start_9
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->lineBuffer:[B

    invoke-static {v0, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->parseHexInt16([BI)I

    move-result v0
    :try_end_f
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_9 .. :try_end_f} :catch_45

    if-nez v0, :cond_12

    return v2

    :cond_12
    const/4 v1, 0x1

    if-ne v0, v1, :cond_16

    return v1

    :cond_16
    if-lt v0, v3, :cond_40

    .line 332
    iget-wide v1, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->limit:J

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-eqz v3, :cond_3f

    add-int/lit8 v3, v0, -0x4

    int-to-long v3, v3

    cmp-long v5, v1, v3

    const-wide/16 v6, -0x1

    if-ltz v5, :cond_32

    cmp-long v5, v3, v1

    if-gez v5, :cond_2f

    sub-long v6, v1, v3

    .line 344
    :cond_2f
    iput-wide v6, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->limit:J

    goto :goto_3f

    .line 335
    :cond_32
    iput-wide v6, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->limit:J

    .line 337
    :try_start_34
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->in:Ljava/io/InputStream;

    invoke-static {v0, v3, v4}, Lorg/eclipse/jgit/util/IO;->skipFully(Ljava/io/InputStream;J)V
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_39} :catch_39

    .line 341
    :catch_39
    new-instance v0, Lorg/eclipse/jgit/transport/PacketLineIn$InputOverLimitIOException;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/PacketLineIn$InputOverLimitIOException;-><init>()V

    throw v0

    :cond_3f
    :goto_3f
    return v0

    .line 329
    :cond_40
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PacketLineIn;->invalidHeader()Ljava/io/IOException;

    move-result-object v0

    throw v0

    :catch_45
    move-exception v0

    .line 321
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/PacketLineIn;->invalidHeader(Ljava/lang/Throwable;)Ljava/io/IOException;

    move-result-object v0

    throw v0
.end method

.method public readString()Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 180
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PacketLineIn;->readLength()I

    move-result v0

    if-nez v0, :cond_10

    .line 182
    sget-object v0, Lorg/eclipse/jgit/transport/PacketLineIn;->log:Lorg/slf4j/Logger;

    const-string v1, "git< 0000"

    invoke-interface {v0, v1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    .line 183
    sget-object v0, Lorg/eclipse/jgit/transport/PacketLineIn;->END:Ljava/lang/String;

    return-object v0

    :cond_10
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1d

    .line 186
    sget-object v0, Lorg/eclipse/jgit/transport/PacketLineIn;->log:Lorg/slf4j/Logger;

    const-string v1, "git< 0001"

    invoke-interface {v0, v1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    .line 187
    sget-object v0, Lorg/eclipse/jgit/transport/PacketLineIn;->DELIM:Ljava/lang/String;

    return-object v0

    :cond_1d
    add-int/lit8 v0, v0, -0x4

    const-string v1, "git< "

    if-nez v0, :cond_2b

    .line 192
    sget-object v0, Lorg/eclipse/jgit/transport/PacketLineIn;->log:Lorg/slf4j/Logger;

    invoke-interface {v0, v1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    const-string v0, ""

    return-object v0

    .line 197
    :cond_2b
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->lineBuffer:[B

    array-length v3, v2

    if-gt v0, v3, :cond_31

    goto :goto_33

    .line 200
    :cond_31
    new-array v2, v0, [B

    .line 202
    :goto_33
    iget-object v3, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->in:Ljava/io/InputStream;

    const/4 v4, 0x0

    invoke-static {v3, v2, v4, v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    add-int/lit8 v3, v0, -0x1

    .line 203
    aget-byte v3, v2, v3

    const/16 v5, 0xa

    if-ne v3, v5, :cond_43

    add-int/lit8 v0, v0, -0x1

    .line 206
    :cond_43
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v3, v2, v4, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v0

    .line 207
    sget-object v2, Lorg/eclipse/jgit/transport/PacketLineIn;->log:Lorg/slf4j/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    return-object v0
.end method

.method public readStringRaw()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 236
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PacketLineIn;->readLength()I

    move-result v0

    if-nez v0, :cond_10

    .line 238
    sget-object v0, Lorg/eclipse/jgit/transport/PacketLineIn;->log:Lorg/slf4j/Logger;

    const-string v1, "git< 0000"

    invoke-interface {v0, v1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    .line 239
    sget-object v0, Lorg/eclipse/jgit/transport/PacketLineIn;->END:Ljava/lang/String;

    return-object v0

    :cond_10
    add-int/lit8 v0, v0, -0x4

    .line 245
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->lineBuffer:[B

    array-length v2, v1

    if-gt v0, v2, :cond_18

    goto :goto_1a

    .line 248
    :cond_18
    new-array v1, v0, [B

    .line 250
    :goto_1a
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PacketLineIn;->in:Ljava/io/InputStream;

    const/4 v3, 0x0

    invoke-static {v2, v1, v3, v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 252
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v2, v1, v3, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v0

    .line 253
    sget-object v1, Lorg/eclipse/jgit/transport/PacketLineIn;->log:Lorg/slf4j/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "git< "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    return-object v0
.end method

.method public readStrings()Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 222
    new-instance v0, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;-><init>(Lorg/eclipse/jgit/transport/PacketLineIn;)V

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.PacketLineIn.AckNackResult (org.eclipse.jgit.transport.PacketLineIn$AckNackResult)
.class final enum Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;
.super Ljava/lang/Enum;
.source "PacketLineIn.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/PacketLineIn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "AckNackResult"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ACK:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

.field public static final enum ACK_COMMON:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

.field public static final enum ACK_CONTINUE:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

.field public static final enum ACK_READY:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

.field public static final enum NAK:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 66
    new-instance v0, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    const-string v1, "NAK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;-><init>(Ljava/lang/String;I)V

    .line 67
    sput-object v0, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->NAK:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    .line 68
    new-instance v1, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    const-string v3, "ACK"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;-><init>(Ljava/lang/String;I)V

    .line 69
    sput-object v1, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ACK:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    .line 70
    new-instance v3, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    const-string v5, "ACK_CONTINUE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;-><init>(Ljava/lang/String;I)V

    .line 71
    sput-object v3, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ACK_CONTINUE:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    .line 72
    new-instance v5, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    const-string v7, "ACK_COMMON"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;-><init>(Ljava/lang/String;I)V

    .line 73
    sput-object v5, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ACK_COMMON:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    .line 74
    new-instance v7, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    const-string v9, "ACK_READY"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;-><init>(Ljava/lang/String;I)V

    .line 75
    sput-object v7, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ACK_READY:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    const/4 v9, 0x5

    new-array v9, v9, [Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    .line 65
    sput-object v9, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 65
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.transport.PacketLineIn.InputOverLimitIOException (org.eclipse.jgit.transport.PacketLineIn$InputOverLimitIOException)
.class public Lorg/eclipse/jgit/transport/PacketLineIn$InputOverLimitIOException;
.super Ljava/io/IOException;
.source "PacketLineIn.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/PacketLineIn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InputOverLimitIOException"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 366
    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    return-void
.end method

###### Class org.eclipse.jgit.transport.PacketLineIn.PacketLineInIterator (org.eclipse.jgit.transport.PacketLineIn$PacketLineInIterator)
.class public Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;
.super Ljava/lang/Object;
.source "PacketLineIn.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/PacketLineIn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PacketLineInIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private current:Ljava/lang/String;

.field private in:Lorg/eclipse/jgit/transport/PacketLineIn;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/PacketLineIn;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 384
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 385
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;->in:Lorg/eclipse/jgit/transport/PacketLineIn;

    .line 386
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;->current:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;)Ljava/lang/String;
    .registers 1

    .line 382
    iget-object p0, p0, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;->current:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;)Lorg/eclipse/jgit/transport/PacketLineIn;
    .registers 1

    .line 380
    iget-object p0, p0, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;->in:Lorg/eclipse/jgit/transport/PacketLineIn;

    return-object p0
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;Ljava/lang/String;)V
    .registers 2

    .line 382
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;->current:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 391
    new-instance v0, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator$1;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator$1;-><init>(Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;)V

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.PacketLineIn.PacketLineInIterator.AnonymousClass1 (org.eclipse.jgit.transport.PacketLineIn$PacketLineInIterator$1)
.class Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator$1;
.super Ljava/lang/Object;
.source "PacketLineIn.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;)V
    .registers 2

    .line 391
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator$1;->this$1:Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 394
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator$1;->this$1:Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;->access$0(Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/transport/PacketLineIn;->isEnd(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator$1;->next()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public next()Ljava/lang/String;
    .registers 4

    .line 399
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator$1;->this$1:Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;->access$0(Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;)Ljava/lang/String;

    move-result-object v0

    .line 401
    :try_start_6
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator$1;->this$1:Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;

    invoke-static {v1}, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;->access$1(Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;)Lorg/eclipse/jgit/transport/PacketLineIn;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;->access$2(Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;Ljava/lang/String;)V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_13} :catch_14

    return-object v0

    :catch_14
    move-exception v0

    .line 403
    new-instance v1, Ljava/io/UncheckedIOException;

    invoke-direct {v1, v0}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method
