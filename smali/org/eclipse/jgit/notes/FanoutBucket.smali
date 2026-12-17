###### Class org.eclipse.jgit.notes.FanoutBucket (org.eclipse.jgit.notes.FanoutBucket)
.class Lorg/eclipse/jgit/notes/FanoutBucket;
.super Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
.source "FanoutBucket.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;
    }
.end annotation


# static fields
.field private static final hexchar:[B


# instance fields
.field private cnt:I

.field private final table:[Lorg/eclipse/jgit/notes/NoteBucket;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x10

    new-array v0, v0, [B

    .line 225
    fill-array-data v0, :array_a

    sput-object v0, Lorg/eclipse/jgit/notes/FanoutBucket;->hexchar:[B

    return-void

    :array_a
    .array-data 1
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x61t
        0x62t
        0x63t
        0x64t
        0x65t
        0x66t
    .end array-data
.end method

.method constructor <init>(I)V
    .registers 2

    .line 65
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;-><init>(I)V

    const/16 p1, 0x100

    new-array p1, p1, [Lorg/eclipse/jgit/notes/NoteBucket;

    .line 66
    iput-object p1, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->table:[Lorg/eclipse/jgit/notes/NoteBucket;

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/notes/FanoutBucket;)[Lorg/eclipse/jgit/notes/NoteBucket;
    .registers 1

    .line 59
    iget-object p0, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->table:[Lorg/eclipse/jgit/notes/NoteBucket;

    return-object p0
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/notes/FanoutBucket;Lorg/eclipse/jgit/lib/AnyObjectId;)I
    .registers 2

    .line 301
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/notes/FanoutBucket;->cell(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result p0

    return p0
.end method

.method private build(ZLorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/TreeFormatter;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    new-array v7, v0, [B

    .line 246
    new-instance v8, Lorg/eclipse/jgit/lib/TreeFormatter;

    invoke-direct {p0}, Lorg/eclipse/jgit/notes/FanoutBucket;->treeSize()I

    move-result v1

    invoke-direct {v8, v1}, Lorg/eclipse/jgit/lib/TreeFormatter;-><init>(I)V

    .line 247
    iget-object v1, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->nonNotes:Lorg/eclipse/jgit/notes/NonNoteEntry;

    const/4 v9, 0x0

    move v10, v9

    :goto_10
    const/16 v2, 0x100

    if-lt v10, v2, :cond_1d

    :goto_14
    if-nez v1, :cond_17

    return-object v8

    .line 272
    :cond_17
    invoke-virtual {v1, v8}, Lorg/eclipse/jgit/notes/NonNoteEntry;->format(Lorg/eclipse/jgit/lib/TreeFormatter;)V

    .line 271
    iget-object v1, v1, Lorg/eclipse/jgit/notes/NonNoteEntry;->next:Lorg/eclipse/jgit/notes/NonNoteEntry;

    goto :goto_14

    .line 250
    :cond_1d
    iget-object v2, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->table:[Lorg/eclipse/jgit/notes/NoteBucket;

    aget-object v2, v2, v10

    if-nez v2, :cond_24

    goto :goto_5b

    .line 254
    :cond_24
    sget-object v3, Lorg/eclipse/jgit/notes/FanoutBucket;->hexchar:[B

    ushr-int/lit8 v4, v10, 0x4

    aget-byte v4, v3, v4

    aput-byte v4, v7, v9

    and-int/lit8 v4, v10, 0xf

    .line 255
    aget-byte v3, v3, v4

    const/4 v4, 0x1

    aput-byte v3, v7, v4

    move-object v11, v1

    :goto_34
    if-eqz v11, :cond_45

    .line 257
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v11, v7, v9, v0, v1}, Lorg/eclipse/jgit/notes/NonNoteEntry;->pathCompare([BIILorg/eclipse/jgit/lib/FileMode;)I

    move-result v1

    if-ltz v1, :cond_3f

    goto :goto_45

    .line 258
    :cond_3f
    invoke-virtual {v11, v8}, Lorg/eclipse/jgit/notes/NonNoteEntry;->format(Lorg/eclipse/jgit/lib/TreeFormatter;)V

    .line 259
    iget-object v11, v11, Lorg/eclipse/jgit/notes/NonNoteEntry;->next:Lorg/eclipse/jgit/notes/NonNoteEntry;

    goto :goto_34

    :cond_45
    :goto_45
    if-eqz p1, :cond_4c

    .line 264
    invoke-virtual {v2, p2}, Lorg/eclipse/jgit/notes/NoteBucket;->writeTree(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    goto :goto_50

    .line 266
    :cond_4c
    invoke-virtual {v2}, Lorg/eclipse/jgit/notes/NoteBucket;->getTreeId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    :goto_50
    move-object v6, v1

    const/4 v3, 0x0

    const/4 v4, 0x2

    .line 268
    sget-object v5, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    move-object v1, v8

    move-object v2, v7

    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/lib/TreeFormatter;->append([BIILorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    move-object v1, v11

    :goto_5b
    add-int/lit8 v10, v10, 0x1

    goto :goto_10
.end method

.method private cell(Lorg/eclipse/jgit/lib/AnyObjectId;)I
    .registers 3

    .line 302
    iget v0, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->prefixLen:I

    shr-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/AnyObjectId;->getByte(I)I

    move-result p1

    return p1
.end method

.method static loadIfLazy(Lorg/eclipse/jgit/notes/NoteBucket;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 94
    :cond_4
    instance-of v0, p0, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    if-eqz v0, :cond_b

    .line 95
    check-cast p0, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    return-object p0

    .line 96
    :cond_b
    check-cast p0, Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;

    invoke-static {p0, p1, p2}, Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;->access$0(Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p0

    return-object p0
.end method

.method private treeSize()I
    .registers 4

    .line 277
    iget v0, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->cnt:I

    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    const/4 v2, 0x2

    invoke-static {v1, v2}, Lorg/eclipse/jgit/lib/TreeFormatter;->entrySize(Lorg/eclipse/jgit/lib/FileMode;I)I

    move-result v1

    mul-int/2addr v0, v1

    .line 278
    iget-object v1, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->nonNotes:Lorg/eclipse/jgit/notes/NonNoteEntry;

    :goto_c
    if-nez v1, :cond_f

    return v0

    .line 279
    :cond_f
    invoke-virtual {v1}, Lorg/eclipse/jgit/notes/NonNoteEntry;->treeEntrySize()I

    move-result v2

    add-int/2addr v0, v2

    .line 278
    iget-object v1, v1, Lorg/eclipse/jgit/notes/NonNoteEntry;->next:Lorg/eclipse/jgit/notes/NonNoteEntry;

    goto :goto_c
.end method


# virtual methods
.method append(Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
    .registers 5

    .line 285
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/notes/FanoutBucket;->cell(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v0

    .line 286
    iget-object v1, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->table:[Lorg/eclipse/jgit/notes/NoteBucket;

    aget-object v1, v1, v0

    check-cast v1, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    if-nez v1, :cond_24

    .line 289
    new-instance v1, Lorg/eclipse/jgit/notes/LeafBucket;

    iget v2, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->prefixLen:I

    add-int/lit8 v2, v2, 0x2

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/notes/LeafBucket;-><init>(I)V

    .line 290
    iget-object v2, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->table:[Lorg/eclipse/jgit/notes/NoteBucket;

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/notes/LeafBucket;->append(Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p1

    aput-object p1, v2, v0

    .line 291
    iget p1, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->cnt:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->cnt:I

    goto :goto_2e

    .line 294
    :cond_24
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->append(Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p1

    if-eq p1, v1, :cond_2e

    .line 296
    iget-object v1, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->table:[Lorg/eclipse/jgit/notes/NoteBucket;

    aput-object p1, v1, v0

    :cond_2e
    :goto_2e
    return-object p0
.end method

.method contractIfTooSmall(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 213
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/notes/FanoutBucket;->estimateSize(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)I

    move-result v0

    const/16 v1, 0x100

    if-ge v0, v1, :cond_29

    .line 215
    new-instance v0, Lorg/eclipse/jgit/notes/LeafBucket;

    iget v1, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->prefixLen:I

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/notes/LeafBucket;-><init>(I)V

    .line 216
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/notes/FanoutBucket;->iterator(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Ljava/util/Iterator;

    move-result-object p1

    :goto_13
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_1e

    .line 218
    iget-object p1, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->nonNotes:Lorg/eclipse/jgit/notes/NonNoteEntry;

    iput-object p1, v0, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->nonNotes:Lorg/eclipse/jgit/notes/NonNoteEntry;

    return-object v0

    .line 217
    :cond_1e
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/notes/Note;

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->append(Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object v0

    goto :goto_13

    :cond_29
    return-object p0
.end method

.method estimateSize(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0xc0

    .line 153
    iget v1, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->cnt:I

    if-gt v0, v1, :cond_9

    const/16 p1, 0x101

    return p1

    .line 160
    :cond_9
    new-instance v0, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    .line 161
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    const/4 p1, 0x0

    move v1, p1

    :goto_13
    const/16 v2, 0x100

    if-lt p1, v2, :cond_18

    goto :goto_2d

    .line 165
    :cond_18
    iget-object v3, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->table:[Lorg/eclipse/jgit/notes/NoteBucket;

    aget-object v3, v3, p1

    if-nez v3, :cond_1f

    goto :goto_2e

    .line 169
    :cond_1f
    iget v4, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->prefixLen:I

    shr-int/lit8 v4, v4, 0x1

    invoke-virtual {v0, v4, p1}, Lorg/eclipse/jgit/lib/MutableObjectId;->setByte(II)V

    .line 170
    invoke-virtual {v3, v0, p2}, Lorg/eclipse/jgit/notes/NoteBucket;->estimateSize(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)I

    move-result v3

    add-int/2addr v1, v3

    if-ge v2, v1, :cond_2e

    :goto_2d
    return v1

    :cond_2e
    :goto_2e
    add-int/lit8 p1, p1, 0x1

    goto :goto_13
.end method

.method getBucket(I)Lorg/eclipse/jgit/notes/NoteBucket;
    .registers 3

    .line 87
    iget-object v0, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->table:[Lorg/eclipse/jgit/notes/NoteBucket;

    aget-object p1, v0, p1

    return-object p1
.end method

.method getNote(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/Note;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    iget-object v0, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->table:[Lorg/eclipse/jgit/notes/NoteBucket;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/notes/FanoutBucket;->cell(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v1

    aget-object v0, v0, v1

    if-eqz v0, :cond_f

    .line 82
    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/notes/NoteBucket;->getNote(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/Note;

    move-result-object p1

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    return-object p1
.end method

.method getTreeId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4

    const/4 v0, 0x0

    .line 235
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;

    invoke-direct {v1}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;-><init>()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_18

    const/4 v2, 0x0

    .line 236
    :try_start_7
    invoke-direct {p0, v2, v0}, Lorg/eclipse/jgit/notes/FanoutBucket;->build(ZLorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/TreeFormatter;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;->idFor(Lorg/eclipse/jgit/lib/TreeFormatter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_13

    .line 237
    :try_start_f
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;->close()V

    return-object v2

    :catchall_13
    move-exception v0

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;->close()V

    throw v0
    :try_end_18
    .catchall {:try_start_f .. :try_end_18} :catchall_18

    :catchall_18
    move-exception v1

    if-eqz v0, :cond_21

    if-eq v0, v1, :cond_22

    :try_start_1d
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_22

    :cond_21
    move-object v0, v1

    :cond_22
    :goto_22
    throw v0
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_23} :catch_23

    :catch_23
    move-exception v0

    .line 239
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method iterator(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Ljava/util/Iterator;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            "Lorg/eclipse/jgit/lib/ObjectReader;",
            ")",
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/notes/Note;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    new-instance v0, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    .line 103
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 105
    new-instance p1, Lorg/eclipse/jgit/notes/FanoutBucket$1;

    invoke-direct {p1, p0, v0, p2}, Lorg/eclipse/jgit/notes/FanoutBucket$1;-><init>(Lorg/eclipse/jgit/notes/FanoutBucket;Lorg/eclipse/jgit/lib/MutableObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)V

    return-object p1
.end method

.method set(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 180
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/notes/FanoutBucket;->cell(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v0

    .line 181
    iget-object v1, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->table:[Lorg/eclipse/jgit/notes/NoteBucket;

    aget-object v1, v1, v0

    if-nez v1, :cond_25

    if-nez p2, :cond_d

    return-object p0

    .line 188
    :cond_d
    new-instance v1, Lorg/eclipse/jgit/notes/LeafBucket;

    iget v2, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->prefixLen:I

    add-int/lit8 v2, v2, 0x2

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/notes/LeafBucket;-><init>(I)V

    .line 189
    iget-object v2, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->table:[Lorg/eclipse/jgit/notes/NoteBucket;

    invoke-virtual {v1, p1, p2, p3}, Lorg/eclipse/jgit/notes/LeafBucket;->set(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p1

    aput-object p1, v2, v0

    .line 190
    iget p1, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->cnt:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->cnt:I

    return-object p0

    .line 194
    :cond_25
    invoke-virtual {v1, p1, p2, p3}, Lorg/eclipse/jgit/notes/NoteBucket;->set(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p2

    if-nez p2, :cond_3e

    .line 196
    iget-object p2, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->table:[Lorg/eclipse/jgit/notes/NoteBucket;

    const/4 v1, 0x0

    aput-object v1, p2, v0

    .line 197
    iget p2, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->cnt:I

    add-int/lit8 p2, p2, -0x1

    iput p2, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->cnt:I

    if-nez p2, :cond_39

    return-object v1

    .line 203
    :cond_39
    invoke-virtual {p0, p1, p3}, Lorg/eclipse/jgit/notes/FanoutBucket;->contractIfTooSmall(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p1

    return-object p1

    :cond_3e
    if-eq p2, v1, :cond_44

    .line 206
    iget-object p1, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->table:[Lorg/eclipse/jgit/notes/NoteBucket;

    aput-object p2, p1, v0

    :cond_44
    return-object p0
.end method

.method setBucket(ILorg/eclipse/jgit/lib/ObjectId;)V
    .registers 5

    .line 70
    iget-object v0, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->table:[Lorg/eclipse/jgit/notes/NoteBucket;

    new-instance v1, Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;

    invoke-direct {v1, p0, p2}, Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;-><init>(Lorg/eclipse/jgit/notes/FanoutBucket;Lorg/eclipse/jgit/lib/ObjectId;)V

    aput-object v1, v0, p1

    .line 71
    iget p1, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->cnt:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->cnt:I

    return-void
.end method

.method setBucket(ILorg/eclipse/jgit/notes/InMemoryNoteBucket;)V
    .registers 4

    .line 75
    iget-object v0, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->table:[Lorg/eclipse/jgit/notes/NoteBucket;

    aput-object p2, v0, p1

    .line 76
    iget p1, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->cnt:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/eclipse/jgit/notes/FanoutBucket;->cnt:I

    return-void
.end method

.method writeTree(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 230
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/notes/FanoutBucket;->build(ZLorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/TreeFormatter;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(Lorg/eclipse/jgit/lib/TreeFormatter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.notes.FanoutBucket.AnonymousClass1 (org.eclipse.jgit.notes.FanoutBucket$1)
.class Lorg/eclipse/jgit/notes/FanoutBucket$1;
.super Ljava/lang/Object;
.source "FanoutBucket.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/notes/FanoutBucket;->iterator(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lorg/eclipse/jgit/notes/Note;",
        ">;"
    }
.end annotation


# instance fields
.field private cell:I

.field private itr:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/notes/Note;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/eclipse/jgit/notes/FanoutBucket;

.field private final synthetic val$id:Lorg/eclipse/jgit/lib/MutableObjectId;

.field private final synthetic val$reader:Lorg/eclipse/jgit/lib/ObjectReader;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/notes/FanoutBucket;Lorg/eclipse/jgit/lib/MutableObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)V
    .registers 4

    .line 105
    iput-object p1, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->this$0:Lorg/eclipse/jgit/notes/FanoutBucket;

    iput-object p2, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->val$id:Lorg/eclipse/jgit/lib/MutableObjectId;

    iput-object p3, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->val$reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 6

    .line 112
    iget-object v0, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->itr:Ljava/util/Iterator;

    const/4 v1, 0x1

    if-eqz v0, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    return v1

    .line 115
    :cond_c
    :goto_c
    iget v0, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->cell:I

    iget-object v2, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->this$0:Lorg/eclipse/jgit/notes/FanoutBucket;

    invoke-static {v2}, Lorg/eclipse/jgit/notes/FanoutBucket;->access$0(Lorg/eclipse/jgit/notes/FanoutBucket;)[Lorg/eclipse/jgit/notes/NoteBucket;

    move-result-object v2

    array-length v2, v2

    if-lt v0, v2, :cond_19

    const/4 v0, 0x0

    return v0

    .line 116
    :cond_19
    iget-object v0, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->this$0:Lorg/eclipse/jgit/notes/FanoutBucket;

    invoke-static {v0}, Lorg/eclipse/jgit/notes/FanoutBucket;->access$0(Lorg/eclipse/jgit/notes/FanoutBucket;)[Lorg/eclipse/jgit/notes/NoteBucket;

    move-result-object v0

    iget v2, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->cell:I

    aget-object v0, v0, v2

    if-nez v0, :cond_26

    goto :goto_48

    .line 121
    :cond_26
    :try_start_26
    iget-object v2, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->val$id:Lorg/eclipse/jgit/lib/MutableObjectId;

    iget-object v3, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->this$0:Lorg/eclipse/jgit/notes/FanoutBucket;

    iget v3, v3, Lorg/eclipse/jgit/notes/FanoutBucket;->prefixLen:I

    shr-int/2addr v3, v1

    iget v4, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->cell:I

    invoke-virtual {v2, v3, v4}, Lorg/eclipse/jgit/lib/MutableObjectId;->setByte(II)V

    .line 122
    iget-object v2, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->val$id:Lorg/eclipse/jgit/lib/MutableObjectId;

    iget-object v3, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->val$reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0, v2, v3}, Lorg/eclipse/jgit/notes/NoteBucket;->iterator(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->itr:Ljava/util/Iterator;
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_3c} :catch_4e

    .line 127
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_48

    .line 128
    iget v0, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->cell:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->cell:I

    return v1

    .line 115
    :cond_48
    :goto_48
    iget v0, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->cell:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->cell:I

    goto :goto_c

    :catch_4e
    move-exception v0

    .line 124
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/FanoutBucket$1;->next()Lorg/eclipse/jgit/notes/Note;

    move-result-object v0

    return-object v0
.end method

.method public next()Lorg/eclipse/jgit/notes/Note;
    .registers 2

    .line 137
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/FanoutBucket$1;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 138
    iget-object v0, p0, Lorg/eclipse/jgit/notes/FanoutBucket$1;->itr:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/notes/Note;

    return-object v0

    .line 140
    :cond_f
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .registers 2

    .line 145
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

###### Class org.eclipse.jgit.notes.FanoutBucket.LazyNoteBucket (org.eclipse.jgit.notes.FanoutBucket$LazyNoteBucket)
.class Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;
.super Lorg/eclipse/jgit/notes/NoteBucket;
.source "FanoutBucket.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/notes/FanoutBucket;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LazyNoteBucket"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/notes/FanoutBucket;

.field private final treeId:Lorg/eclipse/jgit/lib/ObjectId;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/notes/FanoutBucket;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 3

    .line 308
    iput-object p1, p0, Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;->this$0:Lorg/eclipse/jgit/notes/FanoutBucket;

    invoke-direct {p0}, Lorg/eclipse/jgit/notes/NoteBucket;-><init>()V

    .line 309
    iput-object p2, p0, Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;->treeId:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 344
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;->load(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p0

    return-object p0
.end method

.method private load(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 346
    iget-object v0, p0, Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;->this$0:Lorg/eclipse/jgit/notes/FanoutBucket;

    iget v0, v0, Lorg/eclipse/jgit/notes/FanoutBucket;->prefixLen:I

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/AnyObjectId;->abbreviate(I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v0

    .line 347
    iget-object v1, p0, Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;->treeId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-static {v0, v1, p2}, Lorg/eclipse/jgit/notes/NoteParser;->parse(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p2

    .line 348
    iget-object v0, p0, Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;->this$0:Lorg/eclipse/jgit/notes/FanoutBucket;

    invoke-static {v0}, Lorg/eclipse/jgit/notes/FanoutBucket;->access$0(Lorg/eclipse/jgit/notes/FanoutBucket;)[Lorg/eclipse/jgit/notes/NoteBucket;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;->this$0:Lorg/eclipse/jgit/notes/FanoutBucket;

    invoke-static {v1, p1}, Lorg/eclipse/jgit/notes/FanoutBucket;->access$1(Lorg/eclipse/jgit/notes/FanoutBucket;Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result p1

    aput-object p2, v0, p1

    return-object p2
.end method


# virtual methods
.method estimateSize(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 325
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;->load(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->estimateSize(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)I

    move-result p1

    return p1
.end method

.method getNote(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/Note;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 314
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;->load(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->getNote(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/Note;

    move-result-object p1

    return-object p1
.end method

.method getTreeId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 341
    iget-object v0, p0, Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;->treeId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method iterator(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Ljava/util/Iterator;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            "Lorg/eclipse/jgit/lib/ObjectReader;",
            ")",
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/notes/Note;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 320
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;->load(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->iterator(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Ljava/util/Iterator;

    move-result-object p1

    return-object p1
.end method

.method set(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 331
    invoke-direct {p0, p1, p3}, Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;->load(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->set(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p1

    return-object p1
.end method

.method writeTree(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 336
    iget-object p1, p0, Lorg/eclipse/jgit/notes/FanoutBucket$LazyNoteBucket;->treeId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object p1
.end method
