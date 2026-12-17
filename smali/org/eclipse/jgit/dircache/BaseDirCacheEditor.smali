###### Class org.eclipse.jgit.dircache.BaseDirCacheEditor (org.eclipse.jgit.dircache.BaseDirCacheEditor)
.class abstract Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;
.super Ljava/lang/Object;
.source "BaseDirCacheEditor.java"


# instance fields
.field protected cache:Lorg/eclipse/jgit/dircache/DirCache;

.field protected entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

.field protected entryCnt:I


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/dircache/DirCache;I)V
    .registers 3

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    .line 57
    new-array p1, p2, [Lorg/eclipse/jgit/dircache/DirCacheEntry;

    iput-object p1, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    return-void
.end method

.method private checkNameConflicts()V
    .registers 15

    .line 156
    iget v0, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entryCnt:I

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_5
    if-lt v1, v0, :cond_8

    return-void

    .line 158
    :cond_8
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    aget-object v2, v2, v1

    .line 159
    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v3

    if-eqz v3, :cond_13

    goto :goto_50

    .line 163
    :cond_13
    iget-object v3, v2, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    .line 164
    invoke-static {v3}, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->lastSlash([B)I

    move-result v4

    add-int/lit8 v11, v4, 0x1

    add-int/lit8 v4, v1, 0x1

    move v12, v4

    .line 166
    :goto_1e
    iget v4, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entryCnt:I

    if-lt v12, v4, :cond_23

    goto :goto_50

    .line 167
    :cond_23
    iget-object v4, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    aget-object v13, v4, v12

    .line 168
    invoke-virtual {v13}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v4

    if-eqz v4, :cond_2e

    goto :goto_55

    .line 172
    :cond_2e
    iget-object v7, v13, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    .line 173
    invoke-static {v3, v7, v11}, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->startsWith([B[BI)Z

    move-result v4

    if-nez v4, :cond_37

    goto :goto_50

    .line 178
    :cond_37
    invoke-static {v7, v11}, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->nextSlash([BI)I

    move-result v9

    .line 179
    array-length v4, v7

    if-ge v9, v4, :cond_41

    const/16 v4, 0x4000

    goto :goto_45

    :cond_41
    invoke-virtual {v13}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getRawMode()I

    move-result v4

    :goto_45
    move v10, v4

    .line 181
    array-length v6, v3

    move-object v4, v3

    move v5, v11

    move v8, v11

    .line 180
    invoke-static/range {v4 .. v10}, Lorg/eclipse/jgit/util/Paths;->compareSameName([BII[BIII)I

    move-result v4

    if-gez v4, :cond_53

    :goto_50
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_53
    if-eqz v4, :cond_58

    :goto_55
    add-int/lit8 v12, v12, 0x1

    goto :goto_1e

    .line 186
    :cond_58
    new-instance v0, Lorg/eclipse/jgit/errors/DirCacheNameConflictException;

    .line 187
    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object v1

    .line 188
    invoke-virtual {v13}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object v2

    .line 186
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/errors/DirCacheNameConflictException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0
.end method

.method private static lastSlash([B)I
    .registers 4

    .line 195
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    :goto_3
    if-gez v0, :cond_7

    const/4 p0, -0x1

    return p0

    .line 196
    :cond_7
    aget-byte v1, p0, v0

    const/16 v2, 0x2f

    if-ne v1, v2, :cond_e

    return v0

    :cond_e
    add-int/lit8 v0, v0, -0x1

    goto :goto_3
.end method

.method private static nextSlash([BI)I
    .registers 5

    .line 204
    array-length v0, p0

    :goto_1
    if-lt p1, v0, :cond_4

    return v0

    .line 206
    :cond_4
    aget-byte v1, p0, p1

    const/16 v2, 0x2f

    if-ne v1, v2, :cond_b

    return p1

    :cond_b
    add-int/lit8 p1, p1, 0x1

    goto :goto_1
.end method

.method private static startsWith([B[BI)Z
    .registers 6

    .line 214
    array-length v0, p1

    const/4 v1, 0x0

    if-ge v0, p2, :cond_5

    return v1

    :cond_5
    add-int/lit8 p2, p2, -0x1

    if-gez p2, :cond_b

    const/4 p0, 0x1

    return p0

    .line 218
    :cond_b
    aget-byte v0, p0, p2

    aget-byte v2, p1, p2

    if-eq v0, v2, :cond_5

    return v1
.end method


# virtual methods
.method public commit()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 243
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->finish()V

    .line 244
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->write()V

    .line 245
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->commit()Z

    move-result v0

    return v0
.end method

.method protected fastAdd(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    .registers 6

    .line 82
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    array-length v1, v0

    iget v2, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entryCnt:I

    if-ne v1, v2, :cond_15

    add-int/lit8 v1, v2, 0x10

    mul-int/lit8 v1, v1, 0x3

    .line 83
    div-int/lit8 v1, v1, 0x2

    new-array v1, v1, [Lorg/eclipse/jgit/dircache/DirCacheEntry;

    const/4 v3, 0x0

    .line 84
    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 85
    iput-object v1, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 87
    :cond_15
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    iget v1, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entryCnt:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entryCnt:I

    aput-object p1, v0, v1

    return-void
.end method

.method protected fastKeep(II)V
    .registers 7

    .line 111
    iget v0, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entryCnt:I

    add-int v1, v0, p2

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    array-length v2, v2

    if-le v1, v2, :cond_20

    add-int/lit8 v1, v0, 0x10

    mul-int/lit8 v1, v1, 0x3

    .line 112
    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, p2

    .line 114
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-array v0, v0, [Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 115
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    iget v2, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entryCnt:I

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 116
    iput-object v0, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 119
    :cond_20
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    iget-object v1, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    iget v2, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entryCnt:I

    invoke-virtual {v0, p1, v1, v2, p2}, Lorg/eclipse/jgit/dircache/DirCache;->toArray(I[Lorg/eclipse/jgit/dircache/DirCacheEntry;II)V

    .line 120
    iget p1, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entryCnt:I

    add-int/2addr p1, p2

    iput p1, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entryCnt:I

    return-void
.end method

.method public abstract finish()V
.end method

.method public getDirCache()Lorg/eclipse/jgit/dircache/DirCache;
    .registers 2

    .line 66
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    return-object v0
.end method

.method protected replace()V
    .registers 5

    .line 146
    invoke-direct {p0}, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->checkNameConflicts()V

    .line 147
    iget v0, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entryCnt:I

    iget-object v1, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    array-length v2, v1

    div-int/lit8 v2, v2, 0x2

    if-ge v0, v2, :cond_14

    .line 148
    new-array v2, v0, [Lorg/eclipse/jgit/dircache/DirCacheEntry;

    const/4 v3, 0x0

    .line 149
    invoke-static {v1, v3, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 150
    iput-object v2, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    .line 152
    :cond_14
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    iget-object v1, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    iget v2, p0, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->entryCnt:I

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/dircache/DirCache;->replace([Lorg/eclipse/jgit/dircache/DirCacheEntry;I)V

    return-void
.end method
