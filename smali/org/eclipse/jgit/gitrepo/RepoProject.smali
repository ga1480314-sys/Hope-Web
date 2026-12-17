###### Class org.eclipse.jgit.gitrepo.RepoProject (org.eclipse.jgit.gitrepo.RepoProject)
.class public Lorg/eclipse/jgit/gitrepo/RepoProject;
.super Ljava/lang/Object;
.source "RepoProject.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;,
        Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;,
        Lorg/eclipse/jgit/gitrepo/RepoProject$ReferenceFile;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lorg/eclipse/jgit/gitrepo/RepoProject;",
        ">;"
    }
.end annotation


# instance fields
.field private final copyfiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;",
            ">;"
        }
    .end annotation
.end field

.field private defaultRevision:Ljava/lang/String;

.field private final groups:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final linkfiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;",
            ">;"
        }
    .end annotation
.end field

.field private final name:Ljava/lang/String;

.field private final path:Ljava/lang/String;

.field private recommendShallow:Ljava/lang/String;

.field private final remote:Ljava/lang/String;

.field private final revision:Ljava/lang/String;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 13

    .line 183
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/gitrepo/RepoProject;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;)V

    if-eqz p5, :cond_19

    .line 184
    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_19

    .line 185
    invoke-virtual {p0, p5}, Lorg/eclipse/jgit/gitrepo/RepoProject;->setGroups(Ljava/lang/String;)Lorg/eclipse/jgit/gitrepo/RepoProject;

    :cond_19
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 154
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->name:Ljava/lang/String;

    if-eqz p2, :cond_d

    .line 156
    iput-object p2, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->path:Ljava/lang/String;

    goto :goto_f

    .line 158
    :cond_d
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->path:Ljava/lang/String;

    .line 159
    :goto_f
    iput-object p3, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->revision:Ljava/lang/String;

    .line 160
    iput-object p4, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->remote:Ljava/lang/String;

    .line 161
    iput-object p5, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->groups:Ljava/util/Set;

    .line 162
    iput-object p6, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->recommendShallow:Ljava/lang/String;

    .line 163
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->copyfiles:Ljava/util/List;

    .line 164
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->linkfiles:Ljava/util/List;

    return-void
.end method

.method private getPathWithSlash()Ljava/lang/String;
    .registers 4

    .line 392
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->path:Ljava/lang/String;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 393
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->path:Ljava/lang/String;

    return-object v0

    .line 395
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->path:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public addCopyFile(Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;)V
    .registers 3

    .line 338
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->copyfiles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addCopyFiles(Ljava/util/Collection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;",
            ">;)V"
        }
    .end annotation

    .line 349
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->copyfiles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public addLinkFile(Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;)V
    .registers 3

    .line 368
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->linkfiles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addLinkFiles(Ljava/util/Collection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;",
            ">;)V"
        }
    .end annotation

    .line 379
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->linkfiles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public clearCopyFiles()V
    .registers 2

    .line 358
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->copyfiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public clearLinkFiles()V
    .registers 2

    .line 388
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->linkfiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 1
    check-cast p1, Lorg/eclipse/jgit/gitrepo/RepoProject;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->compareTo(Lorg/eclipse/jgit/gitrepo/RepoProject;)I

    move-result p1

    return p1
.end method

.method public compareTo(Lorg/eclipse/jgit/gitrepo/RepoProject;)I
    .registers 3

    .line 440
    invoke-direct {p0}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getPathWithSlash()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getPathWithSlash()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 424
    instance-of v0, p1, Lorg/eclipse/jgit/gitrepo/RepoProject;

    if-eqz v0, :cond_13

    .line 425
    check-cast p1, Lorg/eclipse/jgit/gitrepo/RepoProject;

    .line 426
    invoke-direct {p0}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getPathWithSlash()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getPathWithSlash()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_13
    const/4 p1, 0x0

    return p1
.end method

.method public getCopyFiles()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;",
            ">;"
        }
    .end annotation

    .line 259
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->copyfiles:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getGroups()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 308
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->groups:Ljava/util/Set;

    return-object v0
.end method

.method public getLinkFiles()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;",
            ">;"
        }
    .end annotation

    .line 269
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->linkfiles:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 232
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .registers 2

    .line 241
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getRecommendShallow()Ljava/lang/String;
    .registers 2

    .line 318
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->recommendShallow:Ljava/lang/String;

    return-object v0
.end method

.method public getRemote()Ljava/lang/String;
    .registers 2

    .line 287
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->remote:Ljava/lang/String;

    return-object v0
.end method

