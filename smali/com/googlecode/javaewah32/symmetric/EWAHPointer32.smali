###### Class com.googlecode.javaewah32.symmetric.EWAHPointer32 (com.googlecode.javaewah32.symmetric.EWAHPointer32)
.class public final Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;
.super Ljava/lang/Object;
.source "EWAHPointer32.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;",
        ">;"
    }
.end annotation


# instance fields
.field private dead:Z

.field private endrun:I

.field private isLiteral:Z

.field public final iterator:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

.field private final pos:I

.field private value:Z


# direct methods
.method public constructor <init>(ILcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;I)V
    .registers 5

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput-boolean v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->dead:Z

    .line 33
    iput p3, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->pos:I

    .line 34
    iput-object p2, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->iterator:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    .line 35
    invoke-virtual {p2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result p3

    if-lez p3, :cond_20

    .line 37
    invoke-virtual {p2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result p3

    add-int/2addr p1, p3

    iput p1, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->endrun:I

    .line 38
    iput-boolean v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->isLiteral:Z

    .line 39
    invoke-virtual {p2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningBit()Z

    move-result p1

    iput-boolean p1, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->value:Z

    goto :goto_35

    .line 40
    :cond_20
    invoke-virtual {p2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result p3

    const/4 v0, 0x1

    if-lez p3, :cond_31

    .line 41
    iput-boolean v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->isLiteral:Z

    .line 43
    invoke-virtual {p2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result p2

    add-int/2addr p1, p2

    iput p1, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->endrun:I

    goto :goto_35

    .line 45
    :cond_31
    iput p1, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->endrun:I

    .line 46
    iput-boolean v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->dead:Z

    :goto_35
    return-void
.end method


# virtual methods
.method public beginOfRun()I
    .registers 3

    .line 61
    iget-boolean v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->isLiteral:Z

    if-eqz v0, :cond_e

    .line 62
    iget v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->endrun:I

    iget-object v1, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->iterator:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    .line 63
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v1

    :goto_c
    sub-int/2addr v0, v1

    return v0

    .line 64
    :cond_e
    iget v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->endrun:I

    iget-object v1, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->iterator:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    goto :goto_c
.end method

.method public callbackUpdate(Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;)V
    .registers 3

    .line 106
    iget-boolean v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->dead:Z

    if-eqz v0, :cond_a

    .line 107
    iget v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->pos:I

    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->setZero(I)V

    goto :goto_23

    .line 108
    :cond_a
    iget-boolean v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->isLiteral:Z

    if-eqz v0, :cond_14

    .line 109
    iget v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->pos:I

    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->setLiteral(I)V

    goto :goto_23

    .line 110
    :cond_14
    iget-boolean v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->value:Z

    if-eqz v0, :cond_1e

    .line 111
    iget v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->pos:I

    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->setOne(I)V

    goto :goto_23

    .line 113
    :cond_1e
    iget v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->pos:I

    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;->setZero(I)V

    :goto_23
    return-void
.end method

.method public compareTo(Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;)I
    .registers 3

    .line 118
    iget v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->endrun:I

    iget p1, p1, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->endrun:I

    sub-int/2addr v0, p1

    return v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 12
    check-cast p1, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;

    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->compareTo(Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;)I

    move-result p1

    return p1
.end method

.method public endOfRun()I
    .registers 2

    .line 54
    iget v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->endrun:I

    return v0
.end method

.method public hasNoData()Z
    .registers 2

    .line 99
    iget-boolean v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->dead:Z

    return v0
.end method

.method public parseNextRun()V
    .registers 4

    .line 71
    iget-boolean v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->isLiteral:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->iterator:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    .line 72
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v0

    if-nez v0, :cond_e

    goto :goto_1c

    .line 89
    :cond_e
    iput-boolean v1, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->isLiteral:Z

    .line 90
    iget v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->endrun:I

    iget-object v1, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->iterator:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->endrun:I

    goto :goto_5c

    .line 74
    :cond_1c
    :goto_1c
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->iterator:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardFirstWords(I)V

    .line 75
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->iterator:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v0

    if-lez v0, :cond_44

    .line 76
    iget v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->endrun:I

    iget-object v1, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->iterator:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    .line 77
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->endrun:I

    const/4 v0, 0x0

    .line 78
    iput-boolean v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->isLiteral:Z

    .line 79
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->iterator:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningBit()Z

    move-result v0

    iput-boolean v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->value:Z

    goto :goto_5c

    .line 80
    :cond_44
    iget-object v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->iterator:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v0

    if-lez v0, :cond_5a

    .line 81
    iput-boolean v1, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->isLiteral:Z

    .line 82
    iget v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->endrun:I

    iget-object v1, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->iterator:Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    .line 83
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->endrun:I

    goto :goto_5c

    .line 85
    :cond_5a
    iput-boolean v1, p0, Lcom/googlecode/javaewah32/symmetric/EWAHPointer32;->dead:Z

    :goto_5c
    return-void
.end method
