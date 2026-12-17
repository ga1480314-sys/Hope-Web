###### Class org.eclipse.jgit.revwalk.ObjectWalk (org.eclipse.jgit.revwalk.ObjectWalk)
.class public Lorg/eclipse/jgit/revwalk/ObjectWalk;
.super Lorg/eclipse/jgit/revwalk/RevWalk;
.source "ObjectWalk.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;,
        Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final ID_SZ:I = 0x14

.field private static final IN_PENDING:I = 0x8

.field public static final SIMPLE_VISITATION_POLICY:Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;

.field private static final TYPE_FILE:I = 0x8

.field private static final TYPE_GITLINK:I = 0xe

.field private static final TYPE_SHIFT:I = 0xc

.field private static final TYPE_SYMLINK:I = 0xa

.field private static final TYPE_TREE:I = 0x4


# instance fields
.field private boundary:Z

.field private currVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

.field private freeVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

.field private objectFilter:Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;

.field private pathBuf:[B

.field private pathLen:I

.field private pendingObjects:Lorg/eclipse/jgit/revwalk/BlockObjQueue;

.field private rootObjects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/revwalk/RevObject;",
            ">;"
        }
    .end annotation
.end field

.field private visitationPolicy:Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 105
    new-instance v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/revwalk/ObjectWalk$1;-><init>()V

    .line 104
    sput-object v0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->SIMPLE_VISITATION_POLICY:Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    .registers 2

    .line 154
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    .line 133
    sget-object p1, Lorg/eclipse/jgit/revwalk/ObjectWalk;->SIMPLE_VISITATION_POLICY:Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->visitationPolicy:Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;

    const/4 p1, 0x0

    .line 155
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->setRetainBody(Z)V

    .line 156
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->rootObjects:Ljava/util/List;

    .line 157
    new-instance p1, Lorg/eclipse/jgit/revwalk/BlockObjQueue;

    invoke-direct {p1}, Lorg/eclipse/jgit/revwalk/BlockObjQueue;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pendingObjects:Lorg/eclipse/jgit/revwalk/BlockObjQueue;

    .line 158
    sget-object p1, Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;->ALL:Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->objectFilter:Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;

    const/16 p1, 0x100

    new-array p1, p1, [B

    .line 159
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathBuf:[B

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 142
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    return-void
.end method

.method private addObject(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 3

    .line 785
    iget v0, p1, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    and-int/lit8 v0, v0, 0x8

    if-nez v0, :cond_16

    .line 786
    iget v0, p1, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p1, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    .line 787
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->rootObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 788
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pendingObjects:Lorg/eclipse/jgit/revwalk/BlockObjQueue;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/BlockObjQueue;->add(Lorg/eclipse/jgit/revwalk/RevObject;)V

    :cond_16
    return-void
.end method

.method private static findObjectId([BI)I
    .registers 3

    :cond_0
    add-int/lit8 p1, p1, 0x1

    .line 509
    aget-byte v0, p0, p1

    if-nez v0, :cond_9

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_9
    add-int/lit8 p1, p1, 0x1

    .line 510
    aget-byte v0, p0, p1

    if-nez v0, :cond_12

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_12
    add-int/lit8 p1, p1, 0x1

    .line 511
    aget-byte v0, p0, p1

    if-nez v0, :cond_1b

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_1b
    add-int/lit8 p1, p1, 0x1

    .line 512
    aget-byte v0, p0, p1

    if-nez v0, :cond_24

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_24
    add-int/lit8 p1, p1, 0x1

    .line 514
    aget-byte v0, p0, p1

    if-nez v0, :cond_2d

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_2d
    add-int/lit8 p1, p1, 0x1

    .line 515
    aget-byte v0, p0, p1

    if-nez v0, :cond_36

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_36
    add-int/lit8 p1, p1, 0x1

    .line 516
    aget-byte v0, p0, p1

    if-nez v0, :cond_3f

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_3f
    add-int/lit8 p1, p1, 0x1

    .line 517
    aget-byte v0, p0, p1

    if-nez v0, :cond_48

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_48
    add-int/lit8 p1, p1, 0x1

    .line 519
    aget-byte v0, p0, p1

    if-nez v0, :cond_51

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_51
    add-int/lit8 p1, p1, 0x1

    .line 520
    aget-byte v0, p0, p1

    if-nez v0, :cond_5a

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_5a
    add-int/lit8 p1, p1, 0x1

    .line 521
    aget-byte v0, p0, p1

    if-nez v0, :cond_63

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_63
    add-int/lit8 p1, p1, 0x1

    .line 522
    aget-byte v0, p0, p1

    if-nez v0, :cond_6c

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_6c
    add-int/lit8 p1, p1, 0x1

    .line 524
    aget-byte v0, p0, p1

    if-nez v0, :cond_75

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_75
    add-int/lit8 p1, p1, 0x1

    .line 525
    aget-byte v0, p0, p1

    if-nez v0, :cond_7e

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_7e
    add-int/lit8 p1, p1, 0x1

    .line 526
    aget-byte v0, p0, p1

    if-nez v0, :cond_87

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_87
    add-int/lit8 p1, p1, 0x1

    .line 527
    aget-byte v0, p0, p1

    if-nez v0, :cond_0

    add-int/lit8 p1, p1, 0x1

    return p1
.end method

.method private growPathBuf(I)V
    .registers 5

    .line 756
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathBuf:[B

    array-length v1, v0

    shl-int/lit8 v1, v1, 0x1

    new-array v1, v1, [B

    const/4 v2, 0x0

    .line 757
    invoke-static {v0, v2, v1, v2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 758
    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathBuf:[B

    return-void
.end method

.method private markTreeUninteresting(Lorg/eclipse/jgit/revwalk/RevTree;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 795
    iget v0, p1, Lorg/eclipse/jgit/revwalk/RevTree;->flags:I

    const/4 v1, 0x4

    and-int/2addr v0, v1

    if-eqz v0, :cond_7

    return-void

    .line 797
    :cond_7
    iget v0, p1, Lorg/eclipse/jgit/revwalk/RevTree;->flags:I

    or-int/2addr v0, v1

    iput v0, p1, Lorg/eclipse/jgit/revwalk/RevTree;->flags:I

    .line 799
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    const/4 v2, 0x2

    invoke-virtual {v0, p1, v2}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes()[B

    move-result-object v0

    const/4 v3, 0x0

    move v4, v3

    .line 800
    :goto_19
    array-length v5, v0

    if-lt v4, v5, :cond_1d

    return-void

    .line 801
    :cond_1d
    aget-byte v5, v0, v4

    add-int/lit8 v5, v5, -0x30

    :goto_21
    const/4 v6, 0x1

    add-int/2addr v4, v6

    .line 804
    aget-byte v7, v0, v4

    const/16 v8, 0x20

    if-ne v8, v7, :cond_99

    :cond_29
    add-int/2addr v4, v6

    .line 810
    aget-byte v7, v0, v4

    if-nez v7, :cond_29

    add-int/lit8 v4, v4, 0x1

    ushr-int/lit8 v7, v5, 0xc

    if-eq v7, v1, :cond_88

    const/16 v8, 0x8

    if-eq v7, v8, :cond_77

    const/16 v8, 0xa

    if-eq v7, v8, :cond_77

    const/16 v8, 0xe

    if-ne v7, v8, :cond_41

    goto :goto_96

    .line 831
    :cond_41
    iget-object v7, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v7, v0, v4}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromRaw([BI)V

    .line 832
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 833
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidMode3:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    new-array v7, v6, [Ljava/lang/Object;

    .line 834
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v7, v3

    const-string v5, "%o"

    invoke-static {v5, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v3

    .line 835
    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/MutableObjectId;->name()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v6

    const-string v3, ""

    aput-object v3, v1, v2

    const/4 v2, 0x3

    aput-object p1, v1, v2

    .line 832
    invoke-static {v4, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 818
    :cond_77
    iget-object v5, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v5, v0, v4}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromRaw([BI)V

    .line 819
    iget-object v5, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {p0, v5}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->lookupBlob(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevBlob;

    move-result-object v5

    iget v6, v5, Lorg/eclipse/jgit/revwalk/RevBlob;->flags:I

    or-int/2addr v6, v1

    iput v6, v5, Lorg/eclipse/jgit/revwalk/RevBlob;->flags:I

    goto :goto_96

    .line 823
    :cond_88
    iget-object v5, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v5, v0, v4}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromRaw([BI)V

    .line 824
    iget-object v5, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {p0, v5}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->lookupTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v5

    invoke-direct {p0, v5}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markTreeUninteresting(Lorg/eclipse/jgit/revwalk/RevTree;)V

    :goto_96
    add-int/lit8 v4, v4, 0x14

    goto :goto_19

    :cond_99
    shl-int/lit8 v5, v5, 0x3

    add-int/lit8 v7, v7, -0x30

    add-int/2addr v5, v7

    goto :goto_21
.end method

.method private static parseMode([BIILorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;)I
    .registers 7

    .line 532
    aget-byte v0, p0, p1

    add-int/lit8 v0, v0, -0x30

    :goto_4
    add-int/lit8 p1, p1, 0x1

    .line 534
    aget-byte v1, p0, p1

    const/16 v2, 0x20

    if-ne v2, v1, :cond_d

    goto :goto_54

    :cond_d
    shl-int/lit8 v0, v0, 0x3

    add-int/lit8 v1, v1, -0x30

    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    .line 540
    aget-byte v1, p0, p1

    if-ne v2, v1, :cond_19

    goto :goto_54

    :cond_19
    shl-int/lit8 v0, v0, 0x3

    add-int/lit8 v1, v1, -0x30

    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    .line 546
    aget-byte v1, p0, p1

    if-ne v2, v1, :cond_25

    goto :goto_54

    :cond_25
    shl-int/lit8 v0, v0, 0x3

    add-int/lit8 v1, v1, -0x30

    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    .line 552
    aget-byte v1, p0, p1

    if-ne v2, v1, :cond_31

    goto :goto_54

    :cond_31
    shl-int/lit8 v0, v0, 0x3

    add-int/lit8 v1, v1, -0x30

    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    .line 558
    aget-byte v1, p0, p1

    if-ne v2, v1, :cond_3d

    goto :goto_54

    :cond_3d
    shl-int/lit8 v0, v0, 0x3

    add-int/lit8 v1, v1, -0x30

    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    .line 564
    aget-byte v1, p0, p1

    if-ne v2, v1, :cond_49

    goto :goto_54

    :cond_49
    shl-int/lit8 v0, v0, 0x3

    add-int/lit8 v1, v1, -0x30

    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    .line 570
    aget-byte v1, p0, p1

    if-ne v2, v1, :cond_5f

    .line 577
    :goto_54
    iput p2, p3, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->ptr:I

    add-int/lit8 p1, p1, 0x1

    .line 578
    iput p1, p3, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->namePtr:I

    add-int/lit8 p2, p2, -0x15

    .line 579
    iput p2, p3, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->nameEnd:I

    return v0

    :cond_5f
    shl-int/lit8 v0, v0, 0x3

    add-int/lit8 v1, v1, -0x30

    add-int/2addr v0, v1

    goto :goto_4
.end method

.method private pushTree(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/LargeObjectException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 843
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->freeVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    if-eqz v0, :cond_12

    .line 845
    iget-object v1, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->parent:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->freeVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    const/4 v1, 0x0

    .line 846
    iput v1, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->ptr:I

    .line 847
    iput v1, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->namePtr:I

    .line 848
    iput v1, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->nameEnd:I

    .line 849
    iput v1, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->pathLen:I

    goto :goto_18

    .line 851
    :cond_12
    new-instance v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;-><init>(Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;)V

    .line 853
    :goto_18
    iput-object p1, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->obj:Lorg/eclipse/jgit/revwalk/RevObject;

    .line 854
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    const/4 v2, 0x2

    invoke-virtual {v1, p1, v2}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes()[B

    move-result-object v1

    iput-object v1, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->buf:[B

    .line 855
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->currVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    iput-object v1, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->parent:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    .line 856
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->currVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    .line 857
    iget-object v1, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->parent:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    const/4 v2, 0x1

    if-nez v1, :cond_35

    .line 858
    iput v2, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->depth:I

    goto :goto_3c

    .line 860
    :cond_35
    iget-object v1, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->parent:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    iget v1, v1, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->depth:I

    add-int/2addr v1, v2

    iput v1, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->depth:I

    :goto_3c
    return-object p1
.end method

.method private releaseTreeVisit(Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;)V
    .registers 3

    const/4 v0, 0x0

    .line 867
    iput-object v0, p1, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->buf:[B

    .line 868
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->freeVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    iput-object v0, p1, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->parent:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    .line 869
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->freeVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    return-void
.end method

.method private updatePathBuf(Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;)I
    .registers 7

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return p1

    .line 732
    :cond_4
    iget v0, p1, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->nameEnd:I

    if-nez v0, :cond_f

    .line 734
    iget-object p1, p1, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->parent:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->updatePathBuf(Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;)I

    move-result p1

    return p1

    .line 736
    :cond_f
    iget v1, p1, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->pathLen:I

    if-nez v1, :cond_2e

    .line 738
    iget-object v1, p1, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->parent:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->updatePathBuf(Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;)I

    move-result v1

    .line 739
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathBuf:[B

    array-length v2, v2

    if-ne v1, v2, :cond_21

    .line 740
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->growPathBuf(I)V

    :cond_21
    if-eqz v1, :cond_2c

    .line 742
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathBuf:[B

    add-int/lit8 v3, v1, 0x1

    const/16 v4, 0x2f

    aput-byte v4, v2, v1

    move v1, v3

    .line 743
    :cond_2c
    iput v1, p1, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->pathLen:I

    .line 746
    :cond_2e
    iget v2, p1, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->namePtr:I

    sub-int/2addr v0, v2

    add-int v3, v1, v0

    .line 749
    :goto_33
    iget-object v4, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathBuf:[B

    array-length v4, v4

    if-lt v4, v3, :cond_40

    .line 751
    iget-object p1, p1, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->buf:[B

    iget-object v4, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathBuf:[B

    invoke-static {p1, v2, v4, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return v3

    .line 750
    :cond_40
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->growPathBuf(I)V

    goto :goto_33
.end method


# virtual methods
.method public checkConnectivity()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 608
    :cond_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-nez v0, :cond_0

    .line 613
    :cond_6
    :goto_6
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->nextObject()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    if-nez v0, :cond_d

    return-void

    .line 616
    :cond_d
    instance-of v1, v0, Lorg/eclipse/jgit/revwalk/RevBlob;

    if-eqz v1, :cond_6

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/ObjectReader;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_6

    .line 617
    :cond_1a
    new-instance v1, Lorg/eclipse/jgit/errors/MissingObjectException;

    const/4 v2, 0x3

    invoke-direct {v1, v0, v2}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;I)V

    throw v1
.end method

.method public final createObjectReachabilityChecker()Lorg/eclipse/jgit/revwalk/ObjectReachabilityChecker;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 182
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/lib/ObjectReader;->createObjectReachabilityChecker(Lorg/eclipse/jgit/revwalk/ObjectWalk;)Lorg/eclipse/jgit/revwalk/ObjectReachabilityChecker;

    move-result-object v0

    return-object v0
.end method

.method public dispose()V
    .registers 2

    .line 764
    invoke-super {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->dispose()V

    .line 765
    new-instance v0, Lorg/eclipse/jgit/revwalk/BlockObjQueue;

    invoke-direct {v0}, Lorg/eclipse/jgit/revwalk/BlockObjQueue;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pendingObjects:Lorg/eclipse/jgit/revwalk/BlockObjQueue;

    const/4 v0, 0x0

    .line 766
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->currVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    .line 767
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->freeVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    return-void
.end method

.method public getObjectFilter()Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;
    .registers 2

    .line 320
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->objectFilter:Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;

    return-object v0
.end method

.method public getPathBuffer()[B
    .registers 2

    .line 710
    iget v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathLen:I

    if-nez v0, :cond_c

    .line 711
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->currVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->updatePathBuf(Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathLen:I

    .line 712
    :cond_c
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathBuf:[B

    return-object v0
.end method

.method public getPathHashCode()I
    .registers 7

    .line 663
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->currVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 667
    :cond_6
    iget v2, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->nameEnd:I

    if-nez v2, :cond_11

    .line 673
    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->parent:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    if-nez v0, :cond_f

    return v1

    .line 676
    :cond_f
    iget v2, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->nameEnd:I

    .line 682
    :cond_11
    iget v3, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->namePtr:I

    sub-int v3, v2, v3

    const/16 v4, 0x10

    if-gt v4, v3, :cond_1e

    .line 683
    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->buf:[B

    add-int/lit8 v3, v2, -0x10

    goto :goto_33

    .line 686
    :cond_1e
    iget v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathLen:I

    if-nez v0, :cond_2a

    .line 688
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->currVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->updatePathBuf(Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;)I

    move-result v0

    .line 689
    iput v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathLen:I

    :cond_2a
    move v2, v0

    .line 691
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathBuf:[B

    add-int/lit8 v3, v2, -0x10

    .line 692
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    :goto_33
    if-lt v3, v2, :cond_36

    return v1

    .line 697
    :cond_36
    aget-byte v4, v0, v3

    const/16 v5, 0x20

    if-eq v4, v5, :cond_41

    ushr-int/lit8 v1, v1, 0x2

    shl-int/lit8 v4, v4, 0x18

    add-int/2addr v1, v4

    :cond_41
    add-int/lit8 v3, v3, 0x1

    goto :goto_33
.end method

.method public getPathLength()I
    .registers 2

    .line 721
    iget v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathLen:I

    if-nez v0, :cond_c

    .line 722
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->currVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->updatePathBuf(Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathLen:I

    .line 723
    :cond_c
    iget v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathLen:I

    return v0
.end method

.method public getPathString()Ljava/lang/String;
    .registers 4

    .line 635
    iget v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathLen:I

    if-nez v0, :cond_10

    .line 636
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->currVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->updatePathBuf(Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathLen:I

    if-nez v0, :cond_10

    const/4 v0, 0x0

    return-object v0

    .line 640
    :cond_10
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathBuf:[B

    const/4 v1, 0x0

    iget v2, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathLen:I

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTreeDepth()I
    .registers 2

    .line 648
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->currVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    .line 651
    :cond_6
    iget v0, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->depth:I

    return v0
.end method

.method public markStart(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 225
    :goto_0
    instance-of v0, p1, Lorg/eclipse/jgit/revwalk/RevTag;

    if-nez v0, :cond_12

    .line 231
    instance-of v0, p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v0, :cond_e

    .line 232
    check-cast p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-super {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    goto :goto_11

    .line 234
    :cond_e
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->addObject(Lorg/eclipse/jgit/revwalk/RevObject;)V

    :goto_11
    return-void

    .line 226
    :cond_12
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->addObject(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 227
    check-cast p1, Lorg/eclipse/jgit/revwalk/RevTag;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevTag;->getObject()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p1

    .line 228
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_0
.end method

.method public markUninteresting(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 280
    :goto_0
    instance-of v0, p1, Lorg/eclipse/jgit/revwalk/RevTag;

    if-nez v0, :cond_2f

    .line 288
    instance-of v0, p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v0, :cond_f

    .line 289
    move-object v0, p1

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-super {p0, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->markUninteresting(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    goto :goto_20

    .line 290
    :cond_f
    instance-of v0, p1, Lorg/eclipse/jgit/revwalk/RevTree;

    if-eqz v0, :cond_1a

    .line 291
    move-object v0, p1

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevTree;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markTreeUninteresting(Lorg/eclipse/jgit/revwalk/RevTree;)V

    goto :goto_20

    .line 293
    :cond_1a
    iget v0, p1, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p1, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    .line 295
    :goto_20
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2e

    iget-boolean v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->boundary:Z

    if-eqz v0, :cond_2e

    .line 296
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->addObject(Lorg/eclipse/jgit/revwalk/RevObject;)V

    :cond_2e
    return-void

    .line 281
    :cond_2f
    iget v0, p1, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p1, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    .line 282
    iget-boolean v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->boundary:Z

    if-eqz v0, :cond_3c

    .line 283
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->addObject(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 284
    :cond_3c
    check-cast p1, Lorg/eclipse/jgit/revwalk/RevTag;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevTag;->getObject()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p1

    .line 285
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_0
.end method

.method public next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 361
    :cond_0
    invoke-super {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return-object v0

    .line 365
    :cond_8
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v1

    .line 366
    iget v2, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_22

    .line 367
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->objectFilter:Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;

    invoke-virtual {v2, p0, v1}, Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;->include(Lorg/eclipse/jgit/revwalk/ObjectWalk;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 368
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markTreeUninteresting(Lorg/eclipse/jgit/revwalk/RevTree;)V

    .line 370
    :cond_1d
    iget-boolean v1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->boundary:Z

    if-eqz v1, :cond_0

    return-object v0

    .line 375
    :cond_22
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->objectFilter:Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;

    invoke-virtual {v2, p0, v1}, Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;->include(Lorg/eclipse/jgit/revwalk/ObjectWalk;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 376
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pendingObjects:Lorg/eclipse/jgit/revwalk/BlockObjQueue;

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/revwalk/BlockObjQueue;->add(Lorg/eclipse/jgit/revwalk/RevObject;)V

    :cond_2f
    return-object v0
.end method

.method public nextObject()Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 411
    iput v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pathLen:I

    .line 413
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->currVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    :goto_5
    const/4 v2, 0x4

    if-nez v1, :cond_31

    .line 484
    :cond_8
    :goto_8
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pendingObjects:Lorg/eclipse/jgit/revwalk/BlockObjQueue;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/BlockObjQueue;->next()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    if-nez v0, :cond_12

    const/4 v0, 0x0

    return-object v0

    .line 488
    :cond_12
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->visitationPolicy:Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;

    invoke-interface {v1, v0}, Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;->shouldVisit(Lorg/eclipse/jgit/revwalk/RevObject;)Z

    move-result v1

    if-nez v1, :cond_1b

    goto :goto_8

    .line 491
    :cond_1b
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->visitationPolicy:Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;

    invoke-interface {v1, v0}, Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;->visited(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 492
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    and-int/2addr v1, v2

    if-eqz v1, :cond_29

    iget-boolean v1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->boundary:Z

    if-eqz v1, :cond_8

    .line 493
    :cond_29
    instance-of v1, v0, Lorg/eclipse/jgit/revwalk/RevTree;

    if-eqz v1, :cond_30

    .line 498
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pushTree(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    :cond_30
    return-object v0

    .line 415
    :cond_31
    iget-object v3, v1, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->buf:[B

    .line 416
    iget v4, v1, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->ptr:I

    :goto_35
    array-length v5, v3

    if-lt v4, v5, :cond_42

    .line 478
    iget-object v2, v1, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->parent:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    iput-object v2, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->currVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    .line 479
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->releaseTreeVisit(Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;)V

    .line 480
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->currVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    goto :goto_5

    .line 418
    :cond_42
    invoke-static {v3, v4}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->findObjectId([BI)I

    move-result v5

    .line 419
    iget-object v6, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v6, v3, v5}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromRaw([BI)V

    add-int/lit8 v5, v5, 0x14

    .line 422
    iget-object v6, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->objectFilter:Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;

    iget-object v7, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v6, p0, v7}, Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;->include(Lorg/eclipse/jgit/revwalk/ObjectWalk;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v6

    if-nez v6, :cond_59

    goto/16 :goto_122

    .line 426
    :cond_59
    iget-object v6, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    iget-object v7, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/revwalk/RevObject;

    if-eqz v6, :cond_6f

    .line 427
    iget-object v7, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->visitationPolicy:Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;

    invoke-interface {v7, v6}, Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;->shouldVisit(Lorg/eclipse/jgit/revwalk/RevObject;)Z

    move-result v7

    if-nez v7, :cond_6f

    goto/16 :goto_122

    .line 430
    :cond_6f
    invoke-static {v3, v4, v5, v1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->parseMode([BIILorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;)I

    move-result v4

    ushr-int/lit8 v7, v4, 0xc

    const/4 v8, 0x2

    if-eq v7, v2, :cond_ee

    const/16 v9, 0x8

    const/4 v10, 0x3

    if-eq v7, v9, :cond_c0

    const/16 v9, 0xa

    if-eq v7, v9, :cond_c0

    const/16 v6, 0xe

    if-ne v7, v6, :cond_87

    goto/16 :goto_122

    .line 469
    :cond_87
    new-instance v5, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 470
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidMode3:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v7, 0x1

    new-array v9, v7, [Ljava/lang/Object;

    .line 471
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v9, v0

    const-string v4, "%o"

    invoke-static {v4, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v0

    .line 472
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/MutableObjectId;->name()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v7

    .line 473
    iget v0, v1, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->namePtr:I

    iget v4, v1, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->nameEnd:I

    invoke-static {v3, v0, v4}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v8

    .line 474
    iget-object v0, v1, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->obj:Lorg/eclipse/jgit/revwalk/RevObject;

    aput-object v0, v2, v10

    .line 469
    invoke-static {v6, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v0}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v5

    :cond_c0
    if-nez v6, :cond_d4

    .line 435
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevBlob;

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/RevBlob;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 436
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->visitationPolicy:Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;

    invoke-interface {v1, v0}, Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;->visited(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 437
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V

    return-object v0

    .line 440
    :cond_d4
    instance-of v4, v6, Lorg/eclipse/jgit/revwalk/RevBlob;

    if-eqz v4, :cond_e8

    .line 442
    iget-object v4, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->visitationPolicy:Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;

    invoke-interface {v4, v6}, Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;->visited(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 443
    iget v4, v6, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    and-int/2addr v4, v2

    if-nez v4, :cond_e3

    return-object v6

    .line 445
    :cond_e3
    iget-boolean v4, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->boundary:Z

    if-eqz v4, :cond_122

    return-object v6

    .line 441
    :cond_e8
    new-instance v0, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;

    invoke-direct {v0, v6, v10}, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;I)V

    throw v0

    :cond_ee
    if-nez v6, :cond_106

    .line 451
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevTree;

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/RevTree;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 452
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->visitationPolicy:Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;

    invoke-interface {v1, v0}, Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;->visited(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 453
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->objects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V

    .line 454
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pushTree(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    return-object v0

    .line 456
    :cond_106
    instance-of v4, v6, Lorg/eclipse/jgit/revwalk/RevTree;

    if-eqz v4, :cond_125

    .line 458
    iget-object v4, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->visitationPolicy:Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;

    invoke-interface {v4, v6}, Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;->visited(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 459
    iget v4, v6, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    and-int/2addr v4, v2

    if-nez v4, :cond_119

    .line 460
    invoke-direct {p0, v6}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pushTree(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    return-object v0

    .line 461
    :cond_119
    iget-boolean v4, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->boundary:Z

    if-eqz v4, :cond_122

    .line 462
    invoke-direct {p0, v6}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pushTree(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    return-object v0

    :cond_122
    :goto_122
    move v4, v5

    goto/16 :goto_35

    .line 457
    :cond_125
    new-instance v0, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;

    invoke-direct {v0, v6, v8}, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;I)V

    throw v0
.end method

.method protected reset(I)V
    .registers 4

    .line 773
    invoke-super {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->reset(I)V

    .line 775
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->rootObjects:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_23

    .line 778
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->rootObjects:Ljava/util/List;

    .line 779
    new-instance p1, Lorg/eclipse/jgit/revwalk/BlockObjQueue;

    invoke-direct {p1}, Lorg/eclipse/jgit/revwalk/BlockObjQueue;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->pendingObjects:Lorg/eclipse/jgit/revwalk/BlockObjQueue;

    const/4 p1, 0x0

    .line 780
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->currVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    .line 781
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->freeVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    return-void

    .line 775
    :cond_23
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevObject;

    .line 776
    iget v1, v0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    and-int/lit8 v1, v1, -0x9

    iput v1, v0, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    goto :goto_9
.end method

.method public setObjectFilter(Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;)V
    .registers 2

    .line 340
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->assertNotStarted()V

    if-eqz p1, :cond_6

    goto :goto_8

    .line 341
    :cond_6
    sget-object p1, Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;->ALL:Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;

    :goto_8
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->objectFilter:Lorg/eclipse/jgit/revwalk/filter/ObjectFilter;

    return-void
.end method

.method public setVisitationPolicy(Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;)V
    .registers 2

    .line 352
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->assertNotStarted()V

    .line 353
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->visitationPolicy:Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;

    return-void
.end method

.method public skipTree()V
    .registers 3

    .line 390
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->currVisit:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

    if-eqz v0, :cond_9

    .line 391
    iget-object v1, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->buf:[B

    array-length v1, v1

    iput v1, v0, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;->ptr:I

    :cond_9
    return-void
.end method

.method public sort(Lorg/eclipse/jgit/revwalk/RevSort;)V
    .registers 2

    .line 302
    invoke-super {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->sort(Lorg/eclipse/jgit/revwalk/RevSort;)V

    .line 303
    sget-object p1, Lorg/eclipse/jgit/revwalk/RevSort;->BOUNDARY:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->hasRevSort(Lorg/eclipse/jgit/revwalk/RevSort;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->boundary:Z

    return-void
.end method

.method public sort(Lorg/eclipse/jgit/revwalk/RevSort;Z)V
    .registers 3

    .line 309
    invoke-super {p0, p1, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->sort(Lorg/eclipse/jgit/revwalk/RevSort;Z)V

    .line 310
    sget-object p1, Lorg/eclipse/jgit/revwalk/RevSort;->BOUNDARY:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->hasRevSort(Lorg/eclipse/jgit/revwalk/RevSort;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/revwalk/ObjectWalk;->boundary:Z

    return-void
.end method

###### Class org.eclipse.jgit.revwalk.ObjectWalk.AnonymousClass1 (org.eclipse.jgit.revwalk.ObjectWalk$1)
.class Lorg/eclipse/jgit/revwalk/ObjectWalk$1;
.super Ljava/lang/Object;
.source "ObjectWalk.java"

# interfaces
.implements Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/ObjectWalk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public shouldVisit(Lorg/eclipse/jgit/revwalk/RevObject;)Z
    .registers 2

    .line 108
    iget p1, p1, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    and-int/lit8 p1, p1, 0x2

    if-nez p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public visited(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 3

    .line 113
    iget v0, p1, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p1, Lorg/eclipse/jgit/revwalk/RevObject;->flags:I

    return-void
.end method

###### Class org.eclipse.jgit.revwalk.ObjectWalk.TreeVisit (org.eclipse.jgit.revwalk.ObjectWalk$TreeVisit)
.class Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;
.super Ljava/lang/Object;
.source "ObjectWalk.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/ObjectWalk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TreeVisit"
.end annotation


# instance fields
.field buf:[B

.field depth:I

.field nameEnd:I

.field namePtr:I

.field obj:Lorg/eclipse/jgit/revwalk/RevObject;

.field parent:Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;

.field pathLen:I

.field ptr:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 872
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;)V
    .registers 2

    .line 872
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/ObjectWalk$TreeVisit;-><init>()V

    return-void
.end method

###### Class org.eclipse.jgit.revwalk.ObjectWalk.VisitationPolicy (org.eclipse.jgit.revwalk.ObjectWalk$VisitationPolicy)
.class public interface abstract Lorg/eclipse/jgit/revwalk/ObjectWalk$VisitationPolicy;
.super Ljava/lang/Object;
.source "ObjectWalk.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/ObjectWalk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "VisitationPolicy"
.end annotation


# virtual methods
.method public abstract shouldVisit(Lorg/eclipse/jgit/revwalk/RevObject;)Z
.end method

.method public abstract visited(Lorg/eclipse/jgit/revwalk/RevObject;)V
.end method
