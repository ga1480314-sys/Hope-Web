###### Class org.eclipse.jgit.notes.NoteMapMerger (org.eclipse.jgit.notes.NoteMapMerger)
.class public Lorg/eclipse/jgit/notes/NoteMapMerger;
.super Ljava/lang/Object;
.source "NoteMapMerger.java"


# static fields
.field private static final EMPTY_FANOUT:Lorg/eclipse/jgit/notes/FanoutBucket;

.field private static final EMPTY_LEAF:Lorg/eclipse/jgit/notes/LeafBucket;


# instance fields
.field private final db:Lorg/eclipse/jgit/lib/Repository;

.field private final inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

.field private final nonNotesMergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

.field private final noteMerger:Lorg/eclipse/jgit/notes/NoteMerger;

.field private final objectIdPrefix:Lorg/eclipse/jgit/lib/MutableObjectId;

.field private final reader:Lorg/eclipse/jgit/lib/ObjectReader;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 35
    new-instance v0, Lorg/eclipse/jgit/notes/FanoutBucket;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/notes/FanoutBucket;-><init>(I)V

    sput-object v0, Lorg/eclipse/jgit/notes/NoteMapMerger;->EMPTY_FANOUT:Lorg/eclipse/jgit/notes/FanoutBucket;

    .line 37
    new-instance v0, Lorg/eclipse/jgit/notes/LeafBucket;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/notes/LeafBucket;-><init>(I)V

    sput-object v0, Lorg/eclipse/jgit/notes/NoteMapMerger;->EMPTY_LEAF:Lorg/eclipse/jgit/notes/LeafBucket;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 4

    .line 83
    new-instance v0, Lorg/eclipse/jgit/notes/DefaultNoteMerger;

    invoke-direct {v0}, Lorg/eclipse/jgit/notes/DefaultNoteMerger;-><init>()V

    sget-object v1, Lorg/eclipse/jgit/merge/MergeStrategy;->RESOLVE:Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;

    invoke-direct {p0, p1, v0, v1}, Lorg/eclipse/jgit/notes/NoteMapMerger;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/notes/NoteMerger;Lorg/eclipse/jgit/merge/MergeStrategy;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/notes/NoteMerger;Lorg/eclipse/jgit/merge/MergeStrategy;)V
    .registers 5

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput-object p1, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->db:Lorg/eclipse/jgit/lib/Repository;

    .line 66
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 67
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->newObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    .line 68
    iput-object p2, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->noteMerger:Lorg/eclipse/jgit/notes/NoteMerger;

    .line 69
    iput-object p3, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->nonNotesMergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    .line 70
    new-instance p1, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {p1}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->objectIdPrefix:Lorg/eclipse/jgit/lib/MutableObjectId;

    return-void
.end method

