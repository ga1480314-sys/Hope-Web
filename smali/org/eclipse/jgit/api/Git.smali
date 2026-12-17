###### Class org.eclipse.jgit.api.Git (org.eclipse.jgit.api.Git)
.class public Lorg/eclipse/jgit/api/Git;
.super Ljava/lang/Object;
.source "Git.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field private final closeRepo:Z

.field private final repo:Lorg/eclipse/jgit/lib/Repository;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    const/4 v0, 0x0

    .line 199
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/api/Git;-><init>(Lorg/eclipse/jgit/lib/Repository;Z)V

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/lib/Repository;Z)V
    .registers 3

    .line 202
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 203
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/Repository;

    iput-object p1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 204
    iput-boolean p2, p0, Lorg/eclipse/jgit/api/Git;->closeRepo:Z

    return-void
.end method

.method public static cloneRepository()Lorg/eclipse/jgit/api/CloneCommand;
    .registers 1

    .line 148
    new-instance v0, Lorg/eclipse/jgit/api/CloneCommand;

    invoke-direct {v0}, Lorg/eclipse/jgit/api/CloneCommand;-><init>()V

    return-object v0
.end method

.method public static init()Lorg/eclipse/jgit/api/InitCommand;
    .registers 1

    .line 172
    new-instance v0, Lorg/eclipse/jgit/api/InitCommand;

    invoke-direct {v0}, Lorg/eclipse/jgit/api/InitCommand;-><init>()V

    return-object v0
.end method

