###### Class org.eclipse.jgit.gitrepo.RepoCommand (org.eclipse.jgit.gitrepo.RepoCommand)
.class public Lorg/eclipse/jgit/gitrepo/RepoCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "RepoCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/gitrepo/RepoCommand$DefaultRemoteReader;,
        Lorg/eclipse/jgit/gitrepo/RepoCommand$ManifestErrorException;,
        Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteFile;,
        Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteReader;,
        Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteUnavailableException;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/revwalk/RevCommit;",
        ">;"
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I = null

.field static final synthetic $assertionsDisabled:Z = false

.field private static final LOCK_FAILURE_MAX_RETRIES:I = 0x5

.field private static final LOCK_FAILURE_MAX_RETRY_DELAY_MILLIS:I = 0x1388

.field private static final LOCK_FAILURE_MIN_RETRY_DELAY_MILLIS:I = 0x32

.field private static final SLASH:Ljava/lang/String; = "/"


# instance fields
.field private author:Lorg/eclipse/jgit/lib/PersonIdent;

.field private baseUri:Ljava/lang/String;

.field private branch:Ljava/lang/String;

.field private callback:Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteReader;

.field private groupsParam:Ljava/lang/String;

.field private ignoreRemoteFailures:Z

.field private includedReader:Lorg/eclipse/jgit/gitrepo/ManifestParser$IncludedFileReader;

.field private inputStream:Ljava/io/InputStream;

.field private manifestPath:Ljava/lang/String;

.field private monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private recordRemoteBranch:Z

.field private recordShallowSubmodules:Z

.field private recordSubmoduleLabels:Z

.field private targetBranch:Ljava/lang/String;

.field private targetUri:Ljava/net/URI;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I
    .registers 3

    .line 82
    sget-object v0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->values()[Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FAST_FORWARD:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FORCED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->IO_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_31
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_31} :catch_31

    :catch_31
    :try_start_31
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NEW:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_31 .. :try_end_3a} :catch_3a

    :catch_3a
    :try_start_3a
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_43
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3a .. :try_end_43} :catch_43

    :catch_43
    :try_start_43
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NO_CHANGE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_4c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_43 .. :try_end_4c} :catch_4c

    :catch_4c
    :try_start_4c
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_55
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4c .. :try_end_55} :catch_55

    :catch_55
    :try_start_55
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_CURRENT_BRANCH:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_5f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_55 .. :try_end_5f} :catch_5f

    :catch_5f
    :try_start_5f
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_69
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5f .. :try_end_69} :catch_69

    :catch_69
    :try_start_69
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0xc

    aput v2, v0, v1
    :try_end_73
    .catch Ljava/lang/NoSuchFieldError; {:try_start_69 .. :try_end_73} :catch_73

    :catch_73
    :try_start_73
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->RENAMED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_7d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_73 .. :try_end_7d} :catch_7d

    :catch_7d
    sput-object v0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 292
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const-string p1, "HEAD"

    .line 95
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->targetBranch:Ljava/lang/String;

    const/4 p1, 0x1

    .line 96
    iput-boolean p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->recordRemoteBranch:Z

    .line 97
    iput-boolean p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->recordSubmoduleLabels:Z

    .line 98
    iput-boolean p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->recordShallowSubmodules:Z

    const/4 p1, 0x0

    .line 103
    iput-boolean p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->ignoreRemoteFailures:Z

    return-void
.end method

