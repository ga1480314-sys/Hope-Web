###### Class org.eclipse.jgit.util.io.TeeInputStream (org.eclipse.jgit.util.io.TeeInputStream)
.class public Lorg/eclipse/jgit/util/io/TeeInputStream;
.super Ljava/io/InputStream;
.source "TeeInputStream.java"


# instance fields
.field private dst:Ljava/io/OutputStream;

.field private skipBuffer:[B

.field private src:Ljava/io/InputStream;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 3

    .line 44
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 45
    iput-object p1, p0, Lorg/eclipse/jgit/util/io/TeeInputStream;->src:Ljava/io/InputStream;

    .line 46
    iput-object p2, p0, Lorg/eclipse/jgit/util/io/TeeInputStream;->dst:Ljava/io/OutputStream;

    return-void
.end method

.method private skipBuffer()[B
    .registers 2

    .line 101
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TeeInputStream;->skipBuffer:[B

    if-nez v0, :cond_a

    const/16 v0, 0x800

    new-array v0, v0, [B

    .line 102
    iput-object v0, p0, Lorg/eclipse/jgit/util/io/TeeInputStream;->skipBuffer:[B

    .line 103
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TeeInputStream;->skipBuffer:[B

    return-object v0
.end method


# virtual methods
.method public close()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 89
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TeeInputStream;->skipBuffer()[B

    move-result-object v0

    .line 91
    :goto_4
    iget-object v1, p0, Lorg/eclipse/jgit/util/io/TeeInputStream;->src:Ljava/io/InputStream;

    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-gtz v1, :cond_17

    .line 96
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TeeInputStream;->dst:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 97
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TeeInputStream;->src:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void

    .line 94
    :cond_17
    iget-object v2, p0, Lorg/eclipse/jgit/util/io/TeeInputStream;->dst:Ljava/io/OutputStream;

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_4
.end method

.method public read()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TeeInputStream;->skipBuffer()[B

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 53
    invoke-virtual {p0, v0, v1, v2}, Lorg/eclipse/jgit/util/io/TeeInputStream;->read([BII)I

    move-result v3

    if-ne v3, v2, :cond_11

    .line 54
    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_12

    :cond_11
    const/4 v0, -0x1

    :goto_12
    return v0
.end method

.method public read([BII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p3, :cond_4

    const/4 p1, 0x0

    return p1

    .line 80
    :cond_4
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TeeInputStream;->src:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p3

    if-lez p3, :cond_11

    .line 82
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/TeeInputStream;->dst:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    :cond_11
    return p3
.end method

.method public skip(J)J
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/TeeInputStream;->skipBuffer()[B

    move-result-object v0

    const-wide/16 v1, 0x0

    move-wide v3, v1

    :goto_7
    cmp-long v5, v1, p1

    if-ltz v5, :cond_c

    goto :goto_1c

    .line 64
    :cond_c
    iget-object v5, p0, Lorg/eclipse/jgit/util/io/TeeInputStream;->src:Ljava/io/InputStream;

    array-length v6, v0

    int-to-long v6, v6

    invoke-static {v6, v7, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v6, v6

    const/4 v7, 0x0

    invoke-virtual {v5, v0, v7, v6}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    if-gtz v5, :cond_1d

    :goto_1c
    return-wide v3

    .line 67
    :cond_1d
    iget-object v6, p0, Lorg/eclipse/jgit/util/io/TeeInputStream;->dst:Ljava/io/OutputStream;

    invoke-virtual {v6, v0, v7, v5}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v5, v5

    add-long/2addr v3, v5

    sub-long/2addr p1, v5

    goto :goto_7
.end method
