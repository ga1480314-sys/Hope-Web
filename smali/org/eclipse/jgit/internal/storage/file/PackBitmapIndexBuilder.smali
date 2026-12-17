###### Class org.eclipse.jgit.internal.storage.file.PackBitmapIndexBuilder (org.eclipse.jgit.internal.storage.file.PackBitmapIndexBuilder)
.class public Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;
.super Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;
.source "PackBitmapIndexBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$PositionEntry;,
        Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;
    }
.end annotation


# static fields
.field private static final MAX_XOR_OFFSET_SEARCH:I = 0xa


# instance fields
.field private bitmapsToWrite:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final bitmapsToWriteXorBuffer:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final blobs:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

.field private final byOffset:Lorg/eclipse/jgit/util/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/BlockList<",
            "Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$PositionEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final commits:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

.field final positionEntries:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$PositionEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final tags:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

.field private final trees:Lcom/googlecode/javaewah/EWAHCompressedBitmap;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;)V"
        }
    .end annotation

    .line 61
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;-><init>()V

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;-><init>(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;)V

    .line 45
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->bitmapsToWriteXorBuffer:Ljava/util/LinkedList;

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->bitmapsToWrite:Ljava/util/List;

    .line 50
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->positionEntries:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    .line 62
    new-instance v1, Lorg/eclipse/jgit/util/BlockList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/util/BlockList;-><init>(I)V

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->byOffset:Lorg/eclipse/jgit/util/BlockList;

    .line 63
    invoke-static {v1, v0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->sortByOffsetAndIndex(Lorg/eclipse/jgit/util/BlockList;Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;Ljava/util/List;)V

    .line 68
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v0

    div-int/lit8 v0, v0, 0x40

    const/4 v1, 0x3

    div-int/2addr v0, v1

    const/4 v2, 0x4

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 69
    new-instance v3, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v3, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(I)V

    iput-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->commits:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 70
    new-instance v3, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v3, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(I)V

    iput-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->trees:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 71
    new-instance v3, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v3, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(I)V

    iput-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->blobs:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 72
    new-instance v3, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v3, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(I)V

    iput-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->tags:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    const/4 v0, 0x0

    move v3, v0

    .line 73
    :goto_56
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    if-lt v3, v4, :cond_71

    .line 93
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->commits:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->trim()V

    .line 94
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->trees:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->trim()V

    .line 95
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->blobs:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->trim()V

    .line 96
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->tags:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->trim()V

    return-void

    .line 74
    :cond_71
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getType()I

    move-result v4

    const/4 v5, 0x1

    if-eq v4, v5, :cond_af

    const/4 v6, 0x2

    if-eq v4, v6, :cond_a9

    if-eq v4, v1, :cond_a3

    if-ne v4, v2, :cond_8b

    .line 86
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->tags:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v4, v3}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->set(I)Z

    goto :goto_b4

    .line 89
    :cond_8b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 90
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->badObjectType:Ljava/lang/String;

    new-array v2, v5, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v0

    .line 89
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 83
    :cond_a3
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->blobs:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v4, v3}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->set(I)Z

    goto :goto_b4

    .line 80
    :cond_a9
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->trees:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v4, v3}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->set(I)Z

    goto :goto_b4

    .line 77
    :cond_af
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->commits:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v4, v3}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->set(I)Z

    :goto_b4
    add-int/lit8 v3, v3, 0x1

    goto :goto_56
.end method