.method private static addIfNotNull(Lorg/eclipse/jgit/notes/InMemoryNoteBucket;Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
    .registers 2

    if-eqz p1, :cond_6

    .line 278
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->append(Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p0

    :cond_6
    return-object p0
.end method

.method private addIfNotNull(Lorg/eclipse/jgit/notes/FanoutBucket;ILorg/eclipse/jgit/notes/NoteBucket;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p3, :cond_3

    return-void

    .line 195
    :cond_3
    instance-of v0, p3, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    if-eqz v0, :cond_13

    .line 196
    check-cast p3, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    iget-object v0, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    invoke-virtual {p3, v0}, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->writeTree(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lorg/eclipse/jgit/notes/FanoutBucket;->setBucket(ILorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_1a

    .line 198
    :cond_13
    invoke-virtual {p3}, Lorg/eclipse/jgit/notes/NoteBucket;->getTreeId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lorg/eclipse/jgit/notes/FanoutBucket;->setBucket(ILorg/eclipse/jgit/lib/ObjectId;)V

    :goto_1a
    return-void
.end method

.method private asFanout(Lorg/eclipse/jgit/notes/InMemoryNoteBucket;)Lorg/eclipse/jgit/notes/FanoutBucket;
    .registers 3

    if-nez p1, :cond_5

    .line 144
    sget-object p1, Lorg/eclipse/jgit/notes/NoteMapMerger;->EMPTY_FANOUT:Lorg/eclipse/jgit/notes/FanoutBucket;

    return-object p1

    .line 145
    :cond_5
    instance-of v0, p1, Lorg/eclipse/jgit/notes/FanoutBucket;

    if-eqz v0, :cond_c

    .line 146
    check-cast p1, Lorg/eclipse/jgit/notes/FanoutBucket;

    return-object p1

    .line 147
    :cond_c
    check-cast p1, Lorg/eclipse/jgit/notes/LeafBucket;

    invoke-virtual {p1}, Lorg/eclipse/jgit/notes/LeafBucket;->split()Lorg/eclipse/jgit/notes/FanoutBucket;

    move-result-object p1

    return-object p1
.end method

.method private static equals(Lorg/eclipse/jgit/notes/NoteBucket;Lorg/eclipse/jgit/notes/NoteBucket;)Z
    .registers 3

    const/4 v0, 0x1

    if-nez p0, :cond_6

    if-nez p1, :cond_6

    return v0

    :cond_6
    if-eqz p0, :cond_19

    if-eqz p1, :cond_19

    .line 188
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/NoteBucket;->getTreeId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    invoke-virtual {p1}, Lorg/eclipse/jgit/notes/NoteBucket;->getTreeId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p0

    if-eqz p0, :cond_19

    return v0

    :cond_19
    const/4 p0, 0x0

    return p0
.end method

.method private static get(Lorg/eclipse/jgit/notes/LeafBucket;I)Lorg/eclipse/jgit/notes/Note;
    .registers 3

    .line 246
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/LeafBucket;->size()I

    move-result v0

    if-ge p1, v0, :cond_b

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/notes/LeafBucket;->get(I)Lorg/eclipse/jgit/notes/Note;

    move-result-object p0

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return-object p0
.end method

.method private merge(ILorg/eclipse/jgit/notes/InMemoryNoteBucket;Lorg/eclipse/jgit/notes/InMemoryNoteBucket;Lorg/eclipse/jgit/notes/InMemoryNoteBucket;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    instance-of v0, p2, Lorg/eclipse/jgit/notes/FanoutBucket;

    if-nez v0, :cond_1b

    instance-of v0, p3, Lorg/eclipse/jgit/notes/FanoutBucket;

    if-nez v0, :cond_1b

    .line 128
    instance-of v0, p4, Lorg/eclipse/jgit/notes/FanoutBucket;

    if-eqz v0, :cond_d

    goto :goto_1b

    .line 133
    :cond_d
    move-object v0, p2

    check-cast v0, Lorg/eclipse/jgit/notes/LeafBucket;

    .line 134
    move-object v1, p3

    check-cast v1, Lorg/eclipse/jgit/notes/LeafBucket;

    move-object v2, p4

    check-cast v2, Lorg/eclipse/jgit/notes/LeafBucket;

    .line 133
    invoke-direct {p0, p1, v0, v1, v2}, Lorg/eclipse/jgit/notes/NoteMapMerger;->mergeLeafBucket(ILorg/eclipse/jgit/notes/LeafBucket;Lorg/eclipse/jgit/notes/LeafBucket;Lorg/eclipse/jgit/notes/LeafBucket;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p1

    goto :goto_2b

    .line 129
    :cond_1b
    :goto_1b
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/notes/NoteMapMerger;->asFanout(Lorg/eclipse/jgit/notes/InMemoryNoteBucket;)Lorg/eclipse/jgit/notes/FanoutBucket;

    move-result-object v0

    .line 130
    invoke-direct {p0, p3}, Lorg/eclipse/jgit/notes/NoteMapMerger;->asFanout(Lorg/eclipse/jgit/notes/InMemoryNoteBucket;)Lorg/eclipse/jgit/notes/FanoutBucket;

    move-result-object v1

    invoke-direct {p0, p4}, Lorg/eclipse/jgit/notes/NoteMapMerger;->asFanout(Lorg/eclipse/jgit/notes/InMemoryNoteBucket;)Lorg/eclipse/jgit/notes/FanoutBucket;

    move-result-object v2

    .line 129
    invoke-direct {p0, p1, v0, v1, v2}, Lorg/eclipse/jgit/notes/NoteMapMerger;->mergeFanoutBucket(ILorg/eclipse/jgit/notes/FanoutBucket;Lorg/eclipse/jgit/notes/FanoutBucket;Lorg/eclipse/jgit/notes/FanoutBucket;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p1

    .line 137
    :goto_2b
    invoke-static {p2}, Lorg/eclipse/jgit/notes/NoteMapMerger;->nonNotes(Lorg/eclipse/jgit/notes/InMemoryNoteBucket;)Lorg/eclipse/jgit/notes/NonNoteEntry;

    move-result-object p2

    invoke-static {p3}, Lorg/eclipse/jgit/notes/NoteMapMerger;->nonNotes(Lorg/eclipse/jgit/notes/InMemoryNoteBucket;)Lorg/eclipse/jgit/notes/NonNoteEntry;

    move-result-object p3

    .line 138
    invoke-static {p4}, Lorg/eclipse/jgit/notes/NoteMapMerger;->nonNotes(Lorg/eclipse/jgit/notes/InMemoryNoteBucket;)Lorg/eclipse/jgit/notes/NonNoteEntry;

    move-result-object p4

    .line 137
    invoke-direct {p0, p2, p3, p4}, Lorg/eclipse/jgit/notes/NoteMapMerger;->mergeNonNotes(Lorg/eclipse/jgit/notes/NonNoteEntry;Lorg/eclipse/jgit/notes/NonNoteEntry;Lorg/eclipse/jgit/notes/NonNoteEntry;)Lorg/eclipse/jgit/notes/NonNoteEntry;

    move-result-object p2

    iput-object p2, p1, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->nonNotes:Lorg/eclipse/jgit/notes/NonNoteEntry;

    return-object p1
.end method

.method private mergeFanoutBucket(ILorg/eclipse/jgit/notes/FanoutBucket;Lorg/eclipse/jgit/notes/FanoutBucket;Lorg/eclipse/jgit/notes/FanoutBucket;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 157
    new-instance v0, Lorg/eclipse/jgit/notes/FanoutBucket;

    mul-int/lit8 v1, p1, 0x2

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/notes/FanoutBucket;-><init>(I)V

    const/4 v1, 0x0

    :goto_8
    const/16 v2, 0x100

    if-lt v1, v2, :cond_15

    .line 182
    iget-object p1, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->objectIdPrefix:Lorg/eclipse/jgit/lib/MutableObjectId;

    iget-object p2, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/notes/FanoutBucket;->contractIfTooSmall(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p1

    return-object p1

    .line 160
    :cond_15
    invoke-virtual {p2, v1}, Lorg/eclipse/jgit/notes/FanoutBucket;->getBucket(I)Lorg/eclipse/jgit/notes/NoteBucket;

    move-result-object v2

    .line 161
    invoke-virtual {p3, v1}, Lorg/eclipse/jgit/notes/FanoutBucket;->getBucket(I)Lorg/eclipse/jgit/notes/NoteBucket;

    move-result-object v3

    .line 162
    invoke-virtual {p4, v1}, Lorg/eclipse/jgit/notes/FanoutBucket;->getBucket(I)Lorg/eclipse/jgit/notes/NoteBucket;

    move-result-object v4

    .line 164
    invoke-static {v3, v4}, Lorg/eclipse/jgit/notes/NoteMapMerger;->equals(Lorg/eclipse/jgit/notes/NoteBucket;Lorg/eclipse/jgit/notes/NoteBucket;)Z

    move-result v5

    if-eqz v5, :cond_2b

    .line 165
    invoke-direct {p0, v0, v1, v3}, Lorg/eclipse/jgit/notes/NoteMapMerger;->addIfNotNull(Lorg/eclipse/jgit/notes/FanoutBucket;ILorg/eclipse/jgit/notes/NoteBucket;)V

    goto :goto_65

    .line 167
    :cond_2b
    invoke-static {v2, v3}, Lorg/eclipse/jgit/notes/NoteMapMerger;->equals(Lorg/eclipse/jgit/notes/NoteBucket;Lorg/eclipse/jgit/notes/NoteBucket;)Z

    move-result v5

    if-eqz v5, :cond_35

    .line 168
    invoke-direct {p0, v0, v1, v4}, Lorg/eclipse/jgit/notes/NoteMapMerger;->addIfNotNull(Lorg/eclipse/jgit/notes/FanoutBucket;ILorg/eclipse/jgit/notes/NoteBucket;)V

    goto :goto_65

    .line 170
    :cond_35
    invoke-static {v2, v4}, Lorg/eclipse/jgit/notes/NoteMapMerger;->equals(Lorg/eclipse/jgit/notes/NoteBucket;Lorg/eclipse/jgit/notes/NoteBucket;)Z

    move-result v5

    if-eqz v5, :cond_3f

    .line 171
    invoke-direct {p0, v0, v1, v3}, Lorg/eclipse/jgit/notes/NoteMapMerger;->addIfNotNull(Lorg/eclipse/jgit/notes/FanoutBucket;ILorg/eclipse/jgit/notes/NoteBucket;)V

    goto :goto_65

    .line 174
    :cond_3f
    iget-object v5, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->objectIdPrefix:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v5, p1, v1}, Lorg/eclipse/jgit/lib/MutableObjectId;->setByte(II)V

    add-int/lit8 v5, p1, 0x1

    .line 176
    iget-object v6, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->objectIdPrefix:Lorg/eclipse/jgit/lib/MutableObjectId;

    iget-object v7, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-static {v2, v6, v7}, Lorg/eclipse/jgit/notes/FanoutBucket;->loadIfLazy(Lorg/eclipse/jgit/notes/NoteBucket;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object v2

    .line 177
    iget-object v6, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->objectIdPrefix:Lorg/eclipse/jgit/lib/MutableObjectId;

    iget-object v7, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-static {v3, v6, v7}, Lorg/eclipse/jgit/notes/FanoutBucket;->loadIfLazy(Lorg/eclipse/jgit/notes/NoteBucket;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object v3

    .line 178
    iget-object v6, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->objectIdPrefix:Lorg/eclipse/jgit/lib/MutableObjectId;

    iget-object v7, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-static {v4, v6, v7}, Lorg/eclipse/jgit/notes/FanoutBucket;->loadIfLazy(Lorg/eclipse/jgit/notes/NoteBucket;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object v4

    .line 175
    invoke-direct {p0, v5, v2, v3, v4}, Lorg/eclipse/jgit/notes/NoteMapMerger;->merge(ILorg/eclipse/jgit/notes/InMemoryNoteBucket;Lorg/eclipse/jgit/notes/InMemoryNoteBucket;Lorg/eclipse/jgit/notes/InMemoryNoteBucket;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object v2

    .line 179
    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/notes/FanoutBucket;->setBucket(ILorg/eclipse/jgit/notes/InMemoryNoteBucket;)V

    :goto_65
    add-int/lit8 v1, v1, 0x1

    goto :goto_8
.end method

.method private mergeLeafBucket(ILorg/eclipse/jgit/notes/LeafBucket;Lorg/eclipse/jgit/notes/LeafBucket;Lorg/eclipse/jgit/notes/LeafBucket;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 204
    invoke-static/range {p2 .. p2}, Lorg/eclipse/jgit/notes/NoteMapMerger;->notNullOrEmpty(Lorg/eclipse/jgit/notes/LeafBucket;)Lorg/eclipse/jgit/notes/LeafBucket;

    move-result-object v1

    .line 205
    invoke-static/range {p3 .. p3}, Lorg/eclipse/jgit/notes/NoteMapMerger;->notNullOrEmpty(Lorg/eclipse/jgit/notes/LeafBucket;)Lorg/eclipse/jgit/notes/LeafBucket;

    move-result-object v2

    .line 206
    invoke-static/range {p4 .. p4}, Lorg/eclipse/jgit/notes/NoteMapMerger;->notNullOrEmpty(Lorg/eclipse/jgit/notes/LeafBucket;)Lorg/eclipse/jgit/notes/LeafBucket;

    move-result-object v3

    .line 208
    new-instance v4, Lorg/eclipse/jgit/notes/LeafBucket;

    mul-int/lit8 v5, p1, 0x2

    invoke-direct {v4, v5}, Lorg/eclipse/jgit/notes/LeafBucket;-><init>(I)V

    const/4 v5, 0x0

    move v6, v5

    move v7, v6

    .line 210
    :cond_18
    :goto_18
    invoke-virtual {v1}, Lorg/eclipse/jgit/notes/LeafBucket;->size()I

    move-result v8

    if-lt v5, v8, :cond_2b

    invoke-virtual {v2}, Lorg/eclipse/jgit/notes/LeafBucket;->size()I

    move-result v8

    if-lt v6, v8, :cond_2b

    invoke-virtual {v3}, Lorg/eclipse/jgit/notes/LeafBucket;->size()I

    move-result v8

    if-lt v7, v8, :cond_2b

    return-object v4

    .line 211
    :cond_2b
    invoke-static {v1, v5}, Lorg/eclipse/jgit/notes/NoteMapMerger;->get(Lorg/eclipse/jgit/notes/LeafBucket;I)Lorg/eclipse/jgit/notes/Note;

    move-result-object v8

    invoke-static {v2, v6}, Lorg/eclipse/jgit/notes/NoteMapMerger;->get(Lorg/eclipse/jgit/notes/LeafBucket;I)Lorg/eclipse/jgit/notes/Note;

    move-result-object v9

    invoke-static {v3, v7}, Lorg/eclipse/jgit/notes/NoteMapMerger;->get(Lorg/eclipse/jgit/notes/LeafBucket;I)Lorg/eclipse/jgit/notes/Note;

    move-result-object v10

    .line 212
    invoke-static {v8, v9, v10}, Lorg/eclipse/jgit/notes/NoteMapMerger;->min(Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/Note;

    move-result-object v11

    .line 214
    invoke-static {v11, v8}, Lorg/eclipse/jgit/notes/NoteMapMerger;->sameNoteOrNull(Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/Note;

    move-result-object v8

    .line 215
    invoke-static {v11, v9}, Lorg/eclipse/jgit/notes/NoteMapMerger;->sameNoteOrNull(Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/Note;

    move-result-object v9

    .line 216
    invoke-static {v11, v10}, Lorg/eclipse/jgit/notes/NoteMapMerger;->sameNoteOrNull(Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/Note;

    move-result-object v10

    .line 218
    invoke-static {v9, v10}, Lorg/eclipse/jgit/notes/NoteMapMerger;->sameContent(Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;)Z

    move-result v11

    if-eqz v11, :cond_52

    .line 219
    invoke-static {v4, v9}, Lorg/eclipse/jgit/notes/NoteMapMerger;->addIfNotNull(Lorg/eclipse/jgit/notes/InMemoryNoteBucket;Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object v4

    goto :goto_7d

    .line 221
    :cond_52
    invoke-static {v8, v9}, Lorg/eclipse/jgit/notes/NoteMapMerger;->sameContent(Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;)Z

    move-result v11

    if-eqz v11, :cond_5d

    .line 222
    invoke-static {v4, v10}, Lorg/eclipse/jgit/notes/NoteMapMerger;->addIfNotNull(Lorg/eclipse/jgit/notes/InMemoryNoteBucket;Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object v4

    goto :goto_7d

    .line 224
    :cond_5d
    invoke-static {v8, v10}, Lorg/eclipse/jgit/notes/NoteMapMerger;->sameContent(Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;)Z

    move-result v11

    if-eqz v11, :cond_68

    .line 225
    invoke-static {v4, v9}, Lorg/eclipse/jgit/notes/NoteMapMerger;->addIfNotNull(Lorg/eclipse/jgit/notes/InMemoryNoteBucket;Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object v4

    goto :goto_7d

    .line 229
    :cond_68
    iget-object v12, v0, Lorg/eclipse/jgit/notes/NoteMapMerger;->noteMerger:Lorg/eclipse/jgit/notes/NoteMerger;

    iget-object v11, v0, Lorg/eclipse/jgit/notes/NoteMapMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    iget-object v15, v0, Lorg/eclipse/jgit/notes/NoteMapMerger;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    move-object v13, v8

    move-object v14, v9

    move-object/from16 v17, v15

    move-object v15, v10

    move-object/from16 v16, v11

    invoke-interface/range {v12 .. v17}, Lorg/eclipse/jgit/notes/NoteMerger;->merge(Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/notes/Note;

    move-result-object v11

    .line 228
    invoke-static {v4, v11}, Lorg/eclipse/jgit/notes/NoteMapMerger;->addIfNotNull(Lorg/eclipse/jgit/notes/InMemoryNoteBucket;Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object v4

    :goto_7d
    if-eqz v8, :cond_81

    add-int/lit8 v5, v5, 0x1

    :cond_81
    if-eqz v9, :cond_85

    add-int/lit8 v6, v6, 0x1

    :cond_85
    if-eqz v10, :cond_18

    add-int/lit8 v7, v7, 0x1

    goto :goto_18
.end method

.method private mergeNonNotes(Lorg/eclipse/jgit/notes/NonNoteEntry;Lorg/eclipse/jgit/notes/NonNoteEntry;Lorg/eclipse/jgit/notes/NonNoteEntry;)Lorg/eclipse/jgit/notes/NonNoteEntry;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_8

    if-nez p2, :cond_8

    if-nez p3, :cond_8

    const/4 p1, 0x0

    return-object p1

    .line 288
    :cond_8
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/notes/NoteMapMerger;->write(Lorg/eclipse/jgit/notes/NonNoteEntry;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 289
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/notes/NoteMapMerger;->write(Lorg/eclipse/jgit/notes/NonNoteEntry;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    .line 290
    invoke-direct {p0, p3}, Lorg/eclipse/jgit/notes/NoteMapMerger;->write(Lorg/eclipse/jgit/notes/NonNoteEntry;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    .line 291
    iget-object v3, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/ObjectInserter;->flush()V

    .line 293
    iget-object v3, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->nonNotesMergeStrategy:Lorg/eclipse/jgit/merge/MergeStrategy;

    iget-object v4, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->db:Lorg/eclipse/jgit/lib/Repository;

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Lorg/eclipse/jgit/merge/MergeStrategy;->newMerger(Lorg/eclipse/jgit/lib/Repository;Z)Lorg/eclipse/jgit/merge/Merger;

    move-result-object v3

    .line 294
    instance-of v4, v3, Lorg/eclipse/jgit/merge/ThreeWayMerger;

    if-eqz v4, :cond_2c

    .line 295
    move-object v4, v3

    check-cast v4, Lorg/eclipse/jgit/merge/ThreeWayMerger;

    invoke-virtual {v4, v0}, Lorg/eclipse/jgit/merge/ThreeWayMerger;->setBase(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    :cond_2c
    const/4 v0, 0x2

    new-array v0, v0, [Lorg/eclipse/jgit/lib/AnyObjectId;

    const/4 v4, 0x0

    aput-object v1, v0, v4

    aput-object v2, v0, v5

    .line 296
    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/merge/Merger;->merge([Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 299
    invoke-virtual {v3}, Lorg/eclipse/jgit/merge/Merger;->getResultTreeId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    const-string p2, ""

    .line 300
    invoke-static {p2}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p2

    .line 301
    iget-object p3, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-static {p2, p1, p3}, Lorg/eclipse/jgit/notes/NoteParser;->parse(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->nonNotes:Lorg/eclipse/jgit/notes/NonNoteEntry;

    return-object p1

    .line 297
    :cond_4d
    new-instance v0, Lorg/eclipse/jgit/notes/NotesMergeConflictException;

    invoke-direct {v0, p1, p2, p3}, Lorg/eclipse/jgit/notes/NotesMergeConflictException;-><init>(Lorg/eclipse/jgit/notes/NonNoteEntry;Lorg/eclipse/jgit/notes/NonNoteEntry;Lorg/eclipse/jgit/notes/NonNoteEntry;)V

    throw v0
.end method

.method private static min(Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/Note;
    .registers 4

    if-eqz p0, :cond_a

    if-eqz p1, :cond_b

    .line 251
    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/notes/Note;->compareTo(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v0

    if-gez v0, :cond_b

    :cond_a
    move-object p0, p1

    :cond_b
    if-eqz p0, :cond_17

    if-eqz p2, :cond_16

    .line 253
    invoke-virtual {p2, p0}, Lorg/eclipse/jgit/notes/Note;->compareTo(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result p1

    if-gez p1, :cond_16

    goto :goto_17

    :cond_16
    move-object p2, p0

    :cond_17
    :goto_17
    return-object p2
.end method

.method private static nonNotes(Lorg/eclipse/jgit/notes/InMemoryNoteBucket;)Lorg/eclipse/jgit/notes/NonNoteEntry;
    .registers 1

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_6

    .line 151
    :cond_4
    iget-object p0, p0, Lorg/eclipse/jgit/notes/InMemoryNoteBucket;->nonNotes:Lorg/eclipse/jgit/notes/NonNoteEntry;

    :goto_6
    return-object p0
.end method

.method private static notNullOrEmpty(Lorg/eclipse/jgit/notes/LeafBucket;)Lorg/eclipse/jgit/notes/LeafBucket;
    .registers 1

    if-eqz p0, :cond_3

    goto :goto_5

    .line 242
    :cond_3
    sget-object p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->EMPTY_LEAF:Lorg/eclipse/jgit/notes/LeafBucket;

    :goto_5
    return-object p0
.end method

.method private static sameContent(Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;)Z
    .registers 3

    const/4 v0, 0x1

    if-nez p0, :cond_6

    if-nez p1, :cond_6

    return v0

    :cond_6
    if-eqz p0, :cond_19

    if-eqz p1, :cond_19

    .line 272
    invoke-virtual {p0}, Lorg/eclipse/jgit/notes/Note;->getData()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    invoke-virtual {p1}, Lorg/eclipse/jgit/notes/Note;->getData()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-static {p0, p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p0

    if-eqz p0, :cond_19

    return v0

    :cond_19
    const/4 p0, 0x0

    return p0
.end method

.method private static sameNote(Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;)Z
    .registers 3

    const/4 v0, 0x1

    if-nez p0, :cond_6

    if-nez p1, :cond_6

    return v0

    :cond_6
    if-eqz p0, :cond_11

    if-eqz p1, :cond_11

    .line 265
    invoke-static {p0, p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p0

    if-eqz p0, :cond_11

    return v0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method

.method private static sameNoteOrNull(Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;)Lorg/eclipse/jgit/notes/Note;
    .registers 2

    .line 259
    invoke-static {p0, p1}, Lorg/eclipse/jgit/notes/NoteMapMerger;->sameNote(Lorg/eclipse/jgit/notes/Note;Lorg/eclipse/jgit/notes/Note;)Z

    move-result p0

    if-eqz p0, :cond_7

    goto :goto_8

    :cond_7
    const/4 p1, 0x0

    :goto_8
    return-object p1
.end method

.method private write(Lorg/eclipse/jgit/notes/NonNoteEntry;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 306
    new-instance v0, Lorg/eclipse/jgit/notes/LeafBucket;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/notes/LeafBucket;-><init>(I)V

    .line 307
    iput-object p1, v0, Lorg/eclipse/jgit/notes/LeafBucket;->nonNotes:Lorg/eclipse/jgit/notes/NonNoteEntry;

    .line 308
    iget-object p1, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/notes/LeafBucket;->writeTree(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public merge(Lorg/eclipse/jgit/notes/NoteMap;Lorg/eclipse/jgit/notes/NoteMap;Lorg/eclipse/jgit/notes/NoteMap;)Lorg/eclipse/jgit/notes/NoteMap;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    :try_start_0
    invoke-virtual {p1}, Lorg/eclipse/jgit/notes/NoteMap;->getRoot()Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p1

    .line 102
    invoke-virtual {p2}, Lorg/eclipse/jgit/notes/NoteMap;->getRoot()Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p2

    invoke-virtual {p3}, Lorg/eclipse/jgit/notes/NoteMap;->getRoot()Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p3

    const/4 v0, 0x0

    .line 101
    invoke-direct {p0, v0, p1, p2, p3}, Lorg/eclipse/jgit/notes/NoteMapMerger;->merge(ILorg/eclipse/jgit/notes/InMemoryNoteBucket;Lorg/eclipse/jgit/notes/InMemoryNoteBucket;Lorg/eclipse/jgit/notes/InMemoryNoteBucket;)Lorg/eclipse/jgit/notes/InMemoryNoteBucket;

    move-result-object p1

    .line 103
    iget-object p2, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/ObjectInserter;->flush()V

    .line 104
    iget-object p2, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/notes/NoteMap;->newMap(Lorg/eclipse/jgit/notes/InMemoryNoteBucket;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/notes/NoteMap;

    move-result-object p1
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_27

    .line 106
    iget-object p2, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    .line 107
    iget-object p2, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    return-object p1

    :catchall_27
    move-exception p1

    .line 106
    iget-object p2, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    .line 107
    iget-object p2, p0, Lorg/eclipse/jgit/notes/NoteMapMerger;->inserter:Lorg/eclipse/jgit/lib/ObjectInserter;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    .line 108
    throw p1
.end method
