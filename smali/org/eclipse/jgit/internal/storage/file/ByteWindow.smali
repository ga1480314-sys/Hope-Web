###### Class org.eclipse.jgit.internal.storage.file.ByteWindow (org.eclipse.jgit.internal.storage.file.ByteWindow)
.class abstract Lorg/eclipse/jgit/internal/storage/file/ByteWindow;
.super Ljava/lang/Object;
.source "ByteWindow.java"


# instance fields
.field protected final end:J

.field protected final pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

.field protected final start:J


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/internal/storage/file/Pack;JI)V
    .registers 7

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 48
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->start:J

    int-to-long v0, p4

    add-long/2addr p2, v0

    .line 49
    iput-wide p2, p0, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->end:J

    return-void
.end method


# virtual methods
.method final contains(Lorg/eclipse/jgit/internal/storage/file/Pack;J)Z
    .registers 6

    .line 57
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;

    if-ne v0, p1, :cond_12

    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->start:J

    cmp-long p1, v0, p2

    if-gtz p1, :cond_12

    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->end:J

    cmp-long p1, p2, v0

    if-gez p1, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method protected abstract copy(I[BII)I
.end method

.method final copy(J[BII)I
    .registers 8

    .line 78
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->start:J

    sub-long/2addr p1, v0

    long-to-int p1, p1

    invoke-virtual {p0, p1, p3, p4, p5}, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->copy(I[BII)I

    move-result p1

    return p1
.end method

.method protected abstract setInput(ILjava/util/zip/Inflater;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/zip/DataFormatException;
        }
    .end annotation
.end method

.method final setInput(JLjava/util/zip/Inflater;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/zip/DataFormatException;
        }
    .end annotation

    .line 104
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->start:J

    sub-long/2addr p1, v0

    long-to-int p1, p1

    invoke-virtual {p0, p1, p3}, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->setInput(ILjava/util/zip/Inflater;)I

    move-result p1

    return p1
.end method

.method final size()I
    .registers 5

    .line 53
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->end:J

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/file/ByteWindow;->start:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method abstract write(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;JI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
