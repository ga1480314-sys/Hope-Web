###### Class org.eclipse.jgit.internal.storage.file.BitmapIndexImpl (org.eclipse.jgit.internal.storage.file.BitmapIndexImpl)
.class public Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;
.super Ljava/lang/Object;
.source "BitmapIndexImpl.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/BitmapIndex;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;,
        Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;,
        Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;,
        Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;,
        Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;,
        Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableEntry;
    }
.end annotation


# static fields
.field private static final EXTRA_BITS:I = 0x2800


# instance fields
.field final indexObjectCount:I

.field final mutableIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;

.field final packIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;)V
    .registers 4

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->packIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    .line 49
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;-><init>(Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->mutableIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;

    .line 50
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->getObjectCount()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->indexObjectCount:I

    return-void
.end method

.method static final ones(I)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 6

    .line 469
    new-instance v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>()V

    .line 471
    div-int/lit8 v1, p0, 0x40

    int-to-long v1, v1

    const/4 v3, 0x1

    .line 470
    invoke-virtual {v0, v3, v1, v2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->addStreamOfEmptyWords(ZJ)V

    .line 472
    rem-int/lit8 p0, p0, 0x40

    if-lez p0, :cond_18

    const-wide/16 v1, 0x1

    shl-long v3, v1, p0

    sub-long/2addr v3, v1

    .line 474
    invoke-virtual {v0, v3, v4, p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->addWord(JI)V

    :cond_18
    return-object v0
.end method


# virtual methods
.method findOrInsert(Lorg/eclipse/jgit/lib/AnyObjectId;I)I
    .registers 4

    .line 83
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->findPosition(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v0

    if-gez v0, :cond_10

    .line 85
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->mutableIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;->findOrInsert(Lorg/eclipse/jgit/lib/AnyObjectId;I)I

    move-result p1

    .line 86
    iget p2, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->indexObjectCount:I

    add-int v0, p1, p2

    :cond_10
    return v0
.end method

.method findPosition(Lorg/eclipse/jgit/lib/AnyObjectId;)I
    .registers 3

    .line 73
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->packIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->findPosition(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v0

    if-gez v0, :cond_13

    .line 75
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->mutableIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;->findPosition(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v0

    if-ltz v0, :cond_13

    .line 77
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->indexObjectCount:I

    add-int/2addr v0, p1

    :cond_13
    return v0
.end method

.method public getBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;
    .registers 3

    .line 60
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->packIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->getBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    if-nez p1, :cond_a

    const/4 p1, 0x0

    return-object p1

    .line 63
    :cond_a
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    invoke-direct {v0, p1, p0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;)V

    return-object v0
.end method

.method public bridge synthetic getBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->getBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    move-result-object p1

    return-object p1
.end method

.method getPackBitmapIndex()Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;
    .registers 2

    .line 54
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->packIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    return-object v0
.end method

.method public newBitmapBuilder()Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;
    .registers 2

    .line 69
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;-><init>(Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;)V

    return-object v0
.end method

.method public bridge synthetic newBitmapBuilder()Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->newBitmapBuilder()Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.BitmapIndexImpl.BitmapObjectImpl (org.eclipse.jgit.internal.storage.file.BitmapIndexImpl$BitmapObjectImpl)
.class final Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;
.super Lorg/eclipse/jgit/lib/BitmapObject;
.source "BitmapIndexImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BitmapObjectImpl"
.end annotation


# instance fields
.field private objectId:Lorg/eclipse/jgit/lib/ObjectId;

.field private type:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 452
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/BitmapObject;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;)V
    .registers 2

    .line 452
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;-><init>()V

    return-void
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;I)V
    .registers 2

    .line 455
    iput p1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;->type:I

    return-void
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 2

    .line 453
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;->objectId:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method


# virtual methods
.method public getObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 459
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;->objectId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getType()I
    .registers 2

    .line 464
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;->type:I

    return v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.BitmapIndexImpl.ComboBitset (org.eclipse.jgit.internal.storage.file.BitmapIndexImpl$ComboBitset)
.class final Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;
.super Ljava/lang/Object;
.source "BitmapIndexImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ComboBitset"
.end annotation


# instance fields
.field private inflatingBitmap:Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

.field private toAdd:Lorg/eclipse/jgit/internal/storage/file/BitSet;

.field private toRemove:Lorg/eclipse/jgit/internal/storage/file/BitSet;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 99
    new-instance v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>()V

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-void
.end method

.method constructor <init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 3

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->inflatingBitmap:Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

    return-void
.end method


# virtual methods
.method andNot(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 3

    .line 133
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toAdd:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    if-nez v0, :cond_8

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toRemove:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    if-eqz v0, :cond_b

    .line 134
    :cond_8
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->combine()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 135
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->inflatingBitmap:Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->andNot(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->inflatingBitmap:Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

    return-void
.end method

.method combine()Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 4

    .line 108
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toAdd:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 109
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->toEWAHCompressedBitmap()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v0

    .line 110
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toAdd:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    goto :goto_d

    :cond_c
    move-object v0, v1

    .line 114
    :goto_d
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toRemove:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    if-eqz v2, :cond_18

    .line 115
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->toEWAHCompressedBitmap()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v2

    .line 116
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toRemove:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    move-object v1, v2

    :cond_18
    if-eqz v0, :cond_1d

    .line 120
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->or(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    :cond_1d
    if-eqz v1, :cond_22

    .line 122
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->andNot(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    .line 123
    :cond_22
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->inflatingBitmap:Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->getBitmap()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v0

    return-object v0
.end method

.method contains(I)Z
    .registers 3

    .line 145
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toRemove:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    if-eqz v0, :cond_c

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 p1, 0x0

    return p1

    .line 147
    :cond_c
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toAdd:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    if-eqz v0, :cond_18

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 p1, 0x1

    return p1

    .line 149
    :cond_18
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->inflatingBitmap:Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->contains(I)Z

    move-result p1

    return p1
.end method

.method or(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 3

    .line 127
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toRemove:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    if-eqz v0, :cond_7

    .line 128
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->combine()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 129
    :cond_7
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->inflatingBitmap:Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->or(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->inflatingBitmap:Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

    return-void
.end method

.method remove(I)V
    .registers 4

    .line 153
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toAdd:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    if-eqz v0, :cond_7

    .line 154
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->clear(I)V

    .line 156
    :cond_7
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->inflatingBitmap:Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->maybeContains(I)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 157
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toRemove:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    if-nez v0, :cond_1c

    .line 158
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/BitSet;

    add-int/lit16 v1, p1, 0x2800

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toRemove:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    .line 159
    :cond_1c
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toRemove:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->set(I)V

    :cond_21
    return-void
.end method

.method set(I)V
    .registers 4

    .line 164
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toRemove:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    if-eqz v0, :cond_7

    .line 165
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->clear(I)V

    .line 167
    :cond_7
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toAdd:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    if-nez v0, :cond_14

    .line 168
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/BitSet;

    add-int/lit16 v1, p1, 0x2800

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toAdd:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    .line 169
    :cond_14
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toAdd:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->set(I)V

    return-void
.end method

.method xor(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 3

    .line 139
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toAdd:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    if-nez v0, :cond_8

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->toRemove:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    if-eqz v0, :cond_b

    .line 140
    :cond_8
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->combine()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 141
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->inflatingBitmap:Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;->xor(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->inflatingBitmap:Lorg/eclipse/jgit/internal/storage/file/InflatingBitSet;

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.BitmapIndexImpl.CompressedBitmap (org.eclipse.jgit.internal.storage.file.BitmapIndexImpl$CompressedBitmap)
.class public final Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;
.super Ljava/lang/Object;
.source "BitmapIndexImpl.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CompressedBitmap"
.end annotation


# instance fields
.field final bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

.field final bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;


# direct methods
.method public constructor <init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;)V
    .registers 3

    .line 296
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 297
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    .line 298
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    return-void
.end method

.method private ewahBitmap(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 4

    .line 386
    instance-of v0, p1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    if-eqz v0, :cond_15

    .line 387
    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    .line 388
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    if-ne v0, v1, :cond_f

    .line 391
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    return-object p1

    .line 389
    :cond_f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    .line 393
    :cond_15
    instance-of v0, p1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;

    if-eqz v0, :cond_32

    .line 394
    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;

    .line 395
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->access$8(Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    if-ne v0, v1, :cond_2c

    .line 398
    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->access$9(Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->combine()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    return-object p1

    .line 396
    :cond_2c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    .line 400
    :cond_32
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method private final ofObjectType(I)Lcom/googlecode/javaewah/IntIterator;
    .registers 4

    .line 317
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->packIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {v0, v1, p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->ofObjectType(Lcom/googlecode/javaewah/EWAHCompressedBitmap;I)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->intIterator()Lcom/googlecode/javaewah/IntIterator;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public andNot(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;
    .registers 4

    .line 308
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->ewahBitmap(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->andNot(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;)V

    return-object v0
.end method

.method public bridge synthetic andNot(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->andNot(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    move-result-object p1

    return-object p1
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/lib/BitmapObject;",
            ">;"
        }
    .end annotation

    .line 322
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    iget v1, v1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->indexObjectCount:I

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->ones(I)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->andNot(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v0

    .line 323
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->intIterator()Lcom/googlecode/javaewah/IntIterator;

    move-result-object v3

    const/4 v0, 0x1

    .line 324
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->ofObjectType(I)Lcom/googlecode/javaewah/IntIterator;

    move-result-object v4

    const/4 v0, 0x2

    .line 325
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->ofObjectType(I)Lcom/googlecode/javaewah/IntIterator;

    move-result-object v5

    const/4 v0, 0x3

    .line 326
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->ofObjectType(I)Lcom/googlecode/javaewah/IntIterator;

    move-result-object v6

    const/4 v0, 0x4

    .line 327
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->ofObjectType(I)Lcom/googlecode/javaewah/IntIterator;

    move-result-object v7

    .line 328
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;-><init>(Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;Lcom/googlecode/javaewah/IntIterator;Lcom/googlecode/javaewah/IntIterator;Lcom/googlecode/javaewah/IntIterator;Lcom/googlecode/javaewah/IntIterator;Lcom/googlecode/javaewah/IntIterator;)V

    return-object v0
.end method

.method public or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;
    .registers 4

    .line 303
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->ewahBitmap(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->or(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;)V

    return-object v0
.end method

.method public bridge synthetic or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    move-result-object p1

    return-object p1
.end method

.method public retrieveCompressed()Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 2

    .line 382
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    return-object v0
.end method

.method public xor(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;
    .registers 4

    .line 313
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->ewahBitmap(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->xor(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;)V

    return-object v0
.end method

.method public bridge synthetic xor(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->xor(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.BitmapIndexImpl.CompressedBitmap.AnonymousClass1 (org.eclipse.jgit.internal.storage.file.BitmapIndexImpl$CompressedBitmap$1)
.class Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;
.super Ljava/lang/Object;
.source "BitmapIndexImpl.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lorg/eclipse/jgit/lib/BitmapObject;",
        ">;"
    }
.end annotation


# instance fields
.field private cached:Lcom/googlecode/javaewah/IntIterator;

.field private final out:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;

.field final synthetic this$1:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

.field private type:I

.field private final synthetic val$blobs:Lcom/googlecode/javaewah/IntIterator;

.field private final synthetic val$commits:Lcom/googlecode/javaewah/IntIterator;

.field private final synthetic val$tags:Lcom/googlecode/javaewah/IntIterator;

.field private final synthetic val$trees:Lcom/googlecode/javaewah/IntIterator;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;Lcom/googlecode/javaewah/IntIterator;Lcom/googlecode/javaewah/IntIterator;Lcom/googlecode/javaewah/IntIterator;Lcom/googlecode/javaewah/IntIterator;Lcom/googlecode/javaewah/IntIterator;)V
    .registers 7

    .line 328
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->this$1:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->val$commits:Lcom/googlecode/javaewah/IntIterator;

    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->val$trees:Lcom/googlecode/javaewah/IntIterator;

    iput-object p5, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->val$blobs:Lcom/googlecode/javaewah/IntIterator;

    iput-object p6, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->val$tags:Lcom/googlecode/javaewah/IntIterator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 329
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;

    const/4 p3, 0x0

    invoke-direct {p1, p3}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;-><init>(Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->out:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;

    .line 331
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->cached:Lcom/googlecode/javaewah/IntIterator;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 3

    .line 335
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->cached:Lcom/googlecode/javaewah/IntIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_4a

    .line 336
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->val$commits:Lcom/googlecode/javaewah/IntIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 337
    iput v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->type:I

    .line 338
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->val$commits:Lcom/googlecode/javaewah/IntIterator;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->cached:Lcom/googlecode/javaewah/IntIterator;

    goto :goto_4a

    .line 339
    :cond_18
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->val$trees:Lcom/googlecode/javaewah/IntIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    const/4 v0, 0x2

    .line 340
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->type:I

    .line 341
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->val$trees:Lcom/googlecode/javaewah/IntIterator;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->cached:Lcom/googlecode/javaewah/IntIterator;

    goto :goto_4a

    .line 342
    :cond_28
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->val$blobs:Lcom/googlecode/javaewah/IntIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_38

    const/4 v0, 0x3

    .line 343
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->type:I

    .line 344
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->val$blobs:Lcom/googlecode/javaewah/IntIterator;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->cached:Lcom/googlecode/javaewah/IntIterator;

    goto :goto_4a

    .line 345
    :cond_38
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->val$tags:Lcom/googlecode/javaewah/IntIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_48

    const/4 v0, 0x4

    .line 346
    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->type:I

    .line 347
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->val$tags:Lcom/googlecode/javaewah/IntIterator;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->cached:Lcom/googlecode/javaewah/IntIterator;

    goto :goto_4a

    :cond_48
    const/4 v0, 0x0

    return v0

    :cond_4a
    :goto_4a
    return v1
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->next()Lorg/eclipse/jgit/lib/BitmapObject;

    move-result-object v0

    return-object v0
.end method

.method public next()Lorg/eclipse/jgit/lib/BitmapObject;
    .registers 4

    .line 357
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 360
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->cached:Lcom/googlecode/javaewah/IntIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IntIterator;->next()I

    move-result v0

    .line 361
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->this$1:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    iget v1, v1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->indexObjectCount:I

    if-ge v0, v1, :cond_2b

    .line 362
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->out:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;

    iget v2, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->type:I

    invoke-static {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;->access$1(Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;I)V

    .line 363
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->out:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->this$1:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    iget-object v2, v2, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    iget-object v2, v2, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->packIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->getObject(I)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-static {v1, v0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;->access$2(Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_48

    .line 365
    :cond_2b
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->this$1:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    iget v1, v1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->indexObjectCount:I

    sub-int/2addr v0, v1

    .line 366
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->this$1:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->mutableIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;->getObject(I)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableEntry;

    move-result-object v0

    .line 367
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->out:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;

    iget v2, v0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableEntry;->type:I

    invoke-static {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;->access$1(Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;I)V

    .line 368
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->out:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;

    invoke-static {v1, v0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;->access$2(Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 370
    :goto_48
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap$1;->out:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$BitmapObjectImpl;

    return-object v0

    .line 358
    :cond_4b
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .registers 2

    .line 375
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.BitmapIndexImpl.CompressedBitmapBuilder (org.eclipse.jgit.internal.storage.file.BitmapIndexImpl$CompressedBitmapBuilder)
.class final Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;
.super Ljava/lang/Object;
.source "BitmapIndexImpl.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CompressedBitmapBuilder"
.end annotation


# instance fields
.field private final bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

.field private bitset:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;)V
    .registers 3

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 178
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitset:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;

    .line 179
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    return-void
.end method

.method static synthetic access$8(Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;
    .registers 1

    .line 175
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    return-object p0
.end method

.method static synthetic access$9(Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;
    .registers 1

    .line 174
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitset:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;

    return-object p0
.end method

.method private ewahBitmap(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 4

    .line 261
    instance-of v0, p1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    if-eqz v0, :cond_15

    .line 262
    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    .line 263
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    if-ne v0, v1, :cond_f

    .line 266
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->bitmap:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    return-object p1

    .line 264
    :cond_f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    .line 268
    :cond_15
    instance-of v0, p1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;

    if-eqz v0, :cond_2e

    .line 269
    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;

    .line 270
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    if-ne v0, v1, :cond_28

    .line 273
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitset:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->combine()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    return-object p1

    .line 271
    :cond_28
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    .line 275
    :cond_2e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method


# virtual methods
.method public addObject(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;
    .registers 5

    .line 190
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitset:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    invoke-virtual {v1, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->findOrInsert(Lorg/eclipse/jgit/lib/AnyObjectId;I)I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->set(I)V

    return-object p0
.end method

.method public andNot(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;
    .registers 3

    .line 209
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitset:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->ewahBitmap(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->andNot(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-object p0
.end method

.method public bridge synthetic andNot(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->andNot(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic andNot(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->andNot(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;

    move-result-object p1

    return-object p1
.end method

.method public build()Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;
    .registers 4

    .line 222
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitset:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->combine()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;)V

    return-object v0
.end method

.method public bridge synthetic build()Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->build()Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    move-result-object v0

    return-object v0
.end method

.method public cardinality()I
    .registers 2

    .line 232
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitset:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->combine()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v0

    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->cardinality()I

    move-result v0

    return v0
.end method

.method public contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 3

    .line 184
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->findPosition(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result p1

    if-ltz p1, :cond_12

    .line 185
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitset:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->contains(I)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method public getBitmapIndex()Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;
    .registers 2

    .line 252
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    return-object v0
.end method

.method public bridge synthetic getBitmapIndex()Lorg/eclipse/jgit/lib/BitmapIndex;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->getBitmapIndex()Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    move-result-object v0

    return-object v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/lib/BitmapObject;",
            ">;"
        }
    .end annotation

    .line 227
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->build()Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;
    .registers 3

    .line 203
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitset:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->ewahBitmap(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->or(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-object p0
.end method

.method public bridge synthetic or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->or(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;

    move-result-object p1

    return-object p1
.end method

.method public remove(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 3

    .line 196
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->findPosition(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result p1

    if-ltz p1, :cond_d

    .line 198
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitset:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->remove(I)V

    :cond_d
    return-void
.end method

.method public removeAllOrNone(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;)Z
    .registers 5

    .line 237
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->packIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_c

    return v0

    .line 240
    :cond_c
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitset:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->combine()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    .line 241
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    iget v1, v1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->indexObjectCount:I

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->ones(I)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->xor(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    .line 243
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->intIterator()Lcom/googlecode/javaewah/IntIterator;

    move-result-object v1

    .line 244
    invoke-interface {v1}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_33

    invoke-interface {v1}, Lcom/googlecode/javaewah/IntIterator;->next()I

    move-result v1

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitmapIndex:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    iget v2, v2, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->indexObjectCount:I

    if-ge v1, v2, :cond_33

    return v0

    .line 246
    :cond_33
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitset:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;

    const/4 p1, 0x1

    return p1
.end method

.method public retrieveCompressed()Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 2

    .line 257
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->build()Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmap;->retrieveCompressed()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v0

    return-object v0
.end method

.method public xor(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;
    .registers 3

    .line 215
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->bitset:Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->ewahBitmap(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$ComboBitset;->xor(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-object p0
.end method

.method public bridge synthetic xor(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->xor(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic xor(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/lib/BitmapIndex$BitmapBuilder;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;->xor(Lorg/eclipse/jgit/lib/BitmapIndex$Bitmap;)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$CompressedBitmapBuilder;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.BitmapIndexImpl.MutableBitmapIndex (org.eclipse.jgit.internal.storage.file.BitmapIndexImpl$MutableBitmapIndex)
.class final Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;
.super Ljava/lang/Object;
.source "BitmapIndexImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MutableBitmapIndex"
.end annotation


# instance fields
.field private final revList:Lorg/eclipse/jgit/util/BlockList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/BlockList<",
            "Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final revMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableEntry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 404
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 406
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;->revMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    .line 409
    new-instance v0, Lorg/eclipse/jgit/util/BlockList;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/BlockList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;->revList:Lorg/eclipse/jgit/util/BlockList;

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;)V
    .registers 2

    .line 404
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;-><init>()V

    return-void
.end method


# virtual methods
.method findOrInsert(Lorg/eclipse/jgit/lib/AnyObjectId;I)I
    .registers 5

    .line 432
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableEntry;

    .line 433
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;->revList:Lorg/eclipse/jgit/util/BlockList;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/BlockList;->size()I

    move-result v1

    .line 432
    invoke-direct {v0, p1, p2, v1}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableEntry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;II)V

    .line 434
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;->revList:Lorg/eclipse/jgit/util/BlockList;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/BlockList;->add(Ljava/lang/Object;)Z

    .line 435
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;->revMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V

    .line 436
    iget p1, v0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableEntry;->position:I

    return p1
.end method

.method findPosition(Lorg/eclipse/jgit/lib/AnyObjectId;)I
    .registers 3

    .line 412
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;->revMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableEntry;

    if-nez p1, :cond_c

    const/4 p1, -0x1

    return p1

    .line 415
    :cond_c
    iget p1, p1, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableEntry;->position:I

    return p1
.end method

.method getObject(I)Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableEntry;
    .registers 6

    .line 420
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableBitmapIndex;->revList:Lorg/eclipse/jgit/util/BlockList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/BlockList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableEntry;

    if-eqz v0, :cond_b

    return-object v0

    .line 422
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 423
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->objectNotFound:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    .line 424
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    .line 422
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_25
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_25} :catch_25

    :catch_25
    move-exception p1

    .line 427
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.BitmapIndexImpl.MutableEntry (org.eclipse.jgit.internal.storage.file.BitmapIndexImpl$MutableEntry)
.class final Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableEntry;
.super Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
.source "BitmapIndexImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MutableEntry"
.end annotation


# instance fields
.field final position:I

.field final type:I


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;II)V
    .registers 4

    .line 446
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 447
    iput p2, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableEntry;->type:I

    .line 448
    iput p3, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl$MutableEntry;->position:I

    return-void
.end method
