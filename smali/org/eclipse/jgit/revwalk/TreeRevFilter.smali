###### Class org.eclipse.jgit.revwalk.TreeRevFilter (org.eclipse.jgit.revwalk.TreeRevFilter)
.class public Lorg/eclipse/jgit/revwalk/TreeRevFilter;
.super Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.source "TreeRevFilter.java"


# static fields
.field private static final PARSED:I = 0x1

.field private static final UNINTERESTING:I = 0x4


# instance fields
.field private final pathFilter:Lorg/eclipse/jgit/treewalk/TreeWalk;

.field private final rewriteFlag:I


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V
    .registers 4

    const/4 v0, 0x0

    .line 60
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/revwalk/TreeRevFilter;-><init>(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;I)V

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;I)V
    .registers 5

    .line 86
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;-><init>()V

    .line 87
    new-instance v0, Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object p1, p1, Lorg/eclipse/jgit/revwalk/RevWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/TreeRevFilter;->pathFilter:Lorg/eclipse/jgit/treewalk/TreeWalk;

    .line 88
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 89
    invoke-virtual {p2}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->shouldBeRecursive()Z

    move-result p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 90
    iput p3, p0, Lorg/eclipse/jgit/revwalk/TreeRevFilter;->rewriteFlag:I

    return-void
.end method

.method private static isRename(Lorg/eclipse/jgit/diff/DiffEntry;)Z
    .registers 3

    .line 277
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffEntry;->getChangeType()Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-eq v0, v1, :cond_12

    .line 278
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffEntry;->getChangeType()Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object p0

    sget-object v0, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->COPY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-eq p0, v0, :cond_12

    const/4 p0, 0x0

    return p0

    :cond_12
    const/4 p0, 0x1

    return p0
.end method

