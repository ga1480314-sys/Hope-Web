###### Class org.eclipse.jgit.api.Status (org.eclipse.jgit.api.Status)
.class public Lorg/eclipse/jgit/api/Status;
.super Ljava/lang/Object;
.source "Status.java"


# instance fields
.field private final clean:Z

.field private final diff:Lorg/eclipse/jgit/lib/IndexDiff;

.field private final hasUncommittedChanges:Z


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/IndexDiff;)V
    .registers 5

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lorg/eclipse/jgit/api/Status;->diff:Lorg/eclipse/jgit/lib/IndexDiff;

    .line 48
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/IndexDiff;->getAdded()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_45

    .line 49
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/IndexDiff;->getChanged()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_45

    .line 50
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/IndexDiff;->getRemoved()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_45

    .line 51
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/IndexDiff;->getMissing()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_45

    .line 52
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/IndexDiff;->getModified()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_45

    .line 53
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/IndexDiff;->getConflicting()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_45

    move v0, v1

    goto :goto_46

    :cond_45
    move v0, v2

    .line 48
    :goto_46
    iput-boolean v0, p0, Lorg/eclipse/jgit/api/Status;->hasUncommittedChanges:Z

    if-nez v0, :cond_55

    .line 55
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/IndexDiff;->getUntracked()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_55

    move v1, v2

    .line 54
    :cond_55
    iput-boolean v1, p0, Lorg/eclipse/jgit/api/Status;->clean:Z

    return-void
.end method


# virtual methods
.method public getAdded()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lorg/eclipse/jgit/api/Status;->diff:Lorg/eclipse/jgit/lib/IndexDiff;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/IndexDiff;->getAdded()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getChanged()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lorg/eclipse/jgit/api/Status;->diff:Lorg/eclipse/jgit/lib/IndexDiff;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/IndexDiff;->getChanged()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getConflicting()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 157
    iget-object v0, p0, Lorg/eclipse/jgit/api/Status;->diff:Lorg/eclipse/jgit/lib/IndexDiff;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/IndexDiff;->getConflicting()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getConflictingStageState()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/IndexDiff$StageState;",
            ">;"
        }
    .end annotation

    .line 168
    iget-object v0, p0, Lorg/eclipse/jgit/api/Status;->diff:Lorg/eclipse/jgit/lib/IndexDiff;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/IndexDiff;->getConflictingStageStates()Ljava/util/Map;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getIgnoredNotInIndex()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 177
    iget-object v0, p0, Lorg/eclipse/jgit/api/Status;->diff:Lorg/eclipse/jgit/lib/IndexDiff;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/IndexDiff;->getIgnoredNotInIndex()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getMissing()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lorg/eclipse/jgit/api/Status;->diff:Lorg/eclipse/jgit/lib/IndexDiff;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/IndexDiff;->getMissing()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getModified()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 127
    iget-object v0, p0, Lorg/eclipse/jgit/api/Status;->diff:Lorg/eclipse/jgit/lib/IndexDiff;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/IndexDiff;->getModified()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getRemoved()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 106
    iget-object v0, p0, Lorg/eclipse/jgit/api/Status;->diff:Lorg/eclipse/jgit/lib/IndexDiff;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/IndexDiff;->getRemoved()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getUncommittedChanges()Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 189
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 190
    iget-object v1, p0, Lorg/eclipse/jgit/api/Status;->diff:Lorg/eclipse/jgit/lib/IndexDiff;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/IndexDiff;->getAdded()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 191
    iget-object v1, p0, Lorg/eclipse/jgit/api/Status;->diff:Lorg/eclipse/jgit/lib/IndexDiff;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/IndexDiff;->getChanged()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 192
    iget-object v1, p0, Lorg/eclipse/jgit/api/Status;->diff:Lorg/eclipse/jgit/lib/IndexDiff;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/IndexDiff;->getRemoved()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 193
    iget-object v1, p0, Lorg/eclipse/jgit/api/Status;->diff:Lorg/eclipse/jgit/lib/IndexDiff;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/IndexDiff;->getMissing()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 194
    iget-object v1, p0, Lorg/eclipse/jgit/api/Status;->diff:Lorg/eclipse/jgit/lib/IndexDiff;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/IndexDiff;->getModified()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 195
    iget-object v1, p0, Lorg/eclipse/jgit/api/Status;->diff:Lorg/eclipse/jgit/lib/IndexDiff;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/IndexDiff;->getConflicting()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public getUntracked()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 138
    iget-object v0, p0, Lorg/eclipse/jgit/api/Status;->diff:Lorg/eclipse/jgit/lib/IndexDiff;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/IndexDiff;->getUntracked()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getUntrackedFolders()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 147
    iget-object v0, p0, Lorg/eclipse/jgit/api/Status;->diff:Lorg/eclipse/jgit/lib/IndexDiff;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/IndexDiff;->getUntrackedFolders()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public hasUncommittedChanges()Z
    .registers 2

    .line 76
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/Status;->hasUncommittedChanges:Z

    return v0
.end method

.method public isClean()Z
    .registers 2

    .line 66
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/Status;->clean:Z

    return v0
.end method
