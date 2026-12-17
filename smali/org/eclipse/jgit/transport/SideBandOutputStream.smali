###### Class org.eclipse.jgit.transport.SideBandOutputStream (org.eclipse.jgit.transport.SideBandOutputStream)
.class public Lorg/eclipse/jgit/transport/SideBandOutputStream;
.super Ljava/io/OutputStream;
.source "SideBandOutputStream.java"


# static fields
.field public static final CH_DATA:I = 0x1

.field public static final CH_ERROR:I = 0x3

.field public static final CH_PROGRESS:I = 0x2

.field static final HDR_SIZE:I = 0x5

.field public static final MAX_BUF:I = 0xfff0

.field public static final SMALL_BUF:I = 0x3e8


# instance fields
.field private final buffer:[B

.field private cnt:I

.field private final out:Ljava/io/OutputStream;


# direct methods
.method public constructor <init>(IILjava/io/OutputStream;)V
    .registers 9

    .line 72
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-lez p1, :cond_5d

    const/16 v2, 0xff

    if-gt p1, v2, :cond_5d

    const/4 v2, 0x2

    const/4 v3, 0x5

    if-le p2, v3, :cond_3f

    const v4, 0xfff0

    if-lt v4, p2, :cond_21

    .line 86
    iput-object p3, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->out:Ljava/io/OutputStream;

    .line 87
    new-array p2, p2, [B

    iput-object p2, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->buffer:[B

    const/4 p3, 0x4

    int-to-byte p1, p1

    .line 88
    aput-byte p1, p2, p3

    .line 89
    iput v3, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->cnt:I

    return-void

    .line 82
    :cond_21
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 83
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->packetSizeMustBeAtMost:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v2, v0

    .line 84
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v2, v1

    .line 82
    invoke-static {p3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 78
    :cond_3f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 79
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->packetSizeMustBeAtLeast:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    .line 80
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v2, v0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v2, v1

    .line 78
    invoke-static {p3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 74
    :cond_5d
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 75
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->channelMustBeInRange1_255:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    .line 76
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v0

    .line 74
    invoke-static {p3, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private writeBuffer()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->buffer:[B

    iget v1, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->cnt:I

    invoke-static {v0, v1}, Lorg/eclipse/jgit/transport/PacketLineOut;->formatLength([BI)V

    .line 141
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->out:Ljava/io/OutputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->buffer:[B

    const/4 v2, 0x0

    iget v3, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->cnt:I

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/OutputStream;->write([BII)V

    const/4 v0, 0x5

    .line 142
    iput v0, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->cnt:I

    return-void
.end method


# virtual methods
.method public flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/SideBandOutputStream;->flushBuffer()V

    .line 101
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method flushBuffer()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x5

    .line 93
    iget v1, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->cnt:I

    if-ge v0, v1, :cond_8

    .line 94
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/SideBandOutputStream;->writeBuffer()V

    :cond_8
    return-void
.end method

.method public write(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    iget v0, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->cnt:I

    iget-object v1, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->buffer:[B

    array-length v1, v1

    if-ne v0, v1, :cond_a

    .line 135
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/SideBandOutputStream;->writeBuffer()V

    .line 136
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->buffer:[B

    iget v1, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->cnt:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->cnt:I

    int-to-byte p1, p1

    aput-byte p1, v0, v1

    return-void
.end method

.method public write([BII)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    if-gtz p3, :cond_3

    return-void

    .line 108
    :cond_3
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->buffer:[B

    array-length v1, v0

    iget v2, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->cnt:I

    sub-int/2addr v1, v2

    const/4 v3, 0x5

    if-ne v2, v3, :cond_22

    if-ge v1, p3, :cond_22

    .line 112
    array-length v2, v0

    invoke-static {v0, v2}, Lorg/eclipse/jgit/transport/PacketLineOut;->formatLength([BI)V

    .line 113
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->out:Ljava/io/OutputStream;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->buffer:[B

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 114
    iget-object v0, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, v1}, Ljava/io/OutputStream;->write([BII)V

    add-int/2addr p2, v1

    sub-int/2addr p3, v1

    goto :goto_0

    :cond_22
    if-nez v1, :cond_27

    .line 120
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/SideBandOutputStream;->writeBuffer()V

    .line 122
    :cond_27
    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 123
    iget-object v1, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->buffer:[B

    iget v2, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->cnt:I

    invoke-static {p1, p2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 124
    iget v1, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->cnt:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/eclipse/jgit/transport/SideBandOutputStream;->cnt:I

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    goto :goto_0
.end method
