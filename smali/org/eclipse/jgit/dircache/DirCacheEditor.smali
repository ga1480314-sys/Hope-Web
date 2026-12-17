###### Class org.eclipse.jgit.dircache.DirCacheEditor (org.eclipse.jgit.dircache.DirCacheEditor)
.class public Lorg/eclipse/jgit/dircache/DirCacheEditor;
.super Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;
.source "DirCacheEditor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/dircache/DirCacheEditor$DeletePath;,
        Lorg/eclipse/jgit/dircache/DirCacheEditor$DeleteTree;,
        Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;
    }
.end annotation


# static fields
.field private static final EDIT_CMP:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private editIdx:I

.field private final edits:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 45
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheEditor$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/dircache/DirCacheEditor$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->EDIT_CMP:Ljava/util/Comparator;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/dircache/DirCache;I)V
    .registers 3

    .line 65
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;-><init>(Lorg/eclipse/jgit/dircache/DirCache;I)V

    .line 66
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->edits:Ljava/util/List;

    return-void
.end method

.method private applyEdits()V
    .registers 10

    .line 105
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->edits:Ljava/util/List;

    sget-object v1, Lorg/eclipse/jgit/dircache/DirCacheEditor;->EDIT_CMP:Ljava/util/Comparator;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 v0, 0x0

    .line 106
    iput v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->editIdx:I

    .line 108
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCache;->getEntryCount()I

    move-result v1

    move v2, v0

    .line 110
    :goto_11
    iget v3, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->editIdx:I

    iget-object v4, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->edits:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lt v3, v4, :cond_22

    sub-int/2addr v1, v2

    if-lez v1, :cond_21

    .line 172
    invoke-virtual {p0, v2, v1}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->fastKeep(II)V

    :cond_21
    return-void

    .line 111
    :cond_22
    iget-object v3, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->edits:Ljava/util/List;

    iget v4, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->editIdx:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->editIdx:I

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;

    .line 112
    iget-object v4, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    iget-object v5, v3, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->path:[B

    iget-object v6, v3, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->path:[B

    array-length v6, v6

    invoke-virtual {v4, v2, v5, v6}, Lorg/eclipse/jgit/dircache/DirCache;->findEntry(I[BI)I

    move-result v4

    const/4 v5, 0x1

    if-gez v4, :cond_40

    move v6, v5

    goto :goto_41

    :cond_40
    move v6, v0

    :goto_41
    if-gez v4, :cond_46

    add-int/lit8 v4, v4, 0x1

    neg-int v4, v4

    .line 116
    :cond_46
    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v7

    sub-int/2addr v7, v2

    if-lez v7, :cond_50

    .line 118
    invoke-virtual {p0, v2, v7}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->fastKeep(II)V

    .line 120
    :cond_50
    instance-of v2, v3, Lorg/eclipse/jgit/dircache/DirCacheEditor$DeletePath;

    if-eqz v2, :cond_5f

    if-eqz v6, :cond_58

    move v2, v4

    goto :goto_11

    .line 121
    :cond_58
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/dircache/DirCache;->nextEntry(I)I

    move-result v2

    goto :goto_11

    .line 124
    :cond_5f
    instance-of v2, v3, Lorg/eclipse/jgit/dircache/DirCacheEditor$DeleteTree;

    if-eqz v2, :cond_6f

    .line 125
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    iget-object v5, v3, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->path:[B

    iget-object v3, v3, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->path:[B

    array-length v3, v3

    invoke-virtual {v2, v5, v3, v4}, Lorg/eclipse/jgit/dircache/DirCache;->nextEntry([BII)I

    move-result v2

    goto :goto_11

    :cond_6f
    if-eqz v6, :cond_a8

    .line 130
    new-instance v2, Lorg/eclipse/jgit/dircache/DirCacheEntry;

    iget-object v6, v3, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->path:[B

    invoke-direct {v2, v6}, Lorg/eclipse/jgit/dircache/DirCacheEntry;-><init>([B)V

    .line 131
    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->apply(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    .line 132
    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getRawMode()I

    move-result v6

    if-eqz v6, :cond_90

    .line 137
    iget-boolean v3, v3, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->replace:Z

    if-eqz v3, :cond_8a

    .line 138
    invoke-direct {p0, v2, v4}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->deleteOverlappingSubtree(Lorg/eclipse/jgit/dircache/DirCacheEntry;I)I

    move-result v3

    goto :goto_8b

    :cond_8a
    move v3, v4

    .line 140
    :goto_8b
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->fastAdd(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    move v2, v3

    goto :goto_11

    .line 133
    :cond_90
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 134
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->fileModeNotSetForPath:Ljava/lang/String;

    new-array v4, v5, [Ljava/lang/Object;

    .line 135
    invoke-virtual {v2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v0

    .line 133
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 142
    :cond_a8
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/dircache/DirCache;->nextEntry(I)I

    move-result v2

    add-int/lit8 v5, v4, 0x1

    if-le v2, v5, :cond_e3

    sub-int v5, v2, v4

    .line 147
    new-array v5, v5, [Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move v6, v0

    :goto_b7
    if-lt v4, v2, :cond_bb

    move v8, v6

    goto :goto_ce

    .line 150
    :cond_bb
    iget-object v7, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v7, v4}, Lorg/eclipse/jgit/dircache/DirCache;->getEntry(I)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v7

    .line 151
    invoke-virtual {v3, v7}, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->apply(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    .line 152
    invoke-virtual {v7}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v8

    if-nez v8, :cond_db

    .line 153
    invoke-virtual {p0, v7}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->fastAdd(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    move v8, v0

    :goto_ce
    move v3, v0

    :goto_cf
    if-lt v3, v8, :cond_d3

    goto/16 :goto_11

    .line 160
    :cond_d3
    aget-object v4, v5, v3

    invoke-virtual {p0, v4}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->fastAdd(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_cf

    :cond_db
    add-int/lit8 v8, v6, 0x1

    .line 157
    aput-object v7, v5, v6

    add-int/lit8 v4, v4, 0x1

    move v6, v8

    goto :goto_b7

    .line 163
    :cond_e3
    iget-object v5, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v5, v4}, Lorg/eclipse/jgit/dircache/DirCache;->getEntry(I)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v4

    .line 164
    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->apply(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    .line 165
    invoke-virtual {p0, v4}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->fastAdd(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    goto/16 :goto_11
.end method

.method private deleteOverlappingSubtree(Lorg/eclipse/jgit/dircache/DirCacheEntry;I)I
    .registers 13

    .line 176
    iget-object p1, p1, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    .line 177
    array-length v8, p1

    .line 183
    invoke-static {p1, v8}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->pdir([BI)I

    move-result v0

    :goto_7
    if-gtz v0, :cond_a

    goto :goto_32

    .line 184
    :cond_a
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->findEntry([BI)I

    move-result v1

    if-ltz v1, :cond_21

    .line 189
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->entryCnt:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->entryCnt:I

    sub-int/2addr v0, v1

    .line 190
    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    add-int/lit8 v3, v1, 0x1

    iget-object v4, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    invoke-static {v2, v3, v4, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_32

    :cond_21
    add-int/lit8 v1, v1, 0x1

    neg-int v1, v1

    .line 197
    iget v2, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->entryCnt:I

    if-ge v1, v2, :cond_73

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    aget-object v1, v2, v1

    invoke-static {v1, p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->inDir(Lorg/eclipse/jgit/dircache/DirCacheEntry;[BI)Z

    move-result v1

    if-eqz v1, :cond_73

    .line 202
    :goto_32
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->getEntryCount()I

    move-result v9

    if-lt p2, v9, :cond_3b

    return v9

    .line 207
    :cond_3b
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/dircache/DirCache;->getEntry(I)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v0

    .line 208
    iget-object v1, v0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    const/4 v2, 0x0

    iget-object v0, v0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    array-length v3, v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v7, 0x4000

    move-object v0, v1

    move v1, v2

    move v2, v3

    move v3, v4

    move-object v4, p1

    move v6, v8

    invoke-static/range {v0 .. v7}, Lorg/eclipse/jgit/util/Paths;->compare([BIII[BIII)I

    move-result v0

    if-gez v0, :cond_60

    .line 213
    new-instance v0, Lorg/eclipse/jgit/dircache/DirCacheEditor$DeleteTree;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/dircache/DirCacheEditor$DeleteTree;-><init>([B)V

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->insertEdit(Lorg/eclipse/jgit/dircache/DirCacheEditor$DeleteTree;)V

    return p2

    :cond_60
    :goto_60
    if-ge p2, v9, :cond_72

    .line 218
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/dircache/DirCache;->getEntry(I)Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v0

    invoke-static {v0, p1, v8}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->inDir(Lorg/eclipse/jgit/dircache/DirCacheEntry;[BI)Z

    move-result v0

    if-nez v0, :cond_6f

    goto :goto_72

    :cond_6f
    add-int/lit8 p2, p2, 0x1

    goto :goto_60

    :cond_72
    :goto_72
    return p2

    .line 183
    :cond_73
    invoke-static {p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->pdir([BI)I

    move-result v0

    goto :goto_7
.end method

.method private findEntry([BI)I
    .registers 7

    .line 226
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->entryCnt:I

    const/4 v1, 0x0

    :goto_3
    if-lt v1, v0, :cond_9

    add-int/lit8 v1, v1, 0x1

    neg-int p1, v1

    return p1

    :cond_9
    add-int v2, v1, v0

    ushr-int/lit8 v2, v2, 0x1

    .line 229
    iget-object v3, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    aget-object v3, v3, v2

    invoke-static {p1, p2, v3}, Lorg/eclipse/jgit/dircache/DirCache;->cmp([BILorg/eclipse/jgit/dircache/DirCacheEntry;)I

    move-result v3

    if-gez v3, :cond_19

    move v0, v2

    goto :goto_3

    :cond_19
    if-nez v3, :cond_2e

    :goto_1b
    if-lez v2, :cond_2d

    .line 233
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->entries:[Lorg/eclipse/jgit/dircache/DirCacheEntry;

    add-int/lit8 v1, v2, -0x1

    aget-object v0, v0, v1

    invoke-static {p1, p2, v0}, Lorg/eclipse/jgit/dircache/DirCache;->cmp([BILorg/eclipse/jgit/dircache/DirCacheEntry;)I

    move-result v0

    if-eqz v0, :cond_2a

    goto :goto_2d

    :cond_2a
    add-int/lit8 v2, v2, -0x1

    goto :goto_1b

    :cond_2d
    :goto_2d
    return v2

    :cond_2e
    add-int/lit8 v1, v2, 0x1

    goto :goto_3
.end method

.method private static inDir(Lorg/eclipse/jgit/dircache/DirCacheEntry;[BI)Z
    .registers 5

    .line 258
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    array-length v0, v0

    if-le v0, p2, :cond_17

    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    aget-byte v0, v0, p2

    const/16 v1, 0x2f

    if-ne v0, v1, :cond_17

    .line 259
    iget-object p0, p0, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    invoke-static {p1, p0, p2}, Lorg/eclipse/jgit/dircache/DirCacheTree;->peq([B[BI)Z

    move-result p0

    if-eqz p0, :cond_17

    const/4 p0, 0x1

    return p0

    :cond_17
    const/4 p0, 0x0

    return p0
.end method

.method private insertEdit(Lorg/eclipse/jgit/dircache/DirCacheEditor$DeleteTree;)V
    .registers 5

    .line 245
    iget v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->editIdx:I

    :goto_2
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->edits:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_10

    .line 254
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->edits:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 246
    :cond_10
    sget-object v1, Lorg/eclipse/jgit/dircache/DirCacheEditor;->EDIT_CMP:Ljava/util/Comparator;

    iget-object v2, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->edits:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;

    invoke-interface {v1, p1, v2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v1

    if-gez v1, :cond_26

    .line 248
    iget-object v1, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->edits:Ljava/util/List;

    invoke-interface {v1, v0, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-void

    :cond_26
    if-nez v1, :cond_29

    return-void

    :cond_29
    add-int/lit8 v0, v0, 0x1

    goto :goto_2
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;)I
    .registers 4

    .line 47
    iget-object p0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->path:[B

    .line 48
    iget-object p1, p1, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->path:[B

    .line 49
    array-length v0, p0

    array-length v1, p1

    invoke-static {p0, v0, p1, v1}, Lorg/eclipse/jgit/dircache/DirCache;->cmp([BI[BI)I

    move-result p0

    return p0
.end method

.method private static pdir([BI)I
    .registers 4

    :cond_0
    add-int/lit8 p1, p1, -0x1

    if-gtz p1, :cond_6

    const/4 p0, 0x0

    return p0

    .line 264
    :cond_6
    aget-byte v0, p0, p1

    const/16 v1, 0x2f

    if-ne v0, v1, :cond_0

    return p1
.end method


# virtual methods
.method public add(Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;)V
    .registers 3

    .line 80
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->edits:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public commit()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->edits:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 89
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->cache:Lorg/eclipse/jgit/dircache/DirCache;

    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->unlock()V

    const/4 v0, 0x1

    return v0

    .line 92
    :cond_f
    invoke-super {p0}, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->commit()Z

    move-result v0

    return v0
.end method

.method public finish()V
    .registers 2

    .line 98
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor;->edits:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    .line 99
    invoke-direct {p0}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->applyEdits()V

    .line 100
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->replace()V

    :cond_e
    return-void
.end method

.method public bridge synthetic getDirCache()Lorg/eclipse/jgit/dircache/DirCache;
    .registers 2

    .line 1
    invoke-super {p0}, Lorg/eclipse/jgit/dircache/BaseDirCacheEditor;->getDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.dircache.DirCacheEditor.DeletePath (org.eclipse.jgit.dircache.DirCacheEditor$DeletePath)
.class public final Lorg/eclipse/jgit/dircache/DirCacheEditor$DeletePath;
.super Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;
.source "DirCacheEditor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/dircache/DirCacheEditor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DeletePath"
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 363
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    .registers 2

    .line 374
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;-><init>(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V

    return-void
.end method


# virtual methods
.method public apply(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    .registers 3

    .line 379
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->noApplyInDelete:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class org.eclipse.jgit.dircache.DirCacheEditor.DeleteTree (org.eclipse.jgit.dircache.DirCacheEditor$DeleteTree)
.class public final Lorg/eclipse/jgit/dircache/DirCacheEditor$DeleteTree;
.super Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;
.source "DirCacheEditor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/dircache/DirCacheEditor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DeleteTree"
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    .line 406
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_26

    .line 407
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x2f

    if-ne v0, v1, :cond_15

    goto :goto_26

    .line 409
    :cond_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_26
    :goto_26
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>([B)V
    .registers 2

    .line 413
    invoke-static {p1}, Lorg/eclipse/jgit/dircache/DirCacheEditor$DeleteTree;->appendSlash([B)[B

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;-><init>([B)V

    return-void
.end method

.method private static appendSlash([B)[B
    .registers 5

    .line 417
    array-length v0, p0

    if-lez v0, :cond_16

    add-int/lit8 v1, v0, -0x1

    .line 418
    aget-byte v1, p0, v1

    const/16 v2, 0x2f

    if-eq v1, v2, :cond_16

    add-int/lit8 v1, v0, 0x1

    .line 419
    new-array v1, v1, [B

    const/4 v3, 0x0

    .line 420
    invoke-static {p0, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 421
    aput-byte v2, v1, v0

    return-object v1

    :cond_16
    return-object p0
.end method


# virtual methods
.method public apply(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    .registers 3

    .line 429
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->noApplyInDelete:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class org.eclipse.jgit.dircache.DirCacheEditor.PathEdit (org.eclipse.jgit.dircache.DirCacheEditor$PathEdit)
.class public abstract Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;
.super Ljava/lang/Object;
.source "DirCacheEditor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/dircache/DirCacheEditor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "PathEdit"
.end annotation


# instance fields
.field final path:[B

.field replace:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 292
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 284
    iput-boolean v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->replace:Z

    .line 293
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->path:[B

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    .registers 3

    .line 307
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 284
    iput-boolean v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->replace:Z

    .line 308
    iget-object p1, p1, Lorg/eclipse/jgit/dircache/DirCacheEntry;->path:[B

    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->path:[B

    return-void
.end method

.method constructor <init>([B)V
    .registers 3

    .line 296
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 284
    iput-boolean v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->replace:Z

    .line 297
    iput-object p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->path:[B

    return-void
.end method


# virtual methods
.method public abstract apply(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
.end method

.method public setReplace(Z)Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;
    .registers 2

    .line 323
    iput-boolean p1, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->replace:Z

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 341
    iget-object v0, p0, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;->path:[B

    invoke-static {v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->toString([B)Ljava/lang/String;

    move-result-object v0

    .line 342
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x5b

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.dircache.DirCacheEditor$$ExternalSyntheticLambda0 (org.eclipse.jgit.dircache.DirCacheEditor$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/dircache/DirCacheEditor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;

    check-cast p2, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->lambda$0(Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;)I

    move-result p1

    return p1
.end method
