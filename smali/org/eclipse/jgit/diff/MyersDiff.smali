###### Class org.eclipse.jgit.diff.MyersDiff (org.eclipse.jgit.diff.MyersDiff)
.class public Lorg/eclipse/jgit/diff/MyersDiff;
.super Ljava/lang/Object;
.source "MyersDiff.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<S:",
        "Lorg/eclipse/jgit/diff/Sequence;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final INSTANCE:Lorg/eclipse/jgit/diff/DiffAlgorithm;


# instance fields
.field protected a:Lorg/eclipse/jgit/diff/HashedSequence;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;"
        }
    .end annotation
.end field

.field protected b:Lorg/eclipse/jgit/diff/HashedSequence;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;"
        }
    .end annotation
.end field

.field protected cmp:Lorg/eclipse/jgit/diff/HashedSequenceComparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/diff/HashedSequenceComparator<",
            "TS;>;"
        }
    .end annotation
.end field

.field protected edits:Lorg/eclipse/jgit/diff/EditList;

.field middle:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/diff/MyersDiff<",
            "TS;>.MiddleEdit;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 83
    new-instance v0, Lorg/eclipse/jgit/diff/MyersDiff$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/MyersDiff$1;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/diff/MyersDiff;->INSTANCE:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/diff/HashedSequenceComparator;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/Edit;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/diff/EditList;",
            "Lorg/eclipse/jgit/diff/HashedSequenceComparator<",
            "TS;>;",
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;",
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;",
            "Lorg/eclipse/jgit/diff/Edit;",
            ")V"
        }
    .end annotation

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    new-instance v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;-><init>(Lorg/eclipse/jgit/diff/MyersDiff;)V

    iput-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff;->middle:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    .line 114
    iput-object p1, p0, Lorg/eclipse/jgit/diff/MyersDiff;->edits:Lorg/eclipse/jgit/diff/EditList;

    .line 115
    iput-object p2, p0, Lorg/eclipse/jgit/diff/MyersDiff;->cmp:Lorg/eclipse/jgit/diff/HashedSequenceComparator;

    .line 116
    iput-object p3, p0, Lorg/eclipse/jgit/diff/MyersDiff;->a:Lorg/eclipse/jgit/diff/HashedSequence;

    .line 117
    iput-object p4, p0, Lorg/eclipse/jgit/diff/MyersDiff;->b:Lorg/eclipse/jgit/diff/HashedSequence;

    .line 118
    invoke-direct {p0, p5}, Lorg/eclipse/jgit/diff/MyersDiff;->calculateEdits(Lorg/eclipse/jgit/diff/Edit;)V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/diff/HashedSequenceComparator;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/Edit;Lorg/eclipse/jgit/diff/MyersDiff;)V
    .registers 7

    .line 112
    invoke-direct/range {p0 .. p5}, Lorg/eclipse/jgit/diff/MyersDiff;-><init>(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/diff/HashedSequenceComparator;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/Edit;)V

    return-void
.end method

