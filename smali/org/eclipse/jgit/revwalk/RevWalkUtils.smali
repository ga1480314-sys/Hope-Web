###### Class org.eclipse.jgit.revwalk.RevWalkUtils (org.eclipse.jgit.revwalk.RevWalkUtils)
.class public final Lorg/eclipse/jgit/revwalk/RevWalkUtils;
.super Ljava/lang/Object;
.source "RevWalkUtils.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static count(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    invoke-static {p0, p1, p2}, Lorg/eclipse/jgit/revwalk/RevWalkUtils;->find(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public static find(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevWalk;",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->reset()V

    .line 91
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    if-eqz p2, :cond_b

    .line 93
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->markUninteresting(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 95
    :cond_b
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 96
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_14
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_1b

    return-object p1

    :cond_1b
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 97
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14
.end method

.method public static findBranchesReachableFrom(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/util/Collection;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            "Lorg/eclipse/jgit/revwalk/RevWalk;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    sget-object v0, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 126
    invoke-static {p0, p1, p2, v0}, Lorg/eclipse/jgit/revwalk/RevWalkUtils;->findBranchesReachableFrom(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/util/Collection;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static findBranchesReachableFrom(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/util/Collection;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            "Lorg/eclipse/jgit/revwalk/RevWalk;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 160
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p0

    .line 161
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->reset()V

    .line 162
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 163
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->searchForReachableBranches:Ljava/lang/String;

    .line 164
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v2

    .line 163
    invoke-interface {p3, v1, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 167
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_21
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2f

    .line 181
    invoke-virtual {p1, p0, v0, p3}, Lorg/eclipse/jgit/revwalk/RevWalk;->getMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Ljava/util/Collection;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/List;

    move-result-object p0

    .line 182
    invoke-interface {p3}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return-object p0

    .line 167
    :cond_2f
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    .line 168
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    .line 169
    instance-of v3, v2, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-nez v3, :cond_42

    goto :goto_21

    .line 171
    :cond_42
    check-cast v2, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 176
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result v2

    const v3, 0x15180

    add-int/2addr v2, v3

    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result v3

    if-ge v2, v3, :cond_53

    goto :goto_21

    .line 179
    :cond_53
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_21
.end method
