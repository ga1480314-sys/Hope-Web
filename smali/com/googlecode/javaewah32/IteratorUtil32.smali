###### Class com.googlecode.javaewah32.IteratorUtil32 (com.googlecode.javaewah32.IteratorUtil32)
.class public final Lcom/googlecode/javaewah32/IteratorUtil32;
.super Ljava/lang/Object;
.source "IteratorUtil32.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cardinality(Lcom/googlecode/javaewah32/IteratingRLW32;)I
    .registers 6

    const/4 v0, 0x0

    move v1, v0

    .line 82
    :cond_2
    invoke-interface {p0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v2

    if-eqz v2, :cond_f

    .line 83
    invoke-interface {p0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v2

    mul-int/lit8 v2, v2, 0x20

    add-int/2addr v1, v2

    .line 85
    :cond_f
    invoke-interface {p0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result v2

    move v3, v0

    :goto_14
    if-ge v3, v2, :cond_22

    .line 87
    invoke-interface {p0, v3}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->bitCount(I)I

    move-result v4

    add-int/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 88
    :cond_22
    invoke-interface {p0}, Lcom/googlecode/javaewah32/IteratingRLW32;->next()Z

    move-result v2

    if-nez v2, :cond_2

    return v1
.end method

.method public static materialize(Lcom/googlecode/javaewah32/IteratingRLW32;Lcom/googlecode/javaewah32/BitmapStorage32;I)J
    .registers 9

    move v0, p2

    .line 118
    :cond_1
    invoke-interface {p0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v1

    if-lez v1, :cond_16

    .line 119
    invoke-interface {p0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v1

    if-le v1, v0, :cond_e

    move v1, v0

    .line 122
    :cond_e
    invoke-interface {p0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v2

    invoke-interface {p1, v2, v1}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    sub-int/2addr v0, v1

    .line 125
    :cond_16
    invoke-interface {p0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result v1

    int-to-long v1, v1

    const/4 v3, 0x0

    :goto_1c
    int-to-long v4, v3

    cmp-long v4, v4, v1

    if-gez v4, :cond_2b

    .line 127
    invoke-interface {p0, v3}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v4

    invoke-interface {p1, v4}, Lcom/googlecode/javaewah32/BitmapStorage32;->addWord(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    :cond_2b
    if-lez v0, :cond_33

    .line 129
    invoke-interface {p0}, Lcom/googlecode/javaewah32/IteratingRLW32;->next()Z

    move-result v1

    if-nez v1, :cond_1

    :cond_33
    sub-int/2addr p2, v0

    int-to-long p0, p2

    return-wide p0
.end method

.method public static materialize(Lcom/googlecode/javaewah32/IteratingRLW32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 2

    .line 153
    new-instance v0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>()V

    .line 154
    invoke-static {p0, v0}, Lcom/googlecode/javaewah32/IteratorUtil32;->materialize(Lcom/googlecode/javaewah32/IteratingRLW32;Lcom/googlecode/javaewah32/BitmapStorage32;)V

    return-object v0
.end method

.method public static materialize(Lcom/googlecode/javaewah32/IteratingRLW32;Lcom/googlecode/javaewah32/BitmapStorage32;)V
    .registers 5

    .line 62
    :cond_0
    invoke-interface {p0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v0

    if-lez v0, :cond_11

    .line 63
    invoke-interface {p0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v0

    .line 64
    invoke-interface {p0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v1

    .line 63
    invoke-interface {p1, v0, v1}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 66
    :cond_11
    invoke-interface {p0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result v0

    const/4 v1, 0x0

    :goto_16
    if-ge v1, v0, :cond_22

    .line 68
    invoke-interface {p0, v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v2

    invoke-interface {p1, v2}, Lcom/googlecode/javaewah32/BitmapStorage32;->addWord(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    .line 69
    :cond_22
    invoke-interface {p0}, Lcom/googlecode/javaewah32/IteratingRLW32;->next()Z

    move-result v0

    if-nez v0, :cond_0

    return-void
.end method

.method public static varargs toIterators([Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)[Lcom/googlecode/javaewah32/IteratingRLW32;
    .registers 6

    .line 100
    array-length v0, p0

    new-array v1, v0, [Lcom/googlecode/javaewah32/IteratingRLW32;

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v0, :cond_12

    .line 102
    new-instance v3, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    aget-object v4, p0, v2

    invoke-direct {v3, v4}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_12
    return-object v1
.end method

.method public static toSetBitsIntIterator(Lcom/googlecode/javaewah32/IteratingRLW32;)Lcom/googlecode/javaewah/IntIterator;
    .registers 2

    .line 25
    new-instance v0, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah32/IntIteratorOverIteratingRLW32;-><init>(Lcom/googlecode/javaewah32/IteratingRLW32;)V

    return-object v0
.end method

.method public static toSetBitsIterator(Lcom/googlecode/javaewah32/IteratingRLW32;)Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/googlecode/javaewah32/IteratingRLW32;",
            ")",
            "Ljava/util/Iterator<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 33
    new-instance v0, Lcom/googlecode/javaewah32/IteratorUtil32$1;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah32/IteratorUtil32$1;-><init>(Lcom/googlecode/javaewah32/IteratingRLW32;)V

    return-object v0
.end method

###### Class com.googlecode.javaewah32.IteratorUtil32.AnonymousClass1 (com.googlecode.javaewah32.IteratorUtil32$1)
.class Lcom/googlecode/javaewah32/IteratorUtil32$1;
.super Ljava/lang/Object;
.source "IteratorUtil32.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah32/IteratorUtil32;->toSetBitsIterator(Lcom/googlecode/javaewah32/IteratingRLW32;)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field private final under:Lcom/googlecode/javaewah/IntIterator;

.field final synthetic val$i:Lcom/googlecode/javaewah32/IteratingRLW32;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah32/IteratingRLW32;)V
    .registers 2

    .line 33
    iput-object p1, p0, Lcom/googlecode/javaewah32/IteratorUtil32$1;->val$i:Lcom/googlecode/javaewah32/IteratingRLW32;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    invoke-static {p1}, Lcom/googlecode/javaewah32/IteratorUtil32;->toSetBitsIntIterator(Lcom/googlecode/javaewah32/IteratingRLW32;)Lcom/googlecode/javaewah/IntIterator;

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/javaewah32/IteratorUtil32$1;->under:Lcom/googlecode/javaewah/IntIterator;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 36
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratorUtil32$1;->under:Lcom/googlecode/javaewah/IntIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public next()Ljava/lang/Integer;
    .registers 2

    .line 41
    iget-object v0, p0, Lcom/googlecode/javaewah32/IteratorUtil32$1;->under:Lcom/googlecode/javaewah/IntIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IntIterator;->next()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 33
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/IteratorUtil32$1;->next()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .registers 1

    return-void
.end method