.method private calculateEdits(Lorg/eclipse/jgit/diff/Edit;)V
    .registers 6

    .line 130
    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff;->middle:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget v1, p1, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    iget v2, p1, Lorg/eclipse/jgit/diff/Edit;->endA:I

    iget v3, p1, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    iget p1, p1, Lorg/eclipse/jgit/diff/Edit;->endB:I

    invoke-virtual {v0, v1, v2, v3, p1}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->initialize(IIII)V

    .line 131
    iget-object p1, p0, Lorg/eclipse/jgit/diff/MyersDiff;->middle:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget p1, p1, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->beginA:I

    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff;->middle:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget v0, v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->endA:I

    if-lt p1, v0, :cond_22

    .line 132
    iget-object p1, p0, Lorg/eclipse/jgit/diff/MyersDiff;->middle:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget p1, p1, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->beginB:I

    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff;->middle:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget v0, v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->endB:I

    if-lt p1, v0, :cond_22

    return-void

    .line 135
    :cond_22
    iget-object p1, p0, Lorg/eclipse/jgit/diff/MyersDiff;->middle:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget p1, p1, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->beginA:I

    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff;->middle:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget v0, v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->endA:I

    .line 136
    iget-object v1, p0, Lorg/eclipse/jgit/diff/MyersDiff;->middle:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget v1, v1, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->beginB:I

    iget-object v2, p0, Lorg/eclipse/jgit/diff/MyersDiff;->middle:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget v2, v2, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->endB:I

    .line 135
    invoke-virtual {p0, p1, v0, v1, v2}, Lorg/eclipse/jgit/diff/MyersDiff;->calculateEdits(IIII)V

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .registers 5

    .line 533
    array-length v0, p0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v1, :cond_13

    .line 534
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->need2Arguments:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 535
    invoke-static {v2}, Ljava/lang/System;->exit(I)V

    .line 538
    :cond_13
    :try_start_13
    new-instance v0, Lorg/eclipse/jgit/diff/RawText;

    new-instance v1, Ljava/io/File;

    const/4 v3, 0x0

    aget-object v3, p0, v3

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/diff/RawText;-><init>(Ljava/io/File;)V

    .line 539
    new-instance v1, Lorg/eclipse/jgit/diff/RawText;

    new-instance v3, Ljava/io/File;

    aget-object p0, p0, v2

    invoke-direct {v3, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v3}, Lorg/eclipse/jgit/diff/RawText;-><init>(Ljava/io/File;)V

    .line 540
    sget-object p0, Lorg/eclipse/jgit/diff/MyersDiff;->INSTANCE:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    sget-object v2, Lorg/eclipse/jgit/diff/RawTextComparator;->DEFAULT:Lorg/eclipse/jgit/diff/RawTextComparator;

    invoke-virtual {p0, v2, v0, v1}, Lorg/eclipse/jgit/diff/DiffAlgorithm;->diff(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/EditList;

    move-result-object p0

    .line 541
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/EditList;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_3d} :catch_3e

    goto :goto_42

    :catch_3e
    move-exception p0

    .line 543
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_42
    return-void
.end method


# virtual methods
.method protected calculateEdits(IIII)V
    .registers 9

    .line 158
    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff;->middle:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->calculate(IIII)Lorg/eclipse/jgit/diff/Edit;

    move-result-object v0

    .line 160
    iget v1, v0, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    if-lt p1, v1, :cond_e

    iget v1, v0, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    if-ge p3, v1, :cond_21

    .line 161
    :cond_e
    iget v1, v0, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    iget v2, v0, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    sub-int/2addr v1, v2

    .line 162
    iget-object v2, p0, Lorg/eclipse/jgit/diff/MyersDiff;->middle:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget-object v2, v2, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->backward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    iget v3, v0, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    invoke-virtual {v2, v1, v3}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->snake(II)I

    move-result v2

    add-int/2addr v1, v2

    .line 163
    invoke-virtual {p0, p1, v2, p3, v1}, Lorg/eclipse/jgit/diff/MyersDiff;->calculateEdits(IIII)V

    .line 166
    :cond_21
    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/Edit;->getType()Lorg/eclipse/jgit/diff/Edit$Type;

    move-result-object p1

    sget-object p3, Lorg/eclipse/jgit/diff/Edit$Type;->EMPTY:Lorg/eclipse/jgit/diff/Edit$Type;

    if-eq p1, p3, :cond_32

    .line 167
    iget-object p1, p0, Lorg/eclipse/jgit/diff/MyersDiff;->edits:Lorg/eclipse/jgit/diff/EditList;

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/EditList;->size()I

    move-result p3

    invoke-virtual {p1, p3, v0}, Lorg/eclipse/jgit/diff/EditList;->add(ILjava/lang/Object;)V

    .line 170
    :cond_32
    iget p1, v0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    if-gt p2, p1, :cond_3a

    iget p1, v0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    if-le p4, p1, :cond_4d

    .line 171
    :cond_3a
    iget p1, v0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    iget p3, v0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    sub-int/2addr p1, p3

    .line 172
    iget-object p3, p0, Lorg/eclipse/jgit/diff/MyersDiff;->middle:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget-object p3, p3, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->forward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    iget v0, v0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    invoke-virtual {p3, p1, v0}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->snake(II)I

    move-result p3

    add-int/2addr p1, p3

    .line 173
    invoke-virtual {p0, p3, p2, p1, p4}, Lorg/eclipse/jgit/diff/MyersDiff;->calculateEdits(IIII)V

    :cond_4d
    return-void
