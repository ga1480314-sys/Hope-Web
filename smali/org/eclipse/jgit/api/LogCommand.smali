###### Class org.eclipse.jgit.api.LogCommand (org.eclipse.jgit.api.LogCommand)
.class public Lorg/eclipse/jgit/api/LogCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "LogCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Ljava/lang/Iterable<",
        "Lorg/eclipse/jgit/revwalk/RevCommit;",
        ">;>;"
    }
.end annotation


# instance fields
.field private final excludeTreeFilters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/treewalk/filter/TreeFilter;",
            ">;"
        }
    .end annotation
.end field

.field private maxCount:I

.field private final pathFilters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/treewalk/filter/PathFilter;",
            ">;"
        }
    .end annotation
.end field

.field private revFilter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

.field private skip:I

.field private startSpecified:Z

.field private walk:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 88
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const/4 v0, 0x0

    .line 70
    iput-boolean v0, p0, Lorg/eclipse/jgit/api/LogCommand;->startSpecified:Z

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/api/LogCommand;->pathFilters:Ljava/util/List;

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/api/LogCommand;->excludeTreeFilters:Ljava/util/List;

    const/4 v0, -0x1

    .line 77
    iput v0, p0, Lorg/eclipse/jgit/api/LogCommand;->maxCount:I

    .line 79
    iput v0, p0, Lorg/eclipse/jgit/api/LogCommand;->skip:I

    .line 89
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/LogCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-void
.end method

