###### Class org.eclipse.jgit.internal.storage.file.ObjectDirectoryInserter (org.eclipse.jgit.internal.storage.file.ObjectDirectoryInserter)
.class Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;
.super Lorg/eclipse/jgit/lib/ObjectInserter;
.source "ObjectDirectoryInserter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter$SHA1OutputStream;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$internal$storage$file$FileObjectDatabase$InsertLooseObjectResult:[I


# instance fields
.field private final config:Lorg/eclipse/jgit/internal/storage/file/WriteConfig;

.field private final db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

.field private deflate:Ljava/util/zip/Deflater;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$internal$storage$file$FileObjectDatabase$InsertLooseObjectResult()[I
    .registers 3

    .line 40
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->$SWITCH_TABLE$org$eclipse$jgit$internal$storage$file$FileObjectDatabase$InsertLooseObjectResult:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->values()[Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->EXISTS_LOOSE:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->EXISTS_PACKED:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->FAILURE:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->INSERTED:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->$SWITCH_TABLE$org$eclipse$jgit$internal$storage$file$FileObjectDatabase$InsertLooseObjectResult:[I

    return-object v0
.end method

.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;Lorg/eclipse/jgit/lib/Config;)V
    .registers 3

    .line 47
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectInserter;-><init>()V

    .line 48
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    .line 49
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/lib/Config;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->config:Lorg/eclipse/jgit/internal/storage/file/WriteConfig;

    return-void
.end method

.method private insert(I[BIIZ)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->idFor(I[BII)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-nez p5, :cond_f

    .line 76
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-eqz v1, :cond_f

    return-object v0

    .line 79
    :cond_f
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->toTemp(I[BII)Ljava/io/File;

    move-result-object p1

    .line 80
    invoke-direct {p0, p1, v0, p5}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->insertOneObject(Ljava/io/File;Lorg/eclipse/jgit/lib/ObjectId;Z)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method private insertOneObject(Ljava/io/File;Lorg/eclipse/jgit/lib/ObjectId;Z)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 119
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->$SWITCH_TABLE$org$eclipse$jgit$internal$storage$file$FileObjectDatabase$InsertLooseObjectResult()[I

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-virtual {v1, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->insertUnpackedObject(Ljava/io/File;Lorg/eclipse/jgit/lib/ObjectId;Z)Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 p3, 0x1

    if-eq p1, p3, :cond_35

    const/4 v0, 0x2

    if-eq p1, v0, :cond_35

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1a

    goto :goto_35

    .line 130
    :cond_1a
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->fileFor(Lorg/eclipse/jgit/lib/AnyObjectId;)Ljava/io/File;

    move-result-object p1

    .line 131
    new-instance p2, Lorg/eclipse/jgit/errors/ObjectWritingException;

    .line 132
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unableToCreateNewObject:Ljava/lang/String;

    new-array p3, p3, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, p3, v1

    invoke-static {v0, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 131
    invoke-direct {p2, p1}, Lorg/eclipse/jgit/errors/ObjectWritingException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_35
    :goto_35
    return-object p2
.end method

.method private static shortInput(J)Ljava/io/EOFException;
    .registers 6

    .line 254
    new-instance v0, Ljava/io/EOFException;

    .line 255
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->inputDidntMatchLength:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    aput-object p0, v2, v3

    .line 254
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private toTemp(I[BII)Ljava/io/File;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 208
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->newTempFile()Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 209
    :try_start_6
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b
    .catchall {:try_start_6 .. :try_end_b} :catchall_58

    .line 212
    :try_start_b
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->config:Lorg/eclipse/jgit/internal/storage/file/WriteConfig;

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->getFSyncObjectFiles()Z

    move-result v4

    if-eqz v4, :cond_1c

    .line 213
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v4

    invoke-static {v4}, Ljava/nio/channels/Channels;->newOutputStream(Ljava/nio/channels/WritableByteChannel;)Ljava/io/OutputStream;

    move-result-object v4

    goto :goto_1d

    :cond_1c
    move-object v4, v3

    .line 215
    :goto_1d
    invoke-virtual {p0, v4}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->compress(Ljava/io/OutputStream;)Ljava/util/zip/DeflaterOutputStream;

    move-result-object v4

    int-to-long v5, p4

    .line 216
    invoke-virtual {p0, v4, p1, v5, v6}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->writeHeader(Ljava/io/OutputStream;IJ)V

    .line 217
    invoke-virtual {v4, p2, p3, p4}, Ljava/util/zip/DeflaterOutputStream;->write([BII)V

    .line 218
    invoke-virtual {v4}, Ljava/util/zip/DeflaterOutputStream;->finish()V
    :try_end_2b
    .catchall {:try_start_b .. :try_end_2b} :catchall_41

    .line 220
    :try_start_2b
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->config:Lorg/eclipse/jgit/internal/storage/file/WriteConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->getFSyncObjectFiles()Z

    move-result p1

    if-eqz p1, :cond_3a

    .line 221
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/nio/channels/FileChannel;->force(Z)V
    :try_end_3a
    .catchall {:try_start_2b .. :try_end_3a} :catchall_52

    .line 226
    :cond_3a
    :try_start_3a
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_3e

    return-object v0

    :catchall_3e
    move-exception p1

    const/4 v1, 0x0

    goto :goto_59

    :catchall_41
    move-exception p1

    .line 220
    :try_start_42
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->config:Lorg/eclipse/jgit/internal/storage/file/WriteConfig;

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->getFSyncObjectFiles()Z

    move-result p2

    if-eqz p2, :cond_51

    .line 221
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/nio/channels/FileChannel;->force(Z)V

    .line 223
    :cond_51
    throw p1
    :try_end_52
    .catchall {:try_start_42 .. :try_end_52} :catchall_52

    :catchall_52
    move-exception p1

    move-object v2, p1

    .line 226
    :try_start_54
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    throw v2
    :try_end_58
    .catchall {:try_start_54 .. :try_end_58} :catchall_58

    :catchall_58
    move-exception p1

    :goto_59
    if-eqz v2, :cond_61

    if-eq v2, p1, :cond_60

    :try_start_5d
    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_60
    move-object p1, v2

    :cond_61
    throw p1
    :try_end_62
    .catchall {:try_start_5d .. :try_end_62} :catchall_62

    :catchall_62
    move-exception p1

    if-eqz v1, :cond_69

    const/4 p2, 0x2

    .line 228
    invoke-static {v0, p2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 230
    :cond_69
    throw p1
.end method

.method private toTemp(Lorg/eclipse/jgit/util/sha1/SHA1;IJLjava/io/InputStream;)Ljava/io/File;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 168
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->newTempFile()Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 169
    :try_start_6
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b
    .catchall {:try_start_6 .. :try_end_b} :catchall_7f

    .line 172
    :try_start_b
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->config:Lorg/eclipse/jgit/internal/storage/file/WriteConfig;

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->getFSyncObjectFiles()Z

    move-result v4

    if-eqz v4, :cond_1c

    .line 173
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v4

    invoke-static {v4}, Ljava/nio/channels/Channels;->newOutputStream(Ljava/nio/channels/WritableByteChannel;)Ljava/io/OutputStream;

    move-result-object v4

    goto :goto_1d

    :cond_1c
    move-object v4, v3

    .line 175
    :goto_1d
    invoke-virtual {p0, v4}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->compress(Ljava/io/OutputStream;)Ljava/util/zip/DeflaterOutputStream;

    move-result-object v4

    .line 176
    new-instance v5, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter$SHA1OutputStream;

    invoke-direct {v5, v4, p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter$SHA1OutputStream;-><init>(Ljava/io/OutputStream;Lorg/eclipse/jgit/util/sha1/SHA1;)V

    .line 177
    invoke-virtual {p0, v5, p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->writeHeader(Ljava/io/OutputStream;IJ)V

    .line 179
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->buffer()[B

    move-result-object p1

    :goto_2d
    const-wide/16 v6, 0x0

    cmp-long p2, p3, v6

    const/4 v6, 0x0

    if-gtz p2, :cond_50

    .line 188
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter$SHA1OutputStream;->flush()V

    .line 189
    invoke-virtual {v4}, Ljava/util/zip/DeflaterOutputStream;->finish()V
    :try_end_3a
    .catchall {:try_start_b .. :try_end_3a} :catchall_68

    .line 191
    :try_start_3a
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->config:Lorg/eclipse/jgit/internal/storage/file/WriteConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->getFSyncObjectFiles()Z

    move-result p1

    if-eqz p1, :cond_49

    .line 192
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/nio/channels/FileChannel;->force(Z)V
    :try_end_49
    .catchall {:try_start_3a .. :try_end_49} :catchall_79

    .line 198
    :cond_49
    :try_start_49
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_4d

    return-object v0

    :catchall_4d
    move-exception p1

    move v1, v6

    goto :goto_80

    .line 181
    :cond_50
    :try_start_50
    array-length p2, p1

    int-to-long v7, p2

    invoke-static {p3, p4, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    long-to-int p2, v7

    invoke-virtual {p5, p1, v6, p2}, Ljava/io/InputStream;->read([BII)I

    move-result p2

    if-lez p2, :cond_63

    .line 185
    invoke-virtual {v5, p1, v6, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter$SHA1OutputStream;->write([BII)V

    int-to-long v6, p2

    sub-long/2addr p3, v6

    goto :goto_2d

    .line 183
    :cond_63
    invoke-static {p3, p4}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->shortInput(J)Ljava/io/EOFException;

    move-result-object p1

    throw p1
    :try_end_68
    .catchall {:try_start_50 .. :try_end_68} :catchall_68

    :catchall_68
    move-exception p1

    .line 191
    :try_start_69
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->config:Lorg/eclipse/jgit/internal/storage/file/WriteConfig;

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->getFSyncObjectFiles()Z

    move-result p2

    if-eqz p2, :cond_78

    .line 192
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/nio/channels/FileChannel;->force(Z)V

    .line 194
    :cond_78
    throw p1
    :try_end_79
    .catchall {:try_start_69 .. :try_end_79} :catchall_79

    :catchall_79
    move-exception p1

    move-object v2, p1

    .line 198
    :try_start_7b
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    throw v2
    :try_end_7f
    .catchall {:try_start_7b .. :try_end_7f} :catchall_7f

    :catchall_7f
    move-exception p1

    :goto_80
    if-eqz v2, :cond_88

    if-eq v2, p1, :cond_87

    :try_start_84
    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_87
    move-object p1, v2

    :cond_88
    throw p1
    :try_end_89
    .catchall {:try_start_84 .. :try_end_89} :catchall_89

    :catchall_89
    move-exception p1

    if-eqz v1, :cond_90

    const/4 p2, 0x2

    .line 200
    invoke-static {v0, p2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 202
    :cond_90
    throw p1
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 156
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->deflate:Ljava/util/zip/Deflater;

    if-eqz v0, :cond_f

    const/4 v1, 0x0

    .line 158
    :try_start_5
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_b

    .line 160
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->deflate:Ljava/util/zip/Deflater;

    goto :goto_f

    :catchall_b
    move-exception v0

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->deflate:Ljava/util/zip/Deflater;

    .line 161
    throw v0

    :cond_f
    :goto_f
    return-void
.end method

.method compress(Ljava/io/OutputStream;)Ljava/util/zip/DeflaterOutputStream;
    .registers 5

    .line 246
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->deflate:Ljava/util/zip/Deflater;

    if-nez v0, :cond_12

    .line 247
    new-instance v0, Ljava/util/zip/Deflater;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->config:Lorg/eclipse/jgit/internal/storage/file/WriteConfig;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/WriteConfig;->getCompression()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/zip/Deflater;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->deflate:Ljava/util/zip/Deflater;

    goto :goto_15

    .line 249
    :cond_12
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->reset()V

    .line 250
    :goto_15
    new-instance v0, Ljava/util/zip/DeflaterOutputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->deflate:Ljava/util/zip/Deflater;

    const/16 v2, 0x2000

    invoke-direct {v0, p1, v1, v2}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Deflater;I)V

    return-object v0
.end method

.method public flush()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public insert(IJLjava/io/InputStream;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-wide v2, p2

    move-object v4, p4

    .line 87
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->insert(IJLjava/io/InputStream;Z)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method insert(IJLjava/io/InputStream;Z)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->buffer()[B

    move-result-object v0

    array-length v0, v0

    int-to-long v0, v0

    cmp-long v0, p2, v0

    if-gtz v0, :cond_1c

    .line 105
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->buffer()[B

    move-result-object v3

    const/4 p2, 0x0

    .line 106
    invoke-static {p4, v3, p2}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BI)I

    move-result v5

    const/4 v4, 0x0

    move-object v1, p0

    move v2, p1

    move v6, p5

    .line 107
    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->insert(I[BIIZ)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1

    .line 110
    :cond_1c
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->digest()Lorg/eclipse/jgit/util/sha1/SHA1;

    move-result-object v6

    move-object v0, p0

    move-object v1, v6

    move v2, p1

    move-wide v3, p2

    move-object v5, p4

    .line 111
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->toTemp(Lorg/eclipse/jgit/util/sha1/SHA1;IJLjava/io/InputStream;)Ljava/io/File;

    move-result-object p1

    .line 112
    invoke-virtual {v6}, Lorg/eclipse/jgit/util/sha1/SHA1;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    .line 113
    invoke-direct {p0, p1, p2, p5}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->insertOneObject(Ljava/io/File;Lorg/eclipse/jgit/lib/ObjectId;Z)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public insert(I[BII)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    .line 56
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->insert(I[BIIZ)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

.method public newPackParser(Ljava/io/InputStream;)Lorg/eclipse/jgit/transport/PackParser;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryPackParser;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;Ljava/io/InputStream;)V

    return-object v0
.end method

.method public newReader()Lorg/eclipse/jgit/lib/ObjectReader;
    .registers 3

    .line 144
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-direct {v0, v1, p0}, Lorg/eclipse/jgit/internal/storage/file/WindowCursor;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;)V

    return-object v0
.end method

.method newTempFile()Ljava/io/File;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 242
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->db:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->getDirectory()Ljava/io/File;

    move-result-object v0

    const-string v1, "noz"

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method writeHeader(Ljava/io/OutputStream;IJ)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 235
    invoke-static {p2}, Lorg/eclipse/jgit/lib/Constants;->encodedTypeString(I)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    const/16 p2, 0x20

    .line 236
    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write(I)V

    .line 237
    invoke-static {p3, p4}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(J)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    const/4 p2, 0x0

    .line 238
    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.ObjectDirectoryInserter.SHA1OutputStream (org.eclipse.jgit.internal.storage.file.ObjectDirectoryInserter$SHA1OutputStream)
.class Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter$SHA1OutputStream;
.super Ljava/io/FilterOutputStream;
.source "ObjectDirectoryInserter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SHA1OutputStream"
.end annotation


# instance fields
.field private final md:Lorg/eclipse/jgit/util/sha1/SHA1;


# direct methods
.method constructor <init>(Ljava/io/OutputStream;Lorg/eclipse/jgit/util/sha1/SHA1;)V
    .registers 3

    .line 262
    invoke-direct {p0, p1}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 263
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter$SHA1OutputStream;->md:Lorg/eclipse/jgit/util/sha1/SHA1;

    return-void
.end method


# virtual methods
.method public write(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 268
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter$SHA1OutputStream;->md:Lorg/eclipse/jgit/util/sha1/SHA1;

    int-to-byte v1, p1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    .line 269
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter$SHA1OutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method public write([BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 274
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter$SHA1OutputStream;->md:Lorg/eclipse/jgit/util/sha1/SHA1;

    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([BII)V

    .line 275
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter$SHA1OutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method
