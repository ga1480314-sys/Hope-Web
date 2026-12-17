###### Class org.eclipse.jgit.treewalk.TreeWalk (org.eclipse.jgit.treewalk.TreeWalk)
.class public Lorg/eclipse/jgit/treewalk/TreeWalk;
.super Ljava/lang/Object;
.source "TreeWalk.java"

# interfaces
.implements Ljava/lang/AutoCloseable;
.implements Lorg/eclipse/jgit/attributes/AttributesProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;
    }
.end annotation


# static fields
.field private static final NO_TREES:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;


# instance fields
.field private advance:Z

.field private attributesHandler:Lorg/eclipse/jgit/attributes/AttributesHandler;

.field private attributesNodeProvider:Lorg/eclipse/jgit/attributes/AttributesNodeProvider;

.field private attrs:Lorg/eclipse/jgit/attributes/Attributes;

.field private final closeReader:Z

.field private config:Lorg/eclipse/jgit/lib/Config;

.field currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

.field depth:I

.field private filter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

.field private filterCommands:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private filterCommandsByNameDotType:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

.field private operationType:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

.field private postChildren:Z

.field private postOrderTraversal:Z

.field private final reader:Lorg/eclipse/jgit/lib/ObjectReader;

.field private recursive:Z

.field trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 76
    sput-object v0, Lorg/eclipse/jgit/treewalk/TreeWalk;->NO_TREES:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 333
    invoke-direct {p0, v0, p1, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;Z)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 4

    .line 306
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;Z)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;)V
    .registers 4
    .param p1    # Lorg/eclipse/jgit/lib/Repository;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 322
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;Z)V

    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;Z)V
    .registers 5
    .param p1    # Lorg/eclipse/jgit/lib/Repository;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 336
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    sget-object v0, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKOUT_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->operationType:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    .line 103
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->filterCommandsByNameDotType:Ljava/util/Map;

    .line 267
    new-instance v0, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    const/4 v0, 0x0

    .line 288
    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->attrs:Lorg/eclipse/jgit/attributes/Attributes;

    if-eqz p1, :cond_2d

    .line 339
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->config:Lorg/eclipse/jgit/lib/Config;

    .line 340
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->createAttributesNodeProvider()Lorg/eclipse/jgit/attributes/AttributesNodeProvider;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->attributesNodeProvider:Lorg/eclipse/jgit/attributes/AttributesNodeProvider;

    .line 342
    invoke-static {}, Lorg/eclipse/jgit/attributes/FilterCommandRegistry;->getRegisteredFilterCommands()Ljava/util/Set;

    move-result-object p1

    .line 341
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->filterCommands:Ljava/util/Set;

    goto :goto_31

    .line 344
    :cond_2d
    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->config:Lorg/eclipse/jgit/lib/Config;

    .line 345
    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->attributesNodeProvider:Lorg/eclipse/jgit/attributes/AttributesNodeProvider;

    .line 347
    :goto_31
    iput-object p2, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 348
    sget-object p1, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ALL:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->filter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 349
    sget-object p1, Lorg/eclipse/jgit/treewalk/TreeWalk;->NO_TREES:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 350
    iput-boolean p3, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->closeReader:Z

    return-void
.end method

