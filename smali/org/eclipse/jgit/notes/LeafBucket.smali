###### Class org.eclipse.jgit.notes.LeafBucket (org.eclipse.jgit.notes.LeafBucket)
.class Lorg/eclipse/jgit/notes/LeafBucket;
.super Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
.source "LeafBucket.java"


# static fields
.field static final MAX_SIZE:I = 0x100


# instance fields
.field private cnt:I

.field private notes:[Lorg/eclipse/jgit/notes/Note;


# direct methods
.method constructor <init>(I)V
    .registers 2

    .line 53
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;-><init>(I)V

    const/4 p1, 0x4

    new-array p1, p1, [Lorg/eclipse/jgit/notes/Note;

    .line 54
    iput-object p1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->notes:[Lorg/eclipse/jgit/notes/Note;

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/notes/LeafBucket;)I
    .registers 1

    .line 50
    iget p0, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    return p0
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/notes/LeafBucket;)[Lorg/eclipse/jgit/notes/Note;
    .registers 1

    .line 47
    iget-object p0, p0, Lorg/eclipse/jgit/notes/LeafBucket;->notes:[Lorg/eclipse/jgit/notes/Note;

    return-object p0
.end method

.method private build()Lorg/eclipse/jgit/lib/TreeFormatter;
    .registers 13

    const/16 v0, 0x28

    new-array v7, v0, [B

    .line 163
    iget v1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->prefixLen:I

    sub-int/2addr v0, v1

    .line 164
    new-instance v8, Lorg/eclipse/jgit/lib/TreeFormatter;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/notes/LeafBucket;->treeSize(I)I

    move-result v1

    invoke-direct {v8, v1}, Lorg/eclipse/jgit/lib/TreeFormatter;-><init>(I)V

    .line 165
    iget-object v1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->nonNotes:Lorg/eclipse/jgit/notes/NonNoteEntry;

    const/4 v9, 0x0

    move v10, v9

    .line 167
    :goto_14
    iget v2, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    if-lt v10, v2, :cond_21

    :goto_18
    if-nez v1, :cond_1b

    return-object v8

    .line 182
    :cond_1b
    invoke-virtual {v1, v8}, Lorg/eclipse/jgit/notes/NonNoteEntry;->format(Lorg/eclipse/jgit/lib/TreeFormatter;)V

    .line 181
    iget-object v1, v1, Lorg/eclipse/jgit/notes/NonNoteEntry;->next:Lorg/eclipse/jgit/notes/NonNoteEntry;

    goto :goto_18

    .line 168
    :cond_21
    iget-object v2, p0, Lorg/eclipse/jgit/notes/LeafBucket;->notes:[Lorg/eclipse/jgit/notes/Note;

    aget-object v2, v2, v10

    .line 170
    invoke-virtual {v2, v7, v9}, Lorg/eclipse/jgit/notes/Note;->copyTo([BI)V

    move-object v11, v1

    :goto_29
    if-eqz v11, :cond_3c

    .line 173
    iget v1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->prefixLen:I

    sget-object v3, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v11, v7, v1, v0, v3}, Lorg/eclipse/jgit/notes/NonNoteEntry;->pathCompare([BIILorg/eclipse/jgit/lib/FileMode;)I

    move-result v1

    if-ltz v1, :cond_36

    goto :goto_3c

    .line 174
    :cond_36
    invoke-virtual {v11, v8}, Lorg/eclipse/jgit/notes/NonNoteEntry;->format(Lorg/eclipse/jgit/lib/TreeFormatter;)V

    .line 175
    iget-object v11, v11, Lorg/eclipse/jgit/notes/NonNoteEntry;->next:Lorg/eclipse/jgit/notes/NonNoteEntry;

    goto :goto_29

    .line 178
    :cond_3c
    :goto_3c
    iget v3, p0, Lorg/eclipse/jgit/notes/LeafBucket;->prefixLen:I

    sget-object v5, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v2}, Lorg/eclipse/jgit/notes/Note;->getData()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    move-object v1, v8

    move-object v2, v7

    move v4, v0

    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/lib/TreeFormatter;->append([BIILorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    add-int/lit8 v10, v10, 0x1

    move-object v1, v11

    goto :goto_14
.end method

.method private growIfFull()V
    .registers 5

    .line 209
    iget-object v0, p0, Lorg/eclipse/jgit/notes/LeafBucket;->notes:[Lorg/eclipse/jgit/notes/Note;

    array-length v1, v0

    iget v2, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    if-ne v1, v2, :cond_12

    .line 210
    array-length v1, v0

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [Lorg/eclipse/jgit/notes/Note;

    const/4 v3, 0x0

    .line 211
    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 212
    iput-object v1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->notes:[Lorg/eclipse/jgit/notes/Note;

    :cond_12
    return-void
.end method

.method private search(Lorg/eclipse/jgit/lib/AnyObjectId;)I
    .registers 6

    .line 59
    iget v0, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    const/4 v1, 0x0

    :goto_3
    if-lt v1, v0, :cond_9

    add-int/lit8 v1, v1, 0x1

    neg-int p1, v1

    return p1

    :cond_9
    add-int v2, v1, v0

    ushr-int/lit8 v2, v2, 0x1

    .line 62
    iget-object v3, p0, Lorg/eclipse/jgit/notes/LeafBucket;->notes:[Lorg/eclipse/jgit/notes/Note;

    aget-object v3, v3, v2

    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/lib/AnyObjectId;->compareTo(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v3

    if-gez v3, :cond_19

    move v0, v2

    goto :goto_3

    :cond_19
    if-nez v3, :cond_1c

    return v2

    :cond_1c
    add-int/lit8 v1, v2, 0x1

    goto :goto_3
.end method

.method private shouldSplit()Z
    .registers 3

    const/16 v0, 0x100

    .line 217
    iget v1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    if-gt v0, v1, :cond_10

    iget v0, p0, Lorg/eclipse/jgit/notes/LeafBucket;->prefixLen:I

    add-int/lit8 v0, v0, 0x2

    const/16 v1, 0x28

    if-ge v0, v1, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method private treeSize(I)I
    .registers 4

    .line 187
    iget v0, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-static {v1, p1}, Lorg/eclipse/jgit/lib/TreeFormatter;->entrySize(Lorg/eclipse/jgit/lib/FileMode;I)I

    move-result p1

    mul-int/2addr v0, p1

    .line 188
    iget-object p1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->nonNotes:Lorg/eclipse/jgit/notes/NonNoteEntry;

    :goto_b
    if-nez p1, :cond_e

    return v0

    .line 189
    :cond_e
    invoke-virtual {p1}, Lorg/eclipse/jgit/notes/NonNoteEntry;->treeEntrySize()I

    move-result v1

    add-int/2addr v0, v1

    .line 188
    iget-object p1, p1, Lorg/eclipse/jgit/notes/NonNoteEntry;->next:Lorg/eclipse/jgit/notes/NonNoteEntry;

    goto :goto_b
.end method


# virtual methods
.method append(Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
    .registers 5

    .line 200
    invoke-direct {p0}, Lorg/eclipse/jgit/notes/LeafBucket;->shouldSplit()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 201
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/LeafBucket;->split()Lorg/eclipse/jgit/notes/FanoutBucket;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/notes/FanoutBucket;->append(Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p1

    return-object p1

    .line 203
    :cond_f
    invoke-direct {p0}, Lorg/eclipse/jgit/notes/LeafBucket;->growIfFull()V

    .line 204
    iget-object v0, p0, Lorg/eclipse/jgit/notes/LeafBucket;->notes:[Lorg/eclipse/jgit/notes/Note;

    iget v1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    aput-object p1, v0, v1

    return-object p0
.end method

.method estimateSize(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    iget p1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    return p1
.end method

.method get(I)Lorg/eclipse/jgit/notes/Note;
    .registers 3

    .line 80
    iget-object v0, p0, Lorg/eclipse/jgit/notes/LeafBucket;->notes:[Lorg/eclipse/jgit/notes/Note;

    aget-object p1, v0, p1

    return-object p1
.end method

.method getNote(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/Note;
    .registers 3

    .line 75
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/notes/LeafBucket;->search(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result p1

    if-ltz p1, :cond_b

    .line 76
    iget-object p2, p0, Lorg/eclipse/jgit/notes/LeafBucket;->notes:[Lorg/eclipse/jgit/notes/Note;

    aget-object p1, p2, p1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    return-object p1
.end method

.method getTreeId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4

    const/4 v0, 0x0

    .line 156
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;

    invoke-direct {v1}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;-><init>()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_17

    .line 157
    :try_start_6
    invoke-direct {p0}, Lorg/eclipse/jgit/notes/LeafBucket;->build()Lorg/eclipse/jgit/lib/TreeFormatter;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;->idFor(Lorg/eclipse/jgit/lib/TreeFormatter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2
    :try_end_e
    .catchall {:try_start_6 .. :try_end_e} :catchall_12

    .line 158
    :try_start_e
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;->close()V

    return-object v2

    :catchall_12
    move-exception v0

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;->close()V

    throw v0
    :try_end_17
    .catchall {:try_start_e .. :try_end_17} :catchall_17

    :catchall_17
    move-exception v1

    if-eqz v0, :cond_20

    if-eq v0, v1, :cond_21

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_21

    :cond_20
    move-object v0, v1

    :cond_21
    :goto_21
    throw v0
.end method

.method iterator(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Ljava/util/Iterator;
    .registers 3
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

    .line 89
    new-instance p1, Lorg/eclipse/jgit/notes/LeafBucket$1;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/notes/LeafBucket$1;-><init>(Lorg/eclipse/jgit/notes/LeafBucket;)V

    return-object p1
.end method

.method parseOneEntry(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 6

    .line 194
    invoke-direct {p0}, Lorg/eclipse/jgit/notes/LeafBucket;->growIfFull()V

    .line 195
    iget-object v0, p0, Lorg/eclipse/jgit/notes/LeafBucket;->notes:[Lorg/eclipse/jgit/notes/Note;

    iget v1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    new-instance v2, Lorg/eclipse/jgit/notes/Note;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-direct {v2, p1, p2}, Lorg/eclipse/jgit/notes/Note;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    aput-object v2, v0, v1

    return-void
.end method

.method set(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 120
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/notes/LeafBucket;->search(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v0

    if-ltz v0, :cond_2c

    if-eqz p2, :cond_14

    .line 123
    iget-object p1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->notes:[Lorg/eclipse/jgit/notes/Note;

    aget-object p1, p1, v0

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/notes/Note;->setData(Lorg/eclipse/jgit/lib/ObjectId;)V

    return-object p0

    .line 127
    :cond_14
    iget-object p1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->notes:[Lorg/eclipse/jgit/notes/Note;

    add-int/lit8 p2, v0, 0x1

    iget p3, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    sub-int/2addr p3, v0

    add-int/lit8 p3, p3, -0x1

    invoke-static {p1, p2, p1, v0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 128
    iget p1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    if-lez p1, :cond_2a

    move-object p1, p0

    goto :goto_2b

    :cond_2a
    const/4 p1, 0x0

    :goto_2b
    return-object p1

    :cond_2c
    if-eqz p2, :cond_62

    .line 132
    invoke-direct {p0}, Lorg/eclipse/jgit/notes/LeafBucket;->shouldSplit()Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 133
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/LeafBucket;->split()Lorg/eclipse/jgit/notes/FanoutBucket;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/notes/FanoutBucket;->set(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p1

    return-object p1

    .line 135
    :cond_3d
    invoke-direct {p0}, Lorg/eclipse/jgit/notes/LeafBucket;->growIfFull()V

    add-int/lit8 v0, v0, 0x1

    neg-int p3, v0

    .line 137
    iget v0, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    if-ge p3, v0, :cond_4f

    .line 138
    iget-object v1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->notes:[Lorg/eclipse/jgit/notes/Note;

    add-int/lit8 v2, p3, 0x1

    sub-int/2addr v0, p3

    invoke-static {v1, p3, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 140
    :cond_4f
    iget-object v0, p0, Lorg/eclipse/jgit/notes/LeafBucket;->notes:[Lorg/eclipse/jgit/notes/Note;

    new-instance v1, Lorg/eclipse/jgit/notes/Note;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-direct {v1, p1, p2}, Lorg/eclipse/jgit/notes/Note;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    aput-object v1, v0, p3

    .line 141
    iget p1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    :cond_62
    return-object p0
.end method

.method size()I
    .registers 2

    .line 84
    iget v0, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    return v0
.end method

.method split()Lorg/eclipse/jgit/notes/FanoutBucket;
    .registers 4

    .line 221
    new-instance v0, Lorg/eclipse/jgit/notes/FanoutBucket;

    iget v1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->prefixLen:I

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/notes/FanoutBucket;-><init>(I)V

    const/4 v1, 0x0

    .line 222
    :goto_8
    iget v2, p0, Lorg/eclipse/jgit/notes/LeafBucket;->cnt:I

    if-lt v1, v2, :cond_11

    .line 224
    iget-object v1, p0, Lorg/eclipse/jgit/notes/LeafBucket;->nonNotes:Lorg/eclipse/jgit/notes/NonNoteEntry;

    iput-object v1, v0, Lorg/eclipse/jgit/notes/FanoutBucket;->nonNotes:Lorg/eclipse/jgit/notes/NonNoteEntry;

    return-object v0

    .line 223
    :cond_11
    iget-object v2, p0, Lorg/eclipse/jgit/notes/LeafBucket;->notes:[Lorg/eclipse/jgit/notes/Note;

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/notes/FanoutBucket;->append(Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    add-int/lit8 v1, v1, 0x1

    goto :goto_8
.end method

.method writeTree(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 151
    invoke-direct {p0}, Lorg/eclipse/jgit/notes/LeafBucket;->build()Lorg/eclipse/jgit/lib/TreeFormatter;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(Lorg/eclipse/jgit/lib/TreeFormatter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.notes.LeafBucket.AnonymousClass1 (org.eclipse.jgit.notes.LeafBucket$1)
.class Lorg/eclipse/jgit/notes/LeafBucket$1;
.super Ljava/lang/Object;
.source "LeafBucket.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/notes/LeafBucket;->iterator(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Ljava/util/Iterator;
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
.field private idx:I

.field final synthetic this$0:Lorg/eclipse/jgit/notes/LeafBucket;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/notes/LeafBucket;)V
    .registers 2

    .line 89
    iput-object p1, p0, Lorg/eclipse/jgit/notes/LeafBucket$1;->this$0:Lorg/eclipse/jgit/notes/LeafBucket;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 3

    .line 94
    iget v0, p0, Lorg/eclipse/jgit/notes/LeafBucket$1;->idx:I

    iget-object v1, p0, Lorg/eclipse/jgit/notes/LeafBucket$1;->this$0:Lorg/eclipse/jgit/notes/LeafBucket;

    invoke-static {v1}, Lorg/eclipse/jgit/notes/LeafBucket;->access$0(Lorg/eclipse/jgit/notes/LeafBucket;)I

    move-result v1

    if-ge v0, v1, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/LeafBucket$1;->next()Lorg/eclipse/jgit/notes/Note;

    move-result-object v0

    return-object v0
.end method

.method public next()Lorg/eclipse/jgit/notes/Note;
    .registers 4

    .line 99
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/LeafBucket$1;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 100
    iget-object v0, p0, Lorg/eclipse/jgit/notes/LeafBucket$1;->this$0:Lorg/eclipse/jgit/notes/LeafBucket;

    invoke-static {v0}, Lorg/eclipse/jgit/notes/LeafBucket;->access$1(Lorg/eclipse/jgit/notes/LeafBucket;)[Lorg/eclipse/jgit/notes/Note;

    move-result-object v0

    iget v1, p0, Lorg/eclipse/jgit/notes/LeafBucket$1;->idx:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/notes/LeafBucket$1;->idx:I

    aget-object v0, v0, v1

    return-object v0

    .line 102
    :cond_15
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .registers 2

    .line 107
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
