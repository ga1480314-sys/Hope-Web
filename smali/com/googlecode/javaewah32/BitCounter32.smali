###### Class com.googlecode.javaewah32.BitCounter32 (com.googlecode.javaewah32.BitCounter32)
.class public final Lcom/googlecode/javaewah32/BitCounter32;
.super Ljava/lang/Object;
.source "BitCounter32.java"

# interfaces
.implements Lcom/googlecode/javaewah32/BitmapStorage32;


# instance fields
.field private oneBits:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addLiteralWord(I)V
    .registers 3

    .line 35
    iget v0, p0, Lcom/googlecode/javaewah32/BitCounter32;->oneBits:I

    invoke-static {p1}, Ljava/lang/Integer;->bitCount(I)I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lcom/googlecode/javaewah32/BitCounter32;->oneBits:I

    return-void
.end method

.method public addStreamOfEmptyWords(ZI)V
    .registers 3

    if-eqz p1, :cond_9

    .line 61
    iget p1, p0, Lcom/googlecode/javaewah32/BitCounter32;->oneBits:I

    mul-int/lit8 p2, p2, 0x20

    add-int/2addr p1, p2

    iput p1, p0, Lcom/googlecode/javaewah32/BitCounter32;->oneBits:I

    :cond_9
    return-void
.end method

.method public addStreamOfLiteralWords(Lcom/googlecode/javaewah32/Buffer32;II)V
    .registers 6

    move v0, p2

    :goto_1
    add-int v1, p2, p3

    if-ge v0, v1, :cond_f

    .line 48
    invoke-interface {p1, v0}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/googlecode/javaewah32/BitCounter32;->addLiteralWord(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_f
    return-void
.end method

.method public addStreamOfNegatedLiteralWords(Lcom/googlecode/javaewah32/Buffer32;II)V
    .registers 6

    move v0, p2

    :goto_1
    add-int v1, p2, p3

    if-ge v0, v1, :cond_10

    .line 77
    invoke-interface {p1, v0}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v1

    not-int v1, v1

    invoke-virtual {p0, v1}, Lcom/googlecode/javaewah32/BitCounter32;->addLiteralWord(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_10
    return-void
.end method

.method public addWord(I)V
    .registers 3

    .line 25
    iget v0, p0, Lcom/googlecode/javaewah32/BitCounter32;->oneBits:I

    invoke-static {p1}, Ljava/lang/Integer;->bitCount(I)I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lcom/googlecode/javaewah32/BitCounter32;->oneBits:I

    return-void
.end method

.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 83
    iput v0, p0, Lcom/googlecode/javaewah32/BitCounter32;->oneBits:I

    return-void
.end method

.method public getCount()I
    .registers 2

    .line 93
    iget v0, p0, Lcom/googlecode/javaewah32/BitCounter32;->oneBits:I

    return v0
.end method

.method public setSizeInBitsWithinLastWord(I)V
    .registers 2

    return-void
.end method