.method public static varargs forPath(Lorg/eclipse/jgit/lib/ObjectReader;Ljava/lang/String;[Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/TreeWalk;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 145
    invoke-static {v0, p0, p1, p2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->forPath(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;Ljava/lang/String;[Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/TreeWalk;

    move-result-object p0

    return-object p0
.end method

.method public static forPath(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevTree;)Lorg/eclipse/jgit/treewalk/TreeWalk;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Lorg/eclipse/jgit/lib/ObjectId;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    .line 260
    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->forPath(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;[Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/TreeWalk;

    move-result-object p0

    return-object p0
.end method

.method public static varargs forPath(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;[Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/TreeWalk;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 227
    :try_start_1
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_16

    .line 228
    :try_start_5
    invoke-static {p0, v1, p1, p2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->forPath(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;Ljava/lang/String;[Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/TreeWalk;

    move-result-object p0
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_f

    if-eqz v1, :cond_e

    .line 229
    :try_start_b
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    :cond_e
    return-object p0

    :catchall_f
    move-exception v0

    if-eqz v1, :cond_15

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    :cond_15
    throw v0
    :try_end_16
    .catchall {:try_start_b .. :try_end_16} :catchall_16

    :catchall_16
    move-exception p0

    if-eqz v0, :cond_1f

    if-eq v0, p0, :cond_1e

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1e
    move-object p0, v0

    :cond_1f
    throw p0
.end method

.method public static varargs forPath(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;Ljava/lang/String;[Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/TreeWalk;
    .registers 5
    .param p0    # Lorg/eclipse/jgit/lib/Repository;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 183
    new-instance v0, Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;)V

    .line 184
    invoke-static {p2}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object p0

    .line 185
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 186
    invoke-virtual {v0, p3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->reset([Lorg/eclipse/jgit/lib/AnyObjectId;)V

    const/4 p1, 0x0

    .line 187
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 189
    :cond_13
    :goto_13
    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result p1

    if-nez p1, :cond_1b

    const/4 p0, 0x0

    return-object p0

    .line 190
    :cond_1b
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->isDone(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z

    move-result p1

    if-eqz p1, :cond_22

    return-object v0

    .line 192
    :cond_22
    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->isSubtree()Z

    move-result p1

    if-eqz p1, :cond_13

    .line 193
    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->enterSubtree()V

    goto :goto_13
.end method

.method private getFilterCommandDefinition(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 1427
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1428
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->filterCommandsByNameDotType:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_22

    return-object v1

    .line 1431
    :cond_22
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->config:Lorg/eclipse/jgit/lib/Config;

    const-string v2, "filter"

    invoke-virtual {v1, v2, p1, p2}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1433
    iget-object v3, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->config:Lorg/eclipse/jgit/lib/Config;

    const-string v4, "useJGitBuiltin"

    const/4 v5, 0x0

    invoke-virtual {v3, v2, p1, v4, v5}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_59

    .line 1437
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "jgit://builtin/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1438
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v2, 0x2f

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1437
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1439
    iget-object p2, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->filterCommands:Ljava/util/Set;

    if-eqz p2, :cond_59

    .line 1440
    invoke-interface {p2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_59

    move-object v1, p1

    :cond_59
    if-eqz v1, :cond_60

    .line 1445
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->filterCommandsByNameDotType:Ljava/util/Map;

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_60
    return-object v1
.end method

.method private parserFor(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1343
    new-instance v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-direct {v0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;-><init>()V

    .line 1344
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0, v1, p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->reset(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-object v0
.end method

.method static pathOf(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Ljava/lang/String;
    .registers 4

    .line 1349
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    const/4 v2, 0x0

    iget p0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    invoke-static {v0, v1, v2, p0}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static pathOf([BII)Ljava/lang/String;
    .registers 4

    .line 1353
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v0, p0, p1, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public addTree(Lorg/eclipse/jgit/lib/AnyObjectId;)I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 732
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->parserFor(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    move-result p1

    return p1
.end method

.method public addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I
    .registers 6

    .line 752
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v1, v0

    add-int/lit8 v2, v1, 0x1

    .line 753
    new-array v2, v2, [Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    const/4 v3, 0x0

    .line 755
    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 756
    aput-object p1, v2, v1

    const/4 v0, 0x0

    .line 757
    iput-object v0, p1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 758
    iput v3, p1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matchShift:I

    .line 760
    iput-object v2, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    return v1
.end method

.method public close()V
    .registers 2

    .line 384
    iget-boolean v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->closeReader:Z

    if-eqz v0, :cond_9

    .line 385
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    :cond_9
    return-void
.end method

.method public enterSubtree()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1258
    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->attrs:Lorg/eclipse/jgit/attributes/Attributes;

    .line 1259
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 1260
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v1, v1

    new-array v1, v1, [Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    const/4 v2, 0x0

    move v3, v2

    .line 1261
    :goto_c
    iget-object v4, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v5, v4

    if-lt v3, v5, :cond_1e

    .line 1275
    iget v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->depth:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->depth:I

    .line 1276
    iput-boolean v2, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->advance:Z

    .line 1277
    array-length v0, v4

    invoke-static {v1, v2, v4, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    .line 1262
    :cond_1e
    aget-object v4, v4, v3

    .line 1267
    iget-object v5, v4, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-ne v5, v0, :cond_4d

    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->eof()Z

    move-result v5

    if-nez v5, :cond_4d

    .line 1268
    sget-object v5, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    iget v6, v4, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->mode:I

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result v5

    if-nez v5, :cond_44

    .line 1269
    sget-object v5, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    iget v6, v4, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->mode:I

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result v5

    if-eqz v5, :cond_4d

    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->isWorkTree()Z

    move-result v5

    if-eqz v5, :cond_4d

    .line 1270
    :cond_44
    iget-object v5, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    iget-object v6, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v4, v5, v6}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->createSubtreeIterator(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/MutableObjectId;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v4

    goto :goto_51

    .line 1272
    :cond_4d
    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->createEmptyTreeIterator()Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;

    move-result-object v4

    .line 1273
    :goto_51
    aput-object v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_c
.end method

.method exitSubtree()V
    .registers 7

    .line 1327
    iget v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->depth:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->depth:I

    const/4 v0, 0x0

    move v1, v0

    .line 1328
    :goto_8
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v3, v2

    if-lt v1, v3, :cond_27

    .line 1332
    array-length v3, v2

    const/4 v1, 0x0

    :goto_f
    if-lt v0, v3, :cond_14

    .line 1338
    iput-object v1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    return-void

    .line 1332
    :cond_14
    aget-object v4, v2, v0

    .line 1333
    iget-object v5, v4, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-eq v5, v4, :cond_1b

    goto :goto_24

    :cond_1b
    if-eqz v1, :cond_23

    .line 1335
    invoke-virtual {v4, v1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathCompare(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    move-result v5

    if-gez v5, :cond_24

    :cond_23
    move-object v1, v4

    :cond_24
    :goto_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    .line 1329
    :cond_27
    aget-object v3, v2, v1

    iget-object v3, v3, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_8
.end method

.method public getAttributes()Lorg/eclipse/jgit/attributes/Attributes;
    .registers 4

    .line 559
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->attrs:Lorg/eclipse/jgit/attributes/Attributes;

    if-eqz v0, :cond_5

    return-object v0

    .line 562
    :cond_5
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->attributesNodeProvider:Lorg/eclipse/jgit/attributes/AttributesNodeProvider;

    if-eqz v0, :cond_26

    .line 573
    :try_start_9
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->attributesHandler:Lorg/eclipse/jgit/attributes/AttributesHandler;

    if-nez v0, :cond_14

    .line 574
    new-instance v0, Lorg/eclipse/jgit/attributes/AttributesHandler;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/attributes/AttributesHandler;-><init>(Lorg/eclipse/jgit/treewalk/TreeWalk;)V

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->attributesHandler:Lorg/eclipse/jgit/attributes/AttributesHandler;

    .line 576
    :cond_14
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->attributesHandler:Lorg/eclipse/jgit/attributes/AttributesHandler;

    invoke-virtual {v0}, Lorg/eclipse/jgit/attributes/AttributesHandler;->getAttributes()Lorg/eclipse/jgit/attributes/Attributes;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->attrs:Lorg/eclipse/jgit/attributes/Attributes;
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_1c} :catch_1d

    return-object v0

    :catch_1d
    move-exception v0

    .line 579
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    const-string v2, "Error while parsing attributes"

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 565
    :cond_26
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The tree walk should have one AttributesNodeProvider set in order to compute the git attributes."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getAttributesNodeProvider()Lorg/eclipse/jgit/attributes/AttributesNodeProvider;
    .registers 2

    .line 514
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->attributesNodeProvider:Lorg/eclipse/jgit/attributes/AttributesNodeProvider;

    return-object v0
.end method

.method public getDepth()I
    .registers 2

    .line 1210
    iget v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->depth:I

    return v0
.end method

.method public getEolStreamType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;
    .registers 4
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 598
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->attributesNodeProvider:Lorg/eclipse/jgit/attributes/AttributesNodeProvider;

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->config:Lorg/eclipse/jgit/lib/Config;

    if-nez v0, :cond_9

    goto :goto_1f

    :cond_9
    if-eqz p1, :cond_c

    goto :goto_e

    .line 601
    :cond_c
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->operationType:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    .line 602
    :goto_e
    sget-object v1, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Config;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getAttributes()Lorg/eclipse/jgit/attributes/Attributes;

    move-result-object v1

    .line 600
    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->detectStreamType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;Lorg/eclipse/jgit/attributes/Attributes;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object p1

    return-object p1

    :cond_1f
    :goto_1f
    const/4 p1, 0x0

    return-object p1
.end method

.method public getFileMode()Lorg/eclipse/jgit/lib/FileMode;
    .registers 2

    .line 921
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    iget v0, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->mode:I

    invoke-static {v0}, Lorg/eclipse/jgit/lib/FileMode;->fromBits(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v0

    return-object v0
.end method

.method public getFileMode(I)Lorg/eclipse/jgit/lib/FileMode;
    .registers 2

    .line 910
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawMode(I)I

    move-result p1

    invoke-static {p1}, Lorg/eclipse/jgit/lib/FileMode;->fromBits(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    return-object p1
.end method

.method public getFilter()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 2

    .line 395
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->filter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    return-object v0
.end method

.method public getFilterCommand(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1388
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getAttributes()Lorg/eclipse/jgit/attributes/Attributes;

    move-result-object v0

    const-string v1, "filter"

    .line 1390
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/attributes/Attributes;->get(Ljava/lang/String;)Lorg/eclipse/jgit/attributes/Attribute;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    return-object v1

    .line 1394
    :cond_e
    invoke-virtual {v0}, Lorg/eclipse/jgit/attributes/Attribute;->getValue()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_15

    return-object v1

    .line 1399
    :cond_15
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFilterCommandDefinition(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1c

    return-object v1

    .line 1406
    :cond_1c
    sget-object v0, Lorg/eclipse/jgit/util/QuotedString;->BOURNE:Lorg/eclipse/jgit/util/QuotedString$BourneStyle;

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/QuotedString$BourneStyle;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1405
    invoke-static {v0}, Ljava/util/regex/Matcher;->quoteReplacement(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "%f"

    .line 1404
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getNameString()Ljava/lang/String;
    .registers 5

    .line 1015
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 1016
    iget v1, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathOffset:I

    .line 1017
    iget v2, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    .line 1018
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    iget-object v0, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    invoke-static {v3, v0, v1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getObjectId(I)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4

    .line 945
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    aget-object p1, v0, p1

    .line 946
    iget-object v0, p1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-ne v0, v1, :cond_f

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    goto :goto_13

    .line 947
    :cond_f
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    :goto_13
    return-object p1
.end method

.method public getObjectId(Lorg/eclipse/jgit/lib/MutableObjectId;I)V
    .registers 5

    .line 967
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    aget-object p2, v0, p2

    .line 968
    iget-object v0, p2, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-ne v0, v1, :cond_e

    .line 969
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->getEntryObjectId(Lorg/eclipse/jgit/lib/MutableObjectId;)V

    goto :goto_11

    .line 971
    :cond_e
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/MutableObjectId;->clear()V

    :goto_11
    return-void
.end method

.method public getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;
    .registers 2

    .line 359
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    return-object v0
.end method

.method public getOperationType()Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;
    .registers 2

    .line 369
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->operationType:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    return-object v0
.end method

.method public getPathLength()I
    .registers 2

    .line 1058
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    iget v0, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    return v0
.end method

.method public getPathString()Ljava/lang/String;
    .registers 2

    .line 1034
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    invoke-static {v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->pathOf(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRawMode(I)I
    .registers 4

    .line 894
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    aget-object p1, v0, p1

    .line 895
    iget-object v0, p1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-ne v0, v1, :cond_d

    iget p1, p1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->mode:I

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    return p1
.end method

.method public getRawPath()[B
    .registers 5

    .line 1045
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 1046
    iget v1, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    .line 1047
    new-array v2, v1, [B

    .line 1048
    iget-object v0, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

.method public getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;",
            ">(I",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 875
    iget-object p2, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    aget-object p1, p2, p1

    .line 876
    iget-object p2, p1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-ne p2, v0, :cond_b

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    return-object p1
.end method

.method public getTree(Ljava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 1367
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-lt v2, v1, :cond_8

    const/4 p1, 0x0

    return-object p1

    :cond_8
    aget-object v3, v0, v2

    .line 1368
    invoke-virtual {p1, v3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17

    .line 1369
    invoke-virtual {p1, v3}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    return-object p1

    :cond_17
    add-int/lit8 v2, v2, 0x1

    goto :goto_4
.end method

.method public getTreeCount()I
    .registers 2

    .line 770
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v0, v0

    return v0
.end method

.method public idEqual(II)Z
    .registers 6

    .line 986
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 987
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    aget-object p1, v1, p1

    .line 988
    aget-object p2, v1, p2

    .line 989
    iget-object v1, p1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-eq v1, v0, :cond_12

    iget-object v1, p2, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-eq v1, v0, :cond_12

    const/4 p1, 0x1

    return p1

    .line 996
    :cond_12
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->hasId()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2d

    invoke-virtual {p2}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->hasId()Z

    move-result v1

    if-nez v1, :cond_20

    goto :goto_2d

    .line 998
    :cond_20
    iget-object v1, p1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-ne v1, v0, :cond_2d

    iget-object v1, p2, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-ne v1, v0, :cond_2d

    .line 999
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->idEqual(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result p1

    return p1

    :cond_2d
    :goto_2d
    return v2
.end method

.method public isPathMatch([BI)I
    .registers 11

    .line 1084
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 1085
    iget-object v1, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    .line 1086
    iget v2, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    const/4 v3, 0x0

    move v4, v3

    :goto_8
    const/4 v5, 0x1

    if-ge v4, v2, :cond_1d

    if-lt v4, p2, :cond_e

    goto :goto_1d

    .line 1090
    :cond_e
    aget-byte v6, v1, v4

    and-int/lit16 v6, v6, 0xff

    aget-byte v7, p1, v4

    and-int/lit16 v7, v7, 0xff

    sub-int/2addr v6, v7

    if-eqz v6, :cond_1a

    return v5

    :cond_1a
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_1d
    :goto_1d
    const/16 v6, 0x2f

    if-ge v4, v2, :cond_28

    .line 1101
    aget-byte p1, v1, v4

    if-ne p1, v6, :cond_26

    goto :goto_27

    :cond_26
    move v3, v5

    :goto_27
    return v3

    :cond_28
    if-ge v4, p2, :cond_3a

    .line 1108
    aget-byte p1, p1, v4

    if-ne p1, v6, :cond_39

    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    iget p2, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->mode:I

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result p1

    if-eqz p1, :cond_39

    const/4 v5, -0x1

    :cond_39
    return v5

    :cond_3a
    return v3
.end method

.method public isPathPrefix([BI)I
    .registers 10

    .line 1137
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 1138
    iget-object v1, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    .line 1139
    iget v2, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    const/4 v3, 0x0

    move v4, v3

    :goto_8
    if-ge v4, v2, :cond_1c

    if-lt v4, p2, :cond_d

    goto :goto_1c

    .line 1143
    :cond_d
    aget-byte v5, v1, v4

    and-int/lit16 v5, v5, 0xff

    aget-byte v6, p1, v4

    and-int/lit16 v6, v6, 0xff

    sub-int/2addr v5, v6

    if-eqz v5, :cond_19

    return v5

    :cond_19
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_1c
    :goto_1c
    const/4 v5, -0x1

    const/16 v6, 0x2f

    if-ge v4, v2, :cond_28

    .line 1153
    aget-byte p1, v1, v4

    if-ne p1, v6, :cond_26

    goto :goto_27

    :cond_26
    move v3, v5

    :goto_27
    return v3

    :cond_28
    if-ge v4, p2, :cond_3a

    .line 1161
    aget-byte p1, p1, v4

    if-ne p1, v6, :cond_39

    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    iget p2, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->mode:I

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result p1

    if-eqz p1, :cond_39

    goto :goto_3a

    :cond_39
    move v3, v5

    :cond_3a
    :goto_3a
    return v3
.end method

.method public isPathSuffix([BI)Z
    .registers 10

    .line 1187
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 1188
    iget-object v1, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->path:[B

    .line 1189
    iget v0, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathLen:I

    const/4 v2, 0x1

    move v3, v2

    :goto_8
    if-le v3, p2, :cond_b

    return v2

    :cond_b
    const/4 v4, 0x0

    if-le v3, v0, :cond_f

    return v4

    :cond_f
    sub-int v5, v0, v3

    .line 1196
    aget-byte v5, v1, v5

    sub-int v6, p2, v3

    aget-byte v6, p1, v6

    if-eq v5, v6, :cond_1a

    return v4

    :cond_1a
    add-int/lit8 v3, v3, 0x1

    goto :goto_8
.end method

.method public isPostChildren()Z
    .registers 2

    .line 1234
    iget-boolean v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->postChildren:Z

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->isSubtree()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public isPostOrderTraversal()Z
    .registers 2

    .line 468
    iget-boolean v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->postOrderTraversal:Z

    return v0
.end method

.method public isRecursive()Z
    .registers 2

    .line 433
    iget-boolean v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->recursive:Z

    return v0
.end method

.method public isSubtree()Z
    .registers 3

    .line 1223
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    iget v1, v1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->mode:I

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result v0

    return v0
.end method

.method min()Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 1283
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 1284
    :goto_5
    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->eof()Z

    move-result v2

    if-eqz v2, :cond_16

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v3, v2

    if-lt v1, v3, :cond_13

    goto :goto_16

    .line 1285
    :cond_13
    aget-object v0, v2, v1

    goto :goto_5

    .line 1286
    :cond_16
    :goto_16
    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->eof()Z

    move-result v2

    if-eqz v2, :cond_1d

    return-object v0

    .line 1289
    :cond_1d
    iput-object v0, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    :cond_1f
    :goto_1f
    add-int/lit8 v1, v1, 0x1

    .line 1290
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v3, v2

    if-lt v1, v3, :cond_27

    return-object v0

    .line 1291
    :cond_27
    aget-object v2, v2, v1

    .line 1292
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->eof()Z

    move-result v3

    if-eqz v3, :cond_30

    goto :goto_1f

    .line 1294
    :cond_30
    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathCompare(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    move-result v3

    if-gez v3, :cond_3a

    .line 1296
    iput-object v2, v2, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-object v0, v2

    goto :goto_1f

    :cond_3a
    if-nez v3, :cond_1f

    .line 1299
    iput-object v0, v2, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    goto :goto_1f
.end method

.method public next()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 796
    :try_start_1
    iget-boolean v1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->advance:Z

    if-eqz v1, :cond_c

    .line 797
    iput-boolean v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->advance:Z

    .line 798
    iput-boolean v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->postChildren:Z

    .line 799
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->popEntriesEqual()V

    :cond_c
    :goto_c
    const/4 v1, 0x0

    .line 803
    iput-object v1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->attrs:Lorg/eclipse/jgit/attributes/Attributes;

    .line 804
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->min()Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v1

    .line 805
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->eof()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2f

    .line 806
    iget v1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->depth:I

    if-lez v1, :cond_2e

    .line 807
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->exitSubtree()V

    .line 808
    iget-boolean v1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->postOrderTraversal:Z

    if-eqz v1, :cond_2a

    .line 809
    iput-boolean v3, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->advance:Z

    .line 810
    iput-boolean v3, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->postChildren:Z

    return v3

    .line 813
    :cond_2a
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->popEntriesEqual()V

    goto :goto_c

    :cond_2e
    return v0

    .line 819
    :cond_2f
    iput-object v1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 820
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->filter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v2, p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->matchFilter(Lorg/eclipse/jgit/treewalk/TreeWalk;)I

    move-result v2

    if-ne v2, v3, :cond_3d

    .line 821
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->skipEntriesEqual()V

    goto :goto_c

    .line 825
    :cond_3d
    iget-boolean v2, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->recursive:Z

    if-eqz v2, :cond_4f

    sget-object v2, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    iget v1, v1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->mode:I

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result v1

    if-eqz v1, :cond_4f

    .line 826
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->enterSubtree()V

    goto :goto_c

    .line 830
    :cond_4f
    iput-boolean v3, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->advance:Z
    :try_end_51
    .catch Lorg/eclipse/jgit/errors/StopWalkException; {:try_start_1 .. :try_end_51} :catch_52

    return v3

    .line 834
    :catch_52
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->stopWalk()V

    return v0
.end method

.method popEntriesEqual()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 1307
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 1308
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_6
    if-lt v3, v2, :cond_9

    return-void

    :cond_9
    aget-object v4, v1, v3

    .line 1309
    iget-object v5, v4, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-ne v5, v0, :cond_16

    const/4 v5, 0x1

    .line 1310
    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->next(I)V

    const/4 v5, 0x0

    .line 1311
    iput-object v5, v4, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    :cond_16
    add-int/lit8 v3, v3, 0x1

    goto :goto_6
.end method

.method public reset()V
    .registers 2

    const/4 v0, 0x0

    .line 609
    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->attrs:Lorg/eclipse/jgit/attributes/Attributes;

    .line 610
    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->attributesHandler:Lorg/eclipse/jgit/attributes/AttributesHandler;

    .line 611
    sget-object v0, Lorg/eclipse/jgit/treewalk/TreeWalk;->NO_TREES:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    const/4 v0, 0x0

    .line 612
    iput-boolean v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->advance:Z

    .line 613
    iput v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->depth:I

    return-void
.end method

.method public reset(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 636
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v4, :cond_2f

    .line 637
    aget-object v0, v0, v3

    .line 638
    :goto_a
    iget-object v1, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-nez v1, :cond_2c

    .line 640
    instance-of v1, v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    if-eqz v1, :cond_23

    .line 641
    iput-object v2, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 642
    iput v3, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matchShift:I

    .line 643
    move-object v1, v0

    check-cast v1, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    iget-object v4, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v1, v4, p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->reset(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 644
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    aput-object v0, p1, v3

    goto :goto_39

    .line 646
    :cond_23
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->parserFor(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    move-result-object p1

    aput-object p1, v0, v3

    goto :goto_39

    .line 639
    :cond_2c
    iget-object v0, v0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    goto :goto_a

    :cond_2f
    new-array v0, v4, [Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 649
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->parserFor(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    move-result-object p1

    aput-object p1, v0, v3

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 652
    :goto_39
    iput-boolean v3, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->advance:Z

    .line 653
    iput v3, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->depth:I

    .line 654
    iput-object v2, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->attrs:Lorg/eclipse/jgit/attributes/Attributes;

    return-void
.end method

.method public varargs reset([Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 677
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v1, v0

    .line 678
    array-length v2, p1

    if-ne v2, v1, :cond_7

    goto :goto_9

    .line 680
    :cond_7
    new-array v0, v2, [Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    :goto_9
    const/4 v3, 0x0

    move v4, v3

    :goto_b
    const/4 v5, 0x0

    if-lt v4, v2, :cond_17

    .line 701
    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 702
    iput-boolean v3, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->advance:Z

    .line 703
    iput v3, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->depth:I

    .line 704
    iput-object v5, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->attrs:Lorg/eclipse/jgit/attributes/Attributes;

    return-void

    :cond_17
    if-ge v4, v1, :cond_3d

    .line 685
    iget-object v6, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    aget-object v6, v6, v4

    .line 686
    :goto_1d
    iget-object v7, v6, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-nez v7, :cond_3a

    .line 688
    instance-of v7, v6, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    if-eqz v7, :cond_3d

    iget v7, v6, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathOffset:I

    if-nez v7, :cond_3d

    .line 689
    iput-object v5, v6, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 690
    iput v3, v6, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matchShift:I

    .line 691
    move-object v5, v6

    check-cast v5, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    iget-object v7, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    aget-object v8, p1, v4

    invoke-virtual {v5, v7, v8}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->reset(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 692
    aput-object v6, v0, v4

    goto :goto_45

    .line 687
    :cond_3a
    iget-object v6, v6, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    goto :goto_1d

    .line 697
    :cond_3d
    aget-object v5, p1, v4

    invoke-direct {p0, v5}, Lorg/eclipse/jgit/treewalk/TreeWalk;->parserFor(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    move-result-object v5

    .line 698
    aput-object v5, v0, v4

    :goto_45
    add-int/lit8 v4, v4, 0x1

    goto :goto_b
.end method

.method public setAttributesNodeProvider(Lorg/eclipse/jgit/attributes/AttributesNodeProvider;)V
    .registers 2

    .line 503
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->attributesNodeProvider:Lorg/eclipse/jgit/attributes/AttributesNodeProvider;

    return-void
.end method

.method public setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V
    .registers 2

    if-eqz p1, :cond_3

    goto :goto_5

    .line 421
    :cond_3
    sget-object p1, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ALL:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    :goto_5
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->filter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    return-void
.end method

.method public setOperationType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)V
    .registers 2

    .line 114
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->operationType:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    return-void
.end method

.method public setPostOrderTraversal(Z)V
    .registers 2

    .line 479
    iput-boolean p1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->postOrderTraversal:Z

    return-void
.end method

.method public setRecursive(Z)V
    .registers 2

    .line 449
    iput-boolean p1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->recursive:Z

    return-void
.end method

.method skipEntriesEqual()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 1317
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 1318
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_6
    if-lt v3, v2, :cond_9

    return-void

    :cond_9
    aget-object v4, v1, v3

    .line 1319
    iget-object v5, v4, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-ne v5, v0, :cond_15

    .line 1320
    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->skip()V

    const/4 v5, 0x0

    .line 1321
    iput-object v5, v4, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    :cond_15
    add-int/lit8 v3, v3, 0x1

    goto :goto_6
.end method

.method stopWalk()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 852
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/TreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-lt v2, v1, :cond_7

    return-void

    :cond_7
    aget-object v3, v0, v2

    .line 853
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->stopWalk()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4
.end method

###### Class org.eclipse.jgit.treewalk.TreeWalk.OperationType (org.eclipse.jgit.treewalk.TreeWalk$OperationType)
.class public final enum Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;
.super Ljava/lang/Enum;
.source "TreeWalk.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/treewalk/TreeWalk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "OperationType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CHECKIN_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

.field public static final enum CHECKOUT_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 82
    new-instance v0, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    const-string v1, "CHECKOUT_OP"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;-><init>(Ljava/lang/String;I)V

    .line 86
    sput-object v0, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKOUT_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    .line 88
    new-instance v1, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    const-string v3, "CHECKIN_OP"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;-><init>(Ljava/lang/String;I)V

    .line 91
    sput-object v1, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKIN_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 81
    sput-object v3, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->ENUM$VALUES:[Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 81
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->ENUM$VALUES:[Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
