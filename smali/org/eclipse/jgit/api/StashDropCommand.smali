###### Class org.eclipse.jgit.api.StashDropCommand (org.eclipse.jgit.api.StashDropCommand)
.class public Lorg/eclipse/jgit/api/StashDropCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "StashDropCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/lib/ObjectId;",
        ">;"
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I


# instance fields
.field private all:Z

.field private stashRefEntry:I


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I
    .registers 3

    .line 47
    sget-object v0, Lorg/eclipse/jgit/api/StashDropCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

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
    sput-object v0, Lorg/eclipse/jgit/api/StashDropCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

    return-object v0
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 60
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 61
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object p1

    instance-of p1, p1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    if-eqz p1, :cond_c

    return-void

    .line 62
    :cond_c
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    .line 63
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->stashDropNotSupported:Ljava/lang/String;

    .line 62
    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private createRefUpdate(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/RefUpdate;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    iget-object v0, p0, Lorg/eclipse/jgit/api/StashDropCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v1, "refs/stash"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v0

    .line 110
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate;->disableRefLog()V

    .line 111
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    const/4 p1, 0x1

    .line 112
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setForceUpdate(Z)V

    return-object v0
.end method

.method private deleteRef(Lorg/eclipse/jgit/lib/Ref;)V
    .registers 6

    .line 118
    :try_start_0
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/StashDropCommand;->createRefUpdate(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate;->delete()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    .line 119
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FORCED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    if-ne v0, p1, :cond_d

    return-void

    .line 120
    :cond_d
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 121
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->stashDropDeleteRefFailed:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    .line 120
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_23} :catch_23

    :catch_23
    move-exception p1

    .line 123
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->stashDropFailed:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private getRef()Lorg/eclipse/jgit/lib/Ref;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    const-string v0, "refs/stash"

    .line 101
    :try_start_2
    iget-object v1, p0, Lorg/eclipse/jgit/api/StashDropCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_8} :catch_9

    return-object v0

    :catch_9
    move-exception v1

    .line 103
    new-instance v2, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;

    .line 104
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->cannotRead:Ljava/lang/String;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    .line 103
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0, v1}, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private updateRef(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 8

    .line 129
    :try_start_0
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/StashDropCommand;->createRefUpdate(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object p1

    .line 130
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 131
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate;->update()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    .line 132
    invoke-static {}, Lorg/eclipse/jgit/api/StashDropCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3c

    const/4 v2, 0x4

    if-eq v0, v2, :cond_3c

    const/4 v2, 0x5

    if-ne v0, v2, :cond_1f

    goto :goto_3c

    .line 138
    :cond_1f
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 139
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->updatingRefFailed:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    const-string v3, "refs/stash"

    const/4 v4, 0x0

    aput-object v3, v1, v4

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const/4 p2, 0x2

    aput-object p1, v1, p2

    .line 138
    invoke-static {v2, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3c} :catch_3d

    :cond_3c
    :goto_3c
    return-void

    :catch_3d
    move-exception p1

    .line 143
    new-instance p2, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->stashDropFailed:Ljava/lang/String;

    invoke-direct {p2, v0, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/StashDropCommand;->call()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    move-object/from16 v1, p0

    const-string v2, "refs/stash"

    .line 155
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/api/StashDropCommand;->checkCallable()V

    .line 157
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/api/StashDropCommand;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    const/4 v3, 0x0

    if-nez v0, :cond_f

    return-object v3

    .line 161
    :cond_f
    iget-boolean v4, v1, Lorg/eclipse/jgit/api/StashDropCommand;->all:Z

    if-eqz v4, :cond_17

    .line 162
    invoke-direct {v1, v0}, Lorg/eclipse/jgit/api/StashDropCommand;->deleteRef(Lorg/eclipse/jgit/lib/Ref;)V

    return-object v3

    .line 168
    :cond_17
    :try_start_17
    iget-object v4, v1, Lorg/eclipse/jgit/api/StashDropCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v4, v2}, Lorg/eclipse/jgit/lib/Repository;->getReflogReader(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ReflogReader;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_10a

    .line 173
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/ReflogReader;->getReverseEntries()Ljava/util/List;

    move-result-object v4
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_25} :catch_11e

    .line 178
    iget v7, v1, Lorg/eclipse/jgit/api/StashDropCommand;->stashRefEntry:I

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_fe

    .line 182
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    if-ne v7, v6, :cond_37

    .line 183
    invoke-direct {v1, v0}, Lorg/eclipse/jgit/api/StashDropCommand;->deleteRef(Lorg/eclipse/jgit/lib/Ref;)V

    return-object v3

    .line 187
    :cond_37
    iget-object v7, v1, Lorg/eclipse/jgit/api/StashDropCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v7}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    .line 188
    new-instance v14, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;

    invoke-direct {v14, v7, v6}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;-><init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectory;Z)V

    .line 189
    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->refLockFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 190
    invoke-virtual {v7, v15}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->logFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v13

    .line 191
    invoke-virtual {v7, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->logFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    .line 192
    invoke-virtual {v13}, Ljava/io/File;->exists()Z

    move-result v8

    if-nez v8, :cond_ed

    .line 196
    iget v8, v1, Lorg/eclipse/jgit/api/StashDropCommand;->stashRefEntry:I

    invoke-interface {v4, v8}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 197
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v8

    .line 199
    :try_start_5f
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v9
    :try_end_63
    .catch Ljava/io/IOException; {:try_start_5f .. :try_end_63} :catch_e0

    sub-int/2addr v9, v6

    move-object v10, v8

    move v12, v9

    :goto_66
    if-gez v12, :cond_b6

    :try_start_68
    new-array v4, v6, [Ljava/nio/file/CopyOption;

    .line 207
    sget-object v8, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v8, v4, v5

    .line 206
    invoke-static {v13, v7, v4}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;[Ljava/nio/file/CopyOption;)V
    :try_end_71
    .catch Ljava/io/IOException; {:try_start_68 .. :try_end_71} :catch_96

    .line 217
    invoke-direct {v1, v0, v10}, Lorg/eclipse/jgit/api/StashDropCommand;->updateRef(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 220
    :try_start_74
    iget-object v0, v1, Lorg/eclipse/jgit/api/StashDropCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-eqz v0, :cond_80

    .line 221
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3
    :try_end_80
    .catch Ljava/io/IOException; {:try_start_74 .. :try_end_80} :catch_81

    :cond_80
    return-object v3

    :catch_81
    move-exception v0

    .line 223
    new-instance v3, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;

    .line 224
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->cannotRead:Ljava/lang/String;

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v2, v6, v5

    .line 223
    invoke-static {v4, v6}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2, v0}, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    :catch_96
    move-exception v0

    .line 209
    :try_start_97
    new-instance v2, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 210
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->renameFileFailed:Ljava/lang/String;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    .line 211
    invoke-virtual {v13}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v4, v5

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v6

    .line 209
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 200
    :cond_b6
    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object/from16 v16, v8

    check-cast v16, Lorg/eclipse/jgit/lib/ReflogEntry;

    .line 201
    invoke-interface/range {v16 .. v16}, Lorg/eclipse/jgit/lib/ReflogEntry;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v11

    .line 202
    invoke-interface/range {v16 .. v16}, Lorg/eclipse/jgit/lib/ReflogEntry;->getWho()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v17

    invoke-interface/range {v16 .. v16}, Lorg/eclipse/jgit/lib/ReflogEntry;->getComment()Ljava/lang/String;

    move-result-object v18

    move-object v8, v14

    move-object v9, v15

    move/from16 v19, v12

    move-object/from16 v12, v17

    move-object/from16 v17, v13

    move-object/from16 v13, v18

    .line 201
    invoke-virtual/range {v8 .. v13}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->log(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;

    .line 203
    invoke-interface/range {v16 .. v16}, Lorg/eclipse/jgit/lib/ReflogEntry;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v10
    :try_end_db
    .catch Ljava/io/IOException; {:try_start_97 .. :try_end_db} :catch_e0

    add-int/lit8 v12, v19, -0x1

    move-object/from16 v13, v17

    goto :goto_66

    :catch_e0
    move-exception v0

    .line 215
    new-instance v2, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->stashDropFailed:Ljava/lang/String;

    invoke-direct {v2, v3, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 193
    :cond_ed
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->stashDropFailed:Ljava/lang/String;

    .line 194
    new-instance v3, Lorg/eclipse/jgit/errors/LockFailedException;

    invoke-direct {v3, v7}, Lorg/eclipse/jgit/errors/LockFailedException;-><init>(Ljava/io/File;)V

    .line 193
    invoke-direct {v0, v2, v3}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 179
    :cond_fe
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 180
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->stashDropMissingReflog:Ljava/lang/String;

    .line 179
    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 170
    :cond_10a
    :try_start_10a
    new-instance v2, Lorg/eclipse/jgit/api/errors/RefNotFoundException;

    .line 171
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->refNotResolved:Ljava/lang/String;

    new-array v4, v6, [Ljava/lang/Object;

    aput-object v0, v4, v5

    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 170
    invoke-direct {v2, v0}, Lorg/eclipse/jgit/api/errors/RefNotFoundException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_11e
    .catch Ljava/io/IOException; {:try_start_10a .. :try_end_11e} :catch_11e

    :catch_11e
    move-exception v0

    .line 175
    new-instance v2, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->stashDropFailed:Ljava/lang/String;

    invoke-direct {v2, v3, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method public setAll(Z)Lorg/eclipse/jgit/api/StashDropCommand;
    .registers 2

    .line 95
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/StashDropCommand;->all:Z

    return-object p0
.end method

.method public setStashRef(I)Lorg/eclipse/jgit/api/StashDropCommand;
    .registers 2

    if-ltz p1, :cond_5

    .line 81
    iput p1, p0, Lorg/eclipse/jgit/api/StashDropCommand;->stashRefEntry:I

    return-object p0

    .line 79
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method