.end method

###### Class org.eclipse.jgit.diff.MyersDiff.AnonymousClass1 (org.eclipse.jgit.diff.MyersDiff$1)
.class Lorg/eclipse/jgit/diff/MyersDiff$1;
.super Lorg/eclipse/jgit/diff/LowLevelDiffAlgorithm;
.source "MyersDiff.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/MyersDiff;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 83
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/LowLevelDiffAlgorithm;-><init>()V

    return-void
.end method


# virtual methods
.method public diffNonCommon(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/diff/HashedSequenceComparator;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/Edit;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Lorg/eclipse/jgit/diff/Sequence;",
            ">(",
            "Lorg/eclipse/jgit/diff/EditList;",
            "Lorg/eclipse/jgit/diff/HashedSequenceComparator<",
            "TS;>;",
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;",
            "Lorg/eclipse/jgit/diff/HashedSequence<",
            "TS;>;",
            "Lorg/eclipse/jgit/diff/Edit;",
            ")V"
        }
    .end annotation

    .line 89
    new-instance v0, Lorg/eclipse/jgit/diff/MyersDiff;

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/diff/MyersDiff;-><init>(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/diff/HashedSequenceComparator;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/HashedSequence;Lorg/eclipse/jgit/diff/Edit;Lorg/eclipse/jgit/diff/MyersDiff;)V

    return-void
.end method

###### Class org.eclipse.jgit.diff.MyersDiff.MiddleEdit (org.eclipse.jgit.diff.MyersDiff$MiddleEdit)
.class Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;
.super Ljava/lang/Object;
.source "MyersDiff.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/MyersDiff;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MiddleEdit"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;,
        Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;,
        Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;
    }
.end annotation


# instance fields
.field backward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/diff/MyersDiff<",
            "TS;>.MiddleEdit.EditPaths;"
        }
    .end annotation
.end field

.field protected beginA:I

.field protected beginB:I

.field protected edit:Lorg/eclipse/jgit/diff/Edit;

.field protected endA:I

.field protected endB:I

.field forward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/diff/MyersDiff<",
            "TS;>.MiddleEdit.EditPaths;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/eclipse/jgit/diff/MyersDiff;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/diff/MyersDiff;)V
    .registers 2

    .line 186
    iput-object p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->this$0:Lorg/eclipse/jgit/diff/MyersDiff;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 270
    new-instance p1, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;-><init>(Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;)V

    iput-object p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->forward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    .line 271
    new-instance p1, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;-><init>(Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;)V

    iput-object p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->backward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;)Lorg/eclipse/jgit/diff/MyersDiff;
    .registers 1

    .line 186
    iget-object p0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->this$0:Lorg/eclipse/jgit/diff/MyersDiff;

    return-object p0
.end method


# virtual methods
.method calculate(IIII)Lorg/eclipse/jgit/diff/Edit;
    .registers 8

    if-eq p1, p2, :cond_35

    if-ne p3, p4, :cond_5

    goto :goto_35

    .line 215
    :cond_5
    iput p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->beginA:I

    iput p2, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->endA:I

    .line 216
    iput p3, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->beginB:I

    iput p4, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->endB:I

    sub-int v0, p3, p2

    sub-int v1, p4, p1

    .line 226
    iget-object v2, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->forward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    sub-int/2addr p3, p1

    invoke-virtual {v2, p3, p1, v0, v1}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->initialize(IIII)V

    .line 227
    iget-object p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->backward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    sub-int/2addr p4, p2

    invoke-virtual {p1, p4, p2, v0, v1}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->initialize(IIII)V

    const/4 p1, 0x1

    .line 230
    :goto_1e
    iget-object p2, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->forward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->calculate(I)Z

    move-result p2

    if-nez p2, :cond_32

    .line 231
    iget-object p2, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->backward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->calculate(I)Z

    move-result p2

    if-eqz p2, :cond_2f

    goto :goto_32

    :cond_2f
    add-int/lit8 p1, p1, 0x1

    goto :goto_1e

    .line 232
    :cond_32
    :goto_32
    iget-object p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->edit:Lorg/eclipse/jgit/diff/Edit;

    return-object p1

    .line 214
    :cond_35
    :goto_35
    new-instance v0, Lorg/eclipse/jgit/diff/Edit;

    invoke-direct {v0, p1, p2, p3, p4}, Lorg/eclipse/jgit/diff/Edit;-><init>(IIII)V

    return-object v0
