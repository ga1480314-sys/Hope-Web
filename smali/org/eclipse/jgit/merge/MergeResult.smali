###### Class org.eclipse.jgit.merge.MergeResult (org.eclipse.jgit.merge.MergeResult)
.class public Lorg/eclipse/jgit/merge/MergeResult;
.super Ljava/lang/Object;
.source "MergeResult.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<S:",
        "Lorg/eclipse/jgit/diff/Sequence;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lorg/eclipse/jgit/merge/MergeChunk;",
        ">;"
    }
.end annotation


# static fields
.field static final states:[Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;


# instance fields
.field final chunks:Lorg/eclipse/jgit/util/IntList;

.field private containsConflicts:Z

.field private final sequences:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TS;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 98
    invoke-static {}, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->values()[Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/merge/MergeResult;->states:[Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TS;>;)V"
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Lorg/eclipse/jgit/util/IntList;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/IntList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/merge/MergeResult;->chunks:Lorg/eclipse/jgit/util/IntList;

    const/4 v0, 0x0

    .line 42
    iput-boolean v0, p0, Lorg/eclipse/jgit/merge/MergeResult;->containsConflicts:Z

    .line 54
    iput-object p1, p0, Lorg/eclipse/jgit/merge/MergeResult;->sequences:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public add(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V
    .registers 7

    .line 79
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeResult;->chunks:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {p4}, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->ordinal()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/IntList;->add(I)V

    .line 80
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeResult;->chunks:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/IntList;->add(I)V

    .line 81
    iget-object p1, p0, Lorg/eclipse/jgit/merge/MergeResult;->chunks:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/util/IntList;->add(I)V

    .line 82
    iget-object p1, p0, Lorg/eclipse/jgit/merge/MergeResult;->chunks:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/util/IntList;->add(I)V

    .line 83
    sget-object p1, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    if-eq p4, p1, :cond_1f

    const/4 p1, 0x1

    .line 84
    iput-boolean p1, p0, Lorg/eclipse/jgit/merge/MergeResult;->containsConflicts:Z

    :cond_1f
    return-void
.end method

.method public containsConflicts()Z
    .registers 2

    .line 133
    iget-boolean v0, p0, Lorg/eclipse/jgit/merge/MergeResult;->containsConflicts:Z

    return v0
.end method

.method public getSequences()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TS;>;"
        }
    .end annotation

    .line 95
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeResult;->sequences:Ljava/util/List;

    return-object v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/eclipse/jgit/merge/MergeChunk;",
            ">;"
        }
    .end annotation

    .line 103
    new-instance v0, Lorg/eclipse/jgit/merge/MergeResult$1;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/merge/MergeResult$1;-><init>(Lorg/eclipse/jgit/merge/MergeResult;)V

    return-object v0
.end method

.method protected setContainsConflicts(Z)V
    .registers 2

    .line 148
    iput-boolean p1, p0, Lorg/eclipse/jgit/merge/MergeResult;->containsConflicts:Z

    return-void
.end method

###### Class org.eclipse.jgit.merge.MergeResult.AnonymousClass1 (org.eclipse.jgit.merge.MergeResult$1)
.class Lorg/eclipse/jgit/merge/MergeResult$1;
.super Ljava/lang/Object;
.source "MergeResult.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/merge/MergeResult;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lorg/eclipse/jgit/merge/MergeChunk;",
        ">;"
    }
.end annotation


# instance fields
.field idx:I

.field final synthetic this$0:Lorg/eclipse/jgit/merge/MergeResult;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/merge/MergeResult;)V
    .registers 2

    .line 103
    iput-object p1, p0, Lorg/eclipse/jgit/merge/MergeResult$1;->this$0:Lorg/eclipse/jgit/merge/MergeResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 3

    .line 108
    iget v0, p0, Lorg/eclipse/jgit/merge/MergeResult$1;->idx:I

    iget-object v1, p0, Lorg/eclipse/jgit/merge/MergeResult$1;->this$0:Lorg/eclipse/jgit/merge/MergeResult;

    iget-object v1, v1, Lorg/eclipse/jgit/merge/MergeResult;->chunks:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/IntList;->size()I

    move-result v1

    if-ge v0, v1, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/MergeResult$1;->next()Lorg/eclipse/jgit/merge/MergeChunk;

    move-result-object v0

    return-object v0
.end method

.method public next()Lorg/eclipse/jgit/merge/MergeChunk;
    .registers 7

    .line 113
    sget-object v0, Lorg/eclipse/jgit/merge/MergeResult;->states:[Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    iget-object v1, p0, Lorg/eclipse/jgit/merge/MergeResult$1;->this$0:Lorg/eclipse/jgit/merge/MergeResult;

    iget-object v1, v1, Lorg/eclipse/jgit/merge/MergeResult;->chunks:Lorg/eclipse/jgit/util/IntList;

    iget v2, p0, Lorg/eclipse/jgit/merge/MergeResult$1;->idx:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lorg/eclipse/jgit/merge/MergeResult$1;->idx:I

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v1

    aget-object v0, v0, v1

    .line 114
    iget-object v1, p0, Lorg/eclipse/jgit/merge/MergeResult$1;->this$0:Lorg/eclipse/jgit/merge/MergeResult;

    iget-object v1, v1, Lorg/eclipse/jgit/merge/MergeResult;->chunks:Lorg/eclipse/jgit/util/IntList;

    iget v2, p0, Lorg/eclipse/jgit/merge/MergeResult$1;->idx:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lorg/eclipse/jgit/merge/MergeResult$1;->idx:I

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v1

    .line 115
    iget-object v2, p0, Lorg/eclipse/jgit/merge/MergeResult$1;->this$0:Lorg/eclipse/jgit/merge/MergeResult;

    iget-object v2, v2, Lorg/eclipse/jgit/merge/MergeResult;->chunks:Lorg/eclipse/jgit/util/IntList;

    iget v3, p0, Lorg/eclipse/jgit/merge/MergeResult$1;->idx:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/eclipse/jgit/merge/MergeResult$1;->idx:I

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v2

    .line 116
    iget-object v3, p0, Lorg/eclipse/jgit/merge/MergeResult$1;->this$0:Lorg/eclipse/jgit/merge/MergeResult;

    iget-object v3, v3, Lorg/eclipse/jgit/merge/MergeResult;->chunks:Lorg/eclipse/jgit/util/IntList;

    iget v4, p0, Lorg/eclipse/jgit/merge/MergeResult$1;->idx:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lorg/eclipse/jgit/merge/MergeResult$1;->idx:I

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v3

    .line 117
    new-instance v4, Lorg/eclipse/jgit/merge/MergeChunk;

    invoke-direct {v4, v1, v2, v3, v0}, Lorg/eclipse/jgit/merge/MergeChunk;-><init>(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V

    return-object v4
.end method

.method public remove()V
    .registers 2

    .line 122
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