.method private updateFollowFilter([Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/diff/DiffConfig;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 250
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/TreeRevFilter;->pathFilter:Lorg/eclipse/jgit/treewalk/TreeWalk;

    .line 251
    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFilter()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/revwalk/FollowFilter;

    .line 252
    sget-object v2, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ANY_DIFF:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 253
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->reset([Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 255
    invoke-static {v0}, Lorg/eclipse/jgit/diff/DiffEntry;->scan(Lorg/eclipse/jgit/treewalk/TreeWalk;)Ljava/util/List;

    move-result-object p1

    .line 256
    new-instance v2, Lorg/eclipse/jgit/diff/RenameDetector;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v3

    invoke-direct {v2, v3, p2}, Lorg/eclipse/jgit/diff/RenameDetector;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/diff/DiffConfig;)V

    .line 257
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/diff/RenameDetector;->addAll(Ljava/util/Collection;)V

    .line 258
    invoke-virtual {v2}, Lorg/eclipse/jgit/diff/RenameDetector;->compute()Ljava/util/List;

    move-result-object p1

    .line 261
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_28
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2f

    goto :goto_61

    :cond_2f
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 262
    invoke-static {v2}, Lorg/eclipse/jgit/revwalk/TreeRevFilter;->isRename(Lorg/eclipse/jgit/diff/DiffEntry;)Z

    move-result v3

    if-eqz v3, :cond_28

    invoke-virtual {v2}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/FollowFilter;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 263
    invoke-virtual {v2}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lorg/eclipse/jgit/revwalk/FollowFilter;->create(Ljava/lang/String;Lorg/eclipse/jgit/diff/DiffConfig;)Lorg/eclipse/jgit/revwalk/FollowFilter;

    move-result-object p1

    .line 264
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/FollowFilter;->getRenameCallback()Lorg/eclipse/jgit/revwalk/RenameCallback;

    move-result-object p2

    if-eqz p2, :cond_60

    .line 266
    invoke-virtual {p2, v2}, Lorg/eclipse/jgit/revwalk/RenameCallback;->renamed(Lorg/eclipse/jgit/diff/DiffEntry;)V

    .line 268
    move-object v1, p1

    check-cast v1, Lorg/eclipse/jgit/revwalk/FollowFilter;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/FollowFilter;->setRenameCallback(Lorg/eclipse/jgit/revwalk/RenameCallback;)V

    :cond_60
    move-object v1, p1

    .line 273
    :goto_61
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/TreeRevFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 2

    .line 96
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/StopWalkException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    iget-object v0, p2, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 107
    array-length v1, v0

    .line 108
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/TreeRevFilter;->pathFilter:Lorg/eclipse/jgit/treewalk/TreeWalk;

    add-int/lit8 v3, v1, 0x1

    .line 109
    new-array v3, v3, [Lorg/eclipse/jgit/lib/ObjectId;

    const/4 v4, 0x0

    move v5, v4

    :goto_b
    const/4 v6, 0x1

    if-lt v5, v1, :cond_df

    .line 117
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p1

    aput-object p1, v3, v1

    .line 118
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->reset([Lorg/eclipse/jgit/lib/AnyObjectId;)V

    if-ne v1, v6, :cond_53

    move p1, v4

    move v0, p1

    .line 124
    :goto_1b
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v1

    if-nez v1, :cond_22

    goto :goto_33

    :cond_22
    add-int/lit8 p1, p1, 0x1

    .line 126
    invoke-virtual {v2, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawMode(I)I

    move-result v1

    if-nez v1, :cond_33

    invoke-virtual {v2, v6}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawMode(I)I

    move-result v1

    if-eqz v1, :cond_33

    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    :cond_33
    :goto_33
    if-nez p1, :cond_3d

    .line 137
    iget p1, p2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    iget v0, p0, Lorg/eclipse/jgit/revwalk/TreeRevFilter;->rewriteFlag:I

    or-int/2addr p1, v0

    iput p1, p2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    return v4

    :cond_3d
    if-lez v0, :cond_52

    .line 144
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFilter()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object p1

    instance-of p1, p1, Lorg/eclipse/jgit/revwalk/FollowFilter;

    if-eqz p1, :cond_52

    .line 149
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFilter()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/revwalk/FollowFilter;

    iget-object p1, p1, Lorg/eclipse/jgit/revwalk/FollowFilter;->cfg:Lorg/eclipse/jgit/diff/DiffConfig;

    invoke-direct {p0, v3, p1}, Lorg/eclipse/jgit/revwalk/TreeRevFilter;->updateFollowFilter([Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/diff/DiffConfig;)V

    :cond_52
    return v6

    :cond_53
    if-nez v1, :cond_64

    .line 156
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result p1

    if-eqz p1, :cond_5c

    return v6

    .line 159
    :cond_5c
    iget p1, p2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    iget v0, p0, Lorg/eclipse/jgit/revwalk/TreeRevFilter;->rewriteFlag:I

    or-int/2addr p1, v0

    iput p1, p2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    return v4

    .line 168
    :cond_64
    new-array v7, v1, [I

    .line 169
    new-array v8, v1, [I

    .line 170
    :goto_68
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result p1

    if-nez p1, :cond_b9

    move p1, v4

    move v3, p1

    move v5, v3

    :goto_71
    if-lt p1, v1, :cond_80

    if-eqz v3, :cond_78

    if-nez v5, :cond_78

    return v6

    .line 237
    :cond_78
    iget p1, p2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    iget v0, p0, Lorg/eclipse/jgit/revwalk/TreeRevFilter;->rewriteFlag:I

    or-int/2addr p1, v0

    iput p1, p2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    return v4

    .line 187
    :cond_80
    aget v9, v7, p1

    if-nez v9, :cond_9c

    .line 193
    aget-object v5, v0, p1

    .line 194
    iget v9, v5, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v9, v9, 0x4

    if-eqz v9, :cond_8e

    move v5, v6

    goto :goto_b6

    .line 203
    :cond_8e
    iget p1, p2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    iget v0, p0, Lorg/eclipse/jgit/revwalk/TreeRevFilter;->rewriteFlag:I

    or-int/2addr p1, v0

    iput p1, p2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    new-array p1, v6, [Lorg/eclipse/jgit/revwalk/RevCommit;

    aput-object v5, p1, v4

    .line 204
    iput-object p1, p2, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    return v4

    .line 208
    :cond_9c
    aget v3, v8, p1

    if-ne v9, v3, :cond_b5

    .line 214
    aget-object v3, v0, p1

    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->reset(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 215
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v3

    if-nez v3, :cond_b5

    .line 216
    aget-object v3, v0, p1

    sget-object v9, Lorg/eclipse/jgit/revwalk/RevCommit;->NO_PARENTS:[Lorg/eclipse/jgit/revwalk/RevCommit;

    iput-object v9, v3, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    :cond_b5
    move v3, v6

    :goto_b6
    add-int/lit8 p1, p1, 0x1

    goto :goto_71

    .line 171
    :cond_b9
    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawMode(I)I

    move-result v9

    move p1, v4

    :goto_be
    if-lt p1, v1, :cond_c1

    goto :goto_68

    .line 173
    :cond_c1
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawMode(I)I

    move-result v3

    if-ne v9, v3, :cond_ce

    .line 174
    invoke-virtual {v2, p1, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->idEqual(II)Z

    move-result v5

    if-eqz v5, :cond_ce

    goto :goto_dc

    .line 177
    :cond_ce
    aget v5, v7, p1

    add-int/2addr v5, v6

    aput v5, v7, p1

    if-nez v3, :cond_dc

    if-eqz v9, :cond_dc

    .line 179
    aget v3, v8, p1

    add-int/2addr v3, v6

    aput v3, v8, p1

    :cond_dc
    :goto_dc
    add-int/lit8 p1, p1, 0x1

    goto :goto_be

    .line 111
    :cond_df
    iget-object v7, p2, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    aget-object v7, v7, v5

    .line 112
    iget v8, v7, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v6, v8

    if-nez v6, :cond_eb

    .line 113
    invoke-virtual {v7, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    .line 115
    :cond_eb
    invoke-virtual {v7}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v6

    aput-object v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_b
.end method

.method public requiresCommitBody()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
