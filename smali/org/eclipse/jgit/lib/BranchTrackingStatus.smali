###### Class org.eclipse.jgit.lib.BranchTrackingStatus (org.eclipse.jgit.lib.BranchTrackingStatus)
.class public Lorg/eclipse/jgit/lib/BranchTrackingStatus;
.super Ljava/lang/Object;
.source "BranchTrackingStatus.java"


# instance fields
.field private final aheadCount:I

.field private final behindCount:I

.field private final remoteTrackingBranch:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    iput-object p1, p0, Lorg/eclipse/jgit/lib/BranchTrackingStatus;->remoteTrackingBranch:Ljava/lang/String;

    .line 87
    iput p2, p0, Lorg/eclipse/jgit/lib/BranchTrackingStatus;->aheadCount:I

    .line 88
    iput p3, p0, Lorg/eclipse/jgit/lib/BranchTrackingStatus;->behindCount:I

    return-void
.end method

.method public static of(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Lorg/eclipse/jgit/lib/BranchTrackingStatus;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Repository;->shortenRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "refs/heads/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 42
    new-instance v1, Lorg/eclipse/jgit/lib/BranchConfig;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Lorg/eclipse/jgit/lib/BranchConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V

    .line 45
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/BranchConfig;->getTrackingBranch()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_24

    return-object v1

    .line 49
    :cond_24
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    if-nez v2, :cond_2b

    return-object v1

    .line 53
    :cond_2b
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-nez v0, :cond_32

    return-object v1

    .line 57
    :cond_32
    :try_start_32
    new-instance v3, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v3, p0}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_37
    .catchall {:try_start_32 .. :try_end_37} :catchall_75

    .line 59
    :try_start_37
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    invoke-virtual {v3, p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p0

    .line 60
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    .line 62
    sget-object v2, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->MERGE_BASE:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    .line 63
    invoke-virtual {v3, p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 64
    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 65
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    .line 67
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->reset()V

    .line 68
    sget-object v4, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->ALL:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    .line 69
    invoke-static {v3, p0, v2}, Lorg/eclipse/jgit/revwalk/RevWalkUtils;->count(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)I

    move-result p0

    .line 70
    invoke-static {v3, v0, v2}, Lorg/eclipse/jgit/revwalk/RevWalkUtils;->count(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)I

    move-result v0

    .line 73
    new-instance v2, Lorg/eclipse/jgit/lib/BranchTrackingStatus;

    invoke-direct {v2, p1, p0, v0}, Lorg/eclipse/jgit/lib/BranchTrackingStatus;-><init>(Ljava/lang/String;II)V
    :try_end_6b
    .catchall {:try_start_37 .. :try_end_6b} :catchall_6f

    .line 75
    :try_start_6b
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object v2

    :catchall_6f
    move-exception p0

    move-object v1, p0

    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v1
    :try_end_75
    .catchall {:try_start_6b .. :try_end_75} :catchall_75

    :catchall_75
    move-exception p0

    if-eqz v1, :cond_7e

    if-eq v1, p0, :cond_7d

    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7d
    move-object p0, v1

    :cond_7e
    throw p0
.end method


# virtual methods
.method public getAheadCount()I
    .registers 2

    .line 108
    iget v0, p0, Lorg/eclipse/jgit/lib/BranchTrackingStatus;->aheadCount:I

    return v0
.end method

.method public getBehindCount()I
    .registers 2

    .line 119
    iget v0, p0, Lorg/eclipse/jgit/lib/BranchTrackingStatus;->behindCount:I

    return v0
.end method

.method public getRemoteTrackingBranch()Ljava/lang/String;
    .registers 2

    .line 97
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BranchTrackingStatus;->remoteTrackingBranch:Ljava/lang/String;

    return-object v0
.end method
