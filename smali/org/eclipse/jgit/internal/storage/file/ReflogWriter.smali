###### Class org.eclipse.jgit.internal.storage.file.ReflogWriter (org.eclipse.jgit.internal.storage.file.ReflogWriter)
.class public Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;
.super Ljava/lang/Object;
.source "ReflogWriter.java"


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$LogRefUpdates:[I


# instance fields
.field private final forceWrite:Z

.field private final refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$LogRefUpdates()[I
    .registers 3

    .line 46
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$LogRefUpdates:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;->values()[Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;->ALWAYS:Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;->FALSE:Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;->TRUE:Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$LogRefUpdates:[I

    return-object v0
.end method

.method public constructor <init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectory;)V
    .registers 3

    const/4 v0, 0x0

    .line 72
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;-><init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectory;Z)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectory;Z)V
    .registers 3

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    .line 87
    iput-boolean p2, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->forceWrite:Z

    return-void
.end method

.method private encode(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/lang/String;)[B
    .registers 6

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 179
    invoke-static {p1}, Lorg/eclipse/jgit/lib/ObjectId;->toString(Lorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x20

    .line 180
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 181
    invoke-static {p2}, Lorg/eclipse/jgit/lib/ObjectId;->toString(Lorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 183
    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/PersonIdent;->toExternalString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x9

    .line 184
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p1, "\r\n"

    const-string p2, " "

    .line 186
    invoke-virtual {p4, p1, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "\n"

    .line 187
    invoke-virtual {p1, p3, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 185
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    .line 188
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 189
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    return-object p1
.end method

.method private getFileOutputStream(Ljava/io/File;)Ljava/io/FileOutputStream;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 194
    :try_start_1
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_6
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_6} :catch_7

    return-object v1

    :catch_7
    move-exception v1

    .line 196
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    .line 197
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_3a

    .line 200
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_34

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_1f

    goto :goto_34

    .line 201
    :cond_1f
    new-instance p1, Ljava/io/IOException;

    .line 202
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotCreateDirectory:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v2, v0, v3

    invoke-static {v1, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 201
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 204
    :cond_34
    :goto_34
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    return-object v1

    .line 198
    :cond_3a
    throw v1
.end method

.method private log(Ljava/lang/String;[B)Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 209
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->logFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 210
    iget-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->forceWrite:Z

    const/4 v2, 0x1

    if-nez v1, :cond_19

    .line 211
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->shouldAutoCreateLog(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_19

    .line 212
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_19

    const/4 p1, 0x0

    goto :goto_1a

    :cond_19
    move p1, v2

    :goto_1a
    if-nez p1, :cond_1d

    return-object p0

    .line 216
    :cond_1d
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object p1

    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/lib/StoredConfig;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;

    const/4 v1, 0x0

    .line 217
    :try_start_30
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->getFileOutputStream(Ljava/io/File;)Ljava/io/FileOutputStream;

    move-result-object v0
    :try_end_34
    .catchall {:try_start_30 .. :try_end_34} :catchall_61

    .line 218
    :try_start_34
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->getFSyncRefFiles()Z

    move-result p1

    if-eqz p1, :cond_50

    .line 219
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    .line 220
    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 221
    :goto_42
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    if-gtz v3, :cond_4c

    .line 224
    invoke-virtual {p1, v2}, Ljava/nio/channels/FileChannel;->force(Z)V

    goto :goto_53

    .line 222
    :cond_4c
    invoke-virtual {p1, p2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    goto :goto_42

    .line 226
    :cond_50
    invoke-virtual {v0, p2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_53
    .catchall {:try_start_34 .. :try_end_53} :catchall_59

    :goto_53
    if-eqz v0, :cond_58

    .line 228
    :try_start_55
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    :cond_58
    return-object p0

    :catchall_59
    move-exception p1

    move-object v1, p1

    if-eqz v0, :cond_60

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    :cond_60
    throw v1
    :try_end_61
    .catchall {:try_start_55 .. :try_end_61} :catchall_61

    :catchall_61
    move-exception p1

    if-eqz v1, :cond_6a

    if-eq v1, p1, :cond_69

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_69
    move-object p1, v1

    :cond_6a
    throw p1
.end method

.method public static refLockFor(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, ".lock"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private shouldAutoCreateLog(Ljava/lang/String;)Z
    .registers 7

    .line 233
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    .line 234
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 235
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;->FALSE:Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    goto :goto_11

    .line 236
    :cond_f
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;->TRUE:Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    .line 237
    :goto_11
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    const/4 v2, 0x0

    const-string v3, "logallrefupdates"

    const-string v4, "core"

    invoke-virtual {v0, v4, v2, v3, v1}, Lorg/eclipse/jgit/lib/StoredConfig;->getEnum(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    const/4 v1, 0x0

    if-eqz v0, :cond_67

    .line 240
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$LogRefUpdates()[I

    move-result-object v2

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;->ordinal()I

    move-result v0

    aget v0, v2, v0

    const/4 v2, 0x2

    const/4 v3, 0x1

    const-string v4, "HEAD"

    if-eq v0, v2, :cond_47

    const/4 v2, 0x3

    if-eq v0, v2, :cond_37

    goto :goto_67

    .line 248
    :cond_37
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_46

    const-string v0, "refs/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_46

    return v1

    :cond_46
    return v3

    .line 244
    :cond_47
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_66

    const-string v0, "refs/heads/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_66

    const-string v0, "refs/remotes/"

    .line 245
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_66

    const-string v0, "refs/notes/"

    .line 246
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_66

    return v1

    :cond_66
    return v3

    :cond_67
    :goto_67
    return v1
.end method


# virtual methods
.method public create()Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->logsDir:Ljava/io/File;

    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->mkdir(Ljava/io/File;)V

    .line 98
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->logsRefsDir:Ljava/io/File;

    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->mkdir(Ljava/io/File;)V

    .line 100
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->logsRefsDir:Ljava/io/File;

    const-string v2, "heads/"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 99
    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->mkdir(Ljava/io/File;)V

    return-object p0
.end method

.method public log(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    invoke-direct {p0, p2, p3, p4, p5}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->encode(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/lang/String;)[B

    move-result-object p2

    .line 139
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->log(Ljava/lang/String;[B)Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;

    move-result-object p1

    return-object p1
.end method

.method public log(Ljava/lang/String;Lorg/eclipse/jgit/lib/ReflogEntry;)Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/ReflogEntry;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-interface {p2}, Lorg/eclipse/jgit/lib/ReflogEntry;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-interface {p2}, Lorg/eclipse/jgit/lib/ReflogEntry;->getWho()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v4

    .line 117
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/ReflogEntry;->getComment()Ljava/lang/String;

    move-result-object v5

    move-object v0, p0

    move-object v1, p1

    .line 116
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->log(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;

    move-result-object p1

    return-object p1
.end method

.method public log(Lorg/eclipse/jgit/lib/RefUpdate;Ljava/lang/String;Z)Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate;->getOldObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 157
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    .line 158
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    .line 160
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate;->getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object p1

    if-nez p1, :cond_1e

    .line 162
    new-instance p1, Lorg/eclipse/jgit/lib/PersonIdent;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->refdb:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v3

    invoke-direct {p1, v3}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    goto :goto_24

    .line 164
    :cond_1e
    new-instance v3, Lorg/eclipse/jgit/lib/PersonIdent;

    invoke-direct {v3, p1}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Lorg/eclipse/jgit/lib/PersonIdent;)V

    move-object p1, v3

    .line 166
    :goto_24
    invoke-direct {p0, v0, v1, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->encode(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/lang/String;)[B

    move-result-object p1

    if-eqz p3, :cond_43

    .line 167
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result p2

    if-eqz p2, :cond_43

    .line 168
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, p1}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->log(Ljava/lang/String;[B)Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;

    .line 169
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p2

    invoke-interface {p2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, p1}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->log(Ljava/lang/String;[B)Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;

    goto :goto_4a

    .line 171
    :cond_43
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, p1}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->log(Ljava/lang/String;[B)Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;

    :goto_4a
    return-object p0
.end method
