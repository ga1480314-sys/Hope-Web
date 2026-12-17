###### Class org.eclipse.jgit.api.NameRevCommand (org.eclipse.jgit.api.NameRevCommand)
.class public Lorg/eclipse/jgit/api/NameRevCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "NameRevCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Ljava/util/Map<",
        "Lorg/eclipse/jgit/lib/ObjectId;",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# static fields
.field private static final COMMIT_TIME_SLOP:I = 0x15180

.field private static final MERGE_COST:I = 0xffff


# instance fields
.field private mergeCost:I

.field private final prefixes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private refs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field private final revs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private final walk:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 4

    .line 92
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const v0, 0xffff

    .line 93
    iput v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->mergeCost:I

    .line 94
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->prefixes:Ljava/util/List;

    .line 95
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->revs:Ljava/util/List;

    .line 96
    new-instance v0, Lorg/eclipse/jgit/api/NameRevCommand$1;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/api/NameRevCommand$1;-><init>(Lorg/eclipse/jgit/api/NameRevCommand;Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-void
.end method

.method private addPrefix(Ljava/lang/String;Ljava/util/Map;Lorg/eclipse/jgit/revwalk/FIFORevQueue;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Ljava/lang/String;",
            ">;",
            "Lorg/eclipse/jgit/revwalk/FIFORevQueue;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 295
    iget-object v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefsByPrefix(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_15

    return-void

    :cond_15
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/Ref;

    .line 296
    invoke-direct {p0, v0, p2, p3}, Lorg/eclipse/jgit/api/NameRevCommand;->addRef(Lorg/eclipse/jgit/lib/Ref;Ljava/util/Map;Lorg/eclipse/jgit/revwalk/FIFORevQueue;)V

    goto :goto_e
.end method

.method private addPrefixes(Ljava/util/Map;Lorg/eclipse/jgit/revwalk/FIFORevQueue;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Ljava/lang/String;",
            ">;",
            "Lorg/eclipse/jgit/revwalk/FIFORevQueue;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 286
    iget-object v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->prefixes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1f

    .line 287
    iget-object v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->prefixes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_15

    goto :goto_28

    :cond_15
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 288
    invoke-direct {p0, v1, p1, p2}, Lorg/eclipse/jgit/api/NameRevCommand;->addPrefix(Ljava/lang/String;Ljava/util/Map;Lorg/eclipse/jgit/revwalk/FIFORevQueue;)V

    goto :goto_e

    .line 289
    :cond_1f
    iget-object v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->refs:Ljava/util/List;

    if-nez v0, :cond_28

    const-string v0, "refs/"

    .line 290
    invoke-direct {p0, v0, p1, p2}, Lorg/eclipse/jgit/api/NameRevCommand;->addPrefix(Ljava/lang/String;Ljava/util/Map;Lorg/eclipse/jgit/revwalk/FIFORevQueue;)V

    :cond_28
    :goto_28
    return-void
.end method

.method private addRef(Lorg/eclipse/jgit/lib/Ref;Ljava/util/Map;Lorg/eclipse/jgit/revwalk/FIFORevQueue;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Ref;",
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Ljava/lang/String;",
            ">;",
            "Lorg/eclipse/jgit/revwalk/FIFORevQueue;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 301
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 303
    :cond_7
    iget-object v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    .line 304
    :goto_11
    instance-of v1, v0, Lorg/eclipse/jgit/revwalk/RevTag;

    if-nez v1, :cond_3a

    .line 310
    instance-of v1, v0, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;

    if-eqz v1, :cond_2c

    .line 311
    check-cast v0, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;

    .line 312
    invoke-static {v0}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->access$2(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_28

    .line 313
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->access$4(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;Ljava/lang/String;)V

    .line 314
    :cond_28
    invoke-virtual {p3, v0}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    goto :goto_39

    .line 315
    :cond_2c
    invoke-interface {p2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_39

    .line 316
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_39
    :goto_39
    return-void

    .line 305
    :cond_3a
    move-object v1, v0

    check-cast v1, Lorg/eclipse/jgit/revwalk/RevTag;

    .line 306
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 307
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevTag;->getObject()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    .line 308
    iget-object v1, p0, Lorg/eclipse/jgit/api/NameRevCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_11
.end method

.method private compare(Ljava/lang/String;JLjava/lang/String;J)J
    .registers 8

    sub-long/2addr p2, p5

    const-wide/16 p5, 0x0

    cmp-long p5, p2, p5

    if-nez p5, :cond_3c

    .line 338
    iget-object p5, p0, Lorg/eclipse/jgit/api/NameRevCommand;->prefixes:Ljava/util/List;

    invoke-interface {p5}, Ljava/util/List;->isEmpty()Z

    move-result p5

    if-eqz p5, :cond_10

    goto :goto_3c

    :cond_10
    const/4 p2, -0x1

    const/4 p3, 0x0

    move p5, p3

    move p3, p2

    .line 342
    :goto_14
    iget-object p6, p0, Lorg/eclipse/jgit/api/NameRevCommand;->prefixes:Ljava/util/List;

    invoke-interface {p6}, Ljava/util/List;->size()I

    move-result p6

    if-lt p5, p6, :cond_1f

    sub-int/2addr p2, p3

    int-to-long p1, p2

    return-wide p1

    .line 343
    :cond_1f
    iget-object p6, p0, Lorg/eclipse/jgit/api/NameRevCommand;->prefixes:Ljava/util/List;

    invoke-interface {p6, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p6

    check-cast p6, Ljava/lang/String;

    if-gez p2, :cond_30

    .line 344
    invoke-virtual {p1, p6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_30

    move p2, p5

    :cond_30
    if-gez p3, :cond_39

    .line 346
    invoke-virtual {p4, p6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p6

    if-eqz p6, :cond_39

    move p3, p5

    :cond_39
    add-int/lit8 p5, p5, 0x1

    goto :goto_14

    :cond_3c
    :goto_3c
    return-wide p2
.end method

.method private minCommitTime()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 321
    iget-object v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->revs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const v1, 0x7fffffff

    :cond_9
    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_10

    return v1

    :cond_10
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/ObjectId;

    .line 322
    iget-object v3, p0, Lorg/eclipse/jgit/api/NameRevCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    .line 323
    :goto_1c
    instance-of v3, v2, Lorg/eclipse/jgit/revwalk/RevTag;

    if-nez v3, :cond_31

    .line 327
    instance-of v3, v2, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v3, :cond_9

    .line 328
    check-cast v2, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 329
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result v3

    if-ge v3, v1, :cond_9

    .line 330
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result v1

    goto :goto_9

    .line 324
    :cond_31
    check-cast v2, Lorg/eclipse/jgit/revwalk/RevTag;

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevTag;->getObject()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    .line 325
    iget-object v3, p0, Lorg/eclipse/jgit/api/NameRevCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_1c
.end method

.method private static simplify(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const-string v0, "refs/heads/"

    .line 355
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/16 v0, 0xb

    .line 356
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_f
    const-string v0, "refs/tags/"

    .line 357
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const/16 v0, 0xa

    .line 358
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1e
    const-string v0, "refs/"

    .line 359
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2b

    const/4 v0, 0x5

    .line 360
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_2b
    return-object p0
.end method


# virtual methods
.method public add(Ljava/lang/Iterable;)Lorg/eclipse/jgit/api/NameRevCommand;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)",
            "Lorg/eclipse/jgit/api/NameRevCommand;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/api/errors/JGitInternalException;
        }
    .end annotation

    .line 208
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b

    return-object p0

    :cond_b
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ObjectId;

    .line 209
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/NameRevCommand;->add(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/api/NameRevCommand;

    goto :goto_4
.end method

.method public add(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/api/NameRevCommand;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/api/errors/JGitInternalException;
        }
    .end annotation

    .line 180
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/NameRevCommand;->checkCallable()V

    .line 182
    :try_start_3
    iget-object v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;
    :try_end_8
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_3 .. :try_end_8} :catch_1d
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_8} :catch_12

    .line 188
    iget-object v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->revs:Ljava/util/List;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0

    :catch_12
    move-exception p1

    .line 186
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_1d
    move-exception p1

    .line 184
    throw p1
.end method

.method public addAnnotatedTags()Lorg/eclipse/jgit/api/NameRevCommand;
    .registers 5

    .line 244
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/NameRevCommand;->checkCallable()V

    .line 245
    iget-object v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->refs:Ljava/util/List;

    if-nez v0, :cond_e

    .line 246
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->refs:Ljava/util/List;

    .line 248
    :cond_e
    :try_start_e
    iget-object v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    const-string v1, "refs/tags/"

    .line 249
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefsByPrefix(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 248
    :cond_1e
    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_25

    return-object p0

    .line 249
    :cond_25
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    .line 250
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-eqz v2, :cond_1e

    .line 251
    iget-object v3, p0, Lorg/eclipse/jgit/api/NameRevCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    instance-of v2, v2, Lorg/eclipse/jgit/revwalk/RevTag;

    if-eqz v2, :cond_1e

    .line 252
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/api/NameRevCommand;->addRef(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/api/NameRevCommand;
    :try_end_3e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_3e} :catch_3f

    goto :goto_1e

    :catch_3f
    move-exception v0

    .line 255
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public addPrefix(Ljava/lang/String;)Lorg/eclipse/jgit/api/NameRevCommand;
    .registers 3

    .line 225
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/NameRevCommand;->checkCallable()V

    .line 226
    iget-object v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->prefixes:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addRef(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/api/NameRevCommand;
    .registers 3

    .line 272
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/NameRevCommand;->checkCallable()V

    .line 273
    iget-object v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->refs:Ljava/util/List;

    if-nez v0, :cond_e

    .line 274
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->refs:Ljava/util/List;

    .line 275
    :cond_e
    iget-object v0, p0, Lorg/eclipse/jgit/api/NameRevCommand;->refs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/NameRevCommand;->call()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/Map;
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    move-object/from16 v8, p0

    .line 108
    :try_start_2
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 109
    new-instance v9, Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-direct {v9}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;-><init>()V

    .line 110
    iget-object v1, v8, Lorg/eclipse/jgit/api/NameRevCommand;->refs:Ljava/util/List;

    if-eqz v1, :cond_25

    .line 111
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_14
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1b

    goto :goto_25

    :cond_1b
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/Ref;

    .line 112
    invoke-direct {v8, v2, v0, v9}, Lorg/eclipse/jgit/api/NameRevCommand;->addRef(Lorg/eclipse/jgit/lib/Ref;Ljava/util/Map;Lorg/eclipse/jgit/revwalk/FIFORevQueue;)V

    goto :goto_14

    .line 114
    :cond_25
    :goto_25
    invoke-direct {v8, v0, v9}, Lorg/eclipse/jgit/api/NameRevCommand;->addPrefixes(Ljava/util/Map;Lorg/eclipse/jgit/revwalk/FIFORevQueue;)V

    .line 115
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/api/NameRevCommand;->minCommitTime()I

    move-result v1

    const v2, 0x15180

    sub-int v10, v1, v2

    .line 118
    :goto_31
    invoke-virtual {v9}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;

    const/4 v12, 0x0

    if-nez v11, :cond_93

    .line 141
    new-instance v1, Ljava/util/LinkedHashMap;

    iget-object v2, v8, Lorg/eclipse/jgit/api/NameRevCommand;->revs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 142
    iget-object v2, v8, Lorg/eclipse/jgit/api/NameRevCommand;->revs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4c
    :goto_4c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_5b

    .line 155
    invoke-virtual {v8, v12}, Lorg/eclipse/jgit/api/NameRevCommand;->setCallable(Z)V
    :try_end_55
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_55} :catch_11c
    .catchall {:try_start_2 .. :try_end_55} :catchall_11a

    .line 160
    iget-object v0, v8, Lorg/eclipse/jgit/api/NameRevCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object v1

    .line 142
    :cond_5b
    :try_start_5b
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/ObjectId;

    .line 143
    iget-object v4, v8, Lorg/eclipse/jgit/api/NameRevCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v4, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v4

    .line 144
    instance-of v5, v4, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;

    if-eqz v5, :cond_83

    .line 145
    check-cast v4, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;

    .line 146
    invoke-static {v4}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->access$2(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4c

    .line 147
    invoke-static {v4}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->access$3(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/eclipse/jgit/api/NameRevCommand;->simplify(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4c

    .line 149
    :cond_83
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_4c

    .line 151
    invoke-static {v4}, Lorg/eclipse/jgit/api/NameRevCommand;->simplify(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4c

    .line 121
    :cond_93
    invoke-virtual {v11}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->getCommitTime()I

    move-result v1

    if-ge v1, v10, :cond_9a

    goto :goto_31

    :cond_9a
    move v13, v12

    .line 123
    :goto_9b
    invoke-virtual {v11}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->getParentCount()I

    move-result v1

    if-lt v13, v1, :cond_a2

    goto :goto_31

    .line 124
    :cond_a2
    iget-object v1, v8, Lorg/eclipse/jgit/api/NameRevCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v11, v13}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;

    .line 125
    invoke-static {v11}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->access$1(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;)J

    move-result-wide v1

    const/4 v15, 0x1

    if-lez v13, :cond_b9

    iget v3, v8, Lorg/eclipse/jgit/api/NameRevCommand;->mergeCost:I

    goto :goto_ba

    :cond_b9
    move v3, v15

    :goto_ba
    int-to-long v3, v3

    add-long v6, v1, v3

    .line 126
    invoke-static {v14}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->access$2(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_e1

    invoke-static {v11}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->access$2(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v14}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->access$2(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v14}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->access$1(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;)J

    move-result-wide v16

    move-object/from16 v1, p0

    move-wide v3, v6

    move-wide/from16 v18, v6

    move-wide/from16 v6, v16

    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/api/NameRevCommand;->compare(Ljava/lang/String;JLjava/lang/String;J)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-gez v1, :cond_117

    goto :goto_e3

    :cond_e1
    move-wide/from16 v18, v6

    :goto_e3
    if-lez v13, :cond_100

    .line 128
    invoke-static {v11}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->access$3(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x5e

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v2, v13, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v1}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->access$4(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;Ljava/lang/String;)V

    .line 129
    invoke-static {v14, v12}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->access$5(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;I)V

    goto :goto_10f

    .line 131
    :cond_100
    invoke-static {v11}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->access$2(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v1}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->access$4(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;Ljava/lang/String;)V

    .line 132
    invoke-static {v11}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->access$6(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;)I

    move-result v1

    add-int/2addr v1, v15

    invoke-static {v14, v1}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->access$5(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;I)V

    :goto_10f
    move-wide/from16 v1, v18

    .line 134
    invoke-static {v14, v1, v2}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->access$7(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;J)V

    .line 135
    invoke-virtual {v9, v14}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    :try_end_117
    .catch Ljava/io/IOException; {:try_start_5b .. :try_end_117} :catch_11c
    .catchall {:try_start_5b .. :try_end_117} :catchall_11a

    :cond_117
    add-int/lit8 v13, v13, 0x1

    goto :goto_9b

    :catchall_11a
    move-exception v0

    goto :goto_127

    :catch_11c
    move-exception v0

    .line 158
    :try_start_11d
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_127
    .catchall {:try_start_11d .. :try_end_127} :catchall_11a

    .line 160
    :goto_127
    iget-object v1, v8, Lorg/eclipse/jgit/api/NameRevCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    .line 161
    throw v0
.end method

.method setMergeCost(I)Lorg/eclipse/jgit/api/NameRevCommand;
    .registers 2

    .line 280
    iput p1, p0, Lorg/eclipse/jgit/api/NameRevCommand;->mergeCost:I

    return-object p0
.end method

###### Class org.eclipse.jgit.api.NameRevCommand.AnonymousClass1 (org.eclipse.jgit.api.NameRevCommand$1)
.class Lorg/eclipse/jgit/api/NameRevCommand$1;
.super Lorg/eclipse/jgit/revwalk/RevWalk;
.source "NameRevCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/api/NameRevCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/api/NameRevCommand;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/api/NameRevCommand;Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 96
    iput-object p1, p0, Lorg/eclipse/jgit/api/NameRevCommand$1;->this$0:Lorg/eclipse/jgit/api/NameRevCommand;

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-void
.end method


# virtual methods
.method public createCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;
    .registers 4

    .line 99
    new-instance v0, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;)V

    return-object v0
.end method

.method public bridge synthetic createCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/api/NameRevCommand$1;->createCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.api.NameRevCommand.NameRevCommit (org.eclipse.jgit.api.NameRevCommand$NameRevCommit)
.class Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;
.super Lorg/eclipse/jgit/revwalk/RevCommit;
.source "NameRevCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/NameRevCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NameRevCommit"
.end annotation


# instance fields
.field private cost:J

.field private distance:I

.field private tip:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 55
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;)V
    .registers 3

    .line 54
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;)J
    .registers 3

    .line 52
    iget-wide v0, p0, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->cost:J

    return-wide v0
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;)Ljava/lang/String;
    .registers 1

    .line 50
    iget-object p0, p0, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->tip:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;)Ljava/lang/StringBuilder;
    .registers 1

    .line 58
    invoke-direct {p0}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->format()Ljava/lang/StringBuilder;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;Ljava/lang/String;)V
    .registers 2

    .line 50
    iput-object p1, p0, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->tip:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$5(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;I)V
    .registers 2

    .line 51
    iput p1, p0, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->distance:I

    return-void
.end method

.method static synthetic access$6(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;)I
    .registers 1

    .line 51
    iget p0, p0, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->distance:I

    return p0
.end method

.method static synthetic access$7(Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;J)V
    .registers 3

    .line 52
    iput-wide p1, p0, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->cost:J

    return-void
.end method

.method private format()Ljava/lang/StringBuilder;
    .registers 4

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->tip:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 60
    iget v1, p0, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->distance:I

    if-lez v1, :cond_16

    const/16 v1, 0x7e

    .line 61
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->distance:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_16
    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 5

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x5b

    .line 68
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 69
    iget-object v1, p0, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->tip:Ljava/lang/String;

    if-eqz v1, :cond_1f

    .line 70
    invoke-direct {p0}, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->format()Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    goto :goto_23

    :cond_1f
    const/4 v1, 0x0

    .line 72
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :goto_23
    const/16 v1, 0x2c

    .line 73
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lorg/eclipse/jgit/api/NameRevCommand$NameRevCommit;->cost:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 74
    invoke-super {p0}, Lorg/eclipse/jgit/revwalk/RevCommit;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 75
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
