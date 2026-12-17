###### Class org.eclipse.jgit.transport.SideBandInputStream (org.eclipse.jgit.transport.SideBandInputStream)
.class public Lorg/eclipse/jgit/transport/SideBandInputStream;
.super Ljava/io/InputStream;
.source "SideBandInputStream.java"


# static fields
.field static final CH_DATA:I = 0x1

.field static final CH_ERROR:I = 0x3

.field static final CH_PROGRESS:I = 0x2

.field private static P_BOUNDED:Ljava/util/regex/Pattern;

.field private static P_UNBOUNDED:Ljava/util/regex/Pattern;


# instance fields
.field private available:I

.field private channel:I

.field private currentTask:Ljava/lang/String;

.field private eof:Z

.field private lastCnt:I

.field private final messages:Ljava/io/Writer;

.field private final monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private final out:Ljava/io/OutputStream;

.field private final pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

.field private progressBuffer:Ljava/lang/String;

.field private final rawIn:Ljava/io/InputStream;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "^([\\w ]+): +(\\d+)(?:, done\\.)? *[\r\n]$"

    .line 54
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 53
    sput-object v0, Lorg/eclipse/jgit/transport/SideBandInputStream;->P_UNBOUNDED:Ljava/util/regex/Pattern;

    const-string v0, "^([\\w ]+): +\\d+% +\\( *(\\d+)/ *(\\d+)\\)(?:, done\\.)? *[\r\n]$"

    .line 57
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 56
    sput-object v0, Lorg/eclipse/jgit/transport/SideBandInputStream;->P_BOUNDED:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Ljava/io/InputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/Writer;Ljava/io/OutputStream;)V
    .registers 7

    .line 81
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const-string v0, ""

    .line 69
    iput-object v0, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->progressBuffer:Ljava/lang/String;

    .line 83
    iput-object p1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->rawIn:Ljava/io/InputStream;

    .line 84
    new-instance v1, Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-direct {v1, p1}, Lorg/eclipse/jgit/transport/PacketLineIn;-><init>(Ljava/io/InputStream;)V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    .line 85
    iput-object p2, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    .line 86
    iput-object p3, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->messages:Ljava/io/Writer;

    .line 87
    iput-object v0, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->currentTask:Ljava/lang/String;

    .line 88
    iput-object p4, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->out:Ljava/io/OutputStream;

    return-void
.end method

.method private beginTask(I)V
    .registers 4

    .line 210
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->currentTask:Ljava/lang/String;

    invoke-static {v1}, Lorg/eclipse/jgit/transport/SideBandInputStream;->remote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    return-void
.end method

