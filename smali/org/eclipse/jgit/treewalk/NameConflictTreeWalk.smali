###### Class org.eclipse.jgit.treewalk.NameConflictTreeWalk (org.eclipse.jgit.treewalk.NameConflictTreeWalk)
.class public Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;
.super Lorg/eclipse/jgit/treewalk/TreeWalk;
.source "NameConflictTreeWalk.java"


# static fields
.field private static final TREE_MODE:I


# instance fields
.field private dfConflict:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

.field private fastMinHasMatch:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 57
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result v0

    sput v0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->TREE_MODE:I

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    .registers 2

    .line 93
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 70
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;)V
    .registers 3
    .param p1    # Lorg/eclipse/jgit/lib/Repository;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 83
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;)V

    return-void
.end method

.method private combineDF(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 237
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v3

    :goto_6
    if-lt v4, v1, :cond_28

    if-eqz v2, :cond_27

    .line 276
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v1, v0

    :goto_d
    if-lt v3, v1, :cond_1c

    .line 280
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->dfConflict:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-nez v0, :cond_1b

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->isGitlink(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result p1

    if-nez p1, :cond_1b

    .line 281
    iput-object v2, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->dfConflict:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    :cond_1b
    return-object v2

    .line 276
    :cond_1c
    aget-object v4, v0, v3

    .line 277
    iget-object v5, v4, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-ne v5, p1, :cond_24

    .line 278
    iput-object v2, v4, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    :cond_24
    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :cond_27
    return-object p1

    .line 237
    :cond_28
    aget-object v5, v0, v4

    .line 238
    iget-object v6, v5, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-eq v6, p1, :cond_65

    invoke-virtual {v5}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->eof()Z

    move-result v6

    if-eqz v6, :cond_35

    goto :goto_65

    .line 242
    :cond_35
    sget v6, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->TREE_MODE:I

    invoke-virtual {v5, p1, v6}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathCompare(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;I)I

    move-result v6

    if-gez v6, :cond_54

    .line 246
    iget v6, v5, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matchShift:I

    const/4 v7, 0x1

    add-int/2addr v6, v7

    iput v6, v5, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matchShift:I

    .line 247
    invoke-virtual {v5, v7}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->next(I)V

    .line 248
    invoke-virtual {v5}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->eof()Z

    move-result v6

    if-eqz v6, :cond_35

    .line 249
    iget v6, v5, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matchShift:I

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->back(I)V

    .line 250
    iput v3, v5, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matchShift:I

    goto :goto_65

    :cond_54
    if-nez v6, :cond_5a

    .line 256
    iput-object p1, v5, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-object v2, v5

    goto :goto_65

    .line 262
    :cond_5a
    iget v6, v5, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matchShift:I

    if-eqz v6, :cond_65

    .line 263
    iget v6, v5, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matchShift:I

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->back(I)V

    .line 264
    iput v3, v5, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matchShift:I

    :cond_65
    :goto_65
    add-int/lit8 v4, v4, 0x1

    goto :goto_6
.end method

.method private fastMin()Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 9

    const/4 v0, 0x1

    .line 121
    iput-boolean v0, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->fastMinHasMatch:Z

    .line 124
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    move v3, v2

    .line 125
    :goto_9
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->eof()Z

    move-result v4

    if-eqz v4, :cond_1c

    add-int/lit8 v3, v3, 0x1

    iget-object v4, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v4, v4

    if-lt v3, v4, :cond_17

    goto :goto_1c

    .line 126
    :cond_17
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    aget-object v1, v1, v3

    goto :goto_9

    .line 127
    :cond_1c
    :goto_1c
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->eof()Z

    move-result v4

    if-eqz v4, :cond_23

    return-object v1

    .line 131
    :cond_23
    iput-object v1, v1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move v4, v2

    :goto_26
    add-int/2addr v3, v0

    .line 132
    iget-object v5, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v5, v5

    if-lt v3, v5, :cond_39

    if-eqz v4, :cond_38

    .line 178
    iget-boolean v0, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->fastMinHasMatch:Z

    if-eqz v0, :cond_38

    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->dfConflict:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-nez v0, :cond_38

    .line 179
    iput-object v1, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->dfConflict:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    :cond_38
    return-object v1

    .line 133
    :cond_39
    iget-object v5, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    aget-object v5, v5, v3

    .line 134
    invoke-virtual {v5}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->eof()Z

    move-result v6

    if-eqz v6, :cond_44

    goto :goto_26

    .line 137
    :cond_44
    invoke-virtual {v5, v1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathCompare(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    move-result v6

    if-gez v6, :cond_6a

    .line 139
    iget-boolean v6, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->fastMinHasMatch:Z

    if-eqz v6, :cond_64

    invoke-static {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->isTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v6

    if-eqz v6, :cond_64

    invoke-static {v5}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->isTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v6

    if-nez v6, :cond_64

    .line 140
    invoke-static {v1, v5}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->nameEqual(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v6

    if-eqz v6, :cond_64

    .line 145
    iput-object v1, v5, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move v4, v0

    goto :goto_26

    .line 148
    :cond_64
    iput-boolean v2, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->fastMinHasMatch:Z

    .line 149
    iput-object v5, v5, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    :goto_68
    move-object v1, v5

    goto :goto_26

    :cond_6a
    if-nez v6, :cond_6f

    .line 155
    iput-object v1, v5, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    goto :goto_26

    .line 156
    :cond_6f
    iget-boolean v6, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->fastMinHasMatch:Z

    if-eqz v6, :cond_9f

    invoke-static {v5}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->isTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v6

    if-eqz v6, :cond_9f

    invoke-static {v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->isTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v6

    if-nez v6, :cond_9f

    .line 157
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->isGitlink(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v6

    if-nez v6, :cond_9f

    invoke-static {v5, v1}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->nameEqual(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v6

    if-eqz v6, :cond_9f

    move v4, v2

    :goto_8c
    if-lt v4, v3, :cond_92

    .line 171
    iput-object v5, v5, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move v4, v0

    goto :goto_68

    .line 167
    :cond_92
    iget-object v6, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    aget-object v6, v6, v4

    .line 168
    iget-object v7, v6, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-ne v7, v1, :cond_9c

    .line 169
    iput-object v5, v6, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    :cond_9c
    add-int/lit8 v4, v4, 0x1

    goto :goto_8c

    .line 175
    :cond_9f
    iput-boolean v2, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->fastMinHasMatch:Z

    goto :goto_26
.end method

.method private isGitlink(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z
    .registers 3

    .line 189
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    iget p1, p1, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->mode:I

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result p1

    return p1
.end method

.method private static isTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z
    .registers 2

    .line 193
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    iget p0, p0, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->mode:I

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result p0

    return p0
.end method

.method private static nameEqual(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z
    .registers 3

    .line 185
    sget v0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->TREE_MODE:I

    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathCompare(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;I)I

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private needsStopWalk()Z
    .registers 6

    .line 356
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-lt v3, v1, :cond_8

    return v2

    :cond_8
    aget-object v4, v0, v3

    .line 357
    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->needsStopWalk()Z

    move-result v4

    if-eqz v4, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    add-int/lit8 v3, v3, 0x1

    goto :goto_5
.end method

.method private skipEntry(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 201
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-lt v3, v1, :cond_8

    return v2

    :cond_8
    aget-object v4, v0, v3

    .line 202
    iget-object v5, v4, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-eq v5, p1, :cond_30

    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->first()Z

    move-result v5

    if-eqz v5, :cond_15

    goto :goto_30

    :cond_15
    move v5, v2

    :cond_16
    const/4 v6, 0x1

    add-int/2addr v5, v6

    .line 208
    invoke-virtual {v4, v6}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->back(I)V

    .line 210
    invoke-virtual {v4, p1, v2}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->pathCompare(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;I)I

    move-result v7

    if-nez v7, :cond_25

    .line 214
    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->next(I)V

    return v6

    :cond_25
    if-ltz v7, :cond_2d

    .line 216
    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->first()Z

    move-result v6

    if-eqz v6, :cond_16

    .line 219
    :cond_2d
    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->next(I)V

    :cond_30
    :goto_30
    add-int/lit8 v3, v3, 0x1

    goto :goto_5
.end method


# virtual methods
.method public isDirectoryFileConflict()Z
    .registers 2

    .line 379
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->dfConflict:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method min()Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 99
    :goto_0
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->fastMin()Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    .line 100
    iget-boolean v1, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->fastMinHasMatch:Z

    if-eqz v1, :cond_9

    return-object v0

    .line 103
    :cond_9
    invoke-static {v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->isTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 104
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->skipEntry(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 105
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_19
    if-lt v3, v2, :cond_1c

    goto :goto_0

    :cond_1c
    aget-object v4, v1, v3

    .line 106
    iget-object v5, v4, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-ne v5, v0, :cond_29

    const/4 v5, 0x1

    .line 107
    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->next(I)V

    const/4 v5, 0x0

    .line 108
    iput-object v5, v4, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    :cond_29
    add-int/lit8 v3, v3, 0x1

    goto :goto_19

    :cond_2c
    return-object v0

    .line 116
    :cond_2d
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->combineDF(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    return-object v0
.end method

.method popEntriesEqual()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 292
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 293
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_7
    const/4 v5, 0x0

    if-lt v4, v2, :cond_11

    .line 305
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->dfConflict:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-ne v0, v1, :cond_10

    .line 306
    iput-object v5, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->dfConflict:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    :cond_10
    return-void

    .line 293
    :cond_11
    aget-object v6, v1, v4

    .line 294
    iget-object v7, v6, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-ne v7, v0, :cond_29

    .line 295
    iget v7, v6, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matchShift:I

    if-nez v7, :cond_20

    const/4 v7, 0x1

    .line 296
    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->next(I)V

    goto :goto_27

    .line 298
    :cond_20
    iget v7, v6, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matchShift:I

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->back(I)V

    .line 299
    iput v3, v6, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matchShift:I

    .line 301
    :goto_27
    iput-object v5, v6, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    :cond_29
    add-int/lit8 v4, v4, 0x1

    goto :goto_7
.end method

.method skipEntriesEqual()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 311
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 312
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->trees:[Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_7
    const/4 v5, 0x0

    if-lt v4, v2, :cond_11

    .line 324
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->dfConflict:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-ne v0, v1, :cond_10

    .line 325
    iput-object v5, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->dfConflict:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    :cond_10
    return-void

    .line 312
    :cond_11
    aget-object v6, v1, v4

    .line 313
    iget-object v7, v6, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    if-ne v7, v0, :cond_28

    .line 314
    iget v7, v6, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matchShift:I

    if-nez v7, :cond_1f

    .line 315
    invoke-virtual {v6}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->skip()V

    goto :goto_26

    .line 317
    :cond_1f
    iget v7, v6, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matchShift:I

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->back(I)V

    .line 318
    iput v3, v6, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matchShift:I

    .line 320
    :goto_26
    iput-object v5, v6, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->matches:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    :cond_28
    add-int/lit8 v4, v4, 0x1

    goto :goto_7
.end method

.method stopWalk()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 330
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->needsStopWalk()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 341
    :cond_7
    :goto_7
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->min()Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    .line 342
    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->eof()Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 343
    iget v0, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->depth:I

    if-lez v0, :cond_1c

    .line 344
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->exitSubtree()V

    .line 345
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->popEntriesEqual()V

    goto :goto_7

    :cond_1c
    return-void

    .line 350
    :cond_1d
    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->currentHead:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    .line 351
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/NameConflictTreeWalk;->skipEntriesEqual()V

    goto :goto_7
.end method
