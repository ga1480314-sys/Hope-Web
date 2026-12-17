###### Class org.eclipse.jgit.revwalk.RevCommitList (org.eclipse.jgit.revwalk.RevCommitList)
.class public Lorg/eclipse/jgit/revwalk/RevCommitList;
.super Lorg/eclipse/jgit/revwalk/RevObjectList;
.source "RevCommitList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Lorg/eclipse/jgit/revwalk/RevCommit;",
        ">",
        "Lorg/eclipse/jgit/revwalk/RevObjectList<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private walker:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/RevObjectList;-><init>()V

    return-void
.end method


# virtual methods
.method public applyFlag(Lorg/eclipse/jgit/revwalk/filter/RevFilter;Lorg/eclipse/jgit/revwalk/RevFlag;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 64
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevCommitList;->size()I

    move-result v1

    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/eclipse/jgit/revwalk/RevCommitList;->applyFlag(Lorg/eclipse/jgit/revwalk/filter/RevFilter;Lorg/eclipse/jgit/revwalk/RevFlag;II)V

    return-void
.end method

.method public applyFlag(Lorg/eclipse/jgit/revwalk/filter/RevFilter;Lorg/eclipse/jgit/revwalk/RevFlag;II)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevFlag;->getRevWalk()Lorg/eclipse/jgit/revwalk/RevWalk;

    move-result-object v0

    .line 105
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevCommitList;->size()I

    move-result v1

    invoke-static {p4, v1}, Ljava/lang/Math;->min(II)I

    move-result p4

    :goto_c
    if-lt p3, p4, :cond_f

    return-void

    .line 108
    :cond_f
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->contents:Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    move v2, p3

    .line 109
    :goto_12
    iget v3, v1, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    if-gtz v3, :cond_39

    :goto_16
    add-int/lit8 v3, p3, 0x1

    if-ge p3, p4, :cond_37

    const/16 p3, 0x100

    if-lt v2, p3, :cond_1f

    goto :goto_37

    .line 116
    :cond_1f
    iget-object p3, v1, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    add-int/lit8 v4, v2, 0x1

    aget-object p3, p3, v2

    check-cast p3, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 117
    invoke-virtual {p1, v0, p3}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result v2

    if-eqz v2, :cond_31

    .line 118
    invoke-virtual {p3, p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    goto :goto_34

    .line 120
    :cond_31
    invoke-virtual {p3, p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->remove(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    :goto_34
    move p3, v3

    move v2, v4

    goto :goto_16

    :cond_37
    :goto_37
    move p3, v3

    goto :goto_c

    .line 110
    :cond_39
    iget v3, v1, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    shr-int v3, v2, v3

    .line 111
    iget v4, v1, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    shl-int v4, v3, v4

    sub-int/2addr v2, v4

    .line 112
    iget-object v1, v1, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    aget-object v1, v1, v3

    check-cast v1, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    goto :goto_12
.end method

.method public clear()V
    .registers 2

    .line 31
    invoke-super {p0}, Lorg/eclipse/jgit/revwalk/RevObjectList;->clear()V

    const/4 v0, 0x0

    .line 32
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-void
.end method

.method public clearFlag(Lorg/eclipse/jgit/revwalk/RevFlag;)V
    .registers 4

    const/4 v0, 0x0

    .line 136
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevCommitList;->size()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/revwalk/RevCommitList;->clearFlag(Lorg/eclipse/jgit/revwalk/RevFlag;II)V

    return-void
.end method

.method public clearFlag(Lorg/eclipse/jgit/revwalk/RevFlag;II)V
    .registers 5

    .line 159
    :try_start_0
    sget-object v0, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->NONE:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/eclipse/jgit/revwalk/RevCommitList;->applyFlag(Lorg/eclipse/jgit/revwalk/filter/RevFilter;Lorg/eclipse/jgit/revwalk/RevFlag;II)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_5

    :catch_5
    return-void
.end method

.method protected enter(ILorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)V"
        }
    .end annotation

    return-void
.end method

.method public fillTo(I)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 271
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    if-eqz v0, :cond_8d

    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->size:I

    if-le v0, p1, :cond_a

    goto/16 :goto_8d

    .line 274
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_16

    .line 276
    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-void

    .line 279
    :cond_16
    iget v2, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->size:I

    invoke-virtual {p0, v2, v0}, Lorg/eclipse/jgit/revwalk/RevCommitList;->enter(ILorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 280
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revwalk/RevCommitList;->add(Ljava/lang/Object;)Z

    .line 282
    :cond_1e
    :goto_1e
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->size:I

    if-le v0, p1, :cond_23

    return-void

    .line 283
    :cond_23
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->size:I

    .line 284
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->contents:Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    .line 285
    :goto_27
    iget v3, v2, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    shr-int v3, v0, v3

    const/16 v4, 0x100

    if-ge v3, v4, :cond_79

    .line 290
    :goto_2f
    iget v3, v2, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    if-gtz v3, :cond_56

    .line 298
    iget-object v2, v2, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    .line 299
    :goto_35
    iget v3, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->size:I

    if-gt v3, p1, :cond_1e

    if-lt v0, v4, :cond_3c

    goto :goto_1e

    .line 300
    :cond_3c
    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v3

    if-nez v3, :cond_47

    .line 302
    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-void

    .line 305
    :cond_47
    iget v5, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->size:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->size:I

    invoke-virtual {p0, v5, v3}, Lorg/eclipse/jgit/revwalk/RevCommitList;->enter(ILorg/eclipse/jgit/revwalk/RevCommit;)V

    add-int/lit8 v5, v0, 0x1

    .line 306
    aput-object v3, v2, v0

    move v0, v5

    goto :goto_35

    .line 291
    :cond_56
    iget v3, v2, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    shr-int v3, v0, v3

    .line 292
    iget v5, v2, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    shl-int v5, v3, v5

    sub-int/2addr v0, v5

    .line 293
    iget-object v5, v2, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    aget-object v5, v5, v3

    if-nez v5, :cond_72

    .line 294
    iget-object v5, v2, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    new-instance v6, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    iget v7, v2, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    add-int/lit8 v7, v7, -0x8

    invoke-direct {v6, v7}, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;-><init>(I)V

    aput-object v6, v5, v3

    .line 295
    :cond_72
    iget-object v2, v2, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    aget-object v2, v2, v3

    check-cast v2, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    goto :goto_2f

    .line 286
    :cond_79
    new-instance v3, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    iget v2, v2, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    add-int/lit8 v2, v2, 0x8

    invoke-direct {v3, v2}, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;-><init>(I)V

    .line 287
    iget-object v2, v3, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v5, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->contents:Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    aput-object v5, v2, v4

    .line 288
    iput-object v3, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->contents:Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    move-object v2, v3

    goto :goto_27

    :cond_8d
    :goto_8d
    return-void
.end method

.method public fillTo(Lorg/eclipse/jgit/revwalk/RevCommit;I)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 337
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    if-eqz v0, :cond_a1

    if-eqz p1, :cond_a1

    if-lez p2, :cond_e

    .line 338
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->size:I

    if-le v0, p2, :cond_e

    goto/16 :goto_a1

    .line 341
    :cond_e
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1a

    .line 343
    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-void

    .line 346
    :cond_1a
    iget v2, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->size:I

    invoke-virtual {p0, v2, v0}, Lorg/eclipse/jgit/revwalk/RevCommitList;->enter(ILorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 347
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revwalk/RevCommitList;->add(Ljava/lang/Object;)Z

    :cond_22
    :goto_22
    if-eqz p2, :cond_28

    .line 349
    iget v2, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->size:I

    if-gt v2, p2, :cond_2e

    :cond_28
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-eqz v2, :cond_2f

    :cond_2e
    return-void

    .line 350
    :cond_2f
    iget v2, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->size:I

    .line 351
    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->contents:Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    .line 352
    :goto_33
    iget v4, v3, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    shr-int v4, v2, v4

    const/16 v5, 0x100

    if-ge v4, v5, :cond_8d

    .line 357
    :goto_3b
    iget v4, v3, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    if-gtz v4, :cond_6a

    .line 365
    iget-object v3, v3, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    :goto_41
    if-eqz p2, :cond_47

    .line 366
    iget v4, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->size:I

    if-gt v4, p2, :cond_22

    :cond_47
    if-ge v2, v5, :cond_22

    .line 367
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v4

    if-eqz v4, :cond_50

    goto :goto_22

    .line 368
    :cond_50
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-nez v0, :cond_5b

    .line 370
    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-void

    .line 373
    :cond_5b
    iget v4, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->size:I

    add-int/lit8 v6, v4, 0x1

    iput v6, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->size:I

    invoke-virtual {p0, v4, v0}, Lorg/eclipse/jgit/revwalk/RevCommitList;->enter(ILorg/eclipse/jgit/revwalk/RevCommit;)V

    add-int/lit8 v4, v2, 0x1

    .line 374
    aput-object v0, v3, v2

    move v2, v4

    goto :goto_41

    .line 358
    :cond_6a
    iget v4, v3, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    shr-int v4, v2, v4

    .line 359
    iget v6, v3, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    shl-int v6, v4, v6

    sub-int/2addr v2, v6

    .line 360
    iget-object v6, v3, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    aget-object v6, v6, v4

    if-nez v6, :cond_86

    .line 361
    iget-object v6, v3, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    new-instance v7, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    iget v8, v3, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    add-int/lit8 v8, v8, -0x8

    invoke-direct {v7, v8}, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;-><init>(I)V

    aput-object v7, v6, v4

    .line 362
    :cond_86
    iget-object v3, v3, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    aget-object v3, v3, v4

    check-cast v3, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    goto :goto_3b

    .line 353
    :cond_8d
    new-instance v4, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    iget v3, v3, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    add-int/lit8 v3, v3, 0x8

    invoke-direct {v4, v3}, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;-><init>(I)V

    .line 354
    iget-object v3, v4, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    const/4 v5, 0x0

    iget-object v6, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->contents:Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    aput-object v6, v3, v5

    .line 355
    iput-object v4, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->contents:Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    move-object v3, v4

    goto :goto_33

    :cond_a1
    :goto_a1
    return-void
.end method

.method public indexOf(Lorg/eclipse/jgit/revwalk/RevFlag;I)I
    .registers 7

    .line 178
    :goto_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevCommitList;->size()I

    move-result v0

    if-lt p2, v0, :cond_8

    const/4 p1, -0x1

    return p1

    .line 180
    :cond_8
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->contents:Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    move v1, p2

    .line 181
    :goto_b
    iget v2, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    if-gtz v2, :cond_30

    :goto_f
    add-int/lit8 v2, p2, 0x1

    .line 187
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevCommitList;->size()I

    move-result v3

    if-ge p2, v3, :cond_2e

    const/16 p2, 0x100

    if-lt v1, p2, :cond_1c

    goto :goto_2e

    .line 188
    :cond_1c
    iget-object p2, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    add-int/lit8 v3, v1, 0x1

    aget-object p2, p2, v1

    check-cast p2, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 189
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result p2

    if-eqz p2, :cond_2b

    return v2

    :cond_2b
    move p2, v2

    move v1, v3

    goto :goto_f

    :cond_2e
    :goto_2e
    move p2, v2

    goto :goto_0

    .line 182
    :cond_30
    iget v2, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    shr-int v2, v1, v2

    .line 183
    iget v3, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    shl-int v3, v2, v3

    sub-int/2addr v1, v3

    .line 184
    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    aget-object v0, v0, v2

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    goto :goto_b
.end method

.method public isPending()Z
    .registers 2

    .line 246
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public lastIndexOf(Lorg/eclipse/jgit/revwalk/RevFlag;I)I
    .registers 7

    .line 209
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevCommitList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    :goto_a
    if-gez p2, :cond_e

    const/4 p1, -0x1

    return p1

    .line 212
    :cond_e
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->contents:Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    move v1, p2

    .line 213
    :goto_11
    iget v2, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    if-gtz v2, :cond_30

    :goto_15
    add-int/lit8 v2, p2, -0x1

    if-ltz p2, :cond_2e

    if-gez v1, :cond_1c

    goto :goto_2e

    .line 220
    :cond_1c
    iget-object p2, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    add-int/lit8 v3, v1, -0x1

    aget-object p2, p2, v1

    check-cast p2, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 221
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result p2

    if-eqz p2, :cond_2b

    return v2

    :cond_2b
    move p2, v2

    move v1, v3

    goto :goto_15

    :cond_2e
    :goto_2e
    move p2, v2

    goto :goto_a

    .line 214
    :cond_30
    iget v2, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    shr-int v2, v1, v2

    .line 215
    iget v3, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->shift:I

    shl-int v3, v2, v3

    sub-int/2addr v1, v3

    .line 216
    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;->contents:[Ljava/lang/Object;

    aget-object v0, v0, v2

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevObjectList$Block;

    goto :goto_11
.end method

.method public source(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 2

    .line 236
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/RevCommitList;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-void
.end method
