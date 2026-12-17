###### Class org.eclipse.jgit.internal.transport.connectivity.FullConnectivityChecker (org.eclipse.jgit.internal.transport.connectivity.FullConnectivityChecker)
.class public final Lorg/eclipse/jgit/internal/transport/connectivity/FullConnectivityChecker;
.super Ljava/lang/Object;
.source "FullConnectivityChecker.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/ConnectivityChecker;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private checkCommitTree(Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;Lorg/eclipse/jgit/revwalk/ObjectWalk;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 139
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->getParser()Lorg/eclipse/jgit/transport/PackParser;

    move-result-object v0

    .line 140
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PackParser;->getNewObjectIds()Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    move-result-object v0

    .line 141
    :cond_8
    :goto_8
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    if-nez v1, :cond_f

    return-void

    :cond_f
    const/4 v2, 0x1

    .line 142
    invoke-interface {p3, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 143
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->isCheckObjects()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 144
    sget-object v2, Lorg/eclipse/jgit/revwalk/RevFlag;->UNINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v2

    if-nez v2, :cond_8

    .line 145
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-eqz v2, :cond_28

    goto :goto_8

    .line 146
    :cond_28
    new-instance p1, Lorg/eclipse/jgit/errors/MissingObjectException;

    const-string p2, "commit"

    invoke-direct {p1, v1, p2}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw p1
.end method

.method private checkObjects(Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;Lorg/eclipse/jgit/revwalk/ObjectWalk;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 167
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->getParser()Lorg/eclipse/jgit/transport/PackParser;

    move-result-object v0

    .line 168
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PackParser;->getNewObjectIds()Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    move-result-object v0

    .line 170
    :cond_8
    :goto_8
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->nextObject()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v1

    if-nez v1, :cond_45

    .line 191
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->isCheckObjects()Z

    move-result p3

    if-eqz p3, :cond_44

    .line 192
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->getParser()Lorg/eclipse/jgit/transport/PackParser;

    move-result-object p1

    .line 193
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PackParser;->getBaseObjectIds()Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 192
    :goto_20
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-nez p3, :cond_27

    goto :goto_44

    .line 193
    :cond_27
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/eclipse/jgit/lib/ObjectId;

    .line 194
    invoke-virtual {p2, p3}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p3

    .line 195
    sget-object v0, Lorg/eclipse/jgit/revwalk/RevFlag;->UNINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p3, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v0

    if-eqz v0, :cond_3a

    goto :goto_20

    .line 196
    :cond_3a
    new-instance p1, Lorg/eclipse/jgit/errors/MissingObjectException;

    invoke-virtual {p3}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result p2

    invoke-direct {p1, p3, p2}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;I)V

    throw p1

    :cond_44
    :goto_44
    return-void

    :cond_45
    const/4 v2, 0x1

    .line 171
    invoke-interface {p3, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 172
    sget-object v2, Lorg/eclipse/jgit/revwalk/RevFlag;->UNINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v2

    if-eqz v2, :cond_52

    goto :goto_8

    .line 176
    :cond_52
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->isCheckObjects()Z

    move-result v2

    if-eqz v2, :cond_69

    .line 177
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-eqz v2, :cond_5f

    goto :goto_8

    .line 180
    :cond_5f
    new-instance p1, Lorg/eclipse/jgit/errors/MissingObjectException;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result p2

    invoke-direct {p1, v1, p2}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;I)V

    throw p1

    .line 184
    :cond_69
    instance-of v2, v1, Lorg/eclipse/jgit/revwalk/RevBlob;

    if-eqz v2, :cond_8

    .line 185
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;

    move-result-object v2

    .line 186
    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/lib/ObjectDatabase;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-eqz v2, :cond_7c

    goto :goto_8

    .line 187
    :cond_7c
    new-instance p1, Lorg/eclipse/jgit/errors/MissingObjectException;

    const-string p2, "blob"

    invoke-direct {p1, v1, p2}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw p1
.end method

.method private markStartAndKnownNodes(Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;Lorg/eclipse/jgit/revwalk/ObjectWalk;Ljava/util/Set;Lorg/eclipse/jgit/lib/ProgressMonitor;)Z
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;",
            "Lorg/eclipse/jgit/revwalk/ObjectWalk;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            ")Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->isCheckObjects()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_18

    .line 78
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->getParser()Lorg/eclipse/jgit/transport/PackParser;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PackParser;->getBaseObjectIds()Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    move-result-object v0

    .line 79
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_18

    move v0, v2

    goto :goto_19

    :cond_18
    move v0, v1

    .line 80
    :goto_19
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->isCheckObjects()Z

    move-result v3

    if-eqz v3, :cond_37

    .line 81
    sget-object v3, Lorg/eclipse/jgit/revwalk/RevSort;->TOPO:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {p2, v3}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->sort(Lorg/eclipse/jgit/revwalk/RevSort;)V

    .line 82
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->getParser()Lorg/eclipse/jgit/transport/PackParser;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PackParser;->getBaseObjectIds()Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    move-result-object v3

    .line 83
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_37

    .line 84
    sget-object v3, Lorg/eclipse/jgit/revwalk/RevSort;->BOUNDARY:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {p2, v3, v2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->sort(Lorg/eclipse/jgit/revwalk/RevSort;Z)V

    .line 89
    :cond_37
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->getCommands()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v3, v1

    :goto_40
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_7c

    if-nez v3, :cond_49

    return v1

    .line 106
    :cond_49
    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4d
    :goto_4d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_54

    return v2

    :cond_54
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/ObjectId;

    .line 107
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p1

    .line 108
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markUninteresting(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 109
    invoke-interface {p4, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    if-eqz v0, :cond_4d

    .line 112
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p1

    .line 113
    instance-of p3, p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz p3, :cond_74

    .line 114
    check-cast p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p1

    .line 116
    :cond_74
    instance-of p3, p1, Lorg/eclipse/jgit/revwalk/RevTree;

    if-eqz p3, :cond_4d

    .line 117
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markUninteresting(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_4d

    .line 89
    :cond_7c
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 90
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v5

    sget-object v6, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-eq v5, v6, :cond_8b

    goto :goto_40

    .line 93
    :cond_8b
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v5

    sget-object v6, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-ne v5, v6, :cond_94

    goto :goto_40

    .line 96
    :cond_94
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-interface {p3, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9f

    goto :goto_40

    .line 99
    :cond_9f
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {p2, v3}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v3

    invoke-virtual {p2, v3}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 100
    invoke-interface {p4, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    move v3, v2

    goto :goto_40
.end method


# virtual methods
.method public checkConnectivity(Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;Ljava/util/Set;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->countingObjects:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-interface {p3, v0, v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    const/4 v0, 0x0

    .line 46
    :try_start_b
    new-instance v1, Lorg/eclipse/jgit/revwalk/ObjectWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_14
    .catchall {:try_start_b .. :try_end_14} :catchall_34

    .line 47
    :try_start_14
    invoke-direct {p0, p1, v1, p2, p3}, Lorg/eclipse/jgit/internal/transport/connectivity/FullConnectivityChecker;->markStartAndKnownNodes(Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;Lorg/eclipse/jgit/revwalk/ObjectWalk;Ljava/util/Set;Lorg/eclipse/jgit/lib/ProgressMonitor;)Z

    move-result p2
    :try_end_18
    .catchall {:try_start_14 .. :try_end_18} :catchall_2e

    if-nez p2, :cond_21

    .line 53
    :try_start_1a
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->close()V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_34

    .line 54
    invoke-interface {p3}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return-void

    .line 51
    :cond_21
    :try_start_21
    invoke-direct {p0, p1, v1, p3}, Lorg/eclipse/jgit/internal/transport/connectivity/FullConnectivityChecker;->checkCommitTree(Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;Lorg/eclipse/jgit/revwalk/ObjectWalk;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 52
    invoke-direct {p0, p1, v1, p3}, Lorg/eclipse/jgit/internal/transport/connectivity/FullConnectivityChecker;->checkObjects(Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;Lorg/eclipse/jgit/revwalk/ObjectWalk;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    :try_end_27
    .catchall {:try_start_21 .. :try_end_27} :catchall_2e

    .line 53
    :try_start_27
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->close()V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_34

    .line 54
    invoke-interface {p3}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return-void

    :catchall_2e
    move-exception p1

    move-object v0, p1

    .line 53
    :try_start_30
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->close()V

    throw v0
    :try_end_34
    .catchall {:try_start_30 .. :try_end_34} :catchall_34

    :catchall_34
    move-exception p1

    if-eqz v0, :cond_3d

    if-eq v0, p1, :cond_3c

    :try_start_39
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3c
    move-object p1, v0

    :cond_3d
    throw p1
    :try_end_3e
    .catchall {:try_start_39 .. :try_end_3e} :catchall_3e

    :catchall_3e
    move-exception p1

    .line 54
    invoke-interface {p3}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 55
    throw p1
.end method
