###### Class org.eclipse.jgit.internal.storage.pack.BaseSearch (org.eclipse.jgit.internal.storage.pack.BaseSearch)
.class Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;
.super Ljava/lang/Object;
.source "BaseSearch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/pack/BaseSearch$TreeWithData;
    }
.end annotation


# static fields
.field private static final M_BLOB:I

.field private static final M_TREE:I


# instance fields
.field private final alreadyProcessed:Lorg/eclipse/jgit/internal/storage/pack/IntSet;

.field private final baseTrees:[Lorg/eclipse/jgit/lib/ObjectId;

.field private final edgeObjects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;"
        }
    .end annotation
.end field

.field private final idBuf:Lorg/eclipse/jgit/lib/MutableObjectId;

.field private final objectsMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;"
        }
    .end annotation
.end field

.field private final parser:Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

.field private final progress:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private final reader:Lorg/eclipse/jgit/lib/ObjectReader;

.field private final treeCache:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/internal/storage/pack/BaseSearch$TreeWithData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 34
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result v0

    sput v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->M_BLOB:I

    .line 36
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result v0

    sput v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->M_TREE:I

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Set;Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;Ljava/util/List;Lorg/eclipse/jgit/lib/ObjectReader;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/revwalk/RevTree;",
            ">;",
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            ">;",
            "Lorg/eclipse/jgit/lib/ObjectReader;",
            ")V"
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->progress:Lorg/eclipse/jgit/lib/ProgressMonitor;

    .line 60
    iput-object p5, p0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    const/4 p1, 0x0

    new-array p1, p1, [Lorg/eclipse/jgit/lib/ObjectId;

    .line 61
    invoke-interface {p2, p1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/eclipse/jgit/lib/ObjectId;

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->baseTrees:[Lorg/eclipse/jgit/lib/ObjectId;

    .line 62
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->objectsMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    .line 63
    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->edgeObjects:Ljava/util/List;

    .line 65
    new-instance p1, Lorg/eclipse/jgit/internal/storage/pack/IntSet;

    invoke-direct {p1}, Lorg/eclipse/jgit/internal/storage/pack/IntSet;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->alreadyProcessed:Lorg/eclipse/jgit/internal/storage/pack/IntSet;

    .line 66
    new-instance p1, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-direct {p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->treeCache:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    .line 67
    new-instance p1, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-direct {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->parser:Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    .line 68
    new-instance p1, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {p1}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->idBuf:Lorg/eclipse/jgit/lib/MutableObjectId;

    return-void
.end method

.method private add(Lorg/eclipse/jgit/lib/AnyObjectId;II)V
    .registers 5

    .line 146
    new-instance v0, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;I)V

    .line 147
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setEdge()V

    .line 148
    invoke-virtual {v0, p3}, Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;->setPathHash(I)V

    .line 150
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->objectsMap:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->addIfAbsent(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object p1

    if-ne p1, v0, :cond_1e

    .line 151
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->edgeObjects:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 152
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->progress:Lorg/eclipse/jgit/lib/ProgressMonitor;

    const/4 p2, 0x1

    invoke-interface {p1, p2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    :cond_1e
    return-void
.end method

.method private static modeForType(I)I
    .registers 2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_b

    const/4 v0, 0x3

    if-eq p0, v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 132
    :cond_8
    sget p0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->M_BLOB:I

    return p0

    .line 129
    :cond_b
    sget p0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->M_TREE:I

    return p0
.end method

.method private static nextSlash([BII)I
    .registers 5

    :goto_0
    if-ge p1, p2, :cond_c

    .line 140
    aget-byte v0, p0, p1

    const/16 v1, 0x2f

    if-ne v0, v1, :cond_9

    goto :goto_c

    :cond_9
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_c
    :goto_c
    return p1
.end method

.method private readTree(Lorg/eclipse/jgit/lib/AnyObjectId;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 158
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->treeCache:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch$TreeWithData;

    if-eqz v0, :cond_d

    .line 160
    iget-object p1, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch$TreeWithData;->buf:[B

    return-object p1

    .line 162
    :cond_d
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    const v1, 0x7fffffff

    .line 163
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes(I)[B

    move-result-object v0

    .line 164
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->treeCache:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    new-instance v2, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch$TreeWithData;

    invoke-direct {v2, p1, v0}, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch$TreeWithData;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;[B)V

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V

    return-object v0
.end method


# virtual methods
.method addBase(I[BII)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    .line 73
    invoke-static/range {p1 .. p1}, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->modeForType(I)I

    move-result v5

    if-nez v5, :cond_11

    return-void

    .line 77
    :cond_11
    iget-object v6, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->alreadyProcessed:Lorg/eclipse/jgit/internal/storage/pack/IntSet;

    invoke-virtual {v6, v4}, Lorg/eclipse/jgit/internal/storage/pack/IntSet;->add(I)Z

    move-result v6

    if-nez v6, :cond_1a

    return-void

    :cond_1a
    const/4 v6, 0x0

    if-nez v3, :cond_2c

    .line 81
    iget-object v7, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->baseTrees:[Lorg/eclipse/jgit/lib/ObjectId;

    array-length v8, v7

    :goto_20
    if-lt v6, v8, :cond_23

    return-void

    :cond_23
    aget-object v1, v7, v6

    const/4 v2, 0x2

    .line 82
    invoke-direct {v0, v1, v2, v4}, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->add(Lorg/eclipse/jgit/lib/AnyObjectId;II)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_20

    .line 86
    :cond_2c
    invoke-static {v2, v6, v3}, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->nextSlash([BII)I

    move-result v7

    .line 88
    iget-object v8, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->baseTrees:[Lorg/eclipse/jgit/lib/ObjectId;

    array-length v9, v8

    move v10, v6

    :goto_34
    if-lt v10, v9, :cond_37

    return-void

    :cond_37
    aget-object v11, v8, v10

    if-eq v7, v3, :cond_3e

    .line 91
    sget v12, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->M_TREE:I

    goto :goto_3f

    :cond_3e
    move v12, v5

    .line 93
    :goto_3f
    iget-object v13, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->parser:Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-direct {v0, v11}, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->readTree(Lorg/eclipse/jgit/lib/AnyObjectId;)[B

    move-result-object v11

    invoke-virtual {v13, v11}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->reset([B)V

    move v11, v6

    move v13, v7

    .line 94
    :goto_4a
    iget-object v14, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->parser:Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-virtual {v14}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->eof()Z

    move-result v14

    if-eqz v14, :cond_53

    goto :goto_97

    .line 95
    :cond_53
    iget-object v14, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->parser:Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-virtual {v14, v2, v11, v13, v12}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->pathCompare([BIII)I

    move-result v14

    if-gez v14, :cond_61

    .line 98
    iget-object v14, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->parser:Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-virtual {v14}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->next()Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    goto :goto_4a

    :cond_61
    if-lez v14, :cond_64

    goto :goto_97

    :cond_64
    if-ne v13, v3, :cond_89

    .line 106
    iget-object v11, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->parser:Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-virtual {v11}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v11

    invoke-virtual {v11}, Lorg/eclipse/jgit/lib/FileMode;->getObjectType()I

    move-result v11

    if-ne v11, v1, :cond_97

    .line 107
    iget-object v11, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->idBuf:Lorg/eclipse/jgit/lib/MutableObjectId;

    iget-object v12, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->parser:Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-virtual {v12}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->idBuffer()[B

    move-result-object v12

    iget-object v13, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->parser:Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-virtual {v13}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->idOffset()I

    move-result v13

    invoke-virtual {v11, v12, v13}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromRaw([BI)V

    .line 108
    iget-object v11, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->idBuf:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v0, v11, v1, v4}, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->add(Lorg/eclipse/jgit/lib/AnyObjectId;II)V

    goto :goto_97

    .line 113
    :cond_89
    sget-object v11, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    iget-object v12, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->parser:Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-virtual {v12}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryRawMode()I

    move-result v12

    invoke-virtual {v11, v12}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result v11

    if-nez v11, :cond_9a

    :cond_97
    :goto_97
    add-int/lit8 v10, v10, 0x1

    goto :goto_34

    :cond_9a
    add-int/lit8 v11, v13, 0x1

    .line 117
    invoke-static {v2, v11, v3}, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->nextSlash([BII)I

    move-result v13

    if-eq v13, v3, :cond_a5

    .line 118
    sget v12, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->M_TREE:I

    goto :goto_a6

    :cond_a5
    move v12, v5

    .line 120
    :goto_a6
    iget-object v14, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->idBuf:Lorg/eclipse/jgit/lib/MutableObjectId;

    iget-object v15, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->parser:Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-virtual {v15}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->idBuffer()[B

    move-result-object v15

    iget-object v6, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->parser:Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-virtual {v6}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->idOffset()I

    move-result v6

    invoke-virtual {v14, v15, v6}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromRaw([BI)V

    .line 121
    iget-object v6, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->parser:Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    iget-object v14, v0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->idBuf:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v0, v14}, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;->readTree(Lorg/eclipse/jgit/lib/AnyObjectId;)[B

    move-result-object v14

    invoke-virtual {v6, v14}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->reset([B)V

    const/4 v6, 0x0

    goto :goto_4a
.end method

###### Class org.eclipse.jgit.internal.storage.pack.BaseSearch.TreeWithData (org.eclipse.jgit.internal.storage.pack.BaseSearch$TreeWithData)
.class Lorg/eclipse/jgit/internal/storage/pack/BaseSearch$TreeWithData;
.super Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
.source "BaseSearch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/pack/BaseSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TreeWithData"
.end annotation


# instance fields
.field final buf:[B


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;[B)V
    .registers 3

    .line 172
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 173
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/pack/BaseSearch$TreeWithData;->buf:[B

    return-void
.end method