.method public getRevision()Ljava/lang/String;
    .registers 2

    .line 250
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->revision:Ljava/lang/String;

    if-nez v0, :cond_6

    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->defaultRevision:Ljava/lang/String;

    :cond_6
    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .registers 2

    .line 278
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->url:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    .line 434
    invoke-direct {p0}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getPathWithSlash()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public inGroup(Ljava/lang/String;)Z
    .registers 3

    .line 298
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->groups:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public isAncestorOf(Ljava/lang/String;)Z
    .registers 3

    .line 418
    invoke-direct {p0}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getPathWithSlash()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public isAncestorOf(Lorg/eclipse/jgit/gitrepo/RepoProject;)Z
    .registers 2

    .line 406
    invoke-direct {p1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->getPathWithSlash()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/gitrepo/RepoProject;->isAncestorOf(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public setDefaultRevision(Ljava/lang/String;)Lorg/eclipse/jgit/gitrepo/RepoProject;
    .registers 2

    .line 222
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->defaultRevision:Ljava/lang/String;

    return-object p0
.end method

.method public setGroups(Ljava/lang/String;)Lorg/eclipse/jgit/gitrepo/RepoProject;
    .registers 4

    .line 209
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->groups:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 210
    iget-object v0, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->groups:Ljava/util/Set;

    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public setRecommendShallow(Ljava/lang/String;)V
    .registers 2

    .line 329
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->recommendShallow:Ljava/lang/String;

    return-void
.end method

.method public setUrl(Ljava/lang/String;)Lorg/eclipse/jgit/gitrepo/RepoProject;
    .registers 2

    .line 196
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoProject;->url:Ljava/lang/String;

    return-object p0
.end method

###### Class org.eclipse.jgit.gitrepo.RepoProject.CopyFile (org.eclipse.jgit.gitrepo.RepoProject$CopyFile)
.class public Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;
.super Lorg/eclipse/jgit/gitrepo/RepoProject$ReferenceFile;
.source "RepoProject.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/gitrepo/RepoProject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CopyFile"
.end annotation


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 89
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/gitrepo/RepoProject$ReferenceFile;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public copy()V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 98
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v1

    .line 99
    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v3, p0, Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;->path:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;->src:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 98
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 100
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v2

    iget-object v3, p0, Lorg/eclipse/jgit/gitrepo/RepoProject$CopyFile;->dest:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 101
    :try_start_34
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_39
    .catchall {:try_start_34 .. :try_end_39} :catchall_71

    .line 102
    :try_start_39
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3e
    .catchall {:try_start_39 .. :try_end_3e} :catchall_63

    .line 103
    :try_start_3e
    invoke-virtual {v3}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v6

    .line 104
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v5

    const-wide/16 v7, 0x0

    invoke-virtual {v6}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v9

    invoke-virtual/range {v5 .. v10}, Ljava/nio/channels/FileChannel;->transferFrom(Ljava/nio/channels/ReadableByteChannel;JJ)J
    :try_end_4f
    .catchall {:try_start_3e .. :try_end_4f} :catchall_5d

    .line 105
    :try_start_4f
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_63

    :try_start_52
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_71

    .line 106
    invoke-virtual {v0}, Ljava/io/File;->canExecute()Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/File;->setExecutable(Z)Z

    return-void

    :catchall_5d
    move-exception v0

    move-object v2, v0

    .line 105
    :try_start_5f
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    throw v2
    :try_end_63
    .catchall {:try_start_5f .. :try_end_63} :catchall_63

    :catchall_63
    move-exception v0

    if-eqz v2, :cond_6c

    if-eq v2, v0, :cond_6d

    :try_start_68
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_6d

    :cond_6c
    move-object v2, v0

    :cond_6d
    :goto_6d
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    throw v2
    :try_end_71
    .catchall {:try_start_68 .. :try_end_71} :catchall_71

    :catchall_71
    move-exception v0

    if-eqz v2, :cond_7a

    if-eq v2, v0, :cond_79

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_79
    move-object v0, v2

    :cond_7a
    throw v0
.end method

###### Class org.eclipse.jgit.gitrepo.RepoProject.LinkFile (org.eclipse.jgit.gitrepo.RepoProject$LinkFile)
.class public Lorg/eclipse/jgit/gitrepo/RepoProject$LinkFile;
.super Lorg/eclipse/jgit/gitrepo/RepoProject$ReferenceFile;
.source "RepoProject.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/gitrepo/RepoProject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LinkFile"
.end annotation


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 127
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/gitrepo/RepoProject$ReferenceFile;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class org.eclipse.jgit.gitrepo.RepoProject.ReferenceFile (org.eclipse.jgit.gitrepo.RepoProject$ReferenceFile)
.class public Lorg/eclipse/jgit/gitrepo/RepoProject$ReferenceFile;
.super Ljava/lang/Object;
.source "RepoProject.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/gitrepo/RepoProject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ReferenceFile"
.end annotation


# instance fields
.field final dest:Ljava/lang/String;

.field final path:Ljava/lang/String;

.field final repo:Lorg/eclipse/jgit/lib/Repository;

.field final src:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lorg/eclipse/jgit/gitrepo/RepoProject$ReferenceFile;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 68
    iput-object p2, p0, Lorg/eclipse/jgit/gitrepo/RepoProject$ReferenceFile;->path:Ljava/lang/String;

    .line 69
    iput-object p3, p0, Lorg/eclipse/jgit/gitrepo/RepoProject$ReferenceFile;->src:Ljava/lang/String;

    .line 70
    iput-object p4, p0, Lorg/eclipse/jgit/gitrepo/RepoProject$ReferenceFile;->dest:Ljava/lang/String;

    return-void
.end method
