###### Class org.apache.commons.text.diff.ReplacementsFinder (org.apache.commons.text.diff.ReplacementsFinder)
.class public Lorg/apache/commons/text/diff/ReplacementsFinder;
.super Ljava/lang/Object;
.source "ReplacementsFinder.java"

# interfaces
.implements Lorg/apache/commons/text/diff/CommandVisitor;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/apache/commons/text/diff/CommandVisitor<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final handler:Lorg/apache/commons/text/diff/ReplacementsHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/text/diff/ReplacementsHandler<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final pendingDeletions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final pendingInsertions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field private skipped:I


# direct methods
.method public constructor <init>(Lorg/apache/commons/text/diff/ReplacementsHandler;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/text/diff/ReplacementsHandler<",
            "TT;>;)V"
        }
    .end annotation

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/commons/text/diff/ReplacementsFinder;->pendingInsertions:Ljava/util/List;

    .line 80
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/commons/text/diff/ReplacementsFinder;->pendingDeletions:Ljava/util/List;

    const/4 v0, 0x0

    .line 81
    iput v0, p0, Lorg/apache/commons/text/diff/ReplacementsFinder;->skipped:I

    .line 82
    iput-object p1, p0, Lorg/apache/commons/text/diff/ReplacementsFinder;->handler:Lorg/apache/commons/text/diff/ReplacementsHandler;

    return-void
.end method


# virtual methods
.method public visitDeleteCommand(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 92
    iget-object v0, p0, Lorg/apache/commons/text/diff/ReplacementsFinder;->pendingDeletions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public visitInsertCommand(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 102
    iget-object v0, p0, Lorg/apache/commons/text/diff/ReplacementsFinder;->pendingInsertions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public visitKeepCommand(Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 116
    iget-object p1, p0, Lorg/apache/commons/text/diff/ReplacementsFinder;->pendingDeletions:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_17

    iget-object p1, p0, Lorg/apache/commons/text/diff/ReplacementsFinder;->pendingInsertions:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_17

    .line 117
    iget p1, p0, Lorg/apache/commons/text/diff/ReplacementsFinder;->skipped:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/apache/commons/text/diff/ReplacementsFinder;->skipped:I

    goto :goto_2e

    .line 119
    :cond_17
    iget-object p1, p0, Lorg/apache/commons/text/diff/ReplacementsFinder;->handler:Lorg/apache/commons/text/diff/ReplacementsHandler;

    iget v1, p0, Lorg/apache/commons/text/diff/ReplacementsFinder;->skipped:I

    iget-object v2, p0, Lorg/apache/commons/text/diff/ReplacementsFinder;->pendingDeletions:Ljava/util/List;

    iget-object v3, p0, Lorg/apache/commons/text/diff/ReplacementsFinder;->pendingInsertions:Ljava/util/List;

    invoke-interface {p1, v1, v2, v3}, Lorg/apache/commons/text/diff/ReplacementsHandler;->handleReplacement(ILjava/util/List;Ljava/util/List;)V

    .line 120
    iget-object p1, p0, Lorg/apache/commons/text/diff/ReplacementsFinder;->pendingDeletions:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 121
    iget-object p1, p0, Lorg/apache/commons/text/diff/ReplacementsFinder;->pendingInsertions:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 122
    iput v0, p0, Lorg/apache/commons/text/diff/ReplacementsFinder;->skipped:I

    :goto_2e
    return-void
.end method
