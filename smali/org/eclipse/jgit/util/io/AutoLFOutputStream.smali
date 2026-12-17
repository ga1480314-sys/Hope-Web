###### Class org.eclipse.jgit.util.io.AutoLFOutputStream (org.eclipse.jgit.util.io.AutoLFOutputStream)
.class public Lorg/eclipse/jgit/util/io/AutoLFOutputStream;
.super Ljava/io/OutputStream;
.source "AutoLFOutputStream.java"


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

    .line 58
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;-><init>(Ljava/io/OutputStream;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Z)V
    .registers 4

    .line 69
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    const/4 v0, -0x1

    .line 39
    iput v0, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->buf:I

    const/16 v0, 0x1f40

    new-array v0, v0, [B

    .line 41
    iput-object v0, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->binbuf:[B

    const/4 v0, 0x1

    new-array v0, v0, [B

    .line 43
    iput-object v0, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->onebytebuf:[B

    const/4 v0, 0x0

    .line 45
    iput v0, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->binbufcnt:I

    .line 70
    iput-object p1, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->out:Ljava/io/OutputStream;

    .line 71
    iput-boolean p2, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->detectBinary:Z

    return-void
.end method

.method private buffer([BII)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 143
    iget v0, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->binbufcnt:I

    iget-object v1, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->binbuf:[B

    array-length v2, v1

    if-le v0, v2, :cond_8

    return p3

    .line 146
    :cond_8
    array-length v1, v1

    sub-int/2addr v1, v0

    invoke-static {v1, p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 147
    iget-object v1, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->binbuf:[B

    iget v2, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->binbufcnt:I

    invoke-static {p1, p2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 148
    iget p1, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->binbufcnt:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->binbufcnt:I

    sub-int/2addr p3, v0

    if-lez p3, :cond_20

    .line 151
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->decideMode()V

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

    .line 157
    iget-boolean v0, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->detectBinary:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    .line 158
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->binbuf:[B

    iget v2, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->binbufcnt:I

    invoke-static {v0, v2}, Lorg/eclipse/jgit/diff/RawText;->isBinary([BI)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->isBinary:Z

    if-nez v0, :cond_1b

    .line 160
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->binbuf:[B

    iget v2, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->binbufcnt:I

    invoke-static {v0, v2}, Lorg/eclipse/jgit/diff/RawText;->isCrLfText([BI)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->isBinary:Z

    .line 162
    :cond_1b
    iput-boolean v1, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->detectBinary:Z

    .line 164
    :cond_1d
    iget v0, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->binbufcnt:I

    .line 165
    iget-object v2, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->binbuf:[B

    array-length v3, v2

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->binbufcnt:I

    .line 166
    invoke-virtual {p0, v2, v1, v0}, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->write([BII)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 181
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->flush()V

    .line 182
    iget v0, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->buf:I

    const/16 v1, 0xd

    if-ne v0, v1, :cond_11

    .line 183
    iget-object v1, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write(I)V

    const/4 v0, -0x1

    .line 184
    iput v0, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->buf:I

    .line 186
    :cond_11
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->out:Ljava/io/OutputStream;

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

    .line 172
    iget v0, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->binbufcnt:I

    iget-object v1, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->binbuf:[B

    array-length v1, v1

    if-gt v0, v1, :cond_a

    .line 173
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->decideMode()V

    .line 175
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->out:Ljava/io/OutputStream;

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

    .line 77
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->onebytebuf:[B

    int-to-byte p1, p1

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    const/4 p1, 0x1

    .line 78
    invoke-virtual {p0, v0, v1, p1}, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->write([BII)V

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

    .line 84
    array-length v1, p1

    invoke-direct {p0, p1, v0, v1}, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->buffer([BII)I

    move-result v0

    if-lez v0, :cond_d

    .line 86
    array-length v1, p1

    sub-int/2addr v1, v0

    invoke-virtual {p0, p1, v1, v0}, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->write([BII)V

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

    .line 94
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->buffer([BII)I

    move-result v0

    if-gtz v0, :cond_7

    return-void

    :cond_7
    add-int/2addr p2, p3

    sub-int/2addr p2, v0

    .line 101
    iget-boolean p3, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->isBinary:Z

    if-eqz p3, :cond_13

    .line 102
    iget-object p3, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {p3, p1, p2, v0}, Ljava/io/OutputStream;->write([BII)V

    return-void

    :cond_13
    move p3, p2

    move v1, p3

    :goto_15
    add-int v2, p2, v0

    if-lt p3, v2, :cond_22

    if-ge v1, v2, :cond_21

    .line 138
    iget-object p2, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->out:Ljava/io/OutputStream;

    sub-int/2addr v2, v1

    invoke-virtual {p2, p1, v1, v2}, Ljava/io/OutputStream;->write([BII)V

    :cond_21
    return-void

    .line 106
    :cond_22
    aget-byte v2, p1, p3

    const/4 v3, -0x1

    const/16 v4, 0xa

    const/16 v5, 0xd

    if-eq v2, v4, :cond_48

    if-eq v2, v5, :cond_3a

    .line 129
    iget v2, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->buf:I

    if-ne v2, v5, :cond_37

    .line 130
    iget-object v1, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v1, v5}, Ljava/io/OutputStream;->write(I)V

    move v1, p3

    .line 133
    :cond_37
    iput v3, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->buf:I

    goto :goto_62

    :cond_3a
    if-ge v1, p3, :cond_43

    .line 111
    iget-object v2, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->out:Ljava/io/OutputStream;

    sub-int v3, p3, v1

    invoke-virtual {v2, p1, v1, v3}, Ljava/io/OutputStream;->write([BII)V

    :cond_43
    add-int/lit8 v1, p3, 0x1

    .line 114
    iput v5, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->buf:I

    goto :goto_62

    .line 117
    :cond_48
    iget v2, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->buf:I

    if-ne v2, v5, :cond_56

    .line 118
    iget-object v1, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v1, v4}, Ljava/io/OutputStream;->write(I)V

    add-int/lit8 v1, p3, 0x1

    .line 120
    iput v3, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->buf:I

    goto :goto_62

    :cond_56
    add-int/lit8 v2, p3, 0x1

    if-ge v1, v2, :cond_61

    .line 123
    iget-object v3, p0, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;->out:Ljava/io/OutputStream;

    sub-int v4, v2, v1

    invoke-virtual {v3, p1, v1, v4}, Ljava/io/OutputStream;->write([BII)V

    :cond_61
    move v1, v2

    :goto_62
    add-int/lit8 p3, p3, 0x1

    goto :goto_15
.end method