.method private generateStoredEntry(Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;)Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;
    .registers 12

    .line 176
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;->getBitmap()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v0

    .line 179
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->bitmapsToWriteXorBuffer:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object v7, v0

    move v8, v2

    move v0, v3

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_36

    .line 189
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->positionEntries:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$PositionEntry;

    if-eqz v0, :cond_30

    .line 193
    invoke-virtual {v7}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->trim()V

    .line 194
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;

    iget v0, v0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$PositionEntry;->namePosition:I

    int-to-long v5, v0

    .line 195
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;->getFlags()I

    move-result v9

    move-object v4, v1

    .line 194
    invoke-direct/range {v4 .. v9}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;-><init>(JLcom/googlecode/javaewah/EWAHCompressedBitmap;II)V

    return-object v1

    .line 191
    :cond_30
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    .line 179
    :cond_36
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;

    .line 180
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;->getBitmap()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v2

    .line 181
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;->getBitmap()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->xor(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v2

    .line 182
    invoke-virtual {v2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBytes()I

    move-result v4

    invoke-virtual {v7}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBytes()I

    move-result v5

    if-ge v4, v5, :cond_54

    move v8, v0

    move-object v7, v2

    :cond_54
    add-int/2addr v0, v3

    goto :goto_f
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)I
    .registers 4

    .line 106
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getOffset()J

    move-result-wide v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->getOffset()J

    move-result-wide p0

    sub-long/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->signum(J)I

    move-result p0

    return p0
.end method

.method private static sortByOffsetAndIndex(Lorg/eclipse/jgit/util/BlockList;Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/util/BlockList<",
            "Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$PositionEntry;",
            ">;",
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$PositionEntry;",
            ">;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 102
    :goto_2
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_2b

    .line 105
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p2, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 107
    :goto_10
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_17

    return-void

    .line 108
    :cond_17
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/AnyObjectId;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$PositionEntry;

    .line 109
    iput v0, v1, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$PositionEntry;->offsetPosition:I

    .line 110
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/util/BlockList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    .line 103
    :cond_2b
    new-instance v2, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$PositionEntry;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/AnyObjectId;

    invoke-direct {v2, v3, v1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$PositionEntry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;I)V

    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method


# virtual methods
.method public addBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;Lcom/googlecode/javaewah/EWAHCompressedBitmap;I)V
    .registers 6

    .line 212
    invoke-virtual {p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->trim()V

    .line 213
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, v1, p3}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;I)V

    .line 214
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->getBitmaps()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    move-result-object p1

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V

    return-void
.end method

.method public addBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;I)V
    .registers 4

    .line 140
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;->retrieveCompressed()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->addBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;Lcom/googlecode/javaewah/EWAHCompressedBitmap;I)V

    return-void
.end method

.method public findPosition(Lorg/eclipse/jgit/lib/AnyObjectId;)I
    .registers 3

    .line 237
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->positionEntries:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$PositionEntry;

    if-nez p1, :cond_c

    const/4 p1, -0x1

    return p1

    .line 240
    :cond_c
    iget p1, p1, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$PositionEntry;->offsetPosition:I

    return p1
.end method

.method public bridge synthetic getBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 2

    .line 1
    invoke-super {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;->getBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    return-object p1
.end method

.method public getBitmapCount()I
    .registers 3

    .line 300
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->bitmapsToWriteXorBuffer:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->bitmapsToWrite:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public getBlobs()Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 2

    .line 276
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->blobs:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    return-object v0
.end method

.method public getCommits()Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 2

    .line 258
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->commits:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    return-object v0
.end method

.method public getCompressedBitmaps()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;",
            ">;"
        }
    .end annotation

    .line 326
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->bitmapsToWriteXorBuffer:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 331
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->bitmapsToWrite:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 332
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->bitmapsToWrite:Ljava/util/List;

    return-object v0

    .line 327
    :cond_10
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->bitmapsToWrite:Ljava/util/List;

    .line 328
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->bitmapsToWriteXorBuffer:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->pollFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->generateStoredEntry(Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;)Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;

    move-result-object v1

    .line 327
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public getObject(I)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 246
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->byOffset:Lorg/eclipse/jgit/util/BlockList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/BlockList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/ObjectId;

    if-eqz p1, :cond_b

    return-object p1

    .line 248
    :cond_b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public getObjectCount()I
    .registers 2

    .line 317
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->byOffset:Lorg/eclipse/jgit/util/BlockList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v0

    return v0
.end method

.method public getObjectSet()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;",
            ">;"
        }
    .end annotation

    .line 120
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;-><init>()V

    .line 121
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->byOffset:Lorg/eclipse/jgit/util/BlockList;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/BlockList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_12

    return-object v0

    :cond_12
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$PositionEntry;

    .line 122
    new-instance v3, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$1;

    invoke-direct {v3, p0, v2}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$1;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V

    goto :goto_b
