###### Class org.eclipse.jgit.diff.SequenceComparator (org.eclipse.jgit.diff.SequenceComparator)
.class public abstract Lorg/eclipse/jgit/diff/SequenceComparator;
.super Ljava/lang/Object;
.source "SequenceComparator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<S:",
        "Lorg/eclipse/jgit/diff/Sequence;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract equals(Lorg/eclipse/jgit/diff/Sequence;ILorg/eclipse/jgit/diff/Sequence;I)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TS;ITS;I)Z"
        }
    .end annotation
.end method

.method public abstract hash(Lorg/eclipse/jgit/diff/Sequence;I)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TS;I)I"
        }
    .end annotation
.end method

.method public reduceCommonStartEnd(Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Edit;)Lorg/eclipse/jgit/diff/Edit;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TS;TS;",
            "Lorg/eclipse/jgit/diff/Edit;",
            ")",
            "Lorg/eclipse/jgit/diff/Edit;"
        }
    .end annotation

    .line 84
    :goto_0
    iget v0, p3, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    iget v1, p3, Lorg/eclipse/jgit/diff/Edit;->endA:I

    if-ge v0, v1, :cond_24

    iget v0, p3, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    iget v1, p3, Lorg/eclipse/jgit/diff/Edit;->endB:I

    if-ge v0, v1, :cond_24

    .line 85
    iget v0, p3, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    iget v1, p3, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    invoke-virtual {p0, p1, v0, p2, v1}, Lorg/eclipse/jgit/diff/SequenceComparator;->equals(Lorg/eclipse/jgit/diff/Sequence;ILorg/eclipse/jgit/diff/Sequence;I)Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_24

    .line 86
    :cond_17
    iget v0, p3, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p3, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    .line 87
    iget v0, p3, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p3, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    goto :goto_0

    .line 92
    :cond_24
    :goto_24
    iget v0, p3, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    iget v1, p3, Lorg/eclipse/jgit/diff/Edit;->endA:I

    if-ge v0, v1, :cond_4c

    iget v0, p3, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    iget v1, p3, Lorg/eclipse/jgit/diff/Edit;->endB:I

    if-ge v0, v1, :cond_4c

    .line 93
    iget v0, p3, Lorg/eclipse/jgit/diff/Edit;->endA:I

    add-int/lit8 v0, v0, -0x1

    iget v1, p3, Lorg/eclipse/jgit/diff/Edit;->endB:I

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, p1, v0, p2, v1}, Lorg/eclipse/jgit/diff/SequenceComparator;->equals(Lorg/eclipse/jgit/diff/Sequence;ILorg/eclipse/jgit/diff/Sequence;I)Z

    move-result v0

    if-nez v0, :cond_3f

    goto :goto_4c

    .line 94
    :cond_3f
    iget v0, p3, Lorg/eclipse/jgit/diff/Edit;->endA:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p3, Lorg/eclipse/jgit/diff/Edit;->endA:I

    .line 95
    iget v0, p3, Lorg/eclipse/jgit/diff/Edit;->endB:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p3, Lorg/eclipse/jgit/diff/Edit;->endB:I

    goto :goto_24

    :cond_4c
    :goto_4c
    return-object p3
.end method
