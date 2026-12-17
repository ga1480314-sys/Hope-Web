###### Class org.eclipse.jgit.util.io.BinaryHunkOutputStream (org.eclipse.jgit.util.io.BinaryHunkOutputStream)
.class public Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;
.super Ljava/io/OutputStream;
.source "BinaryHunkOutputStream.java"


# static fields
.field private static final MAX_BYTES:I = 0x34


# instance fields
.field private final buffer:[B

.field private final out:Ljava/io/OutputStream;

.field private pos:I


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .registers 3

    .line 38
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    const/16 v0, 0x34

    new-array v0, v0, [B

    .line 28
    iput-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->buffer:[B

    .line 39
    iput-object p1, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->out:Ljava/io/OutputStream;

    return-void
.end method

.method private encode([BII)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x1a

    if-gt p3, v0, :cond_e

    .line 109
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->out:Ljava/io/OutputStream;

    add-int/lit8 v1, p3, 0x41

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    goto :goto_17

    .line 111
    :cond_e
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->out:Ljava/io/OutputStream;

    add-int/lit8 v1, p3, 0x61

    add-int/lit8 v1, v1, -0x1b

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 113
    :goto_17
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->out:Ljava/io/OutputStream;

    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/util/Base85;->encode([BII)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 114
    iget-object p1, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->out:Ljava/io/OutputStream;

    const/16 p2, 0xa

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write(I)V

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

    .line 48
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->flush()V

    .line 49
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method public flush()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    iget v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->pos:I

    if-lez v0, :cond_c

    .line 59
    iget-object v1, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->buffer:[B

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->encode([BII)V

    .line 60
    iput v2, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->pos:I

    .line 62
    :cond_c
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public write(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->buffer:[B

    iget v1, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->pos:I

    int-to-byte p1, p1

    aput-byte p1, v0, v1

    .line 68
    array-length p1, v0

    if-ne v2, p1, :cond_14

    const/4 p1, 0x0

    .line 69
    invoke-direct {p0, v0, p1, v2}, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->encode([BII)V

    .line 70
    iput p1, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->pos:I

    :cond_14
    return-void
.end method

.method public write([BII)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p3, :cond_3

    return-void

    .line 81
    :cond_3
    iget v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->pos:I

    const/4 v1, 0x0

    if-lez v0, :cond_2b

    .line 83
    iget-object v2, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->buffer:[B

    array-length v2, v2

    sub-int/2addr v2, v0

    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 84
    iget-object v2, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->buffer:[B

    iget v3, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->pos:I

    invoke-static {p1, p2, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v0

    .line 86
    iget v2, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->pos:I

    sub-int/2addr p3, v0

    .line 88
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->buffer:[B

    array-length v3, v0

    if-ne v2, v3, :cond_28

    .line 89
    invoke-direct {p0, v0, v1, v2}, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->encode([BII)V

    .line 90
    iput v1, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->pos:I

    :cond_28
    if-nez p3, :cond_2b

    return-void

    :cond_2b
    :goto_2b
    const/16 v0, 0x34

    if-ge p3, v0, :cond_39

    if-lez p3, :cond_38

    .line 102
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->buffer:[B

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 103
    iput p3, p0, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->pos:I

    :cond_38
    return-void

    .line 97
    :cond_39
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/util/io/BinaryHunkOutputStream;->encode([BII)V

    add-int/lit8 p3, p3, -0x34

    add-int/lit8 p2, p2, 0x34

    goto :goto_2b
.end method
