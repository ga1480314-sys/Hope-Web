###### Class org.eclipse.jgit.api.SubmoduleStatusCommand (org.eclipse.jgit.api.SubmoduleStatusCommand)
.class public Lorg/eclipse/jgit/api/SubmoduleStatusCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "SubmoduleStatusCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Lorg/eclipse/jgit/submodule/SubmoduleStatus;",
        ">;>;"
    }
.end annotation


# instance fields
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
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 48
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 49
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/SubmoduleStatusCommand;->paths:Ljava/util/Collection;

    return-void
.end method

.method private getStatus(Lorg/eclipse/jgit/submodule/SubmoduleWalk;)Lorg/eclipse/jgit/submodule/SubmoduleStatus;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 85
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 86
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 89
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getModulesPath()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_16

    .line 90
    new-instance p1, Lorg/eclipse/jgit/submodule/SubmoduleStatus;

    sget-object v2, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;->MISSING:Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    invoke-direct {p1, v2, v1, v0}, Lorg/eclipse/jgit/submodule/SubmoduleStatus;-><init>(Lorg/eclipse/jgit/submodule/SubmoduleStatusType;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-object p1

    .line 93
    :cond_16
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getConfigUrl()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_24

    .line 94
    new-instance p1, Lorg/eclipse/jgit/submodule/SubmoduleStatus;

    sget-object v2, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;->UNINITIALIZED:Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    invoke-direct {p1, v2, v1, v0}, Lorg/eclipse/jgit/submodule/SubmoduleStatus;-><init>(Lorg/eclipse/jgit/submodule/SubmoduleStatusType;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-object p1

    :cond_24
    const/4 v2, 0x0

    .line 99
    :try_start_25
    invoke-virtual {p1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object p1
    :try_end_29
    .catchall {:try_start_25 .. :try_end_29} :catchall_6b

    if-nez p1, :cond_38

    .line 101
    :try_start_2b
    new-instance v3, Lorg/eclipse/jgit/submodule/SubmoduleStatus;

    sget-object v4, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;->UNINITIALIZED:Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    invoke-direct {v3, v4, v1, v0}, Lorg/eclipse/jgit/submodule/SubmoduleStatus;-><init>(Lorg/eclipse/jgit/submodule/SubmoduleStatusType;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V
    :try_end_32
    .catchall {:try_start_2b .. :try_end_32} :catchall_63

    if-eqz p1, :cond_37

    .line 106
    :try_start_34
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->close()V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_6b

    :cond_37
    return-object v3

    :cond_38
    :try_start_38
    const-string v3, "HEAD"

    .line 105
    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3
    :try_end_3e
    .catchall {:try_start_38 .. :try_end_3e} :catchall_63

    if-eqz p1, :cond_43

    .line 106
    :try_start_40
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->close()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_6b

    :cond_43
    if-nez v3, :cond_4d

    .line 110
    new-instance p1, Lorg/eclipse/jgit/submodule/SubmoduleStatus;

    sget-object v2, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;->UNINITIALIZED:Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    invoke-direct {p1, v2, v1, v0, v3}, Lorg/eclipse/jgit/submodule/SubmoduleStatus;-><init>(Lorg/eclipse/jgit/submodule/SubmoduleStatusType;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-object p1

    .line 114
    :cond_4d
    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-nez p1, :cond_5b

    .line 115
    new-instance p1, Lorg/eclipse/jgit/submodule/SubmoduleStatus;

    sget-object v2, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;->REV_CHECKED_OUT:Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    invoke-direct {p1, v2, v1, v0, v3}, Lorg/eclipse/jgit/submodule/SubmoduleStatus;-><init>(Lorg/eclipse/jgit/submodule/SubmoduleStatusType;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-object p1

    .line 119
    :cond_5b
    new-instance p1, Lorg/eclipse/jgit/submodule/SubmoduleStatus;

    sget-object v2, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;->INITIALIZED:Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    invoke-direct {p1, v2, v1, v0, v3}, Lorg/eclipse/jgit/submodule/SubmoduleStatus;-><init>(Lorg/eclipse/jgit/submodule/SubmoduleStatusType;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-object p1

    :catchall_63
    move-exception v0

    move-object v2, v0

    if-eqz p1, :cond_6a

    .line 106
    :try_start_67
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->close()V

    :cond_6a
    throw v2
    :try_end_6b
    .catchall {:try_start_67 .. :try_end_6b} :catchall_6b

    :catchall_6b
    move-exception p1

    if-eqz v2, :cond_74

    if-eq v2, p1, :cond_73

    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_73
    move-object p1, v2

    :cond_74
    throw p1
.end method


# virtual methods
.method public addPath(Ljava/lang/String;)Lorg/eclipse/jgit/api/SubmoduleStatusCommand;
    .registers 3

    .line 60
    iget-object v0, p0, Lorg/eclipse/jgit/api/SubmoduleStatusCommand;->paths:Ljava/util/Collection;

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/SubmoduleStatusCommand;->call()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/submodule/SubmoduleStatus;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 67
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/SubmoduleStatusCommand;->checkCallable()V

    const/4 v0, 0x0

    .line 69
    :try_start_4
    iget-object v1, p0, Lorg/eclipse/jgit/api/SubmoduleStatusCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->forIndex(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    move-result-object v1
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_3f

    .line 70
    :try_start_a
    iget-object v2, p0, Lorg/eclipse/jgit/api/SubmoduleStatusCommand;->paths:Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1b

    .line 71
    iget-object v2, p0, Lorg/eclipse/jgit/api/SubmoduleStatusCommand;->paths:Ljava/util/Collection;

    invoke-static {v2}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;->createFromStrings(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/submodule/SubmoduleWalk;

    .line 72
    :cond_1b
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 73
    :goto_20
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->next()Z

    move-result v3
    :try_end_24
    .catchall {:try_start_a .. :try_end_24} :catchall_38

    if-nez v3, :cond_2c

    if-eqz v1, :cond_2b

    .line 78
    :try_start_28
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_3f

    :cond_2b
    return-object v2

    .line 74
    :cond_2c
    :try_start_2c
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/api/SubmoduleStatusCommand;->getStatus(Lorg/eclipse/jgit/submodule/SubmoduleWalk;)Lorg/eclipse/jgit/submodule/SubmoduleStatus;

    move-result-object v3

    .line 75
    invoke-virtual {v3}, Lorg/eclipse/jgit/submodule/SubmoduleStatus;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_37
    .catchall {:try_start_2c .. :try_end_37} :catchall_38

    goto :goto_20

    :catchall_38
    move-exception v0

    if-eqz v1, :cond_3e

    .line 78
    :try_start_3b
    invoke-virtual {v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->close()V

    :cond_3e
    throw v0
    :try_end_3f
    .catchall {:try_start_3b .. :try_end_3f} :catchall_3f

    :catchall_3f
    move-exception v1

    if-eqz v0, :cond_48

    if-eq v0, v1, :cond_49

    :try_start_44
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_49

    :cond_48
    move-object v0, v1

    :cond_49
    :goto_49
    throw v0
    :try_end_4a
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_4a} :catch_4c
    .catch Lorg/eclipse/jgit/errors/ConfigInvalidException; {:try_start_44 .. :try_end_4a} :catch_4a

    :catch_4a
    move-exception v0

    goto :goto_4d

    :catch_4c
    move-exception v0

    .line 79
    :goto_4d
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method
