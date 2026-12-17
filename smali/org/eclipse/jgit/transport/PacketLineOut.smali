###### Class org.eclipse.jgit.transport.PacketLineOut (org.eclipse.jgit.transport.PacketLineOut)
.class public Lorg/eclipse/jgit/transport/PacketLineOut;
.super Ljava/lang/Object;
.source "PacketLineOut.java"


# static fields
.field private static final hexchar:[B

.field private static final log:Lorg/slf4j/Logger;


# instance fields
.field private flushOnEnd:Z

.field private final lenbuffer:[B

.field private final logEnabled:Z

.field private final out:Ljava/io/OutputStream;

.field private usingSideband:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 37
    const-class v0, Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/transport/PacketLineOut;->log:Lorg/slf4j/Logger;

    const/16 v0, 0x10

    new-array v0, v0, [B

    .line 225
    fill-array-data v0, :array_12

    sput-object v0, Lorg/eclipse/jgit/transport/PacketLineOut;->hexchar:[B

    return-void

    :array_12
    .array-data 1
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x61t
        0x62t
        0x63t
        0x64t
        0x65t
        0x66t
    .end array-data
.end method

.method public constructor <init>(Ljava/io/OutputStream;)V
    .registers 3

    const/4 v0, 0x1

    .line 56
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/PacketLineOut;-><init>(Ljava/io/OutputStream;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Z)V
    .registers 3

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->out:Ljava/io/OutputStream;

    const/4 p1, 0x5

    new-array p1, p1, [B

    .line 71
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->lenbuffer:[B

    const/4 p1, 0x1

    .line 72
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->flushOnEnd:Z

    .line 73
    iput-boolean p2, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->logEnabled:Z

    return-void
.end method

.method private formatLength(I)V
    .registers 3

    .line 229
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->lenbuffer:[B

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->formatLength([BI)V

    return-void
.end method

.method static formatLength([BI)V
    .registers 6

    const/4 v0, 0x3

    :goto_1
    if-ltz v0, :cond_14

    if-nez p1, :cond_6

    goto :goto_14

    :cond_6
    add-int/lit8 v1, v0, -0x1

    .line 235
    sget-object v2, Lorg/eclipse/jgit/transport/PacketLineOut;->hexchar:[B

    and-int/lit8 v3, p1, 0xf

    aget-byte v2, v2, v3

    aput-byte v2, p0, v0

    ushr-int/lit8 p1, p1, 0x4

    move v0, v1

    goto :goto_1

    :cond_14
    :goto_14
    if-gez v0, :cond_17

    return-void

    :cond_17
    add-int/lit8 p1, v0, -0x1

    const/16 v1, 0x30

    .line 239
    aput-byte v1, p0, v0

    move v0, p1

    goto :goto_14
.end method


# virtual methods
.method public end()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 202
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->formatLength(I)V

    .line 203
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->out:Ljava/io/OutputStream;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->lenbuffer:[B

    const/4 v3, 0x4

    invoke-virtual {v1, v2, v0, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 204
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->logEnabled:Z

    if-eqz v0, :cond_1d

    sget-object v0, Lorg/eclipse/jgit/transport/PacketLineOut;->log:Lorg/slf4j/Logger;

    invoke-interface {v0}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result v1

    if-eqz v1, :cond_1d

    const-string v1, "git> 0000"

    .line 205
    invoke-interface {v0, v1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    .line 207
    :cond_1d
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->flushOnEnd:Z

    if-eqz v0, :cond_24

    .line 208
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PacketLineOut;->flush()V

    :cond_24
    return-void
.end method

.method public flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 222
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public isUsingSideband()Z
    .registers 2

    .line 94
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->usingSideband:Z

    return v0
.end method

.method public setFlushOnEnd(Z)V
    .registers 2

    .line 84
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->flushOnEnd:Z

    return-void
.end method

.method public setUsingSideband(Z)V
    .registers 2

    .line 106
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->usingSideband:Z

    return-void
.end method

.method public writeDelim()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 181
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->formatLength(I)V

    .line 182
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->out:Ljava/io/OutputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->lenbuffer:[B

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 183
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->logEnabled:Z

    if-eqz v0, :cond_1e

    sget-object v0, Lorg/eclipse/jgit/transport/PacketLineOut;->log:Lorg/slf4j/Logger;

    invoke-interface {v0}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result v1

    if-eqz v1, :cond_1e

    const-string v1, "git> 0001"

    .line 184
    invoke-interface {v0, v1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    :cond_1e
    return-void
.end method

.method public writePacket([B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 133
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writePacket([BII)V

    return-void
.end method

.method public writePacket([BII)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 151
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->usingSideband:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x4

    if-eqz v0, :cond_19

    add-int/lit8 v0, p3, 0x5

    .line 152
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->formatLength(I)V

    .line 153
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->out:Ljava/io/OutputStream;

    iget-object v4, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->lenbuffer:[B

    invoke-virtual {v0, v4, v1, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 154
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write(I)V

    goto :goto_25

    :cond_19
    add-int/lit8 v0, p3, 0x4

    .line 156
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->formatLength(I)V

    .line 157
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->out:Ljava/io/OutputStream;

    iget-object v4, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->lenbuffer:[B

    invoke-virtual {v0, v4, v1, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 159
    :goto_25
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 160
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/PacketLineOut;->logEnabled:Z

    if-eqz v0, :cond_77

    sget-object v0, Lorg/eclipse/jgit/transport/PacketLineOut;->log:Lorg/slf4j/Logger;

    invoke-interface {v0}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result v1

    if-eqz v1, :cond_77

    const-string v1, "git> "

    if-lez p3, :cond_61

    add-int v3, p2, p3

    sub-int/2addr v3, v2

    .line 162
    aget-byte v3, p1, v3

    const/16 v4, 0xa

    if-ne v3, v4, :cond_61

    .line 164
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    sub-int/2addr p3, v2

    invoke-static {v1, p1, p2, p3}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\\n"

    .line 165
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 164
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 163
    invoke-interface {v0, p1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    goto :goto_77

    .line 167
    :cond_61
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v1, p1, p2, p3}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    :cond_77
    :goto_77
    return-void
.end method

.method public writeString(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 119
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writePacket([B)V

    return-void
.end method
