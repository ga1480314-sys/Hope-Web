###### Class org.eclipse.jgit.revwalk.FollowFilter (org.eclipse.jgit.revwalk.FollowFilter)
.class public Lorg/eclipse/jgit/revwalk/FollowFilter;
.super Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
.source "FollowFilter.java"


# instance fields
.field final cfg:Lorg/eclipse/jgit/diff/DiffConfig;

.field private final path:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

.field private renameCallback:Lorg/eclipse/jgit/revwalk/RenameCallback;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/treewalk/filter/PathFilter;Lorg/eclipse/jgit/diff/DiffConfig;)V
    .registers 3

    .line 65
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;-><init>()V

    .line 66
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/FollowFilter;->path:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    .line 67
    iput-object p2, p0, Lorg/eclipse/jgit/revwalk/FollowFilter;->cfg:Lorg/eclipse/jgit/diff/DiffConfig;

    return-void
.end method

.method public static create(Ljava/lang/String;Lorg/eclipse/jgit/diff/DiffConfig;)Lorg/eclipse/jgit/revwalk/FollowFilter;
    .registers 3

    .line 57
    new-instance v0, Lorg/eclipse/jgit/revwalk/FollowFilter;

    invoke-static {p0}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/revwalk/FollowFilter;-><init>(Lorg/eclipse/jgit/treewalk/filter/PathFilter;Lorg/eclipse/jgit/diff/DiffConfig;)V

    return-object v0
.end method


# virtual methods
.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/FollowFilter;->clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 4

    .line 97
    new-instance v0, Lorg/eclipse/jgit/revwalk/FollowFilter;

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/FollowFilter;->path:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->clone()Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/FollowFilter;->cfg:Lorg/eclipse/jgit/diff/DiffConfig;

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/revwalk/FollowFilter;-><init>(Lorg/eclipse/jgit/treewalk/filter/PathFilter;Lorg/eclipse/jgit/diff/DiffConfig;)V

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .registers 2

    .line 77
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FollowFilter;->path:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRenameCallback()Lorg/eclipse/jgit/revwalk/RenameCallback;
    .registers 2

    .line 116
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FollowFilter;->renameCallback:Lorg/eclipse/jgit/revwalk/RenameCallback;

    return-object v0
.end method

.method public include(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FollowFilter;->path:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->include(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z

    move-result v0

    if-eqz v0, :cond_12

    sget-object v0, Lorg/eclipse/jgit/revwalk/FollowFilter;->ANY_DIFF:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->include(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method public setRenameCallback(Lorg/eclipse/jgit/revwalk/RenameCallback;)V
    .registers 2

    .line 126
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/FollowFilter;->renameCallback:Lorg/eclipse/jgit/revwalk/RenameCallback;

    return-void
.end method

.method public shouldBeRecursive()Z
    .registers 2

    .line 91
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FollowFilter;->path:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->shouldBeRecursive()Z

    move-result v0

    if-nez v0, :cond_12

    sget-object v0, Lorg/eclipse/jgit/revwalk/FollowFilter;->ANY_DIFF:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->shouldBeRecursive()Z

    move-result v0

    if-nez v0, :cond_12

    const/4 v0, 0x0

    return v0

    :cond_12
    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(FOLLOW("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/FollowFilter;->path:Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") AND "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 106
    sget-object v1, Lorg/eclipse/jgit/revwalk/FollowFilter;->ANY_DIFF:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 104
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
