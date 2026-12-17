###### Class org.eclipse.jgit.dircache.DirCacheBuilder (org.eclipse.jgit.dircache.DirCacheBuilder)
.class public Lorg/eclipse/jgit/dircache/DirCacheBuilder;
.super Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;
.source "DirCacheBuilder.java"


# instance fields
.field private sorted:Z


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/dircache/DirCache;I)V
    .registers 3

    .line 54
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;-><init>(Lorg/eclipse/jgit/dircache/DirCache;I)V

    return-void
.end method

.method private static bad(Lorg/eclipse/jgit/dircache/DirCacheEntry;Ljava/lang/String;)Ljava/lang/IllegalStateException;
    .registers 5

    .line 247
    new-instance v0, Ljava/lang/IllegalStateException;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 249
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x1

    aput-object p1, v1, v2

    const/4 p1, 0x2

    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v1, p1

    const-string p0, "%s: %d %s"

    .line 247
    invoke-static {p0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private beforeAdd(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    .registers 5

    .line 198
    iget-boolean v0, p0, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->sorted:Z

    if-eqz v0, :cond_45

    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->entryCnt:I

    if-lez v0, :cond_45

    .line 199
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->entryCnt:I

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    .line 200
    invoke-static {v0, p1}, Lorg/eclipse/jgit/dircache/DirCache;->cmp(Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/dircache/DirCacheEntry;)I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_1a

    .line 206
    iput-boolean v2, p0, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->sorted:Z

    goto :goto_45

    :cond_1a
    if-nez v1, :cond_45

    .line 211
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v0

    .line 212
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v1

    if-eq v0, v1, :cond_3a

    if-eqz v0, :cond_2f

    if-eqz v1, :cond_2f

    if-le v0, v1, :cond_45

    .line 218
    iput-boolean v2, p0, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->sorted:Z

    goto :goto_45

    .line 216
    :cond_2f
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->mixedStagesNotAllowed:Ljava/lang/String;

    invoke-static {p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->bad(Lorg/eclipse/jgit/dircache/DirCacheEntry;Ljava/lang/String;)Ljava/lang/IllegalStateException;

    move-result-object p1

    throw p1

    .line 214
    :cond_3a
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->duplicateStagesNotAllowed:Ljava/lang/String;

    invoke-static {p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->bad(Lorg/eclipse/jgit/dircache/DirCacheEntry;Ljava/lang/String;)Ljava/lang/IllegalStateException;

    move-result-object p1

    throw p1

    :cond_45
    :goto_45
    return-void
.end method

.method private static createTreeParser([BLorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 164
    new-instance v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;-><init>([BLorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-object v0
.end method

.method private static enterTree(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 173
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->createSubtreeIterator(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    move-result-object p0

    .line 174
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->eof()Z

    move-result p1

    if-eqz p1, :cond_e

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->next()Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    move-result-object p0

    :cond_e
    return-object p0
.end method

.method private static isTree(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;)Z
    .registers 2

    .line 168
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryRawMode()I

    move-result p0

    const v0, 0xf000

    and-int/2addr p0, v0

    const/16 v0, 0x4000

    if-ne p0, v0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private resort()V
    .registers 6

    .line 224
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    iget v1, p0, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->entryCnt:I

    sget-object v2, Lorg/eclipse/jgit/dircache/DirCache;->ENT_CMP:Ljava/util/Comparator;

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;IILjava/util/Comparator;)V

    const/4 v0, 0x1

    move v1, v0

    .line 226
    :goto_c
    iget v2, p0, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->entryCnt:I

    if-lt v1, v2, :cond_13

    .line 243
    iput-boolean v0, p0, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->sorted:Z

    return-void

    .line 227
    :cond_13
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    add-int/lit8 v3, v1, -0x1

    aget-object v2, v2, v3

    .line 228
    iget-object v3, p0, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    aget-object v3, v3, v1

    .line 229
    invoke-static {v2, v3}, Lorg/eclipse/jgit/dircache/DirCache;->cmp(Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/dircache/DirCacheEntry;)I

    move-result v4

    if-nez v4, :cond_48

    .line 234
    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v2

    .line 235
    invoke-virtual {v3}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v4

    if-eq v2, v4, :cond_3d

    if-eqz v2, :cond_32

    if-eqz v4, :cond_32

    goto :goto_48

    .line 239
    :cond_32
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->mixedStagesNotAllowed:Ljava/lang/String;

    invoke-static {v3, v0}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->bad(Lorg/eclipse/jgit/dircache/DirCacheEntry;Ljava/lang/String;)Ljava/lang/IllegalStateException;

    move-result-object v0

    throw v0

    .line 237
    :cond_3d
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->duplicateStagesNotAllowed:Ljava/lang/String;

    invoke-static {v3, v0}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->bad(Lorg/eclipse/jgit/dircache/DirCacheEntry;Ljava/lang/String;)Ljava/lang/IllegalStateException;

    move-result-object v0

    throw v0

    :cond_48
    :goto_48
    add-int/lit8 v1, v1, 0x1

    goto :goto_c
.end method

.method private static toEntry(ILorg/eclipse/jgit/treewalk/CanonicalTreeParser;)Lorg/eclipse/jgit/dircache/DirCacheEntry;
    .registers 6

    .line 178
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryPathBuffer()[B

    move-result-object v0

    .line 179
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryPathLength()I

    move-result v1

    .line 180
    new-array v2, v1, [B

    const/4 v3, 0x0

    .line 181
    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 183
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-direct {v0, v2, p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>([BI)V

    .line 184
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->getEntryRawMode()I

    move-result p0

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(I)V

    .line 185
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->idBuffer()[B

    move-result-object p0

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->idOffset()I

    move-result p1

    invoke-virtual {v0, p0, p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectIdFromRaw([BI)V

    return-object v0
.end method


# virtual methods
.method public add(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    .registers 6

    .line 73
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getRawMode()I

    move-result v0

    if-eqz v0, :cond_d

    .line 77
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->beforeAdd(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    .line 78
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->fastAdd(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    return-void

    .line 74
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 75
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->fileModeNotSetForPath:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 76
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v3

    .line 74
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public addTree([BILorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    invoke-static {p1, p3, p4}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->createTreeParser([BLorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    move-result-object p1

    .line 138
    :goto_4
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->eof()Z

    move-result p4

    if-eqz p4, :cond_b

    goto :goto_24

    .line 139
    :cond_b
    invoke-static {p1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->isTree(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;)Z

    move-result p4

    if-eqz p4, :cond_16

    .line 140
    invoke-static {p1, p3}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->enterTree(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    move-result-object p1

    goto :goto_4

    .line 144
    :cond_16
    invoke-static {p2, p1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->toEntry(ILorg/eclipse/jgit/treewalk/CanonicalTreeParser;)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object p4

    .line 145
    invoke-direct {p0, p4}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->beforeAdd(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    .line 146
    invoke-virtual {p0, p4}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->fastAdd(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    .line 147
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->next()Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    move-result-object p1

    .line 152
    :goto_24
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->eof()Z

    move-result p4

    if-eqz p4, :cond_2b

    return-void

    .line 153
    :cond_2b
    invoke-static {p1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->isTree(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;)Z

    move-result p4

    if-eqz p4, :cond_36

    .line 154
    invoke-static {p1, p3}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->enterTree(Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    move-result-object p1

    goto :goto_24

    .line 156
    :cond_36
    invoke-static {p2, p1}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->toEntry(ILorg/eclipse/jgit/treewalk/CanonicalTreeParser;)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object p4

    invoke-virtual {p0, p4}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->fastAdd(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    .line 157
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->next()Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    move-result-object p1

    goto :goto_24
.end method

.method public bridge synthetic commit()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-super {p0}, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->commit()Z

    move-result v0

    return v0
.end method

.method public finish()V
    .registers 2

    .line 192
    iget-boolean v0, p0, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->sorted:Z

    if-nez v0, :cond_7

    .line 193
    invoke-direct {p0}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->resort()V

    .line 194
    :cond_7
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->replace()V

    return-void
.end method

.method public bridge synthetic getDirCache()Lorg/eclipse/jgit/dircache/DirCache;
    .registers 2

    .line 1
    invoke-super {p0}, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->getDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    return-object v0
.end method

.method public keep(II)V
    .registers 4

    .line 102
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/dircache/DirCache;->getEntry(I)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->beforeAdd(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    .line 103
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/dircache/DirCacheBuilder;->fastKeep(II)V

    return-void
.end method
