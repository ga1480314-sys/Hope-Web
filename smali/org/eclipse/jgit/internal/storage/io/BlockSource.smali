###### Class org.eclipse.jgit.internal.storage.io.BlockSource (org.eclipse.jgit.internal.storage.io.BlockSource)
.class public abstract Lorg/eclipse/jgit/internal/storage/io/BlockSource;
.super Ljava/lang/Object;
.source "BlockSource.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static from(Ljava/io/FileInputStream;)Lorg/eclipse/jgit/internal/storage/io/BlockSource;
    .registers 1

    .line 68
    invoke-virtual {p0}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p0

    invoke-static {p0}, Lorg/eclipse/jgit/internal/storage/io/BlockSource;->from(Ljava/nio/channels/FileChannel;)Lorg/eclipse/jgit/internal/storage/io/BlockSource;

    move-result-object p0

    return-object p0
.end method

.method public static from(Ljava/nio/channels/FileChannel;)Lorg/eclipse/jgit/internal/storage/io/BlockSource;
    .registers 2

    .line 82
    new-instance v0, Lorg/eclipse/jgit/internal/storage/io/BlockSource$2;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/io/BlockSource$2;-><init>(Ljava/nio/channels/FileChannel;)V

    return-object v0
.end method

.method public static from([B)Lorg/eclipse/jgit/internal/storage/io/BlockSource;
    .registers 2

    .line 33
    new-instance v0, Lorg/eclipse/jgit/internal/storage/io/BlockSource$1;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/io/BlockSource$1;-><init>([B)V

    return-object v0
.end method


# virtual methods
.method public adviseSequentialRead(JJ)V
    .registers 5

    return-void
.end method

.method public abstract close()V
.end method

.method public abstract read(JI)Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract size()J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.internal.storage.io.BlockSource.AnonymousClass1 (org.eclipse.jgit.internal.storage.io.BlockSource$1)
.class Lorg/eclipse/jgit/internal/storage/io/BlockSource$1;
.super Lorg/eclipse/jgit/internal/storage/io/BlockSource;
.source "BlockSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/io/BlockSource;->from([B)Lorg/eclipse/jgit/internal/storage/io/BlockSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$content:[B


# direct methods
.method constructor <init>([B)V
    .registers 2

    .line 33
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/io/BlockSource$1;->val$content:[B

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/io/BlockSource;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method public read(JI)Ljava/nio/ByteBuffer;
    .registers 8

    .line 36
    invoke-static {p3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 37
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/io/BlockSource$1;->val$content:[B

    array-length v2, v1

    int-to-long v2, v2

    cmp-long v2, p1, v2

    if-gez v2, :cond_18

    long-to-int p1, p1

    .line 39
    array-length p2, v1

    sub-int/2addr p2, p1

    invoke-static {p3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 40
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/io/BlockSource$1;->val$content:[B

    invoke-virtual {v0, p3, p1, p2}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    :cond_18
    return-object v0
.end method

.method public size()J
    .registers 3

    .line 47
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/io/BlockSource$1;->val$content:[B

    array-length v0, v0

    int-to-long v0, v0

    return-wide v0
.end method

###### Class org.eclipse.jgit.internal.storage.io.BlockSource.AnonymousClass2 (org.eclipse.jgit.internal.storage.io.BlockSource$2)
.class Lorg/eclipse/jgit/internal/storage/io/BlockSource$2;
.super Lorg/eclipse/jgit/internal/storage/io/BlockSource;
.source "BlockSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/io/BlockSource;->from(Ljava/nio/channels/FileChannel;)Lorg/eclipse/jgit/internal/storage/io/BlockSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$ch:Ljava/nio/channels/FileChannel;


# direct methods
.method constructor <init>(Ljava/nio/channels/FileChannel;)V
    .registers 2

    .line 82
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/io/BlockSource$2;->val$ch:Ljava/nio/channels/FileChannel;

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/io/BlockSource;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 102
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/io/BlockSource$2;->val$ch:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_5

    :catch_5
    return-void
.end method

.method public read(JI)Ljava/nio/ByteBuffer;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    invoke-static {p3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 86
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/io/BlockSource$2;->val$ch:Ljava/nio/channels/FileChannel;

    invoke-virtual {v1, p1, p2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 89
    :cond_9
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/io/BlockSource$2;->val$ch:Ljava/nio/channels/FileChannel;

    invoke-virtual {p1, v0}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result p1

    if-lez p1, :cond_17

    .line 90
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    if-lt p1, p3, :cond_9

    :cond_17
    return-object v0
.end method

.method public size()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/io/BlockSource$2;->val$ch:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v0

    return-wide v0
.end method
