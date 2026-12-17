###### Class org.eclipse.jgit.internal.storage.file.RefDirectoryUpdate (org.eclipse.jgit.internal.storage.file.RefDirectoryUpdate)
.class Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;
.super Lorg/eclipse/jgit/lib/RefUpdate;
.source "RefDirectoryUpdate.java"


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I


# instance fields
.field private final database:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

.field private lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

.field private shouldDeref:Z


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I
    .registers 3

    .line 24
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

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
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

    return-object v0
.end method

.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectory;Lorg/eclipse/jgit/lib/Ref;)V
    .registers 3

    .line 31
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/lib/RefUpdate;-><init>(Lorg/eclipse/jgit/lib/Ref;)V

    .line 32
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->database:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    return-void
.end method

.method private toResultString(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Ljava/lang/String;
    .registers 3

    .line 103
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1b

    const/4 v0, 0x5

    if-eq p1, v0, :cond_18

    const/4 v0, 0x6

    if-eq p1, v0, :cond_15

    const/4 p1, 0x0

    return-object p1

    :cond_15
    const-string p1, "fast-forward"

    return-object p1

    :cond_18
    const-string p1, "forced-update"

    return-object p1

    :cond_1b
    const-string p1, "created"

    return-object p1
.end method


# virtual methods
.method protected doDelete(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    if-eq v0, v1, :cond_11

    .line 119
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->database:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->delete(Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;)V

    :cond_11
    return-object p1
.end method

.method protected doLink(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->database:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    .line 127
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/StoredConfig;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;

    .line 129
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->getFSyncRefFiles()Z

    move-result v0

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->setFSync(Z)V

    .line 130
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->setNeedStatInformation(Z)V

    .line 131
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ref: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->write([B)V

    .line 133
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getRefLogMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4f

    .line 135
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->database:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->isForceRefLog()Z

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p0, v0, v3}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->log(ZLorg/eclipse/jgit/lib/RefUpdate;Ljava/lang/String;Z)V

    .line 136
    :cond_4f
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->commit()Z

    move-result v0

    if-nez v0, :cond_5a

    .line 137
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1

    .line 138
    :cond_5a
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->database:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->getCommitSnapshot()Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v1

    invoke-virtual {v0, p0, v1, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->storedSymbolicRef(Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Ljava/lang/String;)V

    .line 140
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object p1

    sget-object v0, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    if-ne p1, v0, :cond_74

    .line 141
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NEW:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1

    .line 142
    :cond_74
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FORCED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1
.end method

.method protected doUpdate(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->database:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    .line 77
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/StoredConfig;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;

    .line 79
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->getFSyncRefFiles()Z

    move-result v0

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->setFSync(Z)V

    .line 80
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->setNeedStatInformation(Z)V

    .line 81
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->write(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 83
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getRefLogMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_66

    .line 85
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->isRefLogIncludingResult()Z

    move-result v1

    if-eqz v1, :cond_5b

    .line 86
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->toResultString(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5b

    .line 88
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_5a

    .line 89
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, ": "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_5b

    :cond_5a
    move-object v0, v1

    .line 94
    :cond_5b
    :goto_5b
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->database:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->isForceRefLog()Z

    move-result v2

    iget-boolean v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->shouldDeref:Z

    invoke-virtual {v1, v2, p0, v0, v3}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->log(ZLorg/eclipse/jgit/lib/RefUpdate;Ljava/lang/String;Z)V

    .line 96
    :cond_66
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->commit()Z

    move-result v0

    if-nez v0, :cond_71

    .line 97
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1

    .line 98
    :cond_71
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->database:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->getCommitSnapshot()Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->stored(Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;)V

    return-object p1
.end method

.method protected getRefDatabase()Lorg/eclipse/jgit/internal/storage/file/RefDirectory;
    .registers 2

    .line 38
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->database:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    return-object v0
.end method

.method protected bridge synthetic getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getRefDatabase()Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    move-result-object v0

    return-object v0
.end method

.method protected getRepository()Lorg/eclipse/jgit/lib/Repository;
    .registers 2

    .line 44
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->database:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    return-object v0
.end method

.method protected tryLock(Z)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->shouldDeref:Z

    .line 51
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-eqz p1, :cond_c

    .line 53
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 54
    :cond_c
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    .line 55
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->database:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    .line 56
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lock()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 57
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->database:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    if-eqz p1, :cond_30

    .line 58
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    goto :goto_31

    :cond_30
    const/4 p1, 0x0

    :goto_31
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->setOldObjectId(Lorg/eclipse/jgit/lib/ObjectId;)V

    const/4 p1, 0x1

    return p1

    :cond_36
    const/4 p1, 0x0

    return p1
.end method

.method protected unlock()V
    .registers 2

    .line 67
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    if-eqz v0, :cond_a

    .line 68
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    const/4 v0, 0x0

    .line 69
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->lock:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    :cond_a
    return-void
.end method
