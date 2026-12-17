###### Class com.googlecode.javaewah.BitCounter (com.googlecode.javaewah.BitCounter)
.class public final Lcom/googlecode/javaewah/BitCounter;
.super Ljava/lang/Object;
.source "BitCounter.java"

# interfaces
.implements Lcom/googlecode/javaewah/BitmapStorage;


# instance fields
.field private oneBits:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addLiteralWord(J)V
    .registers 4

    .line 34
    iget v0, p0, Lcom/googlecode/javaewah/BitCounter;->oneBits:I

    invoke-static {p1, p2}, Ljava/lang/Long;->bitCount(J)I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lcom/googlecode/javaewah/BitCounter;->oneBits:I

    return-void
.end method

.method public addStreamOfEmptyWords(ZJ)V
    .registers 6

    if-eqz p1, :cond_b

    .line 60
    iget p1, p0, Lcom/googlecode/javaewah/BitCounter;->oneBits:I

    const-wide/16 v0, 0x40

    mul-long/2addr p2, v0

    long-to-int p2, p2

    add-int/2addr p1, p2

    iput p1, p0, Lcom/googlecode/javaewah/BitCounter;->oneBits:I

    :cond_b
    return-void
.end method

.method public addStreamOfLiteralWords(Lcom/googlecode/javaewah/Buffer;II)V
    .registers 7

    move v0, p2

    :goto_1
    add-int v1, p2, p3

    if-ge v0, v1, :cond_f

    .line 47
    invoke-interface {p1, v0}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Lcom/googlecode/javaewah/BitCounter;->addLiteralWord(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_f
    return-void
.end method

.method public addStreamOfNegatedLiteralWords(Lcom/googlecode/javaewah/Buffer;II)V
    .registers 7

    move v0, p2

    :goto_1
    add-int v1, p2, p3

    if-ge v0, v1, :cond_10

    .line 74
    invoke-interface {p1, v0}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v1

    not-long v1, v1

    invoke-virtual {p0, v1, v2}, Lcom/googlecode/javaewah/BitCounter;->addLiteralWord(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_10
    return-void
.end method

.method public addWord(J)V
    .registers 4

    .line 24
    iget v0, p0, Lcom/googlecode/javaewah/BitCounter;->oneBits:I

    invoke-static {p1, p2}, Ljava/lang/Long;->bitCount(J)I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lcom/googlecode/javaewah/BitCounter;->oneBits:I

    return-void
.end method

.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 80
    iput v0, p0, Lcom/googlecode/javaewah/BitCounter;->oneBits:I

    return-void
.end method

.method public getCount()I
    .registers 2

    .line 89
    iget v0, p0, Lcom/googlecode/javaewah/BitCounter;->oneBits:I

    return v0
.end method

.method public setSizeInBitsWithinLastWord(I)V
    .registers 2

    return-void
.end method
