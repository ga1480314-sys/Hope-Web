###### Class org.eclipse.jgit.api.SubmoduleDeinitCommand (org.eclipse.jgit.api.SubmoduleDeinitCommand)
.class public Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "SubmoduleDeinitCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$NoSuchSubmoduleException;,
        Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Ljava/util/Collection<",
        "Lorg/eclipse/jgit/api/SubmoduleDeinitResult;",
        ">;>;"
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$api$SubmoduleDeinitCommand$SubmoduleDeinitStatus:[I


# instance fields
.field private force:Z

.field private final paths:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$api$SubmoduleDeinitCommand$SubmoduleDeinitStatus()[I
    .registers 3

    .line 53
    sget-object v0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->$SWITCH_TABLE$org$eclipse$jgit$api$SubmoduleDeinitCommand$SubmoduleDeinitStatus:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->values()[Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->ALREADY_DEINITIALIZED:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->DIRTY:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->FORCED:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->SUCCESS:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    sput-object v0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->$SWITCH_TABLE$org$eclipse$jgit$api$SubmoduleDeinitCommand$SubmoduleDeinitStatus:[I

    return-object v0
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 66
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 67
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->paths:Ljava/util/Collection;

    return-void
.end method

.method private checkDirty(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/lang/String;)Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 167
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v1, "HEAD"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-eqz v0, :cond_c3

    .line 172
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    .line 173
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p1

    const/4 v0, 0x0

    .line 176
    :try_start_17
    iget-object v1, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v1, p1, p2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->forPath(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    move-result-object p1
    :try_end_1d
    .catchall {:try_start_17 .. :try_end_1d} :catchall_b9

    .line 177
    :try_start_1d
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getHead()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    if-nez p2, :cond_2b

    .line 180
    sget-object p2, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->ALREADY_DEINITIALIZED:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;
    :try_end_25
    .catchall {:try_start_1d .. :try_end_25} :catchall_b1

    if-eqz p1, :cond_2a

    .line 187
    :try_start_27
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_b9

    :cond_2a
    return-object p2

    .line 182
    :cond_2b
    :try_start_2b
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {p2, v1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-nez v1, :cond_3d

    .line 185
    sget-object p2, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->DIRTY:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;
    :try_end_37
    .catchall {:try_start_2b .. :try_end_37} :catchall_b1

    if-eqz p1, :cond_3c

    .line 187
    :try_start_39
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    :cond_3c
    return-object p2

    :cond_3d
    if-eqz p1, :cond_42

    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V
    :try_end_42
    .catchall {:try_start_39 .. :try_end_42} :catchall_b9

    .line 189
    :cond_42
    :try_start_42
    iget-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->forIndex(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    move-result-object p1
    :try_end_48
    .catchall {:try_start_42 .. :try_end_48} :catchall_a7

    .line 190
    :try_start_48
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->next()Z

    move-result v1

    if-nez v1, :cond_56

    .line 193
    sget-object p2, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->DIRTY:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;
    :try_end_50
    .catchall {:try_start_48 .. :try_end_50} :catchall_9f

    if-eqz p1, :cond_55

    .line 206
    :try_start_52
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_a7

    :cond_55
    return-object p2

    .line 195
    :cond_56
    :try_start_56
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {p2, v1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p2

    if-nez p2, :cond_68

    .line 198
    sget-object p2, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->DIRTY:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;
    :try_end_62
    .catchall {:try_start_56 .. :try_end_62} :catchall_9f

    if-eqz p1, :cond_67

    .line 206
    :try_start_64
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V
    :try_end_67
    .catchall {:try_start_64 .. :try_end_67} :catchall_a7

    :cond_67
    return-object p2

    .line 201
    :cond_68
    :try_start_68
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object p2
    :try_end_6c
    .catchall {:try_start_68 .. :try_end_6c} :catchall_95

    .line 202
    :try_start_6c
    invoke-static {p2}, Lorg/eclipse/jgit/api/Git;->wrap(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/api/Git;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/Git;->status()Lorg/eclipse/jgit/api/StatusCommand;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/api/StatusCommand;->call()Lorg/eclipse/jgit/api/Status;

    move-result-object v1

    .line 203
    invoke-virtual {v1}, Lorg/eclipse/jgit/api/Status;->isClean()Z

    move-result v1

    if-eqz v1, :cond_81

    sget-object v1, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->SUCCESS:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    goto :goto_83

    .line 204
    :cond_81
    sget-object v1, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->DIRTY:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;
    :try_end_83
    .catchall {:try_start_6c .. :try_end_83} :catchall_8e

    :goto_83
    if-eqz p2, :cond_88

    .line 205
    :try_start_85
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/Repository;->close()V
    :try_end_88
    .catchall {:try_start_85 .. :try_end_88} :catchall_95

    :cond_88
    if-eqz p1, :cond_8d

    .line 206
    :try_start_8a
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V
    :try_end_8d
    .catchall {:try_start_8a .. :try_end_8d} :catchall_a7

    :cond_8d
    return-object v1

    :catchall_8e
    move-exception v0

    if-eqz p2, :cond_94

    .line 205
    :try_start_91
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/Repository;->close()V

    :cond_94
    throw v0
    :try_end_95
    .catchall {:try_start_91 .. :try_end_95} :catchall_95

    :catchall_95
    move-exception p2

    if-eqz v0, :cond_9e

    if-eq v0, p2, :cond_9d

    :try_start_9a
    invoke-virtual {v0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9d
    move-object p2, v0

    :cond_9e
    throw p2
    :try_end_9f
    .catchall {:try_start_9a .. :try_end_9f} :catchall_9f

    :catchall_9f
    move-exception p2

    move-object v0, p2

    if-eqz p1, :cond_a6

    .line 206
    :try_start_a3
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    :cond_a6
    throw v0
    :try_end_a7
    .catchall {:try_start_a3 .. :try_end_a7} :catchall_a7

    :catchall_a7
    move-exception p1

    if-eqz v0, :cond_b0

    if-eq v0, p1, :cond_af

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_af
    move-object p1, v0

    :cond_b0
    throw p1

    :catchall_b1
    move-exception p2

    move-object v0, p2

    if-eqz p1, :cond_b8

    .line 187
    :try_start_b5
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    :cond_b8
    throw v0
    :try_end_b9
    .catchall {:try_start_b5 .. :try_end_b9} :catchall_b9

    :catchall_b9
    move-exception p1

    if-eqz v0, :cond_c2

    if-eq v0, p1, :cond_c1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c1
    move-object p1, v0

    :cond_c2
    throw p1

    .line 169
    :cond_c3
    new-instance p1, Lorg/eclipse/jgit/api/errors/NoHeadException;

    .line 170
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->invalidRepositoryStateNoHead:Ljava/lang/String;

    .line 169
    invoke-direct {p1, p2}, Lorg/eclipse/jgit/api/errors/NoHeadException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private deinit(Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 141
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_26

    .line 145
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_25

    .line 147
    array-length v0, p1

    :goto_1a
    if-lt v2, v0, :cond_1d

    goto :goto_25

    :cond_1d
    aget-object v1, p1, v2

    .line 148
    invoke-static {v1, v3}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_25
    :goto_25
    return-void

    .line 142
    :cond_26
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 143
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->expectedDirectoryNotSubmodule:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v2

    .line 142
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private submoduleExists(Ljava/lang/String;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 221
    invoke-static {p1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object p1

    const/4 v0, 0x0

    .line 222
    :try_start_5
    iget-object v1, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->forIndex(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    move-result-object v1
    :try_end_b
    .catchall {:try_start_5 .. :try_end_b} :catchall_21

    .line 223
    :try_start_b
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->next()Z

    move-result p1
    :try_end_13
    .catchall {:try_start_b .. :try_end_13} :catchall_19

    if-eqz v1, :cond_18

    .line 224
    :try_start_15
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    :cond_18
    return p1

    :catchall_19
    move-exception p1

    move-object v0, p1

    if-eqz v1, :cond_20

    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    :cond_20
    throw v0
    :try_end_21
    .catchall {:try_start_15 .. :try_end_21} :catchall_21

    :catchall_21
    move-exception p1

    if-eqz v0, :cond_2a

    if-eq v0, p1, :cond_29

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_29
    move-object p1, v0

    :cond_2a
    throw p1
.end method


# virtual methods
.method public addPath(Ljava/lang/String;)Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;
    .registers 3

    .line 235
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->paths:Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->call()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/Collection;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/api/SubmoduleDeinitResult;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 81
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->checkCallable()V

    .line 83
    :try_start_3
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->paths:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 84
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 86
    :cond_10
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->paths:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_c2

    .line 91
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->paths:Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V
    :try_end_27
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_3 .. :try_end_27} :catch_e1
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_27} :catch_d6

    const/4 v1, 0x0

    .line 92
    :try_start_28
    new-instance v2, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_2f
    .catchall {:try_start_28 .. :try_end_2f} :catchall_b8

    .line 93
    :try_start_2f
    iget-object v3, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v3}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->forIndex(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    move-result-object v3
    :try_end_35
    .catchall {:try_start_2f .. :try_end_35} :catchall_aa

    .line 94
    :try_start_35
    iget-object v4, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->paths:Ljava/util/Collection;

    invoke-static {v4}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;->createFromStrings(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    .line 95
    iget-object v4, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v4

    .line 96
    :goto_44
    invoke-virtual {v3}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->next()Z

    move-result v5
    :try_end_48
    .catchall {:try_start_35 .. :try_end_48} :catchall_a2

    if-nez v5, :cond_53

    if-eqz v3, :cond_4f

    .line 122
    :try_start_4c
    invoke-virtual {v3}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_aa

    :cond_4f
    :try_start_4f
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_b8

    return-object v0

    .line 97
    :cond_53
    :try_start_53
    invoke-virtual {v3}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getPath()Ljava/lang/String;

    move-result-object v5

    .line 98
    invoke-virtual {v3}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getModuleName()Ljava/lang/String;

    move-result-object v6

    .line 99
    invoke-direct {p0, v2, v5}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->checkDirty(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/lang/String;)Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    move-result-object v7

    .line 100
    invoke-static {}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->$SWITCH_TABLE$org$eclipse$jgit$api$SubmoduleDeinitCommand$SubmoduleDeinitStatus()[I

    move-result-object v8

    invoke-virtual {v7}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->ordinal()I

    move-result v9

    aget v8, v8, v9

    const/4 v9, 0x1

    if-eq v8, v9, :cond_94

    const/4 v10, 0x2

    if-eq v8, v10, :cond_91

    const/4 v10, 0x4

    if-ne v8, v10, :cond_7c

    .line 107
    iget-boolean v8, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->force:Z

    if-eqz v8, :cond_94

    .line 108
    invoke-direct {p0, v5}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->deinit(Ljava/lang/String;)V

    .line 109
    sget-object v7, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->FORCED:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    goto :goto_94

    .line 113
    :cond_7c
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 114
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->unexpectedSubmoduleStatus:Ljava/lang/String;

    new-array v4, v9, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v7, v4, v5

    .line 113
    invoke-static {v1, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 102
    :cond_91
    invoke-direct {p0, v5}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->deinit(Ljava/lang/String;)V

    :cond_94
    :goto_94
    const-string v8, "submodule"

    .line 118
    invoke-virtual {v4, v8, v6}, Lorg/eclipse/jgit/lib/StoredConfig;->unsetSection(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    new-instance v6, Lorg/eclipse/jgit/api/SubmoduleDeinitResult;

    invoke-direct {v6, v5, v7}, Lorg/eclipse/jgit/api/SubmoduleDeinitResult;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_a1
    .catchall {:try_start_53 .. :try_end_a1} :catchall_a2

    goto :goto_44

    :catchall_a2
    move-exception v0

    move-object v1, v0

    if-eqz v3, :cond_a9

    .line 122
    :try_start_a6
    invoke-virtual {v3}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    :cond_a9
    throw v1
    :try_end_aa
    .catchall {:try_start_a6 .. :try_end_aa} :catchall_aa

    :catchall_aa
    move-exception v0

    if-eqz v1, :cond_b3

    if-eq v1, v0, :cond_b4

    :try_start_af
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_b4

    :cond_b3
    move-object v1, v0

    :cond_b4
    :goto_b4
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v1
    :try_end_b8
    .catchall {:try_start_af .. :try_end_b8} :catchall_b8

    :catchall_b8
    move-exception v0

    if-eqz v1, :cond_c1

    if-eq v1, v0, :cond_c0

    :try_start_bd
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c0
    move-object v0, v1

    :cond_c1
    throw v0

    .line 86
    :cond_c2
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 87
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->submoduleExists(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d0

    goto/16 :goto_16

    .line 88
    :cond_d0
    new-instance v0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$NoSuchSubmoduleException;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$NoSuchSubmoduleException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_d6
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_bd .. :try_end_d6} :catch_e1
    .catch Ljava/io/IOException; {:try_start_bd .. :try_end_d6} :catch_d6

    :catch_d6
    move-exception v0

    .line 127
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_e1
    move-exception v0

    .line 125
    new-instance v1, Lorg/eclipse/jgit/api/errors/InvalidConfigurationException;

    invoke-virtual {v0}, Lorg/eclipse/jgit/errors/ConfigInvalidException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/InvalidConfigurationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setForce(Z)Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;
    .registers 2

    .line 247
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;->force:Z

    return-object p0
.end method

###### Class org.eclipse.jgit.api.SubmoduleDeinitCommand.NoSuchSubmoduleException (org.eclipse.jgit.api.SubmoduleDeinitCommand$NoSuchSubmoduleException)
.class public Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$NoSuchSubmoduleException;
.super Lorg/eclipse/jgit/api/errors/GitAPIException;
.source "SubmoduleDeinitCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NoSuchSubmoduleException"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 5

    .line 265
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->noSuchSubmodule:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;)V

    return-void
.end method

###### Class org.eclipse.jgit.api.SubmoduleDeinitCommand.SubmoduleDeinitStatus (org.eclipse.jgit.api.SubmoduleDeinitCommand$SubmoduleDeinitStatus)
.class public final enum Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;
.super Ljava/lang/Enum;
.source "SubmoduleDeinitCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/SubmoduleDeinitCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SubmoduleDeinitStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ALREADY_DEINITIALIZED:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

.field public static final enum DIRTY:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

.field public static final enum FORCED:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

.field public static final enum SUCCESS:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 273
    new-instance v0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    const-string v1, "ALREADY_DEINITIALIZED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;-><init>(Ljava/lang/String;I)V

    .line 276
    sput-object v0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->ALREADY_DEINITIALIZED:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    .line 277
    new-instance v1, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    const-string v3, "SUCCESS"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;-><init>(Ljava/lang/String;I)V

    .line 280
    sput-object v1, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->SUCCESS:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    .line 281
    new-instance v3, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    const-string v5, "FORCED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;-><init>(Ljava/lang/String;I)V

    .line 284
    sput-object v3, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->FORCED:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    .line 285
    new-instance v5, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    const-string v7, "DIRTY"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;-><init>(Ljava/lang/String;I)V

    .line 288
    sput-object v5, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->DIRTY:Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    const/4 v7, 0x4

    new-array v7, v7, [Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    .line 272
    sput-object v7, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->ENUM$VALUES:[Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 272
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;->ENUM$VALUES:[Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/api/SubmoduleDeinitCommand$SubmoduleDeinitStatus;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