.end method

.method initialize(IIII)V
    .registers 6

    .line 188
    iput p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->beginA:I

    iput p2, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->endA:I

    .line 189
    iput p3, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->beginB:I

    iput p4, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->endB:I

    sub-int/2addr p3, p1

    .line 193
    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->forward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    invoke-virtual {v0, p3, p1}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->snake(II)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->beginA:I

    add-int/2addr p3, p1

    .line 194
    iput p3, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->beginB:I

    sub-int/2addr p4, p2

    .line 197
    iget-object p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->backward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    invoke-virtual {p1, p4, p2}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->snake(II)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->endA:I

    add-int/2addr p4, p1

    .line 198
    iput p4, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->endB:I

    return-void
.end method

###### Class org.eclipse.jgit.diff.MyersDiff.MiddleEdit.BackwardEditPaths (org.eclipse.jgit.diff.MyersDiff$MiddleEdit$BackwardEditPaths)
.class Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;
.super Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;
.source "MyersDiff.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BackwardEditPaths"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/diff/MyersDiff<",
        "TS;>.MiddleEdit.EditPaths;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;)V
    .registers 2

    .line 477
    iput-object p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;-><init>(Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;)V

    return-void
.end method


# virtual methods
.method final adjustMinMaxK(II)V
    .registers 4

    .line 503
    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget v0, v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->beginA:I

    if-le p2, v0, :cond_d

    add-int/2addr p2, p1

    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget v0, v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->beginB:I

    if-gt p2, v0, :cond_1a

    .line 504
    :cond_d
    iget-object p2, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget-object p2, p2, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->forward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    iget p2, p2, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->middleK:I

    if-le p1, p2, :cond_18

    .line 505
    iput p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;->maxK:I

    goto :goto_1a

    .line 507
    :cond_18
    iput p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;->minK:I

    :cond_1a
    :goto_1a
    return-void
.end method

.method final getLeft(I)I
    .registers 2

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method final getRight(I)I
    .registers 2

    return p1
.end method

.method final isBetter(II)Z
    .registers 3

    if-ge p1, p2, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method final meets(IIIJ)Z
    .registers 9

    .line 513
    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget-object v0, v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->forward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    iget v0, v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->beginK:I

    const/4 v1, 0x0

    if-lt p2, v0, :cond_38

    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget-object v0, v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->forward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    iget v0, v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->endK:I

    if-le p2, v0, :cond_12

    goto :goto_38

    :cond_12
    add-int v0, p1, p2

    .line 516
    iget-object v2, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget-object v2, v2, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->forward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    iget v2, v2, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->middleK:I

    sub-int/2addr v0, v2

    rem-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_20

    return v1

    .line 518
    :cond_20
    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget-object v0, v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->forward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->getX(II)I

    move-result v0

    if-le p3, v0, :cond_2b

    return v1

    .line 520
    :cond_2b
    iget-object p3, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget-object p3, p3, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->forward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    invoke-virtual {p3, p1, p2}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->getSnake(II)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2, p4, p5}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;->makeEdit(JJ)Z

    const/4 p1, 0x1

    return p1

    :cond_38
    :goto_38
    return v1
.end method

