###### Class org.eclipse.jgit.internal.storage.pack.DeltaEncoder (org.eclipse.jgit.internal.storage.pack.DeltaEncoder)
.class public Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;
.super Ljava/lang/Object;
.source "DeltaEncoder.java"


# static fields
.field private static final MAX_COPY_CMD_SIZE:I = 0x8

.field private static final MAX_INSERT_DATA_SIZE:I = 0x7f

.field private static final MAX_V2_COPY:I = 0x10000


# instance fields
.field private final buf:[B

.field private final limit:I

.field private final out:Ljava/io/OutputStream;

.field private size:I


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;JJ)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    .line 70
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;-><init>(Ljava/io/OutputStream;JJI)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;JJI)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x20

    new-array v0, v0, [B

    .line 48
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->buf:[B

    .line 93
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->out:Ljava/io/OutputStream;

    .line 94
    iput p6, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->limit:I

    .line 95
    invoke-direct {p0, p2, p3}, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->writeVarint(J)V

    .line 96
    invoke-direct {p0, p4, p5}, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->writeVarint(J)V

    return-void
.end method

.method private encodeCopy(IJI)I
    .registers 13

    add-int/lit8 v0, p1, 0x1

    const-wide/16 v1, 0xff

    and-long v3, p2, v1

    long-to-int v3, v3

    int-to-byte v3, v3

    if-eqz v3, :cond_13

    .line 236
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->buf:[B

    add-int/lit8 v5, v0, 0x1

    aput-byte v3, v4, v0

    const/16 v0, 0x81

    goto :goto_17

    :cond_13
    const/16 v3, 0x80

    move v5, v0

    move v0, v3

    :goto_17
    const/16 v3, 0x8

    ushr-long v3, p2, v3

    and-long/2addr v3, v1

    long-to-int v3, v3

    int-to-byte v3, v3

    if-eqz v3, :cond_29

    or-int/lit8 v0, v0, 0x2

    .line 240
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->buf:[B

    add-int/lit8 v6, v5, 0x1

    aput-byte v3, v4, v5

    move v5, v6

    :cond_29
    const/16 v3, 0x10

    ushr-long v6, p2, v3

    and-long/2addr v6, v1

    long-to-int v4, v6

    int-to-byte v4, v4

    if-eqz v4, :cond_3b

    or-int/lit8 v0, v0, 0x4

    .line 244
    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->buf:[B

    add-int/lit8 v7, v5, 0x1

    aput-byte v4, v6, v5

    move v5, v7

    :cond_3b
    const/16 v4, 0x18

    ushr-long/2addr p2, v4

    and-long/2addr p2, v1

    long-to-int p2, p2

    int-to-byte p2, p2

    if-eqz p2, :cond_4c

    or-int/lit8 v0, v0, 0x8

    .line 248
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->buf:[B

    add-int/lit8 v1, v5, 0x1

    aput-byte p2, p3, v5

    move v5, v1

    :cond_4c
    const/high16 p2, 0x10000

    if-eq p4, p2, :cond_7f

    and-int/lit16 p2, p4, 0xff

    int-to-byte p2, p2

    if-eqz p2, :cond_5e

    or-int/lit8 v0, v0, 0x10

    .line 254
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->buf:[B

    add-int/lit8 v1, v5, 0x1

    aput-byte p2, p3, v5

    move v5, v1

    :cond_5e
    ushr-int/lit8 p2, p4, 0x8

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    if-eqz p2, :cond_6f

    or-int/lit8 p3, v0, 0x20

    .line 258
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->buf:[B

    add-int/lit8 v1, v5, 0x1

    aput-byte p2, v0, v5

    move v0, p3

    move v5, v1

    :cond_6f
    ushr-int/lit8 p2, p4, 0x10

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    if-eqz p2, :cond_7f

    or-int/lit8 v0, v0, 0x40

    .line 262
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->buf:[B

    add-int/lit8 p4, v5, 0x1

    aput-byte p2, p3, v5

    move v5, p4

    .line 266
    :cond_7f
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->buf:[B

    int-to-byte p3, v0

    aput-byte p3, p2, p1

    return v5
.end method

.method private writeVarint(J)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const-wide/16 v2, 0x80

    cmp-long v2, p1, v2

    if-gez v2, :cond_23

    .line 105
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->buf:[B

    add-int/lit8 v3, v1, 0x1

    long-to-int p1, p1

    and-int/lit8 p1, p1, 0x7f

    int-to-byte p1, p1

    aput-byte p1, v2, v1

    .line 106
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->size:I

    add-int/2addr p1, v3

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->size:I

    .line 107
    iget p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->limit:I

    if-eqz p2, :cond_1d

    if-ge p1, p2, :cond_22

    .line 108
    :cond_1d
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {p1, v2, v0, v3}, Ljava/io/OutputStream;->write([BII)V

    :cond_22
    return-void

    .line 102
    :cond_23
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->buf:[B

    add-int/lit8 v3, v1, 0x1

    long-to-int v4, p1

    and-int/lit8 v4, v4, 0x7f

    or-int/lit16 v4, v4, 0x80

    int-to-byte v4, v4

    aput-byte v4, v2, v1

    const/4 v1, 0x7

    ushr-long/2addr p1, v1

    move v1, v3

    goto :goto_2
.end method


# virtual methods
.method public copy(JI)Z
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    if-nez p3, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    :goto_5
    move v2, v1

    :cond_6
    const/high16 v3, 0x10000

    if-lt v3, p3, :cond_25

    .line 221
    invoke-direct {p0, v2, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->encodeCopy(IJI)I

    move-result p1

    .line 222
    iget p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->limit:I

    if-eqz p2, :cond_18

    iget p3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->size:I

    add-int/2addr p3, p1

    if-ge p2, p3, :cond_18

    return v1

    .line 224
    :cond_18
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->out:Ljava/io/OutputStream;

    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->buf:[B

    invoke-virtual {p2, p3, v1, p1}, Ljava/io/OutputStream;->write([BII)V

    .line 225
    iget p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->size:I

    add-int/2addr p2, p1

    iput p2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->size:I

    return v0

    .line 208
    :cond_25
    invoke-direct {p0, v2, p1, p2, v3}, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->encodeCopy(IJI)I

    move-result v2

    const-wide/32 v4, 0x10000

    add-long/2addr p1, v4

    sub-int/2addr p3, v3

    .line 212
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->buf:[B

    array-length v4, v3

    add-int/lit8 v5, v2, 0x8

    if-ge v4, v5, :cond_6

    .line 213
    iget v4, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->limit:I

    if-eqz v4, :cond_3f

    iget v5, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->size:I

    add-int/2addr v5, v2

    if-ge v4, v5, :cond_3f

    return v1

    .line 215
    :cond_3f
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {v4, v3, v1, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 216
    iget v3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->size:I

    add-int/2addr v3, v2

    iput v3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->size:I

    goto :goto_5
.end method

.method public getSize()I
    .registers 2

    .line 117
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->size:I

    return v0
.end method

.method public insert(Ljava/lang/String;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 131
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->insert([B)Z

    move-result p1

    return p1
.end method

.method public insert([B)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 145
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->insert([BII)Z

    move-result p1

    return p1
.end method

.method public insert([BII)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    if-gtz p3, :cond_4

    return v0

    .line 166
    :cond_4
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->limit:I

    if-eqz v1, :cond_18

    .line 167
    div-int/lit8 v2, p3, 0x7f

    .line 168
    rem-int/lit8 v3, p3, 0x7f

    if-eqz v3, :cond_10

    add-int/lit8 v2, v2, 0x1

    .line 170
    :cond_10
    iget v3, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->size:I

    add-int/2addr v3, v2

    add-int/2addr v3, p3

    if-ge v1, v3, :cond_18

    const/4 p1, 0x0

    return p1

    :cond_18
    const/16 v1, 0x7f

    .line 174
    invoke-static {v1, p3}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 175
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->out:Ljava/io/OutputStream;

    int-to-byte v3, v1

    invoke-virtual {v2, v3}, Ljava/io/OutputStream;->write(I)V

    .line 176
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {v2, p1, p2, v1}, Ljava/io/OutputStream;->write([BII)V

    add-int/2addr p2, v1

    sub-int/2addr p3, v1

    .line 179
    iget v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->size:I

    add-int/2addr v1, v0

    add-int/2addr v2, v1

    iput v2, p0, Lorg/eclipse/jgit/internal/storage/pack/DeltaEncoder;->size:I

    if-gtz p3, :cond_18

    return v0
.end method
