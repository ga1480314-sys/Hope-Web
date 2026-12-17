###### Class org.eclipse.jgit.util.io.AutoCRLFInputStream (org.eclipse.jgit.util.io.AutoCRLFInputStream)
.class public Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;
.super Ljava/io/InputStream;
.source "AutoCRLFInputStream.java"


# static fields
.field static final BUFFER_SIZE:I = 0x1fa0


# instance fields
.field private final buf:[B

.field private cnt:I

.field private detectBinary:Z

.field private final in:Ljava/io/InputStream;

.field private isBinary:Z

.field private last:B

.field private ptr:I

.field private final single:[B


# direct methods
.method public constructor <init>(Ljava/io/InputStream;Z)V
    .registers 4

    .line 56
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 v0, 0x1

    new-array v0, v0, [B

    .line 31
    iput-object v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->single:[B

    const/16 v0, 0x1fa0

    new-array v0, v0, [B

    .line 33
    iput-object v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->buf:[B

    .line 57
    iput-object p1, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->in:Ljava/io/InputStream;

    .line 58
    iput-boolean p2, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->detectBinary:Z

    return-void
.end method

.method private fillBuffer()Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 114
    iput v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->cnt:I

    .line 115
    :goto_3
    iget v1, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->cnt:I

    iget-object v2, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->buf:[B

    array-length v3, v2

    if-lt v1, v3, :cond_b

    goto :goto_15

    .line 116
    :cond_b
    iget-object v3, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->in:Ljava/io/InputStream;

    array-length v4, v2

    sub-int/2addr v4, v1

    invoke-virtual {v3, v2, v1, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    if-gez v1, :cond_2f

    .line 122
    :goto_15
    iget v1, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->cnt:I

    const/4 v2, 0x1

    if-ge v1, v2, :cond_1e

    const/4 v1, -0x1

    .line 123
    iput v1, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->cnt:I

    return v0

    .line 126
    :cond_1e
    iget-boolean v3, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->detectBinary:Z

    if-eqz v3, :cond_2c

    .line 127
    iget-object v3, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->buf:[B

    invoke-static {v3, v1}, Lorg/eclipse/jgit/diff/RawText;->isBinary([BI)Z

    move-result v1

    iput-boolean v1, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->isBinary:Z

    .line 128
    iput-boolean v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->detectBinary:Z

    .line 130
    :cond_2c
    iput v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->ptr:I

    return v2

    .line 120
    :cond_2f
    iget v2, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->cnt:I

    add-int/2addr v2, v1

    iput v2, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->cnt:I

    goto :goto_3
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->single:[B

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->read([BII)I

    move-result v0

    if-ne v0, v2, :cond_11

    .line 65
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->single:[B

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_12

    :cond_11
    const/4 v0, -0x1

    :goto_12
    return v0
.end method

.method public read([BII)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p3, :cond_4

    const/4 p1, 0x0

    return p1

    .line 74
    :cond_4
    iget v0, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->cnt:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_a

    return v1

    :cond_a
    add-int/2addr p3, p2

    move v0, p2

    :goto_c
    if-lt v0, p3, :cond_f

    goto :goto_1b

    .line 81
    :cond_f
    iget v2, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->ptr:I

    iget v3, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->cnt:I

    if-ne v2, v3, :cond_29

    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->fillBuffer()Z

    move-result v2

    if-nez v2, :cond_29

    :goto_1b
    if-ne v0, p2, :cond_1e

    goto :goto_20

    :cond_1e
    sub-int v1, v0, p2

    :goto_20
    if-lez v1, :cond_28

    add-int/lit8 v0, v0, -0x1

    .line 103
    aget-byte p1, p1, v0

    iput-byte p1, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->last:B

    :cond_28
    return v1

    .line 84
    :cond_29
    iget-object v2, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->buf:[B

    iget v3, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->ptr:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->ptr:I

    aget-byte v2, v2, v3

    .line 85
    iget-boolean v3, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->isBinary:Z

    if-nez v3, :cond_5d

    const/16 v3, 0xa

    if-eq v2, v3, :cond_3c

    goto :goto_5d

    :cond_3c
    if-ne v2, v3, :cond_56

    .line 92
    iget-byte v3, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->last:B

    const/16 v5, 0xd

    if-ne v3, v5, :cond_4b

    add-int/lit8 v3, v0, 0x1

    .line 93
    iput-byte v2, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->last:B

    aput-byte v2, p1, v0

    goto :goto_63

    :cond_4b
    add-int/lit8 v3, v0, 0x1

    .line 96
    iput-byte v5, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->last:B

    aput-byte v5, p1, v0

    add-int/lit8 v4, v4, -0x1

    .line 97
    iput v4, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->ptr:I

    goto :goto_63

    :cond_56
    add-int/lit8 v3, v0, 0x1

    .line 99
    iput-byte v2, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->last:B

    aput-byte v2, p1, v0

    goto :goto_63

    :cond_5d
    :goto_5d
    add-int/lit8 v3, v0, 0x1

    .line 87
    iput-byte v2, p0, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;->last:B

    aput-byte v2, p1, v0

    :goto_63
    move v0, v3

    goto :goto_c
.end method