.method final snake(II)I
    .registers 8

    .line 480
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget v0, v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->beginA:I

    if-le p2, v0, :cond_35

    add-int v0, p1, p2

    iget-object v1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget v1, v1, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->beginB:I

    if-gt v0, v1, :cond_f

    goto :goto_35

    .line 481
    :cond_f
    iget-object v1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    invoke-static {v1}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->access$0(Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;)Lorg/eclipse/jgit/diff/MyersDiff;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/diff/MyersDiff;->cmp:Lorg/eclipse/jgit/diff/HashedSequenceComparator;

    iget-object v2, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    invoke-static {v2}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->access$0(Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;)Lorg/eclipse/jgit/diff/MyersDiff;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/diff/MyersDiff;->a:Lorg/eclipse/jgit/diff/HashedSequence;

    add-int/lit8 v3, p2, -0x1

    iget-object v4, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$BackwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    invoke-static {v4}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->access$0(Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;)Lorg/eclipse/jgit/diff/MyersDiff;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/diff/MyersDiff;->b:Lorg/eclipse/jgit/diff/HashedSequence;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v2, v3, v4, v0}, Lorg/eclipse/jgit/diff/HashedSequenceComparator;->equals(Lorg/eclipse/jgit/diff/HashedSequence;ILorg/eclipse/jgit/diff/HashedSequence;I)Z

    move-result v0

    if-nez v0, :cond_32

    goto :goto_35

    :cond_32
    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_35
    :goto_35
    return p2
.end method

###### Class org.eclipse.jgit.diff.MyersDiff.MiddleEdit.EditPaths (org.eclipse.jgit.diff.MyersDiff$MiddleEdit$EditPaths)
.class abstract Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;
.super Ljava/lang/Object;
.source "MyersDiff.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x400
    name = "EditPaths"
.end annotation


# instance fields
.field beginK:I

.field endK:I

.field maxK:I

.field middleK:I

.field minK:I

.field prevBeginK:I

.field prevEndK:I

.field private snake:Lorg/eclipse/jgit/util/LongList;

.field final synthetic this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

.field private x:Lorg/eclipse/jgit/util/IntList;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;)V
    .registers 2

    .line 277
    iput-object p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 278
    new-instance p1, Lorg/eclipse/jgit/util/IntList;

    invoke-direct {p1}, Lorg/eclipse/jgit/util/IntList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->x:Lorg/eclipse/jgit/util/IntList;

    .line 279
    new-instance p1, Lorg/eclipse/jgit/util/LongList;

    invoke-direct {p1}, Lorg/eclipse/jgit/util/LongList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->snake:Lorg/eclipse/jgit/util/LongList;

    return-void
.end method

.method private forceKIntoRange(I)I
    .registers 3

    .line 308
    iget v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->minK:I

    if-ge p1, v0, :cond_9

    xor-int/2addr p1, v0

    and-int/lit8 p1, p1, 0x1

    add-int/2addr v0, p1

    return v0

    .line 310
    :cond_9
    iget v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->maxK:I

    if-le p1, v0, :cond_12

    xor-int/2addr p1, v0

    and-int/lit8 p1, p1, 0x1

    sub-int/2addr v0, p1

    return v0

    :cond_12
    return p1
.end method


# virtual methods
.method abstract adjustMinMaxK(II)V
.end method

