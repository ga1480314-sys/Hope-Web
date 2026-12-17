###### Class com.googlecode.javaewah.symmetric.EWAHPointer (com.googlecode.javaewah.symmetric.EWAHPointer)
.class public final Lcom/googlecode/javaewah/symmetric/EWAHPointer;
.super Ljava/lang/Object;
.source "EWAHPointer.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/googlecode/javaewah/symmetric/EWAHPointer;",
        ">;"
    }
.end annotation


# instance fields
.field private dead:Z

.field private endrun:I

.field private isLiteral:Z

.field public final iterator:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

.field private final pos:I

.field private value:Z


# direct methods
.method public constructor <init>(ILcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;I)V
    .registers 9

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput-boolean v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->dead:Z

    .line 32
    iput p3, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->pos:I

    .line 33
    iput-object p2, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->iterator:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    .line 34
    invoke-virtual {p2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p3, v1, v3

    if-lez p3, :cond_25

    .line 35
    invoke-virtual {p2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v1

    long-to-int p3, v1

    add-int/2addr p1, p3

    iput p1, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->endrun:I

    .line 36
    iput-boolean v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->isLiteral:Z

    .line 37
    invoke-virtual {p2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningBit()Z

    move-result p1

    iput-boolean p1, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->value:Z

    goto :goto_3a

    .line 38
    :cond_25
    invoke-virtual {p2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result p3

    const/4 v0, 0x1

    if-lez p3, :cond_36

    .line 39
    iput-boolean v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->isLiteral:Z

    .line 40
    invoke-virtual {p2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result p2

    add-int/2addr p1, p2

    iput p1, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->endrun:I

    goto :goto_3a

    .line 42
    :cond_36
    iput p1, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->endrun:I

    .line 43
    iput-boolean v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->dead:Z

    :goto_3a
    return-void
.end method


# virtual methods
.method public beginOfRun()I
    .registers 5

    .line 58
    iget-boolean v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->isLiteral:Z

    if-eqz v0, :cond_e

    .line 59
    iget v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->endrun:I

    iget-object v1, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->iterator:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v1

    sub-int/2addr v0, v1

    return v0

    .line 60
    :cond_e
    iget v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->endrun:I

    int-to-long v0, v0

    iget-object v2, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->iterator:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public callbackUpdate(Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;)V
    .registers 3

    .line 100
    iget-boolean v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->dead:Z

    if-eqz v0, :cond_a

    .line 101
    iget v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->pos:I

    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->setZero(I)V

    goto :goto_23

    .line 102
    :cond_a
    iget-boolean v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->isLiteral:Z

    if-eqz v0, :cond_14

    .line 103
    iget v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->pos:I

    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->setLiteral(I)V

    goto :goto_23

    .line 104
    :cond_14
    iget-boolean v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->value:Z

    if-eqz v0, :cond_1e

    .line 105
    iget v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->pos:I

    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->setOne(I)V

    goto :goto_23

    .line 107
    :cond_1e
    iget v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->pos:I

    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;->setZero(I)V

    :goto_23
    return-void
.end method

.method public compareTo(Lcom/googlecode/javaewah/symmetric/EWAHPointer;)I
    .registers 3

    .line 112
    iget v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->endrun:I

    iget p1, p1, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->endrun:I

    sub-int/2addr v0, p1

    return v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 12
    check-cast p1, Lcom/googlecode/javaewah/symmetric/EWAHPointer;

    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->compareTo(Lcom/googlecode/javaewah/symmetric/EWAHPointer;)I

    move-result p1

    return p1
.end method

.method public endOfRun()I
    .registers 2

    .line 51
    iget v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->endrun:I

    return v0
.end method

.method public hasNoData()Z
    .registers 2

    .line 93
    iget-boolean v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->dead:Z

    return v0
.end method

.method public parseNextRun()V
    .registers 7

    .line 67
    iget-boolean v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->isLiteral:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->iterator:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    .line 68
    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v0

    if-nez v0, :cond_e

    goto :goto_1c

    .line 83
    :cond_e
    iput-boolean v1, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->isLiteral:Z

    .line 84
    iget v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->endrun:I

    iget-object v1, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->iterator:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->endrun:I

    goto :goto_61

    .line 70
    :cond_1c
    :goto_1c
    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->iterator:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardFirstWords(J)V

    .line 71
    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->iterator:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_49

    .line 72
    iget v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->endrun:I

    iget-object v1, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->iterator:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v1

    long-to-int v1, v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->endrun:I

    const/4 v0, 0x0

    .line 73
    iput-boolean v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->isLiteral:Z

    .line 74
    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->iterator:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningBit()Z

    move-result v0

    iput-boolean v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->value:Z

    goto :goto_61

    .line 75
    :cond_49
    iget-object v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->iterator:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v0

    if-lez v0, :cond_5f

    .line 76
    iput-boolean v1, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->isLiteral:Z

    .line 77
    iget v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->endrun:I

    iget-object v1, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->iterator:Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->endrun:I

    goto :goto_61

    .line 79
    :cond_5f
    iput-boolean v1, p0, Lcom/googlecode/javaewah/symmetric/EWAHPointer;->dead:Z

    :goto_61
    return-void
.end method
