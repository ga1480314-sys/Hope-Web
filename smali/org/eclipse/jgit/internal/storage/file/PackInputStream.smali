###### Class org.eclipse.jgit.internal.storage.file.PackInputStream (org.eclipse.jgit.internal.storage.file.PackInputStream)
.class Lorg/eclipse/jgit/internal/storage/file/PackInputStream;
.super Ljava/io/InputStream;
.source "PackInputStream.java"


# instance fields
.field private final pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

.field private pos:J

.field private final wc:Lorg/eclipse/jgit/internal/storage/file/WindowCursor;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/Pack;JLorg/eclipse/jgit/internal/storage/file/WindowCursor;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 25
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInputStream;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 26
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInputStream;->pos:J

    .line 27
    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/file/PackInputStream;->wc:Lorg/eclipse/jgit/internal/storage/file/WindowCursor;

    .line 31
    invoke-virtual {p4, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->pin(Lorg/eclipse/jgit/internal/storage/file/Pack;J)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 53
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInputStream;->wc:Lorg/eclipse/jgit/internal/storage/file/WindowCursor;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->close()V

    return-void
.end method

.method public read()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 46
    invoke-virtual {p0, v1, v2, v0}, Lorg/eclipse/jgit/internal/storage/file/PackInputStream;->read([BII)I

    move-result v3

    if-ne v3, v0, :cond_f

    aget-byte v0, v1, v2

    and-int/lit16 v0, v0, 0xff

    goto :goto_10

    :cond_f
    const/4 v0, -0x1

    :goto_10
    return v0
.end method

.method public read([BII)I
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackInputStream;->wc:Lorg/eclipse/jgit/internal/storage/file/WindowCursor;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackInputStream;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInputStream;->pos:J

    move-object v4, p1

    move v5, p2

    move v6, p3

    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;->copy(Lorg/eclipse/jgit/internal/storage/file/Pack;J[BII)I

    move-result p1

    .line 38
    iget-wide p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInputStream;->pos:J

    int-to-long v0, p1

    add-long/2addr p2, v0

    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackInputStream;->pos:J

    return p1
.end method