.end method

.method public getOptions()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public getTags()Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 2

    .line 285
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->tags:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    return-object v0
.end method

.method public getTrees()Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 2

    .line 267
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->trees:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    return-object v0
.end method

.method public ofObjectType(Lcom/googlecode/javaewah/EWAHCompressedBitmap;I)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 4

    const/4 v0, 0x1

    if-eq p2, v0, :cond_2d

    const/4 v0, 0x2

    if-eq p2, v0, :cond_24

    const/4 v0, 0x3

    if-eq p2, v0, :cond_1b

    const/4 v0, 0x4

    if-ne p2, v0, :cond_15

    .line 229
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->getTags()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->and(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    return-object p1

    .line 231
    :cond_15
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    .line 223
    :cond_1b
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->getBlobs()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->and(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    return-object p1

    .line 225
    :cond_24
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->getTrees()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->and(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    return-object p1

    .line 227
    :cond_2d
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->getCommits()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->and(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    return-object p1
.end method

.method public processBitmapForWrite(Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;I)V
    .registers 7

    .line 156
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;->retrieveCompressed()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v0

    .line 157
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->trim()V

    .line 158
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v0, v2, p3}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;I)V

    .line 160
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->bitmapsToWriteXorBuffer:Ljava/util/LinkedList;

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 161
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->bitmapsToWriteXorBuffer:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/16 v1, 0xa

    if-le v0, v1, :cond_2d

    .line 162
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->bitmapsToWrite:Ljava/util/List;

    .line 163
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->bitmapsToWriteXorBuffer:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->pollFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->generateStoredEntry(Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;)Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;

    move-result-object v1

    .line 162
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 166
    :cond_2d
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/BitmapCommit;->isAddToIndex()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 170
    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->addBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;I)V

    :cond_36
    return-void
.end method

.method public resetBitmaps(I)V
    .registers 3

    .line 310
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->getBitmaps()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->clear()V

    .line 311
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->bitmapsToWrite:Ljava/util/List;

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackBitmapIndexBuilder.AnonymousClass1 (org.eclipse.jgit.internal.storage.file.PackBitmapIndexBuilder$1)
.class Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$1;
.super Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
.source "PackBitmapIndexBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->getObjectSet()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 3

    .line 122
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackBitmapIndexBuilder.PositionEntry (org.eclipse.jgit.internal.storage.file.PackBitmapIndexBuilder$PositionEntry)
.class final Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$PositionEntry;
.super Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
.source "PackBitmapIndexBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PositionEntry"
.end annotation


# instance fields
.field final namePosition:I

.field offsetPosition:I


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;I)V
    .registers 3

    .line 377
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 378
    iput p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$PositionEntry;->namePosition:I

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackBitmapIndexBuilder.StoredEntry (org.eclipse.jgit.internal.storage.file.PackBitmapIndexBuilder$StoredEntry)
.class public final Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;
.super Ljava/lang/Object;
.source "PackBitmapIndexBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "StoredEntry"
.end annotation


# instance fields
.field private final bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

.field private final flags:I

.field private final objectId:J

.field private final xorOffset:I


# direct methods
.method constructor <init>(JLcom/googlecode/javaewah/EWAHCompressedBitmap;II)V
    .registers 6

    .line 342
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 344
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;->objectId:J

    .line 345
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 346
    iput p4, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;->xorOffset:I

    .line 347
    iput p5, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;->flags:I

    return-void
.end method


# virtual methods
.method public getBitmap()Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 2

    .line 352
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    return-object v0
.end method

.method public getFlags()I
    .registers 2

    .line 362
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;->flags:I

    return v0
.end method

.method public getObjectId()J
    .registers 3

    .line 367
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;->objectId:J

    return-wide v0
.end method

.method public getXorOffset()I
    .registers 2

    .line 357
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$StoredEntry;->xorOffset:I

    return v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackBitmapIndexBuilder$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.file.PackBitmapIndexBuilder$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    check-cast p2, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexBuilder;->lambda$0(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;)I

    move-result p1

    return p1
.end method
