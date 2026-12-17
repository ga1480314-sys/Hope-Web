###### Class org.eclipse.jgit.internal.storage.dfs.DfsStreamKey (org.eclipse.jgit.internal.storage.dfs.DfsStreamKey)
.class public abstract Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;
.super Ljava/lang/Object;
.source "DfsStreamKey.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ByteArrayDfsStreamKey;,
        Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ForReverseIndex;
    }
.end annotation


# instance fields
.field final hash:I

.field final packExtPos:I


# direct methods
.method protected constructor <init>(ILorg/eclipse/jgit/internal/storage/pack/PackExt;)V
    .registers 3
    .param p2    # Lorg/eclipse/jgit/internal/storage/pack/PackExt;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    mul-int/lit8 p1, p1, 0x1f

    .line 55
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;->hash:I

    if-nez p2, :cond_b

    const/4 p1, 0x0

    goto :goto_f

    .line 56
    :cond_b
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getPosition()I

    move-result p1

    :goto_f
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;->packExtPos:I

    return-void
.end method

.method public static of(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;Ljava/lang/String;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;
    .registers 5
    .param p2    # Lorg/eclipse/jgit/internal/storage/pack/PackExt;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 37
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ByteArrayDfsStreamKey;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ByteArrayDfsStreamKey;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;[BLorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    return-object v0
.end method


# virtual methods
.method public abstract equals(Ljava/lang/Object;)Z
.end method

.method public hashCode()I
    .registers 2

    .line 62
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;->hash:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 73
    iget v1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;->hash:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "DfsStreamKey[hash=%08x]"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsStreamKey.ByteArrayDfsStreamKey (org.eclipse.jgit.internal.storage.dfs.DfsStreamKey$ByteArrayDfsStreamKey)
.class final Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ByteArrayDfsStreamKey;
.super Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;
.source "DfsStreamKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ByteArrayDfsStreamKey"
.end annotation


# instance fields
.field private final name:[B

.field private final repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;[BLorg/eclipse/jgit/internal/storage/pack/PackExt;)V
    .registers 6
    .param p3    # Lorg/eclipse/jgit/internal/storage/pack/PackExt;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 83
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    invoke-static {p2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    add-int/2addr v0, v1

    invoke-direct {p0, v0, p3}, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;-><init>(ILorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 84
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ByteArrayDfsStreamKey;->repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    .line 85
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ByteArrayDfsStreamKey;->name:[B

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 90
    instance-of v0, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ByteArrayDfsStreamKey;

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    .line 91
    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ByteArrayDfsStreamKey;

    .line 92
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ByteArrayDfsStreamKey;->hash:I

    iget v2, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ByteArrayDfsStreamKey;->hash:I

    if-ne v0, v2, :cond_23

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ByteArrayDfsStreamKey;->repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    iget-object v2, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ByteArrayDfsStreamKey;->repo:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 93
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ByteArrayDfsStreamKey;->name:[B

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ByteArrayDfsStreamKey;->name:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_23

    const/4 p1, 0x1

    return p1

    :cond_23
    return v1
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsStreamKey.ForReverseIndex (org.eclipse.jgit.internal.storage.dfs.DfsStreamKey$ForReverseIndex)
.class final Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ForReverseIndex;
.super Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;
.source "DfsStreamKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ForReverseIndex"
.end annotation


# instance fields
.field private final idxKey:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;)V
    .registers 4

    .line 103
    iget v0, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;->hash:I

    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;-><init>(ILorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 104
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ForReverseIndex;->idxKey:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 109
    instance-of v0, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ForReverseIndex;

    if-eqz v0, :cond_12

    .line 110
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ForReverseIndex;->idxKey:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    check-cast p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ForReverseIndex;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey$ForReverseIndex;->idxKey:Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsStreamKey;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method