.method calculate(I)Z
    .registers 18

    move-object/from16 v6, p0

    move/from16 v7, p1

    .line 369
    iget v0, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->beginK:I

    iput v0, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->prevBeginK:I

    .line 370
    iget v0, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->endK:I

    iput v0, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->prevEndK:I

    .line 371
    iget v0, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->middleK:I

    sub-int/2addr v0, v7

    invoke-direct {v6, v0}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->forceKIntoRange(I)I

    move-result v0

    iput v0, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->beginK:I

    .line 372
    iget v0, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->middleK:I

    add-int/2addr v0, v7

    invoke-direct {v6, v0}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->forceKIntoRange(I)I

    move-result v0

    iput v0, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->endK:I

    move v8, v0

    .line 377
    :goto_1f
    iget v0, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->beginK:I

    if-ge v8, v0, :cond_25

    const/4 v0, 0x0

    return v0

    .line 378
    :cond_25
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_d3

    .line 384
    iget v0, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->prevBeginK:I

    const-wide/16 v9, -0x1

    const/4 v11, -0x1

    const/4 v12, 0x1

    if-le v8, v0, :cond_66

    add-int/lit8 v0, v7, -0x1

    add-int/lit8 v2, v8, -0x1

    .line 385
    invoke-virtual {v6, v0, v2}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->getIndex(II)I

    move-result v0

    .line 386
    iget-object v1, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->x:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v1

    .line 387
    invoke-virtual {v6, v2, v1}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->snake(II)I

    move-result v13

    if-eq v1, v13, :cond_4c

    .line 389
    invoke-virtual {v6, v2, v13}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->newSnake(II)J

    move-result-wide v0

    goto :goto_52

    .line 390
    :cond_4c
    iget-object v1, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->snake:Lorg/eclipse/jgit/util/LongList;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/util/LongList;->get(I)J

    move-result-wide v0

    :goto_52
    move-wide v14, v0

    move-object/from16 v0, p0

    move/from16 v1, p1

    move v3, v13

    move-wide v4, v14

    .line 391
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->meets(IIIJ)Z

    move-result v0

    if-eqz v0, :cond_60

    return v12

    .line 393
    :cond_60
    invoke-virtual {v6, v13}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->getLeft(I)I

    move-result v0

    move v13, v0

    goto :goto_68

    :cond_66
    move-wide v14, v9

    move v13, v11

    .line 395
    :goto_68
    iget v0, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->prevEndK:I

    if-ge v8, v0, :cond_9f

    add-int/lit8 v0, v7, -0x1

    add-int/lit8 v2, v8, 0x1

    .line 396
    invoke-virtual {v6, v0, v2}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->getIndex(II)I

    move-result v0

    .line 397
    iget-object v1, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->x:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v1

    .line 398
    invoke-virtual {v6, v2, v1}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->snake(II)I

    move-result v9

    if-eq v1, v9, :cond_85

    .line 400
    invoke-virtual {v6, v2, v9}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->newSnake(II)J

    move-result-wide v0

    goto :goto_8b

    .line 401
    :cond_85
    iget-object v1, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->snake:Lorg/eclipse/jgit/util/LongList;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/util/LongList;->get(I)J

    move-result-wide v0

    :goto_8b
    move-wide v10, v0

    move-object/from16 v0, p0

    move/from16 v1, p1

    move v3, v9

    move-wide v4, v10

    .line 402
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->meets(IIIJ)Z

    move-result v0

    if-eqz v0, :cond_99

    return v12

    .line 404
    :cond_99
    invoke-virtual {v6, v9}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->getRight(I)I

    move-result v0

    move-wide v9, v10

    move v11, v0

    .line 408
    :cond_9f
    iget v0, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->prevEndK:I

    if-ge v8, v0, :cond_b0

    .line 409
    iget v0, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->prevBeginK:I

    if-le v8, v0, :cond_ae

    .line 410
    invoke-virtual {v6, v13, v11}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->isBetter(II)Z

    move-result v0

    if-eqz v0, :cond_ae

    goto :goto_b0

    :cond_ae
    move-wide v14, v9

    move v13, v11

    :cond_b0
    :goto_b0
    move-object/from16 v0, p0

    move/from16 v1, p1

    move v2, v8

    move v3, v13

    move-wide v4, v14

    .line 418
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->meets(IIIJ)Z

    move-result v0

    if-eqz v0, :cond_be

    return v12

    .line 420
    :cond_be
    invoke-virtual {v6, v8, v13}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->adjustMinMaxK(II)V

    .line 421
    invoke-virtual {v6, v7, v8}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->getIndex(II)I

    move-result v0

    .line 422
    iget-object v1, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->x:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {v1, v0, v13}, Lorg/eclipse/jgit/util/IntList;->set(II)V

    .line 423
    iget-object v1, v6, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->snake:Lorg/eclipse/jgit/util/LongList;

    invoke-virtual {v1, v0, v14, v15}, Lorg/eclipse/jgit/util/LongList;->set(IJ)V

    add-int/lit8 v8, v8, -0x2

    goto/16 :goto_1f

    .line 379
    :cond_d3
    new-instance v0, Lorg/eclipse/jgit/errors/DiffInterruptedException;

    invoke-direct {v0}, Lorg/eclipse/jgit/errors/DiffInterruptedException;-><init>()V

    throw v0
.end method

.method final getIndex(II)I
    .registers 8

    add-int v0, p1, p2

    .line 287
    iget v1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->middleK:I

    sub-int v2, v0, v1

    const/4 v3, 0x2

    rem-int/2addr v2, v3

    if-nez v2, :cond_d

    sub-int/2addr v0, v1

    .line 289
    div-int/2addr v0, v3

    return v0

    .line 288
    :cond_d
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->unexpectedOddResult:Ljava/lang/String;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v4

    const/4 p1, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v2, p1

    iget p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->middleK:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method abstract getLeft(I)I