.method public static lsRemoteRepository()Lorg/eclipse/jgit/api/LsRemoteCommand;
    .registers 2

    .line 158
    new-instance v0, Lorg/eclipse/jgit/api/LsRemoteCommand;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/LsRemoteCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public static open(Ljava/io/File;)Lorg/eclipse/jgit/api/Git;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    sget-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    invoke-static {p0, v0}, Lorg/eclipse/jgit/api/Git;->open(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/api/Git;

    move-result-object p0

    return-object p0
.end method

.method public static open(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/api/Git;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    invoke-static {p0, p1}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->lenient(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;

    move-result-object p0

    .line 92
    new-instance v0, Lorg/eclipse/jgit/lib/RepositoryBuilder;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/RepositoryBuilder;-><init>()V

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->setFS(Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/RepositoryBuilder;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->getFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->setGitDir(Ljava/io/File;)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/RepositoryBuilder;

    const/4 p1, 0x1

    .line 93
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->setMustExist(Z)Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/RepositoryBuilder;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/RepositoryBuilder;->build()Lorg/eclipse/jgit/lib/Repository;

    move-result-object p0

    .line 94
    new-instance v0, Lorg/eclipse/jgit/api/Git;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/api/Git;-><init>(Lorg/eclipse/jgit/lib/Repository;Z)V

    return-object v0
.end method

.method public static shutdown()V
    .registers 1

    .line 180
    invoke-static {}, Lorg/eclipse/jgit/lib/internal/WorkQueue;->getExecutor()Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    .line 181
    invoke-static {}, Lorg/eclipse/jgit/nls/NLS;->clear()V

    return-void
.end method

.method public static wrap(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/api/Git;
    .registers 2

    .line 108
    new-instance v0, Lorg/eclipse/jgit/api/Git;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/api/Git;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method


# virtual methods
.method public add()Lorg/eclipse/jgit/api/AddCommand;
    .registers 3

    .line 315
    new-instance v0, Lorg/eclipse/jgit/api/AddCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/AddCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public apply()Lorg/eclipse/jgit/api/ApplyCommand;
    .registers 3

    .line 696
    new-instance v0, Lorg/eclipse/jgit/api/ApplyCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/ApplyCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public archive()Lorg/eclipse/jgit/api/ArchiveCommand;
    .registers 3

    .line 464
    new-instance v0, Lorg/eclipse/jgit/api/ArchiveCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/ArchiveCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public blame()Lorg/eclipse/jgit/api/BlameCommand;
    .registers 3

    .line 542
    new-instance v0, Lorg/eclipse/jgit/api/BlameCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/BlameCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public branchCreate()Lorg/eclipse/jgit/api/CreateBranchCommand;
    .registers 3

    .line 264
    new-instance v0, Lorg/eclipse/jgit/api/CreateBranchCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/CreateBranchCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public branchDelete()Lorg/eclipse/jgit/api/DeleteBranchCommand;
    .registers 3

    .line 273
    new-instance v0, Lorg/eclipse/jgit/api/DeleteBranchCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/DeleteBranchCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public branchList()Lorg/eclipse/jgit/api/ListBranchCommand;
    .registers 3

    .line 282
    new-instance v0, Lorg/eclipse/jgit/api/ListBranchCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/ListBranchCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public branchRename()Lorg/eclipse/jgit/api/RenameBranchCommand;
    .registers 3

    .line 301
    new-instance v0, Lorg/eclipse/jgit/api/RenameBranchCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RenameBranchCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public checkout()Lorg/eclipse/jgit/api/CheckoutCommand;
    .registers 3

    .line 426
    new-instance v0, Lorg/eclipse/jgit/api/CheckoutCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/CheckoutCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public cherryPick()Lorg/eclipse/jgit/api/CherryPickCommand;
    .registers 3

    .line 371
    new-instance v0, Lorg/eclipse/jgit/api/CherryPickCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/CherryPickCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public clean()Lorg/eclipse/jgit/api/CleanCommand;
    .registers 3

    .line 528
    new-instance v0, Lorg/eclipse/jgit/api/CleanCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/CleanCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public close()V
    .registers 2

    .line 133
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/Git;->closeRepo:Z

    if-eqz v0, :cond_9

    .line 134
    iget-object v0, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->close()V

    :cond_9
    return-void
.end method

.method public commit()Lorg/eclipse/jgit/api/CommitCommand;
    .registers 3

    .line 218
    new-instance v0, Lorg/eclipse/jgit/api/CommitCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/CommitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public describe()Lorg/eclipse/jgit/api/DescribeCommand;
    .registers 3

    .line 732
    new-instance v0, Lorg/eclipse/jgit/api/DescribeCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/DescribeCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public diff()Lorg/eclipse/jgit/api/DiffCommand;
    .registers 3

    .line 570
    new-instance v0, Lorg/eclipse/jgit/api/DiffCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/DiffCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public fetch()Lorg/eclipse/jgit/api/FetchCommand;
    .registers 3

    .line 343
    new-instance v0, Lorg/eclipse/jgit/api/FetchCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/FetchCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public gc()Lorg/eclipse/jgit/api/GarbageCollectCommand;
    .registers 3

    .line 711
    new-instance v0, Lorg/eclipse/jgit/api/GarbageCollectCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/GarbageCollectCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public getRepository()Lorg/eclipse/jgit/lib/Repository;
    .registers 2

    .line 792
    iget-object v0, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    return-object v0
.end method

.method public log()Lorg/eclipse/jgit/api/LogCommand;
    .registers 3

    .line 232
    new-instance v0, Lorg/eclipse/jgit/api/LogCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/LogCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public lsRemote()Lorg/eclipse/jgit/api/LsRemoteCommand;
    .registers 3

    .line 514
    new-instance v0, Lorg/eclipse/jgit/api/LsRemoteCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/LsRemoteCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public merge()Lorg/eclipse/jgit/api/MergeCommand;
    .registers 3

    .line 246
    new-instance v0, Lorg/eclipse/jgit/api/MergeCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/MergeCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public nameRev()Lorg/eclipse/jgit/api/NameRevCommand;
    .registers 3

    .line 721
    new-instance v0, Lorg/eclipse/jgit/api/NameRevCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/NameRevCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public notesAdd()Lorg/eclipse/jgit/api/AddNoteCommand;
    .registers 3

    .line 473
    new-instance v0, Lorg/eclipse/jgit/api/AddNoteCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/AddNoteCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public notesList()Lorg/eclipse/jgit/api/ListNotesCommand;
    .registers 3

    .line 491
    new-instance v0, Lorg/eclipse/jgit/api/ListNotesCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/ListNotesCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public notesRemove()Lorg/eclipse/jgit/api/RemoveNoteCommand;
    .registers 3

    .line 482
    new-instance v0, Lorg/eclipse/jgit/api/RemoveNoteCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RemoveNoteCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public notesShow()Lorg/eclipse/jgit/api/ShowNoteCommand;
    .registers 3

    .line 500
    new-instance v0, Lorg/eclipse/jgit/api/ShowNoteCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/ShowNoteCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public pull()Lorg/eclipse/jgit/api/PullCommand;
    .registers 3

    .line 255
    new-instance v0, Lorg/eclipse/jgit/api/PullCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/PullCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public push()Lorg/eclipse/jgit/api/PushCommand;
    .registers 3

    .line 357
    new-instance v0, Lorg/eclipse/jgit/api/PushCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/PushCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public rebase()Lorg/eclipse/jgit/api/RebaseCommand;
    .registers 3

    .line 399
    new-instance v0, Lorg/eclipse/jgit/api/RebaseCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RebaseCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public reflog()Lorg/eclipse/jgit/api/ReflogCommand;
    .registers 3

    .line 556
    new-instance v0, Lorg/eclipse/jgit/api/ReflogCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/ReflogCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public remoteAdd()Lorg/eclipse/jgit/api/RemoteAddCommand;
    .registers 3

    .line 752
    new-instance v0, Lorg/eclipse/jgit/api/RemoteAddCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RemoteAddCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public remoteList()Lorg/eclipse/jgit/api/RemoteListCommand;
    .registers 3

    .line 742
    new-instance v0, Lorg/eclipse/jgit/api/RemoteListCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RemoteListCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public remoteRemove()Lorg/eclipse/jgit/api/RemoteRemoveCommand;
    .registers 3

    .line 762
    new-instance v0, Lorg/eclipse/jgit/api/RemoteRemoveCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RemoteRemoveCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public remoteSetUrl()Lorg/eclipse/jgit/api/RemoteSetUrlCommand;
    .registers 3

    .line 772
    new-instance v0, Lorg/eclipse/jgit/api/RemoteSetUrlCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RemoteSetUrlCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public reset()Lorg/eclipse/jgit/api/ResetCommand;
    .registers 3

    .line 440
    new-instance v0, Lorg/eclipse/jgit/api/ResetCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/ResetCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public revert()Lorg/eclipse/jgit/api/RevertCommand;
    .registers 3

    .line 385
    new-instance v0, Lorg/eclipse/jgit/api/RevertCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RevertCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public rm()Lorg/eclipse/jgit/api/RmCommand;
    .registers 3

    .line 412
    new-instance v0, Lorg/eclipse/jgit/api/RmCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RmCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public stashApply()Lorg/eclipse/jgit/api/StashApplyCommand;
    .registers 3

    .line 671
    new-instance v0, Lorg/eclipse/jgit/api/StashApplyCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/StashApplyCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public stashCreate()Lorg/eclipse/jgit/api/StashCreateCommand;
    .registers 3

    .line 661
    new-instance v0, Lorg/eclipse/jgit/api/StashCreateCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/StashCreateCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public stashDrop()Lorg/eclipse/jgit/api/StashDropCommand;
    .registers 3

    .line 681
    new-instance v0, Lorg/eclipse/jgit/api/StashDropCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/StashDropCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public stashList()Lorg/eclipse/jgit/api/StashListCommand;
    .registers 3

    .line 651
    new-instance v0, Lorg/eclipse/jgit/api/StashListCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/StashListCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public status()Lorg/eclipse/jgit/api/StatusCommand;
    .registers 3

    .line 454
    new-instance v0, Lorg/eclipse/jgit/api/StatusCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/StatusCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public submoduleAdd()Lorg/eclipse/jgit/api/SubmoduleAddCommand;
    .registers 3

    .line 589
    new-instance v0, Lorg/eclipse/jgit/api/SubmoduleAddCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/SubmoduleAddCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public submoduleDeinit()Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;
    .registers 3

    .line 611
    new-instance v0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public submoduleInit()Lorg/eclipse/jgit/api/SubmoduleInitCommand;
    .registers 3

    .line 600
    new-instance v0, Lorg/eclipse/jgit/api/SubmoduleInitCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/SubmoduleInitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public submoduleStatus()Lorg/eclipse/jgit/api/SubmoduleStatusCommand;
    .registers 3

    .line 621
    new-instance v0, Lorg/eclipse/jgit/api/SubmoduleStatusCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/SubmoduleStatusCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public submoduleSync()Lorg/eclipse/jgit/api/SubmoduleSyncCommand;
    .registers 3

    .line 632
    new-instance v0, Lorg/eclipse/jgit/api/SubmoduleSyncCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/SubmoduleSyncCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public submoduleUpdate()Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;
    .registers 3

    .line 642
    new-instance v0, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/SubmoduleUpdateCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public tag()Lorg/eclipse/jgit/api/TagCommand;
    .registers 3

    .line 329
    new-instance v0, Lorg/eclipse/jgit/api/TagCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/TagCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public tagDelete()Lorg/eclipse/jgit/api/DeleteTagCommand;
    .registers 3

    .line 579
    new-instance v0, Lorg/eclipse/jgit/api/DeleteTagCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/DeleteTagCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public tagList()Lorg/eclipse/jgit/api/ListTagCommand;
    .registers 3

    .line 292
    new-instance v0, Lorg/eclipse/jgit/api/ListTagCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/ListTagCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 798
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Git["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public verifySignature()Lorg/eclipse/jgit/api/VerifySignatureCommand;
    .registers 3

    .line 782
    new-instance v0, Lorg/eclipse/jgit/api/VerifySignatureCommand;

    iget-object v1, p0, Lorg/eclipse/jgit/api/Git;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/VerifySignatureCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method