.method private addSubmodule(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Lorg/eclipse/jgit/api/Git;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;",
            ">;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;",
            ">;",
            "Lorg/eclipse/jgit/api/Git;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 778
    invoke-interface {p6}, Ljava/util/List;->isEmpty()Z

    move-result p6

    if-eqz p6, :cond_7c

    .line 783
    invoke-virtual {p7}, Lorg/eclipse/jgit/api/Git;->submoduleAdd()Lorg/eclipse/jgit/api/SubmoduleAddCommand;

    move-result-object p6

    invoke-virtual {p6, p1}, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->setName(Ljava/lang/String;)Lorg/eclipse/jgit/api/SubmoduleAddCommand;

    move-result-object p1

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->setPath(Ljava/lang/String;)Lorg/eclipse/jgit/api/SubmoduleAddCommand;

    move-result-object p1

    .line 784
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->setURI(Ljava/lang/String;)Lorg/eclipse/jgit/api/SubmoduleAddCommand;

    move-result-object p1

    .line 785
    iget-object p2, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    if-eqz p2, :cond_1d

    .line 786
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/api/SubmoduleAddCommand;

    .line 788
    :cond_1d
    invoke-virtual {p1}, Lorg/eclipse/jgit/api/SubmoduleAddCommand;->call()Lorg/eclipse/jgit/lib/Repository;

    move-result-object p1

    if-eqz p4, :cond_5a

    const/4 p2, 0x0

    .line 790
    :try_start_24
    new-instance p6, Lorg/eclipse/jgit/api/Git;

    invoke-direct {p6, p1}, Lorg/eclipse/jgit/api/Git;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_29
    .catchall {:try_start_24 .. :try_end_29} :catchall_50

    .line 791
    :try_start_29
    invoke-virtual {p6}, Lorg/eclipse/jgit/api/Git;->checkout()Lorg/eclipse/jgit/api/CheckoutCommand;

    move-result-object v0

    invoke-static {p4, p1}, Lorg/eclipse/jgit/gitrepo/RepoCommand;->findRef(Ljava/lang/String;Lorg/eclipse/jgit/lib/Repository;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v0, p4}, Lorg/eclipse/jgit/api/CheckoutCommand;->setName(Ljava/lang/String;)Lorg/eclipse/jgit/api/CheckoutCommand;

    move-result-object p4

    invoke-virtual {p4}, Lorg/eclipse/jgit/api/CheckoutCommand;->call()Lorg/eclipse/jgit/lib/Ref;
    :try_end_38
    .catchall {:try_start_29 .. :try_end_38} :catchall_4a

    .line 792
    :try_start_38
    invoke-virtual {p6}, Lorg/eclipse/jgit/api/Git;->close()V
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_50

    .line 793
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->close()V

    .line 794
    invoke-virtual {p7}, Lorg/eclipse/jgit/api/Git;->add()Lorg/eclipse/jgit/api/AddCommand;

    move-result-object p1

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/api/AddCommand;->addFilepattern(Ljava/lang/String;)Lorg/eclipse/jgit/api/AddCommand;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/api/AddCommand;->call()Lorg/eclipse/jgit/dircache/DirCache;

    goto :goto_5a

    :catchall_4a
    move-exception p1

    move-object p2, p1

    .line 792
    :try_start_4c
    invoke-virtual {p6}, Lorg/eclipse/jgit/api/Git;->close()V

    throw p2
    :try_end_50
    .catchall {:try_start_4c .. :try_end_50} :catchall_50

    :catchall_50
    move-exception p1

    if-eqz p2, :cond_59

    if-eq p2, p1, :cond_58

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_58
    move-object p1, p2

    :cond_59
    throw p1

    .line 796
    :cond_5a
    :goto_5a
    invoke-interface {p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_65

    return-void

    :cond_65
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;

    .line 797
    invoke-virtual {p2}, Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;->copy()V

    .line 798
    invoke-virtual {p7}, Lorg/eclipse/jgit/api/Git;->add()Lorg/eclipse/jgit/api/AddCommand;

    move-result-object p3

    iget-object p2, p2, Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;->dest:Ljava/lang/String;

    invoke-virtual {p3, p2}, Lorg/eclipse/jgit/api/AddCommand;->addFilepattern(Ljava/lang/String;)Lorg/eclipse/jgit/api/AddCommand;

    move-result-object p2

    invoke-virtual {p2}, Lorg/eclipse/jgit/api/AddCommand;->call()Lorg/eclipse/jgit/dircache/DirCache;

    goto :goto_5e

    .line 779
    :cond_7c
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    .line 780
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->nonBareLinkFilesNotSupported:Ljava/lang/String;

    .line 779
    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private commitTreeOnCurrentTip(Lorg/eclipse/jgit/lib/ObjectInserter;Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;
        }
    .end annotation

    .line 732
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->targetBranch:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "^{commit}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz v0, :cond_34

    .line 733
    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevTree;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v1, p3}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 735
    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    return-object p1

    .line 738
    :cond_34
    new-instance v1, Lorg/eclipse/jgit/lib/CommitBuilder;

    invoke-direct {v1}, Lorg/eclipse/jgit/lib/CommitBuilder;-><init>()V

    .line 739
    invoke-virtual {v1, p3}, Lorg/eclipse/jgit/lib/CommitBuilder;->setTreeId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    const/4 p3, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_47

    new-array v3, v2, [Lorg/eclipse/jgit/lib/ObjectId;

    aput-object v0, v3, p3

    .line 741
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/lib/CommitBuilder;->setParentIds([Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 742
    :cond_47
    iget-object v3, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->author:Lorg/eclipse/jgit/lib/PersonIdent;

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/lib/CommitBuilder;->setAuthor(Lorg/eclipse/jgit/lib/PersonIdent;)V

    .line 743
    iget-object v3, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->author:Lorg/eclipse/jgit/lib/PersonIdent;

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/lib/CommitBuilder;->setCommitter(Lorg/eclipse/jgit/lib/PersonIdent;)V

    .line 744
    invoke-static {}, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->get()Lorg/eclipse/jgit/gitrepo/internal/RepoText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->repoCommitMessage:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/lib/CommitBuilder;->setMessage(Ljava/lang/String;)V

    .line 746
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(Lorg/eclipse/jgit/lib/CommitBuilder;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    .line 747
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectInserter;->flush()V

    .line 749
    iget-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v3, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->targetBranch:Ljava/lang/String;

    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object p1

    .line 750
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    if-eqz v0, :cond_6f

    goto :goto_73

    .line 751
    :cond_6f
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    :goto_73
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 752
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/RefUpdate;->update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0

    .line 753
    invoke-static {}, Lorg/eclipse/jgit/gitrepo/RepoCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I

    move-result-object v3

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v4

    aget v3, v3, v4

    const/4 v4, 0x2

    if-eq v3, v4, :cond_b7

    const/4 v5, 0x4

    if-eq v3, v5, :cond_b2

    const/4 v5, 0x5

    if-eq v3, v5, :cond_b2

    const/4 v5, 0x6

    if-eq v3, v5, :cond_b2

    const/4 p2, 0x7

    if-eq v3, p2, :cond_b7

    .line 765
    new-instance p1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 766
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->updatingRefFailed:Ljava/lang/String;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    .line 767
    iget-object v5, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->targetBranch:Ljava/lang/String;

    aput-object v5, v3, p3

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object p3

    aput-object p3, v3, v2

    aput-object v0, v3, v4

    .line 765
    invoke-static {p2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 770
    :cond_b2
    invoke-virtual {p2, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    return-object p1

    .line 761
    :cond_b7
    new-instance p2, Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;

    .line 762
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotLock:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->targetBranch:Ljava/lang/String;

    aput-object v3, v2, p3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    .line 763
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    .line 761
    invoke-direct {p2, p3, p1, v0}, Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/RefUpdate$Result;)V

    throw p2
.end method

.method private static findRef(Ljava/lang/String;Lorg/eclipse/jgit/lib/Repository;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 908
    invoke-static {p0}, Lorg/eclipse/jgit/lib/ObjectId;->isId(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 909
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "refs/remotes/origin/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    if-eqz p1, :cond_1f

    .line 911
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    :cond_1f
    return-object p0
.end method

.method static relativize(Ljava/net/URI;Ljava/net/URI;)Ljava/net/URI;
    .registers 9

    .line 847
    invoke-virtual {p0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    return-object p1

    .line 851
    :cond_f
    invoke-virtual {p0}, Ljava/net/URI;->normalize()Ljava/net/URI;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object p0

    .line 852
    invoke-virtual {p1}, Ljava/net/URI;->normalize()Ljava/net/URI;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    .line 855
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eq v2, v3, :cond_2c

    return-object p1

    .line 859
    :cond_2c
    :goto_2c
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    const/4 v2, 0x1

    if-nez p1, :cond_dc

    .line 862
    :goto_33
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_d6

    const/16 p1, 0x2f

    .line 866
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_48

    invoke-virtual {v0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-ne v3, v4, :cond_64

    .line 869
    :cond_48
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "prefix/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 870
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 873
    :cond_64
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_73

    .line 875
    invoke-virtual {p0, p1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    .line 876
    invoke-virtual {p0, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 879
    :cond_73
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_8f

    .line 881
    invoke-virtual {v0, p1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    add-int/2addr v3, v2

    .line 882
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 883
    invoke-virtual {v0, p1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p1

    invoke-virtual {v0, v4, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_91

    :cond_8f
    const-string v2, ""

    :goto_91
    move-object p1, v2

    .line 886
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 887
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 890
    :goto_9a
    array-length p0, v3

    if-ge v4, p0, :cond_ae

    array-length p0, v5

    if-ge v4, p0, :cond_ae

    aget-object p0, v3, v4

    aget-object v0, v5, v4

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_ab

    goto :goto_ae

    :cond_ab
    add-int/lit8 v4, v4, 0x1

    goto :goto_9a

    .line 894
    :cond_ae
    :goto_ae
    new-instance v6, Ljava/util/StringJoiner;

    invoke-direct {v6, v1}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    move p0, v4

    .line 895
    :goto_b4
    array-length v0, v3

    if-lt p0, v0, :cond_ce

    .line 898
    :goto_b7
    array-length p0, v5

    if-lt v4, p0, :cond_c6

    .line 902
    invoke-virtual {v6, p1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 903
    invoke-virtual {v6}, Ljava/util/StringJoiner;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p0

    return-object p0

    .line 899
    :cond_c6
    aget-object p0, v5, v4

    invoke-virtual {v6, p0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    add-int/lit8 v4, v4, 0x1

    goto :goto_b7

    :cond_ce
    const-string v0, ".."

    .line 896
    invoke-virtual {v6, v0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    add-int/lit8 p0, p0, 0x1

    goto :goto_b4

    .line 863
    :cond_d6
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_33

    .line 860
    :cond_dc
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_2c
.end method

.method private renameProjects(Ljava/util/List;)Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/gitrepo/RepoProject;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/gitrepo/RepoProject;",
            ">;"
        }
    .end annotation

    .line 810
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 811
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_95

    .line 820
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 821
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_23

    return-object v1

    :cond_23
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 822
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_31

    goto :goto_32

    :cond_31
    const/4 v3, 0x0

    .line 823
    :goto_32
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_36
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_3d

    goto :goto_1c

    :cond_3d
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/gitrepo/RepoProject;

    .line 824
    invoke-virtual {p1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v3, :cond_64

    .line 826
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "/"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_64
    move-object v6, v0

    .line 828
    new-instance v0, Lorg/eclipse/jgit/gitrepo/RepoProject;

    .line 829
    invoke-virtual {p1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getRevision()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    .line 830
    invoke-virtual {p1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getGroups()Ljava/util/Set;

    move-result-object v10

    invoke-virtual {p1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getRecommendShallow()Ljava/lang/String;

    move-result-object v11

    move-object v5, v0

    .line 828
    invoke-direct/range {v5 .. v11}, Lorg/eclipse/jgit/gitrepo/RepoProject;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;)V

    .line 831
    invoke-virtual {p1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getUrl()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/gitrepo/RepoProject;->setUrl(Ljava/lang/String;)Lorg/eclipse/jgit/gitrepo/RepoProject;

    .line 832
    invoke-virtual {p1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getCopyFiles()Ljava/util/List;

    move-result-object v5

    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/gitrepo/RepoProject;->addCopyFiles(Ljava/util/Collection;)V

    .line 833
    invoke-virtual {p1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getLinkFiles()Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->addLinkFiles(Ljava/util/Collection;)V

    .line 834
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_36

    .line 811
    :cond_95
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/gitrepo/RepoProject;

    .line 812
    invoke-virtual {v1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_b3

    .line 814
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 815
    invoke-virtual {v1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 817
    :cond_b3
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_9
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/gitrepo/RepoCommand;->call()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    move-object/from16 v9, p0

    .line 540
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/gitrepo/RepoCommand;->checkCallable()V

    .line 541
    iget-object v0, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->baseUri:Ljava/lang/String;

    if-nez v0, :cond_d

    const-string v0, ""

    .line 542
    iput-object v0, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->baseUri:Ljava/lang/String;

    .line 544
    :cond_d
    iget-object v0, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->inputStream:Ljava/io/InputStream;

    if-nez v0, :cond_3e

    .line 545
    iget-object v0, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->manifestPath:Ljava/lang/String;

    if-eqz v0, :cond_32

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_32

    .line 549
    :try_start_1b
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v1, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->manifestPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    iput-object v0, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->inputStream:Ljava/io/InputStream;
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_24} :catch_25

    goto :goto_3e

    :catch_25
    move-exception v0

    .line 551
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 552
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->pathNotConfigured:Ljava/lang/String;

    .line 551
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 546
    :cond_32
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 547
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->pathNotConfigured:Ljava/lang/String;

    .line 546
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 558
    :cond_3e
    :goto_3e
    :try_start_3e
    new-instance v0, Lorg/eclipse/jgit/gitrepo/ManifestParser;

    iget-object v3, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->includedReader:Lorg/eclipse/jgit/gitrepo/ManifestParser$IncludedFileReader;

    .line 559
    iget-object v4, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->manifestPath:Ljava/lang/String;

    iget-object v5, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->branch:Ljava/lang/String;

    iget-object v6, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->baseUri:Ljava/lang/String;

    iget-object v7, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->groupsParam:Ljava/lang/String;

    iget-object v8, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    move-object v2, v0

    .line 558
    invoke-direct/range {v2 .. v8}, Lorg/eclipse/jgit/gitrepo/ManifestParser;-><init>(Lorg/eclipse/jgit/gitrepo/ManifestParser$IncludedFileReader;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/lib/Repository;)V

    .line 560
    iget-object v1, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/gitrepo/ManifestParser;->read(Ljava/io/InputStream;)V

    .line 561
    invoke-virtual {v0}, Lorg/eclipse/jgit/gitrepo/ManifestParser;->getFilteredProjects()Ljava/util/List;

    move-result-object v0
    :try_end_59
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_59} :catch_35c
    .catchall {:try_start_3e .. :try_end_59} :catchall_35a

    .line 566
    :try_start_59
    iget-object v1, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5e
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_5e} :catch_5e

    .line 572
    :catch_5e
    iget-object v1, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result v1

    if-eqz v1, :cond_2f0

    .line 573
    iget-object v1, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->author:Lorg/eclipse/jgit/lib/PersonIdent;

    if-nez v1, :cond_73

    .line 574
    new-instance v1, Lorg/eclipse/jgit/lib/PersonIdent;

    iget-object v2, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v1, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->author:Lorg/eclipse/jgit/lib/PersonIdent;

    .line 575
    :cond_73
    iget-object v1, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->callback:Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteReader;

    if-nez v1, :cond_7e

    .line 576
    new-instance v1, Lorg/eclipse/jgit/gitrepo/RepoCommand$DefaultRemoteReader;

    invoke-direct {v1}, Lorg/eclipse/jgit/gitrepo/RepoCommand$DefaultRemoteReader;-><init>()V

    iput-object v1, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->callback:Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteReader;

    .line 577
    :cond_7e
    invoke-direct {v9, v0}, Lorg/eclipse/jgit/gitrepo/RepoCommand;->renameProjects(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 579
    invoke-static {}, Lorg/eclipse/jgit/dircache/DirCache;->newInCore()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v1

    .line 580
    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCache;->builder()Lorg/eclipse/jgit/dircache/DirCacheBuilder;

    move-result-object v2

    .line 581
    iget-object v3, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->newObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v3

    .line 582
    :try_start_90
    new-instance v4, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v5, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v4, v5}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_97
    .catchall {:try_start_90 .. :try_end_97} :catchall_2d9

    .line 583
    :try_start_97
    new-instance v5, Lorg/eclipse/jgit/lib/Config;

    invoke-direct {v5}, Lorg/eclipse/jgit/lib/Config;-><init>()V

    .line 584
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 585
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v11, 0x3

    if-nez v7, :cond_125

    .line 673
    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/Config;->toText()Ljava/lang/String;

    move-result-object v0

    .line 676
    new-instance v5, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    const-string v7, ".gitmodules"

    invoke-direct {v5, v7}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>(Ljava/lang/String;)V

    .line 678
    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 677
    invoke-virtual {v3, v11, v0}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 679
    invoke-virtual {v5, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 680
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v5, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 681
    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    .line 683
    iget-boolean v0, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->recordSubmoduleLabels:Z

    if-eqz v0, :cond_f0

    .line 685
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    const-string v5, ".gitattributes"

    invoke-direct {v0, v5}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>(Ljava/lang/String;)V

    .line 687
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    .line 686
    invoke-virtual {v3, v11, v5}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    .line 688
    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 689
    sget-object v5, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 690
    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    .line 693
    :cond_f0
    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->finish()V

    .line 694
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/dircache/DirCache;->writeTree(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    const-wide/16 v1, 0x0

    move-wide v11, v1

    const/4 v8, 0x0

    :goto_fb
    const/4 v1, 0x4

    if-lt v8, v1, :cond_106

    .line 710
    invoke-direct {v9, v3, v4, v0}, Lorg/eclipse/jgit/gitrepo/RepoCommand;->commitTreeOnCurrentTip(Lorg/eclipse/jgit/lib/ObjectInserter;Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0
    :try_end_102
    .catchall {:try_start_97 .. :try_end_102} :catchall_2d1

    .line 711
    :try_start_102
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_105
    .catchall {:try_start_102 .. :try_end_105} :catchall_2d9

    return-object v0

    .line 699
    :cond_106
    :try_start_106
    invoke-direct {v9, v3, v4, v0}, Lorg/eclipse/jgit/gitrepo/RepoCommand;->commitTreeOnCurrentTip(Lorg/eclipse/jgit/lib/ObjectInserter;Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0
    :try_end_10a
    .catch Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException; {:try_start_106 .. :try_end_10a} :catch_10e
    .catchall {:try_start_106 .. :try_end_10a} :catchall_2d1

    .line 711
    :try_start_10a
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_10d
    .catchall {:try_start_10a .. :try_end_10d} :catchall_2d9

    return-object v0

    :catch_10e
    const-wide/16 v13, 0x32

    const-wide/16 v15, 0x1388

    .line 702
    :try_start_112
    invoke-static/range {v11 .. v16}, Lorg/eclipse/jgit/util/FileUtils;->delay(JJJ)J

    move-result-wide v11

    .line 705
    invoke-static {v11, v12}, Ljava/lang/Thread;->sleep(J)V

    .line 706
    iget-object v1, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefDatabase;->refresh()V

    add-int/lit8 v8, v8, 0x1

    goto :goto_fb

    .line 585
    :cond_125
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/gitrepo/RepoProject;

    .line 586
    invoke-virtual {v7}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getName()Ljava/lang/String;

    move-result-object v12

    .line 587
    invoke-virtual {v7}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getPath()Ljava/lang/String;

    move-result-object v13

    .line 588
    invoke-virtual {v7}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getUrl()Ljava/lang/String;

    move-result-object v14

    .line 590
    invoke-virtual {v7}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getRevision()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lorg/eclipse/jgit/lib/ObjectId;->isId(Ljava/lang/String;)Z

    move-result v15
    :try_end_13f
    .catchall {:try_start_112 .. :try_end_13f} :catchall_2d1

    const-string v10, "submodule"

    if-eqz v15, :cond_14c

    .line 591
    :try_start_143
    invoke-virtual {v7}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getRevision()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v15

    goto :goto_18f

    .line 593
    :cond_14c
    iget-object v15, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->callback:Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteReader;

    invoke-virtual {v7}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getRevision()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v15, v14, v11}, Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteReader;->sha1(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v15

    if-nez v15, :cond_163

    .line 594
    iget-boolean v11, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->ignoreRemoteFailures:Z

    if-eqz v11, :cond_15d

    goto :goto_163

    .line 595
    :cond_15d
    new-instance v0, Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteUnavailableException;

    invoke-direct {v0, v14}, Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteUnavailableException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 597
    :cond_163
    :goto_163
    iget-boolean v11, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->recordRemoteBranch:Z

    if-eqz v11, :cond_17f

    .line 600
    invoke-virtual {v7}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getRevision()Ljava/lang/String;

    move-result-object v11

    const-string v8, "refs/tags/"

    invoke-virtual {v11, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_176

    const-string v8, "ref"

    goto :goto_178

    :cond_176
    const-string v8, "branch"

    .line 603
    :goto_178
    invoke-virtual {v7}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getRevision()Ljava/lang/String;

    move-result-object v11

    .line 602
    invoke-virtual {v5, v10, v12, v8, v11}, Lorg/eclipse/jgit/lib/Config;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 606
    :cond_17f
    iget-boolean v8, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->recordShallowSubmodules:Z

    if-eqz v8, :cond_18f

    invoke-virtual {v7}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getRecommendShallow()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_18f

    const-string v8, "shallow"

    const/4 v11, 0x1

    .line 612
    invoke-virtual {v5, v10, v12, v8, v11}, Lorg/eclipse/jgit/lib/Config;->setBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 616
    :cond_18f
    :goto_18f
    iget-boolean v8, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->recordSubmoduleLabels:Z
    :try_end_191
    .catchall {:try_start_143 .. :try_end_191} :catchall_2d1

    const-string v11, "/"

    if-eqz v8, :cond_1d4

    .line 617
    :try_start_195
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 618
    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 619
    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 620
    invoke-virtual {v7}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getGroups()Ljava/util/Set;

    move-result-object v17

    invoke-interface/range {v17 .. v17}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_1a8
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-nez v18, :cond_1bd

    move-object/from16 v18, v0

    const-string v0, "\n"

    .line 624
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 625
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1d6

    :cond_1bd
    move-object/from16 v18, v0

    .line 620
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    move-object/from16 v19, v1

    const-string v1, " "

    .line 621
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 622
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v0, v18

    move-object/from16 v1, v19

    goto :goto_1a8

    :cond_1d4
    move-object/from16 v18, v0

    :goto_1d6
    move-object/from16 v19, v1

    .line 628
    invoke-static {v14}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v0

    .line 629
    iget-object v1, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->targetUri:Ljava/net/URI;

    if-eqz v1, :cond_1e4

    .line 630
    invoke-static {v1, v0}, Lorg/eclipse/jgit/gitrepo/RepoCommand;->relativize(Ljava/net/URI;Ljava/net/URI;)Ljava/net/URI;

    move-result-object v0

    :cond_1e4
    const-string v1, "path"

    .line 632
    invoke-virtual {v5, v10, v12, v1, v13}, Lorg/eclipse/jgit/lib/Config;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "url"

    .line 634
    invoke-virtual {v0}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object v0

    .line 633
    invoke-virtual {v5, v10, v12, v1, v0}, Lorg/eclipse/jgit/lib/Config;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v15, :cond_2cb

    .line 638
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-direct {v0, v13}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>(Ljava/lang/String;)V

    .line 639
    invoke-virtual {v0, v15}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 640
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 641
    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    .line 643
    invoke-virtual {v7}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getCopyFiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_20c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_299

    .line 653
    invoke-virtual {v7}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getLinkFiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_21a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_222

    goto/16 :goto_2cb

    :cond_222
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;

    .line 655
    iget-object v8, v1, Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;->dest:Ljava/lang/String;

    invoke-virtual {v8, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_25f

    .line 657
    iget-object v8, v1, Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;->dest:Ljava/lang/String;

    .line 658
    iget-object v10, v1, Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;->dest:Ljava/lang/String;

    const/16 v12, 0x2f

    invoke-virtual {v10, v12}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v10

    const/4 v12, 0x0

    .line 657
    invoke-virtual {v8, v12, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    .line 659
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getPath()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v10, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v13, v1, Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;->src:Ljava/lang/String;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 656
    invoke-static {v8, v10}, Lorg/eclipse/jgit/util/FileUtils;->relativizeGitPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_27b

    :cond_25f
    const/4 v12, 0x0

    .line 661
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getPath()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v10, v1, Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;->src:Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 665
    :goto_27b
    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v8, v10}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v8

    const/4 v10, 0x3

    .line 664
    invoke-virtual {v3, v10, v8}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v8

    .line 666
    new-instance v10, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    iget-object v1, v1, Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;->dest:Ljava/lang/String;

    invoke-direct {v10, v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>(Ljava/lang/String;)V

    .line 667
    invoke-virtual {v10, v8}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 668
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->SYMLINK:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v10, v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 669
    invoke-virtual {v2, v10}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    goto :goto_21a

    :cond_299
    const/4 v12, 0x0

    .line 643
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;

    .line 644
    iget-object v8, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->callback:Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteReader;

    .line 645
    invoke-virtual {v7}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getRevision()Ljava/lang/String;

    move-result-object v10

    iget-object v13, v1, Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;->src:Ljava/lang/String;

    .line 644
    invoke-interface {v8, v14, v10, v13}, Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteReader;->readFileWithMode(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteFile;

    move-result-object v8

    .line 647
    invoke-virtual {v8}, Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteFile;->getContents()[B

    move-result-object v10

    const/4 v13, 0x3

    .line 646
    invoke-virtual {v3, v13, v10}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v10

    .line 648
    new-instance v15, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    iget-object v1, v1, Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;->dest:Ljava/lang/String;

    invoke-direct {v15, v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>(Ljava/lang/String;)V

    .line 649
    invoke-virtual {v15, v10}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 650
    invoke-virtual {v8}, Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteFile;->getFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    invoke-virtual {v15, v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 651
    invoke-virtual {v2, v15}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    :try_end_2c9
    .catchall {:try_start_195 .. :try_end_2c9} :catchall_2d1

    goto/16 :goto_20c

    :cond_2cb
    :goto_2cb
    move-object/from16 v0, v18

    move-object/from16 v1, v19

    goto/16 :goto_a5

    :catchall_2d1
    move-exception v0

    move-object v10, v0

    .line 711
    :try_start_2d3
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v10
    :try_end_2d7
    .catchall {:try_start_2d3 .. :try_end_2d7} :catchall_2d7

    :catchall_2d7
    move-exception v0

    goto :goto_2db

    :catchall_2d9
    move-exception v0

    const/4 v10, 0x0

    :goto_2db
    if-eqz v10, :cond_2e3

    if-eq v10, v0, :cond_2e4

    :try_start_2df
    invoke-virtual {v10, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2e4

    :cond_2e3
    move-object v10, v0

    :cond_2e4
    :goto_2e4
    throw v10
    :try_end_2e5
    .catch Lorg/eclipse/jgit/api/errors/GitAPIException; {:try_start_2df .. :try_end_2e5} :catch_2e9
    .catch Ljava/io/IOException; {:try_start_2df .. :try_end_2e5} :catch_2e7
    .catch Ljava/lang/InterruptedException; {:try_start_2df .. :try_end_2e5} :catch_2e5

    :catch_2e5
    move-exception v0

    goto :goto_2ea

    :catch_2e7
    move-exception v0

    goto :goto_2ea

    :catch_2e9
    move-exception v0

    .line 712
    :goto_2ea
    new-instance v1, Lorg/eclipse/jgit/gitrepo/RepoCommand$ManifestErrorException;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/gitrepo/RepoCommand$ManifestErrorException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 715
    :cond_2f0
    :try_start_2f0
    new-instance v10, Lorg/eclipse/jgit/api/Git;

    iget-object v1, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v10, v1}, Lorg/eclipse/jgit/api/Git;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_2f7
    .catchall {:try_start_2f0 .. :try_end_2f7} :catchall_345

    .line 716
    :try_start_2f7
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2fb
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_317

    .line 721
    invoke-virtual {v10}, Lorg/eclipse/jgit/api/Git;->commit()Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object v0

    invoke-static {}, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->get()Lorg/eclipse/jgit/gitrepo/internal/RepoText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->repoCommitMessage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/api/CommitCommand;->setMessage(Ljava/lang/String;)Lorg/eclipse/jgit/api/CommitCommand;

    move-result-object v0

    .line 722
    invoke-virtual {v0}, Lorg/eclipse/jgit/api/CommitCommand;->call()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0
    :try_end_313
    .catchall {:try_start_2f7 .. :try_end_313} :catchall_33c

    .line 723
    :try_start_313
    invoke-virtual {v10}, Lorg/eclipse/jgit/api/Git;->close()V
    :try_end_316
    .catchall {:try_start_313 .. :try_end_316} :catchall_345

    return-object v0

    .line 716
    :cond_317
    :try_start_317
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/gitrepo/RepoProject;

    .line 717
    invoke-virtual {v1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getPath()Ljava/lang/String;

    move-result-object v4

    .line 718
    invoke-virtual {v1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getRevision()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getCopyFiles()Ljava/util/List;

    move-result-object v6

    .line 719
    invoke-virtual {v1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getLinkFiles()Ljava/util/List;

    move-result-object v7

    move-object/from16 v1, p0

    move-object v8, v10

    .line 717
    invoke-direct/range {v1 .. v8}, Lorg/eclipse/jgit/gitrepo/RepoCommand;->addSubmodule(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Lorg/eclipse/jgit/api/Git;)V
    :try_end_33b
    .catchall {:try_start_317 .. :try_end_33b} :catchall_33c

    goto :goto_2fb

    :catchall_33c
    move-exception v0

    move-object v1, v0

    .line 723
    :try_start_33e
    invoke-virtual {v10}, Lorg/eclipse/jgit/api/Git;->close()V

    throw v1
    :try_end_342
    .catchall {:try_start_33e .. :try_end_342} :catchall_342

    :catchall_342
    move-exception v0

    move-object v10, v1

    goto :goto_347

    :catchall_345
    move-exception v0

    const/4 v10, 0x0

    :goto_347
    if-eqz v10, :cond_34f

    if-eq v10, v0, :cond_350

    :try_start_34b
    invoke-virtual {v10, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_350

    :cond_34f
    move-object v10, v0

    :cond_350
    :goto_350
    throw v10
    :try_end_351
    .catch Lorg/eclipse/jgit/api/errors/GitAPIException; {:try_start_34b .. :try_end_351} :catch_353
    .catch Ljava/io/IOException; {:try_start_34b .. :try_end_351} :catch_351

    :catch_351
    move-exception v0

    goto :goto_354

    :catch_353
    move-exception v0

    .line 724
    :goto_354
    new-instance v1, Lorg/eclipse/jgit/gitrepo/RepoCommand$ManifestErrorException;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/gitrepo/RepoCommand$ManifestErrorException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catchall_35a
    move-exception v0

    goto :goto_363

    :catch_35c
    move-exception v0

    .line 563
    :try_start_35d
    new-instance v1, Lorg/eclipse/jgit/gitrepo/RepoCommand$ManifestErrorException;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/gitrepo/RepoCommand$ManifestErrorException;-><init>(Ljava/lang/Throwable;)V

    throw v1
    :try_end_363
    .catchall {:try_start_35d .. :try_end_363} :catchall_35a

    .line 566
    :goto_363
    :try_start_363
    iget-object v1, v9, Lorg/eclipse/jgit/gitrepo/RepoCommand;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_368
    .catch Ljava/io/IOException; {:try_start_363 .. :try_end_368} :catch_368

    .line 570
    :catch_368
    throw v0
.end method

.method public setAuthor(Lorg/eclipse/jgit/lib/PersonIdent;)Lorg/eclipse/jgit/gitrepo/RepoCommand;
    .registers 2

    .line 503
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->author:Lorg/eclipse/jgit/lib/PersonIdent;

    return-object p0
.end method

.method public setBranch(Ljava/lang/String;)Lorg/eclipse/jgit/gitrepo/RepoCommand;
    .registers 2

    .line 381
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->branch:Ljava/lang/String;

    return-object p0
.end method

.method public setGroups(Ljava/lang/String;)Lorg/eclipse/jgit/gitrepo/RepoCommand;
    .registers 2

    .line 365
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->groupsParam:Ljava/lang/String;

    return-object p0
.end method

.method public setIgnoreRemoteFailures(Z)Lorg/eclipse/jgit/gitrepo/RepoCommand;
    .registers 2

    .line 488
    iput-boolean p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->ignoreRemoteFailures:Z

    return-object p0
.end method

.method public setIncludedFileReader(Lorg/eclipse/jgit/gitrepo/ManifestParser$IncludedFileReader;)Lorg/eclipse/jgit/gitrepo/RepoCommand;
    .registers 2

    .line 533
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->includedReader:Lorg/eclipse/jgit/gitrepo/ManifestParser$IncludedFileReader;

    return-object p0
.end method

.method public setInputStream(Ljava/io/InputStream;)Lorg/eclipse/jgit/gitrepo/RepoCommand;
    .registers 2

    .line 320
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->inputStream:Ljava/io/InputStream;

    return-object p0
.end method

.method public setPath(Ljava/lang/String;)Lorg/eclipse/jgit/gitrepo/RepoCommand;
    .registers 2

    .line 305
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->manifestPath:Ljava/lang/String;

    return-object p0
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/gitrepo/RepoCommand;
    .registers 2

    .line 468
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->monitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object p0
.end method

.method public setRecommendShallow(Z)Lorg/eclipse/jgit/gitrepo/RepoCommand;
    .registers 2

    .line 454
    iput-boolean p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->recordShallowSubmodules:Z

    return-object p0
.end method

.method public setRecordRemoteBranch(Z)Lorg/eclipse/jgit/gitrepo/RepoCommand;
    .registers 2

    .line 424
    iput-boolean p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->recordRemoteBranch:Z

    return-object p0
.end method

.method public setRecordSubmoduleLabels(Z)Lorg/eclipse/jgit/gitrepo/RepoCommand;
    .registers 2

    .line 439
    iput-boolean p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->recordSubmoduleLabels:Z

    return-object p0
.end method

.method public setRemoteReader(Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteReader;)Lorg/eclipse/jgit/gitrepo/RepoCommand;
    .registers 2

    .line 518
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->callback:Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteReader;

    return-object p0
.end method

.method public setTargetBranch(Ljava/lang/String;)Lorg/eclipse/jgit/gitrepo/RepoCommand;
    .registers 4

    .line 400
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "refs/heads/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->targetBranch:Ljava/lang/String;

    return-object p0
.end method

.method public setTargetURI(Ljava/lang/String;)Lorg/eclipse/jgit/gitrepo/RepoCommand;
    .registers 3

    .line 354
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "/"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->targetUri:Ljava/net/URI;

    return-object p0
.end method

.method public setURI(Ljava/lang/String;)Lorg/eclipse/jgit/gitrepo/RepoCommand;
    .registers 2

    .line 336
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand;->baseUri:Ljava/lang/String;

    return-object p0
.end method

###### Class org.eclipse.jgit.gitrepo.RepoCommand.DefaultRemoteReader (org.eclipse.jgit.gitrepo.RepoCommand$DefaultRemoteReader)
.class public Lorg/eclipse/jgit/gitrepo/RepoCommand$DefaultRemoteReader;
.super Ljava/lang/Object;
.source "RepoCommand.java"

# interfaces
.implements Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteReader;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/gitrepo/RepoCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DefaultRemoteReader"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 232
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public readFileWithMode(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteFile;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "jgit_"

    const-string v1, ".git"

    const/4 v2, 0x0

    .line 247
    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/util/FileUtils;->createTempDir(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x1

    .line 248
    :try_start_a
    invoke-static {}, Lorg/eclipse/jgit/api/Git;->cloneRepository()Lorg/eclipse/jgit/api/CloneCommand;

    move-result-object v3

    invoke-virtual {v3, v1}, Lorg/eclipse/jgit/api/CloneCommand;->setBare(Z)Lorg/eclipse/jgit/api/CloneCommand;

    move-result-object v3

    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/api/CloneCommand;->setDirectory(Ljava/io/File;)Lorg/eclipse/jgit/api/CloneCommand;

    move-result-object v3

    .line 249
    invoke-virtual {v3, p1}, Lorg/eclipse/jgit/api/CloneCommand;->setURI(Ljava/lang/String;)Lorg/eclipse/jgit/api/CloneCommand;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/api/CloneCommand;->call()Lorg/eclipse/jgit/api/Git;

    move-result-object v3
    :try_end_1e
    .catchall {:try_start_a .. :try_end_1e} :catchall_76

    .line 250
    :try_start_1e
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v4

    .line 251
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/gitrepo/RepoCommand$DefaultRemoteReader;->sha1(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    const/4 v5, 0x0

    if-eqz p1, :cond_5a

    .line 256
    invoke-virtual {v4, p1}, Lorg/eclipse/jgit/lib/Repository;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    .line 257
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p1

    invoke-static {v4, p3, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->forPath(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Lorg/eclipse/jgit/revwalk/RevTree;)Lorg/eclipse/jgit/treewalk/TreeWalk;

    move-result-object p1

    .line 261
    new-instance p2, Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteFile;

    .line 262
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p3

    invoke-virtual {p1, v5}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectId(I)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {p3, v4}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p3

    const v4, 0x7fffffff

    .line 263
    invoke-virtual {p3, v4}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes(I)[B

    move-result-object p3

    .line 264
    invoke-virtual {p1, v5}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFileMode(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    .line 261
    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteFile;-><init>([BLorg/eclipse/jgit/lib/FileMode;)V
    :try_end_51
    .catchall {:try_start_1e .. :try_end_51} :catchall_6e

    if-eqz v3, :cond_56

    .line 265
    :try_start_53
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->close()V
    :try_end_56
    .catchall {:try_start_53 .. :try_end_56} :catchall_76

    .line 266
    :cond_56
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    return-object p2

    .line 253
    :cond_5a
    :try_start_5a
    new-instance p1, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;

    .line 254
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->refNotResolved:Ljava/lang/String;

    new-array v2, v1, [Ljava/lang/Object;

    aput-object p2, v2, v5

    invoke-static {p3, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 253
    invoke-direct {p1, p2}, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_6e
    .catchall {:try_start_5a .. :try_end_6e} :catchall_6e

    :catchall_6e
    move-exception p1

    move-object v2, p1

    if-eqz v3, :cond_75

    .line 265
    :try_start_72
    invoke-virtual {v3}, Lorg/eclipse/jgit/api/Git;->close()V

    :cond_75
    throw v2
    :try_end_76
    .catchall {:try_start_72 .. :try_end_76} :catchall_76

    :catchall_76
    move-exception p1

    if-eqz v2, :cond_7f

    if-eq v2, p1, :cond_7e

    :try_start_7b
    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7e
    move-object p1, v2

    :cond_7f
    throw p1
    :try_end_80
    .catchall {:try_start_7b .. :try_end_80} :catchall_80

    :catchall_80
    move-exception p1

    .line 266
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 267
    throw p1
.end method

.method public sha1(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 237
    invoke-static {}, Lorg/eclipse/jgit/api/Git;->lsRemoteRepository()Lorg/eclipse/jgit/api/LsRemoteCommand;

    move-result-object v0

    .line 238
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/api/LsRemoteCommand;->setRemote(Ljava/lang/String;)Lorg/eclipse/jgit/api/LsRemoteCommand;

    move-result-object p1

    .line 239
    invoke-virtual {p1}, Lorg/eclipse/jgit/api/LsRemoteCommand;->callAsMap()Ljava/util/Map;

    move-result-object p1

    .line 240
    invoke-static {p1, p2}, Lorg/eclipse/jgit/lib/RefDatabase;->findRef(Ljava/util/Map;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    if-eqz p1, :cond_17

    .line 241
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    goto :goto_18

    :cond_17
    const/4 p1, 0x0

    :goto_18
    return-object p1
.end method

###### Class org.eclipse.jgit.gitrepo.RepoCommand.ManifestErrorException (org.eclipse.jgit.gitrepo.RepoCommand$ManifestErrorException)
.class Lorg/eclipse/jgit/gitrepo/RepoCommand$ManifestErrorException;
.super Lorg/eclipse/jgit/api/errors/GitAPIException;
.source "RepoCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/gitrepo/RepoCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ManifestErrorException"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/Throwable;)V
    .registers 3

    .line 274
    invoke-static {}, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->get()Lorg/eclipse/jgit/gitrepo/internal/RepoText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->invalidManifest:Ljava/lang/String;

    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class org.eclipse.jgit.gitrepo.RepoCommand.RemoteFile (org.eclipse.jgit.gitrepo.RepoCommand$RemoteFile)
.class public final Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteFile;
.super Ljava/lang/Object;
.source "RepoCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/gitrepo/RepoCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RemoteFile"
.end annotation


# instance fields
.field private final contents:[B

.field private final fileMode:Lorg/eclipse/jgit/lib/FileMode;


# direct methods
.method public constructor <init>([BLorg/eclipse/jgit/lib/FileMode;)V
    .registers 3

    .line 202
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 204
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteFile;->contents:[B

    .line 205
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/FileMode;

    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteFile;->fileMode:Lorg/eclipse/jgit/lib/FileMode;

    return-void
.end method


# virtual methods
.method public getContents()[B
    .registers 2

    .line 218
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteFile;->contents:[B

    return-object v0
.end method

.method public getFileMode()Lorg/eclipse/jgit/lib/FileMode;
    .registers 2

    .line 226
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteFile;->fileMode:Lorg/eclipse/jgit/lib/FileMode;

    return-object v0
.end method

###### Class org.eclipse.jgit.gitrepo.RepoCommand.RemoteReader (org.eclipse.jgit.gitrepo.RepoCommand$RemoteReader)
.class public interface abstract Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteReader;
.super Ljava/lang/Object;
.source "RepoCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/gitrepo/RepoCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "RemoteReader"
.end annotation


# virtual methods
.method public readFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 154
    invoke-interface {p0, p1, p2, p3}, Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteReader;->readFileWithMode(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteFile;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteFile;->getContents()[B

    move-result-object p1

    return-object p1
.end method

.method public abstract readFileWithMode(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteFile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract sha1(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation
.end method

###### Class org.eclipse.jgit.gitrepo.RepoCommand.RemoteUnavailableException (org.eclipse.jgit.gitrepo.RepoCommand$RemoteUnavailableException)
.class Lorg/eclipse/jgit/gitrepo/RepoCommand$RemoteUnavailableException;
.super Lorg/eclipse/jgit/api/errors/GitAPIException;
.source "RepoCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/gitrepo/RepoCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RemoteUnavailableException"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 5

    .line 281
    invoke-static {}, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->get()Lorg/eclipse/jgit/gitrepo/internal/RepoText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/gitrepo/internal/RepoText;->errorRemoteUnavailable:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;)V

    return-void
.end method
