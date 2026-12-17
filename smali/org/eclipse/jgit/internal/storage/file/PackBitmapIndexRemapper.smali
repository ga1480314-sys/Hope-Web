###### Class org.eclipse.jgit.internal.storage.file.PackBitmapIndexRemapper (org.eclipse.jgit.internal.storage.file.PackBitmapIndexRemapper)
.class public Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;
.super Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;
.source "PackBitmapIndexRemapper.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;",
        "Ljava/lang/Iterable<",
        "Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;",
        ">;"
    }
.end annotation


# instance fields
.field private final inflated:Lorg/eclipse/jgit/internal/storage/file/BitSet;

.field final newPackIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

.field private final oldPackIndex:Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;

.field private final prevToNewMapping:[I


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;)V
    .registers 6

    .line 70
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;-><init>()V

    .line 72
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->oldPackIndex:Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;

    .line 73
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->newPackIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    .line 74
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/BitSet;

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->getObjectCount()I

    move-result v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->inflated:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    .line 76
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;->getObjectCount()I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->prevToNewMapping:[I

    const/4 v0, 0x0

    .line 77
    :goto_1b
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->prevToNewMapping:[I

    array-length v2, v1

    if-lt v0, v2, :cond_21

    return-void

    .line 79
    :cond_21
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;->getObject(I)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    .line 78
    invoke-virtual {p2, v2}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->findPosition(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1b
.end method

.method private constructor <init>(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;)V
    .registers 3

    .line 63
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;-><init>()V

    const/4 v0, 0x0

    .line 64
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->oldPackIndex:Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;

    .line 65
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->newPackIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    .line 66
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->inflated:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    .line 67
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->prevToNewMapping:[I

    return-void
.end method

.method public static newPackBitmapIndex(Lorg/eclipse/jgit/lib/BitmapIndex;Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;)Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;
    .registers 3

    .line 51
    instance-of v0, p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    if-nez v0, :cond_a

    .line 52
    new-instance p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;)V

    return-object p0

    .line 54
    :cond_a
    check-cast p0, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;

    .line 55
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/BitmapIndexImpl;->getPackBitmapIndex()Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    move-result-object p0

    .line 56
    instance-of v0, p0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;

    if-nez v0, :cond_1a

    .line 57
    new-instance p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;)V

    return-object p0

    .line 59
    :cond_1a
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;

    .line 60
    check-cast p0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;

    .line 59
    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;-><init>(Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;)V

    return-object v0
.end method


# virtual methods
.method public findPosition(Lorg/eclipse/jgit/lib/AnyObjectId;)I
    .registers 3

    .line 85
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->newPackIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->findPosition(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result p1

    return p1
.end method

.method public getBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 5

    .line 147
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->newPackIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->getBitmap(Lorg/eclipse/jgit/lib/AnyObjectId;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v0

    if-nez v0, :cond_50

    .line 148
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->oldPackIndex:Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;

    if-nez v1, :cond_d

    goto :goto_50

    .line 151
    :cond_d
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;->getBitmaps()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;

    const/4 v1, 0x0

    if-nez v0, :cond_1b

    return-object v1

    .line 155
    :cond_1b
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->newPackIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->findPosition(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result p1

    const/4 v2, -0x1

    if-ne p1, v2, :cond_25

    return-object v1

    .line 158
    :cond_25
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->inflated:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->clear()V

    .line 159
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;->getBitmapWithoutCaching()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    .line 160
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->intIterator()Lcom/googlecode/javaewah/IntIterator;

    move-result-object p1

    :goto_32
    invoke-interface {p1}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_42

    .line 162
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->inflated:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->toEWAHCompressedBitmap()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    .line 163
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->trim()V

    return-object p1

    .line 161
    :cond_42
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->inflated:Lorg/eclipse/jgit/internal/storage/file/BitSet;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->prevToNewMapping:[I

    invoke-interface {p1}, Lcom/googlecode/javaewah/IntIterator;->next()I

    move-result v2

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/BitSet;->set(I)V

    goto :goto_32

    :cond_50
    :goto_50
    return-object v0
.end method

.method public getBitmapCount()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getObject(I)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->newPackIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->getObject(I)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public getObjectCount()I
    .registers 2

    .line 97
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->newPackIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->getObjectCount()I

    move-result v0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;",
            ">;"
        }
    .end annotation

    .line 110
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->oldPackIndex:Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;

    if-nez v0, :cond_d

    .line 111
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0

    .line 113
    :cond_d
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex;->getBitmaps()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 114
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$1;

    invoke-direct {v1, p0, v0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$1;-><init>(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;Ljava/util/Iterator;)V

    return-object v1
.end method

.method public ofObjectType(Lcom/googlecode/javaewah/EWAHCompressedBitmap;I)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 4

    .line 104
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->newPackIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->ofObjectType(Lcom/googlecode/javaewah/EWAHCompressedBitmap;I)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackBitmapIndexRemapper.AnonymousClass1 (org.eclipse.jgit.internal.storage.file.PackBitmapIndexRemapper$1)
.class Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$1;
.super Ljava/lang/Object;
.source "PackBitmapIndexRemapper.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;",
        ">;"
    }
.end annotation


# instance fields
.field private entry:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;

.field private final synthetic val$it:Ljava/util/Iterator;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;Ljava/util/Iterator;)V
    .registers 3

    .line 114
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$1;->val$it:Ljava/util/Iterator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 4

    .line 119
    :cond_0
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$1;->entry:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;

    if-nez v0, :cond_2c

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$1;->val$it:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_2c

    .line 120
    :cond_d
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$1;->val$it:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;

    .line 121
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;->newPackIndex:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->findPosition(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 122
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/BasePackBitmapIndex$StoredBitmap;->getFlags()I

    move-result v2

    invoke-direct {v1, v0, v2}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;I)V

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$1;->entry:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;

    goto :goto_0

    .line 124
    :cond_2c
    :goto_2c
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$1;->entry:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;

    if-eqz v0, :cond_32

    const/4 v0, 0x1

    return v0

    :cond_32
    const/4 v0, 0x0

    return v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$1;->next()Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;

    move-result-object v0

    return-object v0
.end method

.method public next()Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;
    .registers 3

    .line 129
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$1;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 132
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$1;->entry:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;

    const/4 v1, 0x0

    .line 133
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$1;->entry:Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;

    return-object v0

    .line 130
    :cond_c
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .registers 2

    .line 139
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.PackBitmapIndexRemapper.Entry (org.eclipse.jgit.internal.storage.file.PackBitmapIndexRemapper$Entry)
.class public final Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;
.super Lorg/eclipse/jgit/lib/ObjectId;
.source "PackBitmapIndexRemapper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Entry"
.end annotation


# instance fields
.field private final flags:I


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;I)V
    .registers 3

    .line 172
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectId;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 173
    iput p2, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;->flags:I

    return-void
.end method


# virtual methods
.method public getFlags()I
    .registers 2

    .line 178
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndexRemapper$Entry;->flags:I

    return v0
.end method
