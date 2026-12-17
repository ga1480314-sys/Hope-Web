###### Class org.eclipse.jgit.lib.ObjectLoader (org.eclipse.jgit.lib.ObjectLoader)
.class public abstract Lorg/eclipse/jgit/lib/ObjectLoader;
.super Ljava/lang/Object;
.source "ObjectLoader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/ObjectLoader$Filter;,
        Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static cloneArray([B)[B
    .registers 4

    .line 242
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 243
    array-length v2, p0

    invoke-static {p0, v1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method


# virtual methods
.method public copyTo(Ljava/io/OutputStream;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 221
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;->isLarge()Z

    move-result v0

    if-eqz v0, :cond_50

    const/4 v0, 0x0

    .line 222
    :try_start_7
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object v1
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_46

    .line 223
    :try_start_b
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectStream;->getSize()J

    move-result-wide v2

    const/16 v4, 0x2000

    new-array v4, v4, [B

    const-wide/16 v5, 0x0

    :goto_15
    cmp-long v7, v5, v2

    if-ltz v7, :cond_2b

    .line 233
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectStream;->read()I

    move-result p1
    :try_end_1d
    .catchall {:try_start_b .. :try_end_1d} :catchall_3e

    if-gez p1, :cond_25

    if-eqz v1, :cond_57

    .line 235
    :try_start_21
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectStream;->close()V
    :try_end_24
    .catchall {:try_start_21 .. :try_end_24} :catchall_46

    goto :goto_57

    .line 234
    :cond_25
    :try_start_25
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    .line 227
    :cond_2b
    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/lib/ObjectStream;->read([B)I

    move-result v7

    if-ltz v7, :cond_38

    const/4 v8, 0x0

    .line 230
    invoke-virtual {p1, v4, v8, v7}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v7, v7

    add-long/2addr v5, v7

    goto :goto_15

    .line 229
    :cond_38
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
    :try_end_3e
    .catchall {:try_start_25 .. :try_end_3e} :catchall_3e

    :catchall_3e
    move-exception p1

    move-object v0, p1

    if-eqz v1, :cond_45

    .line 235
    :try_start_42
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectStream;->close()V

    :cond_45
    throw v0
    :try_end_46
    .catchall {:try_start_42 .. :try_end_46} :catchall_46

    :catchall_46
    move-exception p1

    if-eqz v0, :cond_4f

    if-eq v0, p1, :cond_4e

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4e
    move-object p1, v0

    :cond_4f
    throw p1

    .line 237
    :cond_50
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    :cond_57
    :goto_57
    return-void
.end method

.method public final getBytes()[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/LargeObjectException;
        }
    .end annotation

    .line 74
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes()[B

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->cloneArray([B)[B

    move-result-object v0

    return-object v0
.end method

.method public final getBytes(I)[B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/LargeObjectException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes(I)[B

    move-result-object p1

    .line 108
    :try_start_4
    invoke-static {p1}, Lorg/eclipse/jgit/lib/ObjectLoader;->cloneArray([B)[B

    move-result-object p1
    :try_end_8
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_8} :catch_9

    return-object p1

    :catch_9
    move-exception p1

    .line 110
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;-><init>(Ljava/lang/OutOfMemoryError;)V

    throw v0
.end method

.method public abstract getCachedBytes()[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/LargeObjectException;
        }
    .end annotation
.end method

.method public getCachedBytes(I)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/LargeObjectException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 161
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;->isLarge()Z

    move-result v0

    if-nez v0, :cond_b

    .line 162
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes()[B

    move-result-object p1

    return-object p1

    :cond_b
    const/4 v0, 0x0

    .line 164
    :try_start_c
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object v1
    :try_end_10
    .catchall {:try_start_c .. :try_end_10} :catchall_48

    .line 165
    :try_start_10
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectStream;->getSize()J

    move-result-wide v2
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_40

    int-to-long v4, p1

    cmp-long p1, v4, v2

    if-ltz p1, :cond_3a

    const-wide/32 v4, 0x7fffffff

    cmp-long p1, v4, v2

    if-ltz p1, :cond_34

    long-to-int p1, v2

    .line 174
    :try_start_21
    new-array v2, p1, [B
    :try_end_23
    .catch Ljava/lang/OutOfMemoryError; {:try_start_21 .. :try_end_23} :catch_2d
    .catchall {:try_start_21 .. :try_end_23} :catchall_40

    const/4 v3, 0x0

    .line 179
    :try_start_24
    invoke-static {v1, v2, v3, p1}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_40

    if-eqz v1, :cond_2c

    .line 181
    :try_start_29
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectStream;->close()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_48

    :cond_2c
    return-object v2

    :catch_2d
    move-exception p1

    .line 176
    :try_start_2e
    new-instance v0, Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/errors/LargeObjectException$OutOfMemory;-><init>(Ljava/lang/OutOfMemoryError;)V

    throw v0

    .line 170
    :cond_34
    new-instance p1, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsByteArrayLimit;

    invoke-direct {p1}, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsByteArrayLimit;-><init>()V

    throw p1

    .line 167
    :cond_3a
    new-instance p1, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsLimit;

    invoke-direct {p1, v4, v5, v2, v3}, Lorg/eclipse/jgit/errors/LargeObjectException$ExceedsLimit;-><init>(JJ)V

    throw p1
    :try_end_40
    .catchall {:try_start_2e .. :try_end_40} :catchall_40

    :catchall_40
    move-exception p1

    move-object v0, p1

    if-eqz v1, :cond_47

    .line 181
    :try_start_44
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectStream;->close()V

    :cond_47
    throw v0
    :try_end_48
    .catchall {:try_start_44 .. :try_end_48} :catchall_48

    :catchall_48
    move-exception p1

    if-eqz v0, :cond_51

    if-eq v0, p1, :cond_50

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_50
    move-object p1, v0

    :cond_51
    throw p1
.end method

.method public abstract getSize()J
.end method

.method public abstract getType()I
.end method

.method public isLarge()Z
    .registers 2

    .line 54
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes()[B
    :try_end_3
    .catch Lorg/eclipse/jgit/errors/LargeObjectException; {:try_start_0 .. :try_end_3} :catch_5

    const/4 v0, 0x0

    return v0

    :catch_5
    const/4 v0, 0x1

    return v0
.end method

.method public abstract openStream()Lorg/eclipse/jgit/lib/ObjectStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.lib.ObjectLoader.Filter (org.eclipse.jgit.lib.ObjectLoader$Filter)
.class public abstract Lorg/eclipse/jgit/lib/ObjectLoader$Filter;
.super Lorg/eclipse/jgit/lib/ObjectLoader;
.source "ObjectLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/ObjectLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Filter"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 303
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;-><init>()V

    return-void
.end method


# virtual methods
.method protected abstract delegate()Lorg/eclipse/jgit/lib/ObjectLoader;
.end method

.method public getCachedBytes()[B
    .registers 2

    .line 327
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes()[B

    move-result-object v0

    return-object v0
.end method

.method public getSize()J
    .registers 3

    .line 317
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public getType()I
    .registers 2

    .line 312
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getType()I

    move-result v0

    return v0
.end method

.method public isLarge()Z
    .registers 2

    .line 322
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->isLarge()Z

    move-result v0

    return v0
.end method

.method public openStream()Lorg/eclipse/jgit/lib/ObjectStream;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 332
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.lib.ObjectLoader.SmallObject (org.eclipse.jgit.lib.ObjectLoader$SmallObject)
.class public Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;
.super Lorg/eclipse/jgit/lib/ObjectLoader;
.source "ObjectLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/ObjectLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SmallObject"
.end annotation


# instance fields
.field private final data:[B

.field private final type:I


# direct methods
.method public constructor <init>(I[B)V
    .registers 3

    .line 267
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;-><init>()V

    .line 268
    iput p1, p0, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;->type:I

    .line 269
    iput-object p2, p0, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;->data:[B

    return-void
.end method


# virtual methods
.method public getCachedBytes()[B
    .registers 2

    .line 289
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;->data:[B

    return-object v0
.end method

.method public getSize()J
    .registers 3

    .line 279
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;->getCachedBytes()[B

    move-result-object v0

    array-length v0, v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public getType()I
    .registers 2

    .line 274
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectLoader$SmallObject;->type:I

    return v0
.end method

.method public isLarge()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public openStream()Lorg/eclipse/jgit/lib/ObjectStream;
    .registers 2

    .line 294
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/lib/ObjectStream$SmallStream;-><init>(Lorg/eclipse/jgit/lib/ObjectLoader;)V

    return-object v0
.end method
