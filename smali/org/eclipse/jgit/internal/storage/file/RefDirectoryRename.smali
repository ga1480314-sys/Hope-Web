###### Class org.eclipse.jgit.internal.storage.file.RefDirectoryRename (org.eclipse.jgit.internal.storage.file.RefDirectoryRename)
.class Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;
.super Lorg/eclipse/jgit/lib/RefRename;
.source "RefDirectoryRename.java"


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

.field private static final LOG:Lorg/slf4j/Logger;


# instance fields
.field private objId:Lorg/eclipse/jgit/lib/ObjectId;

.field private final refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

.field private tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I
    .registers 3

    .line 39
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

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
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 41
    const-class v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    .line 40
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->LOG:Lorg/slf4j/Logger;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;)V
    .registers 3

    .line 58
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/lib/RefRename;-><init>(Lorg/eclipse/jgit/lib/RefUpdate;Lorg/eclipse/jgit/lib/RefUpdate;)V

    .line 59
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getRefDatabase()Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    return-void
.end method

.method private linkHEAD(Lorg/eclipse/jgit/lib/RefUpdate;)Z
    .registers 5

    const/4 v0, 0x0

    .line 199
    :try_start_1
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    const-string v2, "HEAD"

    invoke-virtual {v1, v2, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->newUpdate(Ljava/lang/String;Z)Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    move-result-object v1

    .line 200
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate;->disableRefLog()V

    .line 201
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I

    move-result-object v2

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->link(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result p1

    aget p1, v2, p1
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1e} :catch_2a

    const/4 v1, 0x3

    if-eq p1, v1, :cond_28

    const/4 v1, 0x4

    if-eq p1, v1, :cond_28

    const/4 v1, 0x5

    if-eq p1, v1, :cond_28

    return v0

    :cond_28
    const/4 p1, 0x1

    return p1

    :catch_2a
    return v0
.end method

.method private static rename(Ljava/io/File;Ljava/io/File;)Z
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_2
    new-array v2, v1, [Ljava/nio/file/CopyOption;

    .line 177
    sget-object v3, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v3, v2, v0

    invoke-static {p0, p1, v2}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;[Ljava/nio/file/CopyOption;)V
    :try_end_b
    .catch Ljava/nio/file/AtomicMoveNotSupportedException; {:try_start_2 .. :try_end_b} :catch_c
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_b} :catch_16

    return v1

    :catch_c
    move-exception v2

    .line 180
    sget-object v3, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {v2}, Ljava/nio/file/AtomicMoveNotSupportedException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 185
    :catch_16
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    .line 186
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_26

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-nez v3, :cond_2d

    :cond_26
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_2d

    return v0

    :cond_2d
    :try_start_2d
    new-array v2, v1, [Ljava/nio/file/CopyOption;

    .line 189
    sget-object v3, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v3, v2, v0

    invoke-static {p0, p1, v2}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;[Ljava/nio/file/CopyOption;)V
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_36} :catch_37

    return v1

    :catch_37
    move-exception p0

    .line 192
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, p0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method private renameLog(Lorg/eclipse/jgit/lib/RefUpdate;Lorg/eclipse/jgit/lib/RefUpdate;)Z
    .registers 7

    .line 156
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->logFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 157
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->logFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    .line 159
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1c

    return v2

    .line 162
    :cond_1c
    invoke-static {v0, p2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->rename(Ljava/io/File;Ljava/io/File;)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_24

    return v3

    .line 166
    :cond_24
    :try_start_24
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->levelsIn(Ljava/lang/String;)I

    move-result p1

    add-int/lit8 p1, p1, -0x2

    .line 167
    invoke-static {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->delete(Ljava/io/File;I)V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_31} :catch_32

    return v2

    .line 170
    :catch_32
    invoke-static {p2, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->rename(Ljava/io/File;Ljava/io/File;)Z

    return v3
.end method


# virtual methods
.method protected doRename()Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 66
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->IO_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object v0

    .line 68
    :cond_f
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate;->getOldObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->objId:Lorg/eclipse/jgit/lib/ObjectId;

    .line 69
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->needToUpdateHEAD()Z

    move-result v0

    .line 70
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->newTemporaryUpdate()Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    const/4 v1, 0x0

    .line 71
    :try_start_24
    new-instance v2, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_2f
    .catchall {:try_start_24 .. :try_end_2f} :catchall_204

    .line 73
    :try_start_2f
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->objId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 74
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->setForceUpdate(Z)V

    .line 75
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->disableRefLog()V

    .line 76
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I

    move-result-object v3

    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v5, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v5

    aget v3, v3, v5

    const/4 v5, 0x3

    if-eq v3, v5, :cond_7b

    const/4 v5, 0x4

    if-eq v3, v5, :cond_7b

    const/4 v5, 0x5

    if-eq v3, v5, :cond_7b

    .line 82
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getResult()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0
    :try_end_60
    .catchall {:try_start_2f .. :try_end_60} :catchall_1fe

    .line 145
    :try_start_60
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_63
    .catchall {:try_start_60 .. :try_end_63} :catchall_204

    .line 148
    :try_start_63
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->delete(Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;)V
    :try_end_6a
    .catch Ljava/io/IOException; {:try_start_63 .. :try_end_6a} :catch_6b

    goto :goto_7a

    .line 150
    :catch_6b
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    :goto_7a
    return-object v0

    .line 87
    :cond_7b
    :try_start_7b
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-direct {p0, v3, v5}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->renameLog(Lorg/eclipse/jgit/lib/RefUpdate;Lorg/eclipse/jgit/lib/RefUpdate;)Z

    move-result v3

    if-nez v3, :cond_a2

    .line 88
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->IO_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;
    :try_end_87
    .catchall {:try_start_7b .. :try_end_87} :catchall_1fe

    .line 145
    :try_start_87
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_8a
    .catchall {:try_start_87 .. :try_end_8a} :catchall_204

    .line 148
    :try_start_8a
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->delete(Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;)V
    :try_end_91
    .catch Ljava/io/IOException; {:try_start_8a .. :try_end_91} :catch_92

    goto :goto_a1

    .line 150
    :catch_92
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    :goto_a1
    return-object v0

    .line 93
    :cond_a2
    :try_start_a2
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    if-eqz v0, :cond_ed

    .line 95
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-direct {p0, v3}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->linkHEAD(Lorg/eclipse/jgit/lib/RefUpdate;)Z

    move-result v3

    if-nez v3, :cond_d2

    .line 96
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-direct {p0, v0, v3}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->renameLog(Lorg/eclipse/jgit/lib/RefUpdate;Lorg/eclipse/jgit/lib/RefUpdate;)Z

    .line 97
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;
    :try_end_b7
    .catchall {:try_start_a2 .. :try_end_b7} :catchall_1fe

    .line 145
    :try_start_b7
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_ba
    .catchall {:try_start_b7 .. :try_end_ba} :catchall_204

    .line 148
    :try_start_ba
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->delete(Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;)V
    :try_end_c1
    .catch Ljava/io/IOException; {:try_start_ba .. :try_end_c1} :catch_c2

    goto :goto_d1

    .line 150
    :catch_c2
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    :goto_d1
    return-object v0

    .line 101
    :cond_d2
    :try_start_d2
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    const-string v5, "HEAD"

    const/4 v6, 0x0

    invoke-virtual {v3, v5, v6}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->newUpdate(Ljava/lang/String;Z)Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    move-result-object v3

    .line 102
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/RefUpdate;->getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v5

    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogIdent(Lorg/eclipse/jgit/lib/PersonIdent;)V

    .line 103
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/RefUpdate;->getRefLogMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5, v6}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    .line 107
    :cond_ed
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    iget-object v6, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->objId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 108
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v5, v4}, Lorg/eclipse/jgit/lib/RefUpdate;->setForceUpdate(Z)V

    .line 109
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/RefUpdate;->disableRefLog()V

    .line 110
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v4, v2}, Lorg/eclipse/jgit/lib/RefUpdate;->delete(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v4

    sget-object v5, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FORCED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    if-eq v4, v5, :cond_137

    .line 111
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-direct {p0, v3, v4}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->renameLog(Lorg/eclipse/jgit/lib/RefUpdate;Lorg/eclipse/jgit/lib/RefUpdate;)Z

    if-eqz v0, :cond_116

    .line 113
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->linkHEAD(Lorg/eclipse/jgit/lib/RefUpdate;)Z

    .line 114
    :cond_116
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate;->getResult()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0
    :try_end_11c
    .catchall {:try_start_d2 .. :try_end_11c} :catchall_1fe

    .line 145
    :try_start_11c
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_11f
    .catchall {:try_start_11c .. :try_end_11f} :catchall_204

    .line 148
    :try_start_11f
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->delete(Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;)V
    :try_end_126
    .catch Ljava/io/IOException; {:try_start_11f .. :try_end_126} :catch_127

    goto :goto_136

    .line 150
    :catch_127
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    :goto_136
    return-object v0

    .line 118
    :cond_137
    :try_start_137
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-direct {p0, v4, v5}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->renameLog(Lorg/eclipse/jgit/lib/RefUpdate;Lorg/eclipse/jgit/lib/RefUpdate;)Z

    move-result v4

    if-nez v4, :cond_181

    .line 119
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-direct {p0, v3, v4}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->renameLog(Lorg/eclipse/jgit/lib/RefUpdate;Lorg/eclipse/jgit/lib/RefUpdate;)Z

    .line 120
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 121
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->objId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 122
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/lib/RefUpdate;->update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    if-eqz v0, :cond_164

    .line 124
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->linkHEAD(Lorg/eclipse/jgit/lib/RefUpdate;)Z

    .line 125
    :cond_164
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->IO_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;
    :try_end_166
    .catchall {:try_start_137 .. :try_end_166} :catchall_1fe

    .line 145
    :try_start_166
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_169
    .catchall {:try_start_166 .. :try_end_169} :catchall_204

    .line 148
    :try_start_169
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->delete(Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;)V
    :try_end_170
    .catch Ljava/io/IOException; {:try_start_169 .. :try_end_170} :catch_171

    goto :goto_180

    .line 150
    :catch_171
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    :goto_180
    return-object v0

    .line 129
    :cond_181
    :try_start_181
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 130
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->objId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 131
    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/lib/RefUpdate;->update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v4

    sget-object v5, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NEW:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    if-eq v4, v5, :cond_1e1

    .line 134
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-direct {p0, v4, v5}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->renameLog(Lorg/eclipse/jgit/lib/RefUpdate;Lorg/eclipse/jgit/lib/RefUpdate;)Z

    move-result v4

    if-eqz v4, :cond_1a6

    .line 135
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-direct {p0, v4, v5}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->renameLog(Lorg/eclipse/jgit/lib/RefUpdate;Lorg/eclipse/jgit/lib/RefUpdate;)Z

    .line 136
    :cond_1a6
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 137
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->objId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 138
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v4, v2}, Lorg/eclipse/jgit/lib/RefUpdate;->update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    if-eqz v0, :cond_1c2

    .line 140
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->linkHEAD(Lorg/eclipse/jgit/lib/RefUpdate;)Z

    .line 141
    :cond_1c2
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/RefUpdate;->getResult()Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0
    :try_end_1c6
    .catchall {:try_start_181 .. :try_end_1c6} :catchall_1fe

    .line 145
    :try_start_1c6
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_1c9
    .catchall {:try_start_1c6 .. :try_end_1c9} :catchall_204

    .line 148
    :try_start_1c9
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->delete(Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;)V
    :try_end_1d0
    .catch Ljava/io/IOException; {:try_start_1c9 .. :try_end_1d0} :catch_1d1

    goto :goto_1e0

    .line 150
    :catch_1d1
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    :goto_1e0
    return-object v0

    .line 144
    :cond_1e1
    :try_start_1e1
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->RENAMED:Lorg/eclipse/jgit/lib/RefUpdate$Result;
    :try_end_1e3
    .catchall {:try_start_1e1 .. :try_end_1e3} :catchall_1fe

    .line 145
    :try_start_1e3
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_1e6
    .catchall {:try_start_1e3 .. :try_end_1e6} :catchall_204

    .line 148
    :try_start_1e6
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->delete(Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;)V
    :try_end_1ed
    .catch Ljava/io/IOException; {:try_start_1e6 .. :try_end_1ed} :catch_1ee

    goto :goto_1fd

    .line 150
    :catch_1ee
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    :goto_1fd
    return-object v0

    :catchall_1fe
    move-exception v0

    move-object v1, v0

    .line 145
    :try_start_200
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v1
    :try_end_204
    .catchall {:try_start_200 .. :try_end_204} :catchall_204

    :catchall_204
    move-exception v0

    if-eqz v1, :cond_20d

    if-eq v1, v0, :cond_20c

    :try_start_209
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_20c
    move-object v0, v1

    :cond_20d
    throw v0
    :try_end_20e
    .catchall {:try_start_209 .. :try_end_20e} :catchall_20e

    :catchall_20e
    move-exception v0

    .line 148
    :try_start_20f
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->delete(Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;)V
    :try_end_216
    .catch Ljava/io/IOException; {:try_start_20f .. :try_end_216} :catch_217

    goto :goto_226

    .line 150
    :catch_217
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;->tmp:Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;)V

    .line 152
    :goto_226
    throw v0
.end method
