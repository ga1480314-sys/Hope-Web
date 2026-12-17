###### Class org.eclipse.jgit.api.ArchiveCommand (org.eclipse.jgit.api.ArchiveCommand)
.class public Lorg/eclipse/jgit/api/ArchiveCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "ArchiveCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/ArchiveCommand$Format;,
        Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;,
        Lorg/eclipse/jgit/api/ArchiveCommand$UnsupportedFormatException;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Ljava/io/OutputStream;",
        ">;"
    }
.end annotation


# static fields
.field private static final formats:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private format:Ljava/lang/String;

.field private formatOptions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private out:Ljava/io/OutputStream;

.field private paths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private prefix:Ljava/lang/String;

.field private suffix:Ljava/lang/String;

.field private tree:Lorg/eclipse/jgit/lib/ObjectId;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 205
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 204
    sput-object v0, Lorg/eclipse/jgit/api/ArchiveCommand;->formats:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 335
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 322
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/ArchiveCommand;->formatOptions:Ljava/util/Map;

    .line 323
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/ArchiveCommand;->paths:Ljava/util/List;

    const/4 p1, 0x0

    .line 336
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/api/ArchiveCommand;->setCallable(Z)V

    return-void
.end method

.method private static formatBySuffix(Ljava/lang/String;)Lorg/eclipse/jgit/api/ArchiveCommand$Format;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/eclipse/jgit/api/ArchiveCommand$Format<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/ArchiveCommand$UnsupportedFormatException;
        }
    .end annotation

    if-eqz p0, :cond_37

    .line 302
    sget-object v0, Lorg/eclipse/jgit/api/ArchiveCommand;->formats:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_13

    goto :goto_37

    :cond_13
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;

    .line 303
    iget-object v1, v1, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;->format:Lorg/eclipse/jgit/api/ArchiveCommand$Format;

    .line 304
    invoke-interface {v1}, Lorg/eclipse/jgit/api/ArchiveCommand$Format;->suffixes()Ljava/lang/Iterable;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_23
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_2a

    goto :goto_c

    :cond_2a
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 305
    invoke-virtual {p0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_23

    return-object v1

    :cond_37
    :goto_37
    const-string p0, "tar"

    .line 308
    invoke-static {p0}, Lorg/eclipse/jgit/api/ArchiveCommand;->lookupFormat(Ljava/lang/String;)Lorg/eclipse/jgit/api/ArchiveCommand$Format;

    move-result-object p0

    return-object p0
.end method

.method private getTree(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevTree;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;
        }
    .end annotation

    .line 515
    instance-of v0, p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v0, :cond_b

    .line 516
    check-cast p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p1

    goto :goto_11

    .line 517
    :cond_b
    instance-of v0, p1, Lorg/eclipse/jgit/revwalk/RevTree;

    if-eqz v0, :cond_12

    .line 521
    check-cast p1, Lorg/eclipse/jgit/revwalk/RevTree;

    :goto_11
    return-object p1

    .line 518
    :cond_12
    new-instance p1, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;

    iget-object v0, p0, Lorg/eclipse/jgit/api/ArchiveCommand;->tree:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    const-string v1, "tree"

    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw p1
.end method

.method private static lookupFormat(Ljava/lang/String;)Lorg/eclipse/jgit/api/ArchiveCommand$Format;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/eclipse/jgit/api/ArchiveCommand$Format<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/ArchiveCommand$UnsupportedFormatException;
        }
    .end annotation

    .line 312
    sget-object v0, Lorg/eclipse/jgit/api/ArchiveCommand;->formats:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;

    if-eqz v0, :cond_d

    .line 315
    iget-object p0, v0, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;->format:Lorg/eclipse/jgit/api/ArchiveCommand$Format;

    return-object p0

    .line 314
    :cond_d
    new-instance v0, Lorg/eclipse/jgit/api/ArchiveCommand$UnsupportedFormatException;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/api/ArchiveCommand$UnsupportedFormatException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static registerFormat(Ljava/lang/String;Lorg/eclipse/jgit/api/ArchiveCommand$Format;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/api/ArchiveCommand$Format<",
            "*>;)V"
        }
    .end annotation

    .line 254
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 258
    :cond_3
    sget-object v0, Lorg/eclipse/jgit/api/ArchiveCommand;->formats:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;

    const/4 v2, 0x1

    if-nez v1, :cond_14

    .line 260
    new-instance v3, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;

    invoke-direct {v3, p1, v2}, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;-><init>(Lorg/eclipse/jgit/api/ArchiveCommand$Format;I)V

    goto :goto_26

    .line 263
    :cond_14
    iget-object v3, v1, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;->format:Lorg/eclipse/jgit/api/ArchiveCommand$Format;

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2d

    .line 267
    new-instance v3, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;

    iget-object v4, v1, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;->format:Lorg/eclipse/jgit/api/ArchiveCommand$Format;

    iget v5, v1, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;->refcnt:I

    add-int/2addr v5, v2

    invoke-direct {v3, v4, v5}, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;-><init>(Lorg/eclipse/jgit/api/ArchiveCommand$Format;I)V

    .line 268
    :goto_26
    invoke-static {v0, p0, v1, v3}, Lorg/eclipse/jgit/api/ArchiveCommand;->replace(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    .line 264
    :cond_2d
    new-instance p1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 265
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->archiveFormatAlreadyRegistered:Ljava/lang/String;

    new-array v1, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    .line 264
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static replace(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Map<",
            "TK;TV;>;TK;TV;TV;)Z"
        }
    .end annotation

    const/4 v0, 0x1

    if-nez p2, :cond_6

    if-nez p3, :cond_6

    return v0

    :cond_6
    if-nez p2, :cond_11

    .line 223
    invoke-interface {p0, p1, p3}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_f

    return v0

    :cond_f
    const/4 p0, 0x0

    return p0

    :cond_11
    if-nez p3, :cond_18

    .line 225
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 227
    :cond_18
    invoke-interface {p0, p1, p2, p3}, Ljava/util/Map;->replace(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static unregisterFormat(Ljava/lang/String;)V
    .registers 7

    .line 286
    :cond_0
    sget-object v0, Lorg/eclipse/jgit/api/ArchiveCommand;->formats:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;

    const/4 v2, 0x1

    if-eqz v1, :cond_23

    .line 291
    iget v3, v1, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;->refcnt:I

    if-ne v3, v2, :cond_11

    const/4 v2, 0x0

    goto :goto_1c

    .line 295
    :cond_11
    new-instance v3, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;

    iget-object v4, v1, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;->format:Lorg/eclipse/jgit/api/ArchiveCommand$Format;

    iget v5, v1, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;->refcnt:I

    sub-int/2addr v5, v2

    invoke-direct {v3, v4, v5}, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;-><init>(Lorg/eclipse/jgit/api/ArchiveCommand$Format;I)V

    move-object v2, v3

    .line 296
    :goto_1c
    invoke-static {v0, p0, v1, v2}, Lorg/eclipse/jgit/api/ArchiveCommand;->replace(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 288
    :cond_23
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 289
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->archiveFormatAlreadyAbsent:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    .line 288
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private writeArchive(Lorg/eclipse/jgit/api/ArchiveCommand$Format;)Ljava/io/OutputStream;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/io/Closeable;",
            ">(",
            "Lorg/eclipse/jgit/api/ArchiveCommand$Format<",
            "TT;>;)",
            "Ljava/io/OutputStream;"
        }
    .end annotation

    move-object/from16 v1, p0

    const-string v0, "/"

    const/4 v2, 0x0

    .line 341
    :try_start_5
    new-instance v3, Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v4, v1, Lorg/eclipse/jgit/api/ArchiveCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_104

    .line 342
    :try_start_c
    new-instance v4, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    :try_end_15
    .catchall {:try_start_c .. :try_end_15} :catchall_f6

    .line 343
    :try_start_15
    iget-object v5, v1, Lorg/eclipse/jgit/api/ArchiveCommand;->out:Ljava/io/OutputStream;

    .line 344
    iget-object v6, v1, Lorg/eclipse/jgit/api/ArchiveCommand;->formatOptions:Ljava/util/Map;

    move-object/from16 v13, p1

    .line 343
    invoke-interface {v13, v5, v6}, Lorg/eclipse/jgit/api/ArchiveCommand$Format;->createArchiveOutputStream(Ljava/io/OutputStream;Ljava/util/Map;)Ljava/io/Closeable;

    move-result-object v5
    :try_end_1f
    .catchall {:try_start_15 .. :try_end_1f} :catchall_e8

    .line 345
    :try_start_1f
    iget-object v6, v1, Lorg/eclipse/jgit/api/ArchiveCommand;->prefix:Ljava/lang/String;

    if-nez v6, :cond_25

    const-string v6, ""

    .line 346
    :cond_25
    new-instance v14, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v14}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    .line 347
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v15

    .line 349
    iget-object v7, v1, Lorg/eclipse/jgit/api/ArchiveCommand;->tree:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v4, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v7

    invoke-virtual {v4, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v12

    .line 350
    invoke-direct {v1, v12}, Lorg/eclipse/jgit/api/ArchiveCommand;->getTree(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v7

    invoke-virtual {v3, v7}, Lorg/eclipse/jgit/treewalk/TreeWalk;->reset(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 351
    iget-object v7, v1, Lorg/eclipse/jgit/api/ArchiveCommand;->paths:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_50

    .line 352
    iget-object v7, v1, Lorg/eclipse/jgit/api/ArchiveCommand;->paths:Ljava/util/List;

    invoke-static {v7}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;->createFromStrings(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v7

    invoke-virtual {v3, v7}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 356
    :cond_50
    invoke-virtual {v6, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6c

    const-string v7, "[/]+$"

    .line 357
    invoke-virtual {v6, v7, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 358
    sget-object v11, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    const/16 v16, 0x0

    move-object/from16 v7, p1

    move-object v8, v5

    move-object v9, v12

    move-object/from16 v17, v12

    move-object/from16 v12, v16

    .line 357
    invoke-interface/range {v7 .. v12}, Lorg/eclipse/jgit/api/ArchiveCommand$Format;->putEntry(Ljava/io/Closeable;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectLoader;)V

    goto :goto_6e

    :cond_6c
    move-object/from16 v17, v12

    .line 361
    :goto_6e
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v7

    if-nez v7, :cond_87

    .line 381
    iget-object v0, v1, Lorg/eclipse/jgit/api/ArchiveCommand;->out:Ljava/io/OutputStream;
    :try_end_76
    .catchall {:try_start_1f .. :try_end_76} :catchall_e0

    if-eqz v5, :cond_7b

    .line 382
    :try_start_78
    invoke-interface {v5}, Ljava/io/Closeable;->close()V
    :try_end_7b
    .catchall {:try_start_78 .. :try_end_7b} :catchall_e8

    :cond_7b
    :try_start_7b
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_7e
    .catchall {:try_start_7b .. :try_end_7e} :catchall_f6

    :try_start_7e
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_81
    .catchall {:try_start_7e .. :try_end_81} :catchall_104

    .line 383
    :try_start_81
    iget-object v2, v1, Lorg/eclipse/jgit/api/ArchiveCommand;->out:Ljava/io/OutputStream;

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_86
    .catch Ljava/io/IOException; {:try_start_81 .. :try_end_86} :catch_116

    return-object v0

    .line 362
    :cond_87
    :try_start_87
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v7, 0x0

    .line 363
    invoke-virtual {v3, v7}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFileMode(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v8

    .line 365
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->isSubtree()Z

    move-result v9

    if-eqz v9, :cond_aa

    .line 366
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->enterSubtree()V

    .line 368
    :cond_aa
    sget-object v9, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v8, v9, :cond_b0

    .line 371
    sget-object v8, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    :cond_b0
    move-object v11, v8

    .line 374
    sget-object v8, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v11, v8, :cond_d0

    .line 375
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x0

    move-object/from16 v7, p1

    move-object v8, v5

    move-object/from16 v9, v17

    invoke-interface/range {v7 .. v12}, Lorg/eclipse/jgit/api/ArchiveCommand$Format;->putEntry(Ljava/io/Closeable;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectLoader;)V

    goto :goto_6e

    .line 378
    :cond_d0
    invoke-virtual {v3, v14, v7}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectId(Lorg/eclipse/jgit/lib/MutableObjectId;I)V

    .line 379
    invoke-virtual {v15, v14}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v12

    move-object/from16 v7, p1

    move-object v8, v5

    move-object/from16 v9, v17

    invoke-interface/range {v7 .. v12}, Lorg/eclipse/jgit/api/ArchiveCommand$Format;->putEntry(Ljava/io/Closeable;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectLoader;)V
    :try_end_df
    .catchall {:try_start_87 .. :try_end_df} :catchall_e0

    goto :goto_6e

    :catchall_e0
    move-exception v0

    move-object v2, v0

    if-eqz v5, :cond_e7

    .line 382
    :try_start_e4
    invoke-interface {v5}, Ljava/io/Closeable;->close()V

    :cond_e7
    throw v2
    :try_end_e8
    .catchall {:try_start_e4 .. :try_end_e8} :catchall_e8

    :catchall_e8
    move-exception v0

    if-eqz v2, :cond_f1

    if-eq v2, v0, :cond_f2

    :try_start_ed
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_f2

    :cond_f1
    move-object v2, v0

    :cond_f2
    :goto_f2
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v2
    :try_end_f6
    .catchall {:try_start_ed .. :try_end_f6} :catchall_f6

    :catchall_f6
    move-exception v0

    if-eqz v2, :cond_ff

    if-eq v2, v0, :cond_100

    :try_start_fb
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_100

    :cond_ff
    move-object v2, v0

    :cond_100
    :goto_100
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    throw v2
    :try_end_104
    .catchall {:try_start_fb .. :try_end_104} :catchall_104

    :catchall_104
    move-exception v0

    if-eqz v2, :cond_10d

    if-eq v2, v0, :cond_10e

    :try_start_109
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_10e

    :cond_10d
    move-object v2, v0

    :cond_10e
    :goto_10e
    throw v2
    :try_end_10f
    .catchall {:try_start_109 .. :try_end_10f} :catchall_10f

    :catchall_10f
    move-exception v0

    .line 383
    :try_start_110
    iget-object v2, v1, Lorg/eclipse/jgit/api/ArchiveCommand;->out:Ljava/io/OutputStream;

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 384
    throw v0
    :try_end_116
    .catch Ljava/io/IOException; {:try_start_110 .. :try_end_116} :catch_116

    :catch_116
    move-exception v0

    .line 387
    new-instance v2, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 388
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfArchiveCommand:Ljava/lang/String;

    .line 387
    invoke-direct {v2, v3, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method


# virtual methods
.method public call()Ljava/io/OutputStream;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 395
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ArchiveCommand;->checkCallable()V

    .line 398
    iget-object v0, p0, Lorg/eclipse/jgit/api/ArchiveCommand;->format:Ljava/lang/String;

    if-nez v0, :cond_e

    .line 399
    iget-object v0, p0, Lorg/eclipse/jgit/api/ArchiveCommand;->suffix:Ljava/lang/String;

    invoke-static {v0}, Lorg/eclipse/jgit/api/ArchiveCommand;->formatBySuffix(Ljava/lang/String;)Lorg/eclipse/jgit/api/ArchiveCommand$Format;

    move-result-object v0

    goto :goto_12

    .line 401
    :cond_e
    invoke-static {v0}, Lorg/eclipse/jgit/api/ArchiveCommand;->lookupFormat(Ljava/lang/String;)Lorg/eclipse/jgit/api/ArchiveCommand$Format;

    move-result-object v0

    .line 402
    :goto_12
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/api/ArchiveCommand;->writeArchive(Lorg/eclipse/jgit/api/ArchiveCommand$Format;)Ljava/io/OutputStream;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ArchiveCommand;->call()Ljava/io/OutputStream;

    move-result-object v0

    return-object v0
.end method

.method public setFilename(Ljava/lang/String;)Lorg/eclipse/jgit/api/ArchiveCommand;
    .registers 4

    const/16 v0, 0x2f

    .line 445
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    const/16 v1, 0x2e

    .line 446
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_16

    const-string p1, ""

    .line 449
    iput-object p1, p0, Lorg/eclipse/jgit/api/ArchiveCommand;->suffix:Ljava/lang/String;

    goto :goto_1c

    .line 451
    :cond_16
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/ArchiveCommand;->suffix:Ljava/lang/String;

    :goto_1c
    return-object p0
.end method

.method public setFormat(Ljava/lang/String;)Lorg/eclipse/jgit/api/ArchiveCommand;
    .registers 2

    .line 476
    iput-object p1, p0, Lorg/eclipse/jgit/api/ArchiveCommand;->format:Ljava/lang/String;

    return-object p0
.end method

.method public setFormatOptions(Ljava/util/Map;)Lorg/eclipse/jgit/api/ArchiveCommand;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lorg/eclipse/jgit/api/ArchiveCommand;"
        }
    .end annotation

    .line 489
    iput-object p1, p0, Lorg/eclipse/jgit/api/ArchiveCommand;->formatOptions:Ljava/util/Map;

    return-object p0
.end method

.method public setOutputStream(Ljava/io/OutputStream;)Lorg/eclipse/jgit/api/ArchiveCommand;
    .registers 2

    .line 463
    iput-object p1, p0, Lorg/eclipse/jgit/api/ArchiveCommand;->out:Ljava/io/OutputStream;

    return-object p0
.end method

.method public varargs setPaths([Ljava/lang/String;)Lorg/eclipse/jgit/api/ArchiveCommand;
    .registers 2

    .line 508
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/ArchiveCommand;->paths:Ljava/util/List;

    return-object p0
.end method

.method public setPrefix(Ljava/lang/String;)Lorg/eclipse/jgit/api/ArchiveCommand;
    .registers 2

    .line 431
    iput-object p1, p0, Lorg/eclipse/jgit/api/ArchiveCommand;->prefix:Ljava/lang/String;

    return-object p0
.end method

.method public setTree(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/api/ArchiveCommand;
    .registers 2

    if-eqz p1, :cond_9

    .line 416
    iput-object p1, p0, Lorg/eclipse/jgit/api/ArchiveCommand;->tree:Lorg/eclipse/jgit/lib/ObjectId;

    const/4 p1, 0x1

    .line 417
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/api/ArchiveCommand;->setCallable(Z)V

    return-object p0

    .line 414
    :cond_9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

###### Class org.eclipse.jgit.api.ArchiveCommand.Format (org.eclipse.jgit.api.ArchiveCommand$Format)
.class public interface abstract Lorg/eclipse/jgit/api/ArchiveCommand$Format;
.super Ljava/lang/Object;
.source "ArchiveCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/ArchiveCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Format"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Ljava/io/Closeable;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract createArchiveOutputStream(Ljava/io/OutputStream;)Ljava/io/Closeable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/OutputStream;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract createArchiveOutputStream(Ljava/io/OutputStream;Ljava/util/Map;)Ljava/io/Closeable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/OutputStream;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract putEntry(Ljava/io/Closeable;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;Lorg/eclipse/jgit/lib/FileMode;Lorg/eclipse/jgit/lib/ObjectLoader;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/FileMode;",
            "Lorg/eclipse/jgit/lib/ObjectLoader;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract suffixes()Ljava/lang/Iterable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.api.ArchiveCommand.FormatEntry (org.eclipse.jgit.api.ArchiveCommand$FormatEntry)
.class Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;
.super Ljava/lang/Object;
.source "ArchiveCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/ArchiveCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FormatEntry"
.end annotation


# instance fields
.field final format:Lorg/eclipse/jgit/api/ArchiveCommand$Format;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/api/ArchiveCommand$Format<",
            "*>;"
        }
    .end annotation
.end field

.field final refcnt:I


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/api/ArchiveCommand$Format;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/api/ArchiveCommand$Format<",
            "*>;I)V"
        }
    .end annotation

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 194
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 195
    iput-object p1, p0, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;->format:Lorg/eclipse/jgit/api/ArchiveCommand$Format;

    .line 196
    iput p2, p0, Lorg/eclipse/jgit/api/ArchiveCommand$FormatEntry;->refcnt:I

    return-void
.end method

###### Class org.eclipse.jgit.api.ArchiveCommand.UnsupportedFormatException (org.eclipse.jgit.api.ArchiveCommand$UnsupportedFormatException)
.class public Lorg/eclipse/jgit/api/ArchiveCommand$UnsupportedFormatException;
.super Lorg/eclipse/jgit/api/errors/GitAPIException;
.source "ArchiveCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/ArchiveCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UnsupportedFormatException"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final format:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 5

    .line 175
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unsupportedArchiveFormat:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;)V

    .line 176
    iput-object p1, p0, Lorg/eclipse/jgit/api/ArchiveCommand$UnsupportedFormatException;->format:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getFormat()Ljava/lang/String;
    .registers 2

    .line 183
    iget-object v0, p0, Lorg/eclipse/jgit/api/ArchiveCommand$UnsupportedFormatException;->format:Ljava/lang/String;

    return-object v0
.end method
