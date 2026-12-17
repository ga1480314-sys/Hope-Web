###### Class org.eclipse.jgit.diff.Subsequence (org.eclipse.jgit.diff.Subsequence)
.class public final Lorg/eclipse/jgit/diff/Subsequence;
.super Lorg/eclipse/jgit/diff/Sequence;
.source "Subsequence.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<S:",
        "Lorg/eclipse/jgit/diff/Sequence;",
        ">",
        "Lorg/eclipse/jgit/diff/Sequence;"
    }
.end annotation


# instance fields
.field final base:Lorg/eclipse/jgit/diff/Sequence;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TS;"
        }
    .end annotation
.end field

.field final begin:I

.field private final size:I


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/diff/Sequence;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TS;II)V"
        }
    .end annotation

    .line 113
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/Sequence;-><init>()V

    .line 114
    iput-object p1, p0, Lorg/eclipse/jgit/diff/Subsequence;->base:Lorg/eclipse/jgit/diff/Sequence;

    .line 115
    iput p2, p0, Lorg/eclipse/jgit/diff/Subsequence;->begin:I

    sub-int/2addr p3, p2

    .line 116
    iput p3, p0, Lorg/eclipse/jgit/diff/Subsequence;->size:I

    return-void
.end method

.method public static a(Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Edit;)Lorg/eclipse/jgit/diff/Subsequence;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Lorg/eclipse/jgit/diff/Sequence;",
            ">(TS;",
            "Lorg/eclipse/jgit/diff/Edit;",
            ")",
            "Lorg/eclipse/jgit/diff/Subsequence<",
            "TS;>;"
        }
    .end annotation

    .line 35
    new-instance v0, Lorg/eclipse/jgit/diff/Subsequence;

    iget v1, p1, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    iget p1, p1, Lorg/eclipse/jgit/diff/Edit;->endA:I

    invoke-direct {v0, p0, v1, p1}, Lorg/eclipse/jgit/diff/Subsequence;-><init>(Lorg/eclipse/jgit/diff/Sequence;II)V

    return-object v0
.end method

.method public static b(Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Edit;)Lorg/eclipse/jgit/diff/Subsequence;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Lorg/eclipse/jgit/diff/Sequence;",
            ">(TS;",
            "Lorg/eclipse/jgit/diff/Edit;",
            ")",
            "Lorg/eclipse/jgit/diff/Subsequence<",
            "TS;>;"
        }
    .end annotation

    .line 48
    new-instance v0, Lorg/eclipse/jgit/diff/Subsequence;

    iget v1, p1, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    iget p1, p1, Lorg/eclipse/jgit/diff/Edit;->endB:I

    invoke-direct {v0, p0, v1, p1}, Lorg/eclipse/jgit/diff/Subsequence;-><init>(Lorg/eclipse/jgit/diff/Sequence;II)V

    return-object v0
.end method

.method public static toBase(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/diff/Subsequence;Lorg/eclipse/jgit/diff/Subsequence;)Lorg/eclipse/jgit/diff/EditList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Lorg/eclipse/jgit/diff/Sequence;",
            ">(",
            "Lorg/eclipse/jgit/diff/EditList;",
            "Lorg/eclipse/jgit/diff/Subsequence<",
            "TS;>;",
            "Lorg/eclipse/jgit/diff/Subsequence<",
            "TS;>;)",
            "Lorg/eclipse/jgit/diff/EditList;"
        }
    .end annotation

    .line 87
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/EditList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_b

    return-object p0

    :cond_b
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/diff/Edit;

    .line 88
    invoke-static {v1, p1, p2}, Lorg/eclipse/jgit/diff/Subsequence;->toBase(Lorg/eclipse/jgit/diff/Edit;Lorg/eclipse/jgit/diff/Subsequence;Lorg/eclipse/jgit/diff/Subsequence;)V

    goto :goto_4
.end method

.method public static toBase(Lorg/eclipse/jgit/diff/Edit;Lorg/eclipse/jgit/diff/Subsequence;Lorg/eclipse/jgit/diff/Subsequence;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Lorg/eclipse/jgit/diff/Sequence;",
            ">(",
            "Lorg/eclipse/jgit/diff/Edit;",
            "Lorg/eclipse/jgit/diff/Subsequence<",
            "TS;>;",
            "Lorg/eclipse/jgit/diff/Subsequence<",
            "TS;>;)V"
        }
    .end annotation

    .line 65
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    iget v1, p1, Lorg/eclipse/jgit/diff/Subsequence;->begin:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    .line 66
    iget v0, p0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    iget p1, p1, Lorg/eclipse/jgit/diff/Subsequence;->begin:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/eclipse/jgit/diff/Edit;->endA:I

    .line 68
    iget p1, p0, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    iget v0, p2, Lorg/eclipse/jgit/diff/Subsequence;->begin:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    .line 69
    iget p1, p0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    iget p2, p2, Lorg/eclipse/jgit/diff/Subsequence;->begin:I

    add-int/2addr p1, p2

    iput p1, p0, Lorg/eclipse/jgit/diff/Edit;->endB:I

    return-void
.end method


# virtual methods
.method public size()I
    .registers 2

    .line 122
    iget v0, p0, Lorg/eclipse/jgit/diff/Subsequence;->size:I

    return v0
.end method
