###### Class com.googlecode.javaewah.IteratorUtil (com.googlecode.javaewah.IteratorUtil)
.class public final Lcom/googlecode/javaewah/IteratorUtil;
.super Ljava/lang/Object;
.source "IteratorUtil.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cardinality(Lcom/googlecode/javaewah/IteratingRLW;)I
    .registers 7

    const/4 v0, 0x0

    move v1, v0

    .line 81
    :cond_2
    invoke-interface {p0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v2

    if-eqz v2, :cond_11

    .line 82
    invoke-interface {p0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v2

    const-wide/16 v4, 0x40

    mul-long/2addr v2, v4

    long-to-int v2, v2

    add-int/2addr v1, v2

    .line 83
    :cond_11
    invoke-interface {p0}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result v2

    move v3, v0

    :goto_16
    if-ge v3, v2, :cond_24

    .line 85
    invoke-interface {p0, v3}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->bitCount(J)I

    move-result v4

    add-int/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    .line 86
    :cond_24
    invoke-interface {p0}, Lcom/googlecode/javaewah/IteratingRLW;->next()Z

    move-result v2

    if-nez v2, :cond_2

    return v1
.end method

.method public static materialize(Lcom/googlecode/javaewah/IteratingRLW;Lcom/googlecode/javaewah/BitmapStorage;J)J
    .registers 13

    move-wide v0, p2

    .line 117
    :cond_1
    invoke-interface {p0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_1c

    .line 118
    invoke-interface {p0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v2

    cmp-long v6, v2, v0

    if-lez v6, :cond_14

    move-wide v2, v0

    .line 121
    :cond_14
    invoke-interface {p0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v6

    invoke-interface {p1, v6, v2, v3}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    sub-long/2addr v0, v2

    .line 124
    :cond_1c
    invoke-interface {p0}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result v2

    int-to-long v2, v2

    const/4 v6, 0x0

    :goto_22
    int-to-long v7, v6

    cmp-long v7, v7, v2

    if-gez v7, :cond_31

    .line 126
    invoke-interface {p0, v6}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v7

    invoke-interface {p1, v7, v8}, Lcom/googlecode/javaewah/BitmapStorage;->addWord(J)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_22

    :cond_31
    cmp-long v2, v0, v4

    if-lez v2, :cond_3b

    .line 128
    invoke-interface {p0}, Lcom/googlecode/javaewah/IteratingRLW;->next()Z

    move-result v2

    if-nez v2, :cond_1

    :cond_3b
    sub-long/2addr p2, v0

    return-wide p2
.end method

.method public static materialize(Lcom/googlecode/javaewah/IteratingRLW;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 2

    .line 151
    new-instance v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>()V

    .line 152
    invoke-static {p0, v0}, Lcom/googlecode/javaewah/IteratorUtil;->materialize(Lcom/googlecode/javaewah/IteratingRLW;Lcom/googlecode/javaewah/BitmapStorage;)V

    return-object v0
.end method

.method public static materialize(Lcom/googlecode/javaewah/IteratingRLW;Lcom/googlecode/javaewah/BitmapStorage;)V
    .registers 6

    .line 62
    :cond_0
    invoke-interface {p0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_15

    .line 63
    invoke-interface {p0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v0

    invoke-interface {p0}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 65
    :cond_15
    invoke-interface {p0}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result v0

    const/4 v1, 0x0

    :goto_1a
    if-ge v1, v0, :cond_26

    .line 67
    invoke-interface {p0, v1}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v2

    invoke-interface {p1, v2, v3}, Lcom/googlecode/javaewah/BitmapStorage;->addWord(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    .line 68
    :cond_26
    invoke-interface {p0}, Lcom/googlecode/javaewah/IteratingRLW;->next()Z

    move-result v0

    if-nez v0, :cond_0

    return-void
.end method

.method public static varargs toIterators([Lcom/googlecode/javaewah/EWAHCompressedBitmap;)[Lcom/googlecode/javaewah/IteratingRLW;
    .registers 6

    .line 98
    array-length v0, p0

    new-array v1, v0, [Lcom/googlecode/javaewah/IteratingRLW;

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v0, :cond_12

    .line 100
    new-instance v3, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    aget-object v4, p0, v2

    invoke-direct {v3, v4}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_12
    return-object v1
.end method

.method public static toSetBitsIntIterator(Lcom/googlecode/javaewah/IteratingRLW;)Lcom/googlecode/javaewah/IntIterator;
    .registers 2

    .line 23
    new-instance v0, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah/IntIteratorOverIteratingRLW;-><init>(Lcom/googlecode/javaewah/IteratingRLW;)V

    return-object v0
.end method

.method public static toSetBitsIterator(Lcom/googlecode/javaewah/IteratingRLW;)Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/googlecode/javaewah/IteratingRLW;",
            ")",
            "Ljava/util/Iterator<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 31
    new-instance v0, Lcom/googlecode/javaewah/IteratorUtil$1;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah/IteratorUtil$1;-><init>(Lcom/googlecode/javaewah/IteratingRLW;)V

    return-object v0
.end method

###### Class com.googlecode.javaewah.IteratorUtil.AnonymousClass1 (com.googlecode.javaewah.IteratorUtil$1)
.class Lcom/googlecode/javaewah/IteratorUtil$1;
.super Ljava/lang/Object;
.source "IteratorUtil.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/IteratorUtil;->toSetBitsIterator(Lcom/googlecode/javaewah/IteratingRLW;)Ljava/util/Iterator;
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

.field final synthetic val$i:Lcom/googlecode/javaewah/IteratingRLW;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah/IteratingRLW;)V
    .registers 2

    .line 31
    iput-object p1, p0, Lcom/googlecode/javaewah/IteratorUtil$1;->val$i:Lcom/googlecode/javaewah/IteratingRLW;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    invoke-static {p1}, Lcom/googlecode/javaewah/IteratorUtil;->toSetBitsIntIterator(Lcom/googlecode/javaewah/IteratingRLW;)Lcom/googlecode/javaewah/IntIterator;

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/javaewah/IteratorUtil$1;->under:Lcom/googlecode/javaewah/IntIterator;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 34
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratorUtil$1;->under:Lcom/googlecode/javaewah/IntIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public next()Ljava/lang/Integer;
    .registers 2

    .line 39
    iget-object v0, p0, Lcom/googlecode/javaewah/IteratorUtil$1;->under:Lcom/googlecode/javaewah/IntIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IntIterator;->next()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 31
    invoke-virtual {p0}, Lcom/googlecode/javaewah/IteratorUtil$1;->next()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .registers 1

    return-void
.end method