.method private doProgressLine(Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 176
    sget-object v0, Lorg/eclipse/jgit/transport/SideBandInputStream;->P_BOUNDED:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 177
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_3f

    .line 178
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 179
    iget-object v1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->currentTask:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2b

    .line 180
    iput-object p1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->currentTask:Ljava/lang/String;

    .line 181
    iput v4, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->lastCnt:I

    const/4 p1, 0x3

    .line 182
    invoke-virtual {v0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/SideBandInputStream;->beginTask(I)V

    .line 184
    :cond_2b
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 185
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    iget v1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->lastCnt:I

    sub-int v1, p1, v1

    invoke-interface {v0, v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 186
    iput p1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->lastCnt:I

    return-void

    .line 190
    :cond_3f
    sget-object v0, Lorg/eclipse/jgit/transport/SideBandInputStream;->P_UNBOUNDED:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 191
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_72

    .line 192
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 193
    iget-object v1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->currentTask:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5e

    .line 194
    iput-object p1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->currentTask:Ljava/lang/String;

    .line 195
    iput v4, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->lastCnt:I

    .line 196
    invoke-direct {p0, v4}, Lorg/eclipse/jgit/transport/SideBandInputStream;->beginTask(I)V

    .line 198
    :cond_5e
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 199
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    iget v1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->lastCnt:I

    sub-int v1, p1, v1

    invoke-interface {v0, v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 200
    iput p1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->lastCnt:I

    return-void

    .line 204
    :cond_72
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->messages:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 205
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->out:Ljava/io/OutputStream;

    if-eqz v0, :cond_84

    .line 206
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    :cond_84
    return-void
.end method

.method private needDataPacket()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 121
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->eof:Z

    if-nez v0, :cond_6b

    iget v0, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->channel:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    iget v0, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->available:I

    if-lez v0, :cond_e

    goto :goto_6b

    .line 124
    :cond_e
    :goto_e
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PacketLineIn;->readLength()I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->available:I

    if-nez v0, :cond_1b

    .line 126
    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->eof:Z

    return-void

    .line 130
    :cond_1b
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->rawIn:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->channel:I

    .line 131
    iget v2, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->available:I

    add-int/lit8 v2, v2, -0x5

    iput v2, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->available:I

    if-nez v2, :cond_2e

    goto :goto_e

    :cond_2e
    if-eq v0, v1, :cond_6b

    const/4 v3, 0x2

    if-eq v0, v3, :cond_63

    const/4 v2, 0x3

    if-eq v0, v2, :cond_51

    .line 145
    new-instance v0, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 146
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->invalidChannel:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    .line 147
    iget v3, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->channel:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    .line 146
    invoke-static {v2, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 145
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 142
    :cond_51
    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->eof:Z

    .line 143
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    iget v1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->available:I

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/SideBandInputStream;->readString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/transport/SideBandInputStream;->remote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 139
    :cond_63
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/transport/SideBandInputStream;->readString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/SideBandInputStream;->progress(Ljava/lang/String;)V

    goto :goto_e

    :cond_6b
    :goto_6b
    return-void
.end method

.method private progress(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->progressBuffer:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_13
    const/16 v0, 0xa

    .line 155
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/16 v1, 0xd

    .line 156
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v0, :cond_28

    if-ltz v1, :cond_28

    .line 159
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_2e

    :cond_28
    if-ltz v0, :cond_2b

    goto :goto_2e

    :cond_2b
    if-ltz v1, :cond_3d

    move v0, v1

    :goto_2e
    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    .line 167
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/SideBandInputStream;->doProgressLine(Ljava/lang/String;)V

    .line 168
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_13

    .line 170
    :cond_3d
    iput-object p1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->progressBuffer:Ljava/lang/String;

    return-void
.end method

.method private readString(I)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 225
    new-array v0, p1, [B

    .line 226
    iget-object v1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->rawIn:Ljava/io/InputStream;

    const/4 v2, 0x0

    invoke-static {v1, v0, v2, p1}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V

    .line 227
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v1, v0, v2, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static remote(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 214
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->prefixRemote:Ljava/lang/String;

    .line 215
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x1

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 216
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_30

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x20

    if-eq v0, v2, :cond_30

    .line 218
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 220
    :cond_30
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public read()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/SideBandInputStream;->needDataPacket()V

    .line 95
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->eof:Z

    if-eqz v0, :cond_9

    const/4 v0, -0x1

    return v0

    .line 97
    :cond_9
    iget v0, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->available:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->available:I

    .line 98
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->rawIn:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    return v0
.end method

.method public read([BII)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    if-gtz p3, :cond_4

    goto :goto_1a

    .line 106
    :cond_4
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/SideBandInputStream;->needDataPacket()V

    .line 107
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->eof:Z

    if-eqz v1, :cond_c

    goto :goto_1a

    .line 109
    :cond_c
    iget-object v1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->rawIn:Ljava/io/InputStream;

    iget v2, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->available:I

    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {v1, p1, p2, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    if-gez v1, :cond_22

    .line 117
    :goto_1a
    iget-boolean p1, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->eof:Z

    if-eqz p1, :cond_21

    if-nez v0, :cond_21

    const/4 v0, -0x1

    :cond_21
    return v0

    :cond_22
    add-int/2addr v0, v1

    add-int/2addr p2, v1

    sub-int/2addr p3, v1

    .line 115
    iget v2, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->available:I

    sub-int/2addr v2, v1

    iput v2, p0, Lorg/eclipse/jgit/transport/SideBandInputStream;->available:I

    goto :goto_1
.end method