.method private add(ZLorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/LogCommand;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/api/errors/JGitInternalException;
        }
    .end annotation

    .line 340
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/LogCommand;->checkCallable()V

    const/4 v0, 0x1

    if-eqz p1, :cond_12

    .line 343
    :try_start_6
    iget-object p1, p0, Lorg/eclipse/jgit/api/LogCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 344
    iput-boolean v0, p0, Lorg/eclipse/jgit/api/LogCommand;->startSpecified:Z

    goto :goto_1b

    .line 346
    :cond_12
    iget-object p1, p0, Lorg/eclipse/jgit/api/LogCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->markUninteresting(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    :try_end_1b
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_6 .. :try_end_1b} :catch_34
    .catch Lorg/eclipse/jgit/errors/IncorrectObjectTypeException; {:try_start_6 .. :try_end_1b} :catch_32
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_1b} :catch_1c

    :goto_1b
    return-object p0

    :catch_1c
    move-exception p1

    .line 351
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 352
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->exceptionOccurredDuringAddingOfOptionToALogCommand:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p2, v0, v3

    .line 351
    invoke-static {v2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v1, p2, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_32
    move-exception p1

    goto :goto_35

    :catch_34
    move-exception p1

    .line 349
    :goto_35
    throw p1
.end method


# virtual methods
.method public add(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/LogCommand;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 180
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/api/LogCommand;->add(ZLorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/LogCommand;

    move-result-object p1

    return-object p1
.end method

.method public addPath(Ljava/lang/String;)Lorg/eclipse/jgit/api/LogCommand;
    .registers 3

    .line 288
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/LogCommand;->checkCallable()V

    .line 289
    iget-object v0, p0, Lorg/eclipse/jgit/api/LogCommand;->pathFilters:Ljava/util/List;

    invoke-static {p1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addRange(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/LogCommand;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;
        }
    .end annotation

    .line 244
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/api/LogCommand;->not(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/LogCommand;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/api/LogCommand;->add(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/LogCommand;

    move-result-object p1

    return-object p1
.end method

.method public all()Lorg/eclipse/jgit/api/LogCommand;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 256
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/LogCommand;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_10
    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_17

    return-object p0

    :cond_17
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    .line 257
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->isPeeled()Z

    move-result v2

    if-nez v2, :cond_2f

    .line 258
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/LogCommand;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/lib/RefDatabase;->peel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    .line 260
    :cond_2f
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-nez v2, :cond_39

    .line 262
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    .line 265
    :cond_39
    :try_start_39
    iget-object v1, p0, Lorg/eclipse/jgit/api/LogCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1
    :try_end_3f
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_39 .. :try_end_3f} :catch_40
    .catch Lorg/eclipse/jgit/errors/IncorrectObjectTypeException; {:try_start_39 .. :try_end_3f} :catch_40

    goto :goto_41

    :catch_40
    const/4 v1, 0x0

    :goto_41
    if-eqz v1, :cond_10

    .line 273
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/api/LogCommand;->add(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/LogCommand;

    goto :goto_10
.end method

.method public call()Ljava/lang/Iterable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/NoHeadException;
        }
    .end annotation

    .line 103
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/LogCommand;->checkCallable()V

    .line 104
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 105
    iget-object v1, p0, Lorg/eclipse/jgit/api/LogCommand;->pathFilters:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1f

    .line 106
    iget-object v1, p0, Lorg/eclipse/jgit/api/LogCommand;->pathFilters:Ljava/util/List;

    invoke-static {v1}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;->create(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v1

    sget-object v2, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ANY_DIFF:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-static {v1, v2}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;->create(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 108
    :cond_1f
    iget-object v1, p0, Lorg/eclipse/jgit/api/LogCommand;->excludeTreeFilters:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_44

    .line 109
    iget-object v1, p0, Lorg/eclipse/jgit/api/LogCommand;->excludeTreeFilters:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_34

    goto :goto_44

    :cond_34
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 110
    sget-object v3, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ANY_DIFF:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-static {v2, v3}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;->create(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    .line 113
    :cond_44
    :goto_44
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5f

    .line 114
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_56

    .line 115
    sget-object v1, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ANY_DIFF:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    :cond_56
    iget-object v1, p0, Lorg/eclipse/jgit/api/LogCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-static {v0}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;->create(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->setTreeFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 120
    :cond_5f
    iget v0, p0, Lorg/eclipse/jgit/api/LogCommand;->skip:I

    const/4 v1, -0x1

    if-le v0, v1, :cond_7c

    iget v2, p0, Lorg/eclipse/jgit/api/LogCommand;->maxCount:I

    if-le v2, v1, :cond_7c

    .line 121
    iget-object v1, p0, Lorg/eclipse/jgit/api/LogCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-static {v0}, Lorg/eclipse/jgit/revwalk/filter/SkipRevFilter;->create(I)Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    .line 122
    iget v2, p0, Lorg/eclipse/jgit/api/LogCommand;->maxCount:I

    invoke-static {v2}, Lorg/eclipse/jgit/revwalk/filter/MaxCountRevFilter;->create(I)Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v2

    .line 121
    invoke-static {v0, v2}, Lorg/eclipse/jgit/revwalk/filter/AndRevFilter;->create(Lorg/eclipse/jgit/revwalk/filter/RevFilter;Lorg/eclipse/jgit/revwalk/filter/RevFilter;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    goto :goto_95

    :cond_7c
    if-le v0, v1, :cond_88

    .line 124
    iget-object v1, p0, Lorg/eclipse/jgit/api/LogCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-static {v0}, Lorg/eclipse/jgit/revwalk/filter/SkipRevFilter;->create(I)Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    goto :goto_95

    .line 125
    :cond_88
    iget v0, p0, Lorg/eclipse/jgit/api/LogCommand;->maxCount:I

    if-le v0, v1, :cond_95

    .line 126
    iget-object v1, p0, Lorg/eclipse/jgit/api/LogCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-static {v0}, Lorg/eclipse/jgit/revwalk/filter/MaxCountRevFilter;->create(I)Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    .line 127
    :cond_95
    :goto_95
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/LogCommand;->startSpecified:Z

    if-nez v0, :cond_c0

    .line 129
    :try_start_99
    iget-object v0, p0, Lorg/eclipse/jgit/api/LogCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v1, "HEAD"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz v0, :cond_a7

    .line 133
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/LogCommand;->add(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/LogCommand;

    goto :goto_c0

    .line 131
    :cond_a7
    new-instance v0, Lorg/eclipse/jgit/api/errors/NoHeadException;

    .line 132
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->noHEADExistsAndNoExplicitStartingRevisionWasSpecified:Ljava/lang/String;

    .line 131
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/NoHeadException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_b3
    .catch Ljava/io/IOException; {:try_start_99 .. :try_end_b3} :catch_b3

    :catch_b3
    move-exception v0

    .line 137
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 138
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->anExceptionOccurredWhileTryingToAddTheIdOfHEAD:Ljava/lang/String;

    .line 137
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 143
    :cond_c0
    :goto_c0
    iget-object v0, p0, Lorg/eclipse/jgit/api/LogCommand;->revFilter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    if-eqz v0, :cond_c9

    .line 144
    iget-object v1, p0, Lorg/eclipse/jgit/api/LogCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    :cond_c9
    const/4 v0, 0x0

    .line 147
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/LogCommand;->setCallable(Z)V

    .line 148
    iget-object v0, p0, Lorg/eclipse/jgit/api/LogCommand;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/LogCommand;->call()Ljava/lang/Iterable;

    move-result-object v0

    return-object v0
.end method

.method public excludePath(Ljava/lang/String;)Lorg/eclipse/jgit/api/LogCommand;
    .registers 3

    .line 306
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/LogCommand;->checkCallable()V

    .line 307
    iget-object v0, p0, Lorg/eclipse/jgit/api/LogCommand;->excludeTreeFilters:Ljava/util/List;

    invoke-static {p1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->negate()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public not(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/LogCommand;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 211
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/api/LogCommand;->add(ZLorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/api/LogCommand;

    move-result-object p1

    return-object p1
.end method

.method public setMaxCount(I)Lorg/eclipse/jgit/api/LogCommand;
    .registers 2

    .line 332
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/LogCommand;->checkCallable()V

    .line 333
    iput p1, p0, Lorg/eclipse/jgit/api/LogCommand;->maxCount:I

    return-object p0
.end method

.method public setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)Lorg/eclipse/jgit/api/LogCommand;
    .registers 2

    .line 368
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/LogCommand;->checkCallable()V

    .line 369
    iput-object p1, p0, Lorg/eclipse/jgit/api/LogCommand;->revFilter:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    return-object p0
.end method

.method public setSkip(I)Lorg/eclipse/jgit/api/LogCommand;
    .registers 2

    .line 319
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/LogCommand;->checkCallable()V

    .line 320
    iput p1, p0, Lorg/eclipse/jgit/api/LogCommand;->skip:I

    return-object p0
.end method