.end method

.method abstract getRight(I)I
.end method

.method final getSnake(II)J
    .registers 6

    .line 301
    iget v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->beginK:I

    if-lt p2, v0, :cond_13

    iget v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->endK:I

    if-gt p2, v0, :cond_13

    .line 303
    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->snake:Lorg/eclipse/jgit/util/LongList;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->getIndex(II)I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/LongList;->get(I)J

    move-result-wide p1

    return-wide p1

    .line 302
    :cond_13
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->kNotInRange:Ljava/lang/String;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v1, v2

    iget p2, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->beginK:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v2, 0x1

    aput-object p2, v1, v2

    iget p2, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->endK:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v2, 0x2

    aput-object p2, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method final getX(II)I
    .registers 6

    .line 294
    iget v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->beginK:I

    if-lt p2, v0, :cond_13

    iget v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->endK:I

    if-gt p2, v0, :cond_13

    .line 296
    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->x:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->getIndex(II)I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result p1

    return p1

    .line 295
    :cond_13
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->kNotInRange:Ljava/lang/String;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v1, v2

    iget p2, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->beginK:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v2, 0x1

    aput-object p2, v1, v2

    iget p2, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->endK:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v2, 0x2

    aput-object p2, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method initialize(IIII)V
    .registers 5

    .line 316
    iput p3, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->minK:I

    .line 317
    iput p4, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->maxK:I

    .line 318
    iput p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->middleK:I

    iput p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->endK:I

    iput p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->beginK:I

    .line 319
    iget-object p3, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->x:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {p3}, Lorg/eclipse/jgit/util/IntList;->clear()V

    .line 320
    iget-object p3, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->x:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {p3, p2}, Lorg/eclipse/jgit/util/IntList;->add(I)V

    .line 321
    iget-object p3, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->snake:Lorg/eclipse/jgit/util/LongList;

    invoke-virtual {p3}, Lorg/eclipse/jgit/util/LongList;->clear()V

    .line 322
    iget-object p3, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->snake:Lorg/eclipse/jgit/util/LongList;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->newSnake(II)J

    move-result-wide p1

    invoke-virtual {p3, p1, p2}, Lorg/eclipse/jgit/util/LongList;->add(J)V

    return-void
.end method

.method abstract isBetter(II)Z
.end method

.method final makeEdit(JJ)Z
    .registers 7

    .line 347
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->snake2x(J)I

    move-result v0

    invoke-virtual {p0, p3, p4}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->snake2x(J)I

    move-result v1

    .line 348
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->snake2y(J)I

    move-result p1

    invoke-virtual {p0, p3, p4}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->snake2y(J)I

    move-result p2

    if-gt v0, v1, :cond_14

    if-le p1, p2, :cond_16

    :cond_14
    move p1, p2

    move v0, v1

    .line 364
    :cond_16
    iget-object p3, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    new-instance p4, Lorg/eclipse/jgit/diff/Edit;

    invoke-direct {p4, v0, v1, p1, p2}, Lorg/eclipse/jgit/diff/Edit;-><init>(IIII)V

    iput-object p4, p3, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->edit:Lorg/eclipse/jgit/diff/Edit;

    const/4 p1, 0x1

    return p1
.end method

.method abstract meets(IIIJ)Z
.end method

.method final newSnake(II)J
    .registers 6

    add-int/2addr p1, p2

    int-to-long v0, p1

    int-to-long p1, p2

    const/16 v2, 0x20

    shl-long/2addr p1, v2

    or-long/2addr p1, v0

    return-wide p1
.end method

.method abstract snake(II)I
.end method

.method final snake2x(J)I
    .registers 4

    const/16 v0, 0x20

    ushr-long/2addr p1, v0

    long-to-int p1, p1

    return p1
.end method

.method final snake2y(J)I
    .registers 3

    long-to-int p1, p1

    return p1
.end method

