###### Class org.eclipse.jgit.util.IO (org.eclipse.jgit.util.IO)
.class public Lorg/eclipse/jgit/util/IO;
.super Ljava/lang/Object;
.source "IO.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 397
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static read(Ljava/nio/channels/ReadableByteChannel;[BII)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p3, :cond_4

    return v0

    :cond_4
    :goto_4
    if-gtz p3, :cond_7

    goto :goto_11

    .line 230
    :cond_7
    invoke-static {p1, p2, p3}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/nio/channels/ReadableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v1

    if-gtz v1, :cond_16

    :goto_11
    if-eqz v0, :cond_14

    goto :goto_15

    :cond_14
    const/4 v0, -0x1

    :goto_15
    return v0

    :cond_16
    add-int/2addr p2, v1

    sub-int/2addr p3, v1

    add-int/2addr v0, v1

    goto :goto_4
.end method

.method public static readFully(Ljava/io/InputStream;[BI)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 257
    :goto_1
    array-length v1, p1

    if-ge p2, v1, :cond_10

    .line 258
    array-length v1, p1

    sub-int/2addr v1, p2

    invoke-virtual {p0, p1, p2, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    if-gez v1, :cond_d

    goto :goto_10

    :cond_d
    add-int/2addr p2, v1

    add-int/2addr v0, v1

    goto :goto_1

    :cond_10
    :goto_10
    return v0
.end method

.method public static readFully(Ljava/io/InputStream;[BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    if-gtz p3, :cond_3

    return-void

    .line 201
    :cond_3
    invoke-virtual {p0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-lez v0, :cond_c

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    goto :goto_0

    .line 203
    :cond_c
    new-instance p0, Ljava/io/EOFException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->shortReadOfBlock:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final readFully(Ljava/io/File;)[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0x7fffffff

    .line 48
    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/File;I)[B

    move-result-object p0

    return-object p0
.end method

.method public static final readFully(Ljava/io/File;I)[B
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 101
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/util/io/SilentFileInputStream;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;-><init>(Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_7a

    .line 102
    :try_start_6
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x1

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    int-to-long v4, p1

    cmp-long v4, v2, v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-gtz v4, :cond_60

    long-to-int v2, v2

    .line 107
    new-array v2, v2, [B

    move v3, v6

    .line 110
    :goto_1b
    array-length v4, v2

    if-ne v4, v3, :cond_49

    .line 111
    array-length v4, v2

    if-ne v4, p1, :cond_3c

    .line 112
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;->read()I

    move-result p1

    if-gez p1, :cond_28

    goto :goto_51

    .line 116
    :cond_28
    new-instance p1, Ljava/io/IOException;

    .line 117
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->fileIsTooLarge:Ljava/lang/String;

    new-array v2, v5, [Ljava/lang/Object;

    aput-object p0, v2, v6

    .line 116
    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 120
    :cond_3c
    array-length v4, v2

    mul-int/lit8 v4, v4, 0x2

    invoke-static {v4, p1}, Ljava/lang/Math;->min(II)I

    move-result v4

    new-array v4, v4, [B

    .line 121
    invoke-static {v2, v6, v4, v6, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v2, v4

    .line 124
    :cond_49
    array-length v4, v2

    sub-int/2addr v4, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;->read([BII)I

    move-result v4

    if-gez v4, :cond_5e

    .line 129
    :goto_51
    array-length p0, v2

    if-ge v3, p0, :cond_5a

    .line 130
    new-array p0, v3, [B

    .line 131
    invoke-static {v2, v6, p0, v6, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_59
    .catchall {:try_start_6 .. :try_end_59} :catchall_74

    move-object v2, p0

    .line 135
    :cond_5a
    :try_start_5a
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;->close()V
    :try_end_5d
    .catchall {:try_start_5a .. :try_end_5d} :catchall_7a

    return-object v2

    :cond_5e
    add-int/2addr v3, v4

    goto :goto_1b

    .line 104
    :cond_60
    :try_start_60
    new-instance p1, Ljava/io/IOException;

    .line 105
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->fileIsTooLarge:Ljava/lang/String;

    new-array v2, v5, [Ljava/lang/Object;

    aput-object p0, v2, v6

    .line 104
    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_74
    .catchall {:try_start_60 .. :try_end_74} :catchall_74

    :catchall_74
    move-exception p0

    move-object v0, p0

    .line 135
    :try_start_76
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;->close()V

    throw v0
    :try_end_7a
    .catchall {:try_start_76 .. :try_end_7a} :catchall_7a

    :catchall_7a
    move-exception p0

    if-eqz v0, :cond_83

    if-eq v0, p0, :cond_82

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_82
    move-object p0, v0

    :cond_83
    throw p0
.end method

.method public static readLine(Ljava/io/Reader;I)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 347
    invoke-virtual {p0}, Ljava/io/Reader;->markSupported()Z

    move-result v0

    const/16 v1, 0xa

    if-eqz v0, :cond_48

    if-gtz p1, :cond_c

    const/16 p1, 0x400

    :cond_c
    move v0, p1

    .line 351
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 352
    new-array v3, v0, [C

    .line 354
    :goto_14
    invoke-virtual {p0, v0}, Ljava/io/Reader;->mark(I)V

    .line 355
    invoke-virtual {p0, v3}, Ljava/io/Reader;->read([C)I

    move-result v4

    if-gez v4, :cond_25

    .line 357
    invoke-virtual {p0}, Ljava/io/Reader;->reset()V

    .line 358
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_25
    const/4 v5, 0x0

    move p1, v5

    :goto_27
    if-lt p1, v4, :cond_33

    if-lez v4, :cond_2e

    .line 368
    invoke-virtual {v2, v3, v5, v4}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    :cond_2e
    int-to-long v4, v4

    .line 370
    invoke-static {p0, v4, v5}, Lorg/eclipse/jgit/util/IO;->resetAndSkipFully(Ljava/io/Reader;J)V

    goto :goto_14

    .line 361
    :cond_33
    aget-char v6, v3, p1

    if-ne v6, v1, :cond_45

    add-int/lit8 p1, p1, 0x1

    int-to-long v0, p1

    .line 362
    invoke-static {p0, v0, v1}, Lorg/eclipse/jgit/util/IO;->resetAndSkipFully(Ljava/io/Reader;J)V

    .line 363
    invoke-virtual {v2, v3, v5, p1}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 364
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_45
    add-int/lit8 p1, p1, 0x1

    goto :goto_27

    :cond_48
    if-lez p1, :cond_50

    .line 373
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    goto :goto_55

    .line 374
    :cond_50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 376
    :cond_55
    :goto_55
    invoke-virtual {p0}, Ljava/io/Reader;->read()I

    move-result p1

    const/4 v2, -0x1

    if-ne p1, v2, :cond_5d

    goto :goto_63

    :cond_5d
    int-to-char p1, p1

    .line 378
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-ne p1, v1, :cond_55

    .line 383
    :goto_63
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static readLines(Ljava/lang/String;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 301
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 302
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    .line 303
    :goto_c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v3, v4, :cond_13

    goto :goto_4d

    .line 304
    :cond_13
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0xa

    if-ne v4, v5, :cond_26

    .line 306
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 307
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_58

    :cond_26
    const/16 v6, 0xd

    if-ne v4, v6, :cond_55

    add-int/lit8 v3, v3, 0x1

    .line 311
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_46

    .line 312
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 313
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 314
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    if-eq v4, v5, :cond_58

    .line 316
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_58

    .line 321
    :cond_46
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 326
    :goto_4d
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 324
    :cond_55
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_58
    :goto_58
    add-int/lit8 v3, v3, 0x1

    goto :goto_c
.end method

.method public static final readSome(Ljava/io/File;I)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 68
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/util/io/SilentFileInputStream;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;-><init>(Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_29

    .line 69
    :try_start_6
    new-array p0, p1, [B

    const/4 v2, 0x0

    move v3, v2

    :goto_a
    sub-int v4, p1, v3

    .line 72
    invoke-virtual {v1, p0, v3, v4}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;->read([BII)I

    move-result v4
    :try_end_10
    .catchall {:try_start_6 .. :try_end_10} :catchall_23

    if-gtz v4, :cond_21

    if-ne v3, p1, :cond_18

    .line 82
    :try_start_14
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;->close()V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_29

    return-object p0

    .line 79
    :cond_18
    :try_start_18
    new-array p1, v3, [B

    .line 80
    invoke-static {p0, v2, p1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_1d
    .catchall {:try_start_18 .. :try_end_1d} :catchall_23

    .line 82
    :try_start_1d
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;->close()V

    return-object p1

    :cond_21
    add-int/2addr v3, v4

    goto :goto_a

    :catchall_23
    move-exception p0

    move-object v0, p0

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/SilentFileInputStream;->close()V

    throw v0
    :try_end_29
    .catchall {:try_start_1d .. :try_end_29} :catchall_29

    :catchall_29
    move-exception p0

    if-eqz v0, :cond_32

    if-eq v0, p0, :cond_31

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_31
    move-object p0, v0

    :cond_32
    throw p0
.end method

.method public static readWholeStream(Ljava/io/InputStream;I)Ljava/nio/ByteBuffer;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 160
    new-array v0, p1, [B

    const/4 v1, 0x0

    move v2, v1

    :goto_4
    if-lt v2, p1, :cond_3f

    .line 169
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result p1

    if-gez p1, :cond_11

    .line 171
    invoke-static {v0, v1, v2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0

    :cond_11
    const/4 v1, 0x0

    .line 173
    :try_start_12
    new-instance v2, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    const v3, 0x7fffffff

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;-><init>(I)V
    :try_end_1a
    .catchall {:try_start_12 .. :try_end_1a} :catchall_35

    .line 175
    :try_start_1a
    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->write([B)V

    .line 176
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->write(I)V

    .line 177
    invoke-virtual {v2, p0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->copy(Ljava/io/InputStream;)V

    .line 178
    invoke-virtual {v2}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->toByteArray()[B

    move-result-object p0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0
    :try_end_2b
    .catchall {:try_start_1a .. :try_end_2b} :catchall_2f

    .line 179
    :try_start_2b
    invoke-virtual {v2}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->close()V

    return-object p0

    :catchall_2f
    move-exception p0

    move-object v1, p0

    invoke-virtual {v2}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->close()V

    throw v1
    :try_end_35
    .catchall {:try_start_2b .. :try_end_35} :catchall_35

    :catchall_35
    move-exception p0

    if-eqz v1, :cond_3e

    if-eq v1, p0, :cond_3d

    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3d
    move-object p0, v1

    :cond_3e
    throw p0

    :cond_3f
    sub-int v3, p1, v2

    .line 163
    invoke-virtual {p0, v0, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    if-gez v3, :cond_4c

    .line 165
    invoke-static {v0, v1, v2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0

    :cond_4c
    add-int/2addr v2, v3

    goto :goto_4
.end method

.method private static resetAndSkipFully(Ljava/io/Reader;J)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 387
    invoke-virtual {p0}, Ljava/io/Reader;->reset()V

    :goto_3
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_a

    return-void

    .line 389
    :cond_a
    invoke-virtual {p0, p1, p2}, Ljava/io/Reader;->skip(J)J

    move-result-wide v2

    cmp-long v0, v2, v0

    if-lez v0, :cond_14

    sub-long/2addr p1, v2

    goto :goto_3

    .line 391
    :cond_14
    new-instance p0, Ljava/io/EOFException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->shortSkipOfBlock:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static skipFully(Ljava/io/InputStream;J)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_7

    return-void

    .line 285
    :cond_7
    invoke-virtual {p0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v2

    cmp-long v0, v2, v0

    if-lez v0, :cond_11

    sub-long/2addr p1, v2

    goto :goto_0

    .line 287
    :cond_11
    new-instance p0, Ljava/io/EOFException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->shortSkipOfBlock:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
