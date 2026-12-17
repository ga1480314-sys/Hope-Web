###### Class org.eclipse.jgit.util.io.AutoCRLFOutputStream (org.eclipse.jgit.util.io.AutoCRLFOutputStream)
.class public Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;
.super Ljava/io/OutputStream;
.source "AutoCRLFOutputStream.java"


# static fields
.field static final BUFFER_SIZE:I = 0x1f40


# instance fields
.field private binbuf:[B

.field private binbufcnt:I

.field private buf:I

.field private detectBinary:Z

.field private isBinary:Z

.field private onebytebuf:[B

.field private final out:Ljava/io/OutputStream;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .registers 3

    const/4 v0, 0x1

    .line 50
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;-><init>(Ljava/io/OutputStream;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Z)V
    .registers 4

    .line 61
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    const/4 v0, -0x1

    .line 32
    iput v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->buf:I

    const/16 v0, 0x1f40

    new-array v0, v0, [B

    .line 34
    iput-object v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->binbuf:[B

    const/4 v0, 0x1

    new-array v0, v0, [B

    .line 36
    iput-object v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->onebytebuf:[B

    const/4 v0, 0x0

    .line 38
    iput v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->binbufcnt:I

    .line 62
    iput-object p1, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->out:Ljava/io/OutputStream;

    .line 63
    iput-boolean p2, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->detectBinary:Z

    return-void
.end method

.method private buffer([BII)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    iget v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->binbufcnt:I

    iget-object v1, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->binbuf:[B

    array-length v2, v1

    if-le v0, v2, :cond_8

    return p3

    .line 128
    :cond_8
    array-length v1, v1

    sub-int/2addr v1, v0

    invoke-static {v1, p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 129
    iget-object v1, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->binbuf:[B

    iget v2, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->binbufcnt:I

    invoke-static {p1, p2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 130
    iget p1, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->binbufcnt:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->binbufcnt:I

    sub-int/2addr p3, v0

    if-lez p3, :cond_20

    .line 133
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->decideMode()V

    :cond_20
    return p3
.end method

.method private decideMode()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    iget-boolean v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->detectBinary:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    .line 139
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->binbuf:[B

    iget v2, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->binbufcnt:I

    invoke-static {v0, v2}, Lorg/eclipse/jgit/diff/RawText;->isBinary([BI)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->isBinary:Z

    .line 140
    iput-boolean v1, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->detectBinary:Z

    .line 142
    :cond_11
    iget v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->binbufcnt:I

    .line 143
    iget-object v2, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->binbuf:[B

    array-length v3, v2

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->binbufcnt:I

    .line 144
    invoke-virtual {p0, v2, v1, v0}, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->write([BII)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 159
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->flush()V

    .line 160
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method public flush()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    iget v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->binbufcnt:I

    iget-object v1, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->binbuf:[B

    array-length v1, v1

    if-gt v0, v1, :cond_a

    .line 151
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->decideMode()V

    :cond_a
    const/4 v0, -0x1

    .line 152
    iput v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->buf:I

    .line 153
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public write(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->onebytebuf:[B

    int-to-byte p1, p1

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    const/4 p1, 0x1

    .line 70
    invoke-virtual {p0, v0, v1, p1}, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->write([BII)V

    return-void
.end method

.method public write([B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 76
    array-length v1, p1

    invoke-direct {p0, p1, v0, v1}, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->buffer([BII)I

    move-result v0

    if-lez v0, :cond_d

    .line 78
    array-length v1, p1

    sub-int/2addr v1, v0

    invoke-virtual {p0, p1, v1, v0}, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->write([BII)V

    :cond_d
    return-void
.end method

.method public write([BII)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->buffer([BII)I

    move-result v0

    if-gez v0, :cond_7

    return-void

    :cond_7
    add-int/2addr p2, p3

    sub-int/2addr p2, v0

    if-nez v0, :cond_c

    return-void

    .line 93
    :cond_c
    iget-boolean p3, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->isBinary:Z

    if-eqz p3, :cond_16

    .line 94
    iget-object p3, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {p3, p1, p2, v0}, Ljava/io/OutputStream;->write([BII)V

    return-void

    :cond_16
    move p3, p2

    move v1, p3

    :goto_18
    add-int v2, p2, v0

    const/16 v3, 0xd

    if-lt p3, v2, :cond_30

    if-ge v1, v2, :cond_27

    .line 119
    iget-object p2, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->out:Ljava/io/OutputStream;

    sub-int p3, v2, v1

    invoke-virtual {p2, p1, v1, p3}, Ljava/io/OutputStream;->write([BII)V

    :cond_27
    add-int/lit8 v2, v2, -0x1

    .line 121
    aget-byte p1, p1, v2

    if-ne p1, v3, :cond_2f

    .line 122
    iput v3, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->buf:I

    :cond_2f
    return-void

    .line 98
    :cond_30
    aget-byte v2, p1, p3

    const/16 v4, 0xa

    const/4 v5, -0x1

    if-eq v2, v4, :cond_3f

    if-eq v2, v3, :cond_3c

    .line 114
    iput v5, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->buf:I

    goto :goto_54

    .line 101
    :cond_3c
    iput v3, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->buf:I

    goto :goto_54

    .line 104
    :cond_3f
    iget v2, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->buf:I

    if-eq v2, v3, :cond_52

    if-ge v1, p3, :cond_4c

    .line 106
    iget-object v2, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->out:Ljava/io/OutputStream;

    sub-int v4, p3, v1

    invoke-virtual {v2, p1, v1, v4}, Ljava/io/OutputStream;->write([BII)V

    .line 108
    :cond_4c
    iget-object v1, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v1, v3}, Ljava/io/OutputStream;->write(I)V

    move v1, p3

    .line 111
    :cond_52
    iput v5, p0, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;->buf:I

    :goto_54
    add-int/lit8 p3, p3, 0x1

    goto :goto_18
.end method