###### Class org.eclipse.jgit.diff.MyersDiff.MiddleEdit.ForwardEditPaths (org.eclipse.jgit.diff.MyersDiff$MiddleEdit$ForwardEditPaths)
.class Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;
.super Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;
.source "MyersDiff.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ForwardEditPaths"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/diff/MyersDiff<",
        "TS;>.MiddleEdit.EditPaths;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;)V
    .registers 2

    .line 429
    iput-object p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;-><init>(Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;)V

    return-void
.end method


# virtual methods
.method final adjustMinMaxK(II)V
    .registers 4

    .line 455
    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget v0, v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->endA:I

    if-ge p2, v0, :cond_d

    add-int/2addr p2, p1

    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget v0, v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->endB:I

    if-lt p2, v0, :cond_1a

    .line 456
    :cond_d
    iget-object p2, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget-object p2, p2, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->backward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    iget p2, p2, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->middleK:I

    if-le p1, p2, :cond_18

    .line 457
    iput p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;->maxK:I

    goto :goto_1a

    .line 459
    :cond_18
    iput p1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;->minK:I

    :cond_1a
    :goto_1a
    return-void
.end method

.method final getLeft(I)I
    .registers 2

    return p1
.end method

.method final getRight(I)I
    .registers 2

    add-int/lit8 p1, p1, 0x1

    return p1
.end method

.method final isBetter(II)Z
    .registers 3

    if-le p1, p2, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method final meets(IIIJ)Z
    .registers 10

    .line 465
    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget-object v0, v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->backward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    iget v0, v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->beginK:I

    const/4 v1, 0x0

    if-lt p2, v0, :cond_39

    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget-object v0, v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->backward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    iget v0, v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->endK:I

    if-le p2, v0, :cond_12

    goto :goto_39

    :cond_12
    const/4 v0, 0x1

    sub-int/2addr p1, v0

    add-int v2, p1, p2

    .line 468
    iget-object v3, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget-object v3, v3, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->backward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    iget v3, v3, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->middleK:I

    sub-int/2addr v2, v3

    rem-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_22

    return v1

    .line 470
    :cond_22
    iget-object v2, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget-object v2, v2, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->backward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    invoke-virtual {v2, p1, p2}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->getX(II)I

    move-result v2

    if-ge p3, v2, :cond_2d

    return v1

    .line 472
    :cond_2d
    iget-object p3, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget-object p3, p3, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->backward:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;

    invoke-virtual {p3, p1, p2}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$EditPaths;->getSnake(II)J

    move-result-wide p1

    invoke-virtual {p0, p4, p5, p1, p2}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;->makeEdit(JJ)Z

    return v0

    :cond_39
    :goto_39
    return v1
.end method

.method final snake(II)I
    .registers 7

    .line 432
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget v0, v0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->endA:I

    if-ge p2, v0, :cond_31

    add-int v0, p1, p2

    iget-object v1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    iget v1, v1, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->endB:I

    if-lt v0, v1, :cond_f

    goto :goto_31

    .line 433
    :cond_f
    iget-object v1, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    invoke-static {v1}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->access$0(Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;)Lorg/eclipse/jgit/diff/MyersDiff;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/diff/MyersDiff;->cmp:Lorg/eclipse/jgit/diff/HashedSequenceComparator;

    iget-object v2, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    invoke-static {v2}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->access$0(Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;)Lorg/eclipse/jgit/diff/MyersDiff;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/diff/MyersDiff;->a:Lorg/eclipse/jgit/diff/HashedSequence;

    iget-object v3, p0, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit$ForwardEditPaths;->this$1:Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;

    invoke-static {v3}, Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;->access$0(Lorg/eclipse/jgit/diff/MyersDiff$MiddleEdit;)Lorg/eclipse/jgit/diff/MyersDiff;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/diff/MyersDiff;->b:Lorg/eclipse/jgit/diff/HashedSequence;

    invoke-virtual {v1, v2, p2, v3, v0}, Lorg/eclipse/jgit/diff/HashedSequenceComparator;->equals(Lorg/eclipse/jgit/diff/HashedSequence;ILorg/eclipse/jgit/diff/HashedSequence;I)Z

    move-result v0

    if-nez v0, :cond_2e

    goto :goto_31

    :cond_2e
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_31
    :goto_31
    return p2
.end method
