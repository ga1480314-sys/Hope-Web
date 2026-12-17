###### Class com.googlecode.javaewah.EWAHCompressedBitmap (com.googlecode.javaewah.EWAHCompressedBitmap)
.class public final Lcom/googlecode/javaewah/EWAHCompressedBitmap;
.super Ljava/lang/Object;
.source "EWAHCompressedBitmap.java"

# interfaces
.implements Ljava/lang/Cloneable;
.implements Ljava/io/Externalizable;
.implements Ljava/lang/Iterable;
.implements Lcom/googlecode/javaewah/BitmapStorage;
.implements Lcom/googlecode/javaewah/LogicalElement;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Cloneable;",
        "Ljava/io/Externalizable;",
        "Ljava/lang/Iterable<",
        "Ljava/lang/Integer;",
        ">;",
        "Lcom/googlecode/javaewah/BitmapStorage;",
        "Lcom/googlecode/javaewah/LogicalElement<",
        "Lcom/googlecode/javaewah/EWAHCompressedBitmap;",
        ">;"
    }
.end annotation


# static fields
.field public static final ADJUST_CONTAINER_SIZE_WHEN_AGGREGATING:Z = true

.field public static final WORD_IN_BITS:I = 0x40

.field static final serialVersionUID:J = 0x1L


# instance fields
.field final buffer:Lcom/googlecode/javaewah/Buffer;

.field private rlw:Lcom/googlecode/javaewah/RunningLengthWord;

.field private sizeInBits:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 119
    new-instance v0, Lcom/googlecode/javaewah/LongArray;

    invoke-direct {v0}, Lcom/googlecode/javaewah/LongArray;-><init>()V

    invoke-direct {p0, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(Lcom/googlecode/javaewah/Buffer;)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 3

    .line 135
    new-instance v0, Lcom/googlecode/javaewah/LongArray;

    invoke-direct {v0, p1}, Lcom/googlecode/javaewah/LongArray;-><init>(I)V

    invoke-direct {p0, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(Lcom/googlecode/javaewah/Buffer;)V

    return-void
.end method

.method private constructor <init>(Lcom/googlecode/javaewah/Buffer;)V
    .registers 4

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2156
    iput-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    const/4 v0, 0x0

    .line 2161
    iput v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    .line 168
    iput-object p1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    .line 169
    new-instance v1, Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-direct {v1, p1, v0}, Lcom/googlecode/javaewah/RunningLengthWord;-><init>(Lcom/googlecode/javaewah/Buffer;I)V

    iput-object v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .registers 6

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2156
    iput-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    const/4 v0, 0x0

    .line 2161
    iput v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    .line 147
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v1

    .line 148
    invoke-virtual {v1, v0}, Ljava/nio/IntBuffer;->get(I)I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    const/4 v0, 0x1

    .line 149
    invoke-virtual {v1, v0}, Ljava/nio/IntBuffer;->get(I)I

    move-result v2

    mul-int/lit8 v3, v2, 0x2

    add-int/lit8 v3, v3, 0x2

    .line 150
    invoke-virtual {v1, v3}, Ljava/nio/IntBuffer;->get(I)I

    move-result v1

    .line 151
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asLongBuffer()Ljava/nio/LongBuffer;

    move-result-object p1

    .line 152
    invoke-virtual {p1, v0}, Ljava/nio/LongBuffer;->position(I)Ljava/nio/Buffer;

    .line 153
    new-instance v0, Lcom/googlecode/javaewah/LongBufferWrapper;

    invoke-virtual {p1}, Ljava/nio/LongBuffer;->slice()Ljava/nio/LongBuffer;

    move-result-object p1

    invoke-direct {v0, p1, v2}, Lcom/googlecode/javaewah/LongBufferWrapper;-><init>(Ljava/nio/LongBuffer;I)V

    iput-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    .line 154
    new-instance p1, Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-direct {p1, v0, v1}, Lcom/googlecode/javaewah/RunningLengthWord;-><init>(Lcom/googlecode/javaewah/Buffer;I)V

    iput-object p1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    return-void
.end method

.method public constructor <init>(Ljava/nio/LongBuffer;)V
    .registers 3

    .line 164
    new-instance v0, Lcom/googlecode/javaewah/LongBufferWrapper;

    invoke-direct {v0, p1}, Lcom/googlecode/javaewah/LongBufferWrapper;-><init>(Ljava/nio/LongBuffer;)V

    invoke-direct {p0, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(Lcom/googlecode/javaewah/Buffer;)V

    return-void
.end method

.method public static varargs and([Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 7

    .line 1919
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_8

    .line 1920
    aget-object p0, p0, v1

    return-object p0

    .line 1921
    :cond_8
    array-length v0, p0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_15

    .line 1922
    aget-object v0, p0, v1

    aget-object p0, p0, v2

    invoke-virtual {v0, p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->and(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p0

    return-object p0

    .line 1924
    :cond_15
    invoke-static {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->calculateInitialSize([Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I

    move-result v0

    .line 1925
    new-instance v4, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v4, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(I)V

    .line 1926
    new-instance v5, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v5, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(I)V

    .line 1927
    aget-object v0, p0, v1

    aget-object v1, p0, v2

    invoke-virtual {v0, v1, v4}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->andToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V

    .line 1928
    :goto_2a
    array-length v0, p0

    if-ge v3, v0, :cond_3b

    .line 1929
    aget-object v0, p0, v3

    invoke-virtual {v4, v0, v5}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->andToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V

    .line 1930
    invoke-virtual {v5, v4}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->swap(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    .line 1931
    invoke-virtual {v5}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->clear()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2a

    :cond_3b
    return-object v4
.end method

.method public static varargs andCardinality([Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I
    .registers 3

    .line 1946
    array-length v0, p0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    const/4 v0, 0x0

    .line 1947
    aget-object p0, p0, v0

    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->cardinality()I

    move-result p0

    return p0

    .line 1948
    :cond_c
    new-instance v0, Lcom/googlecode/javaewah/BitCounter;

    invoke-direct {v0}, Lcom/googlecode/javaewah/BitCounter;-><init>()V

    .line 1949
    invoke-static {v0, p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->andWithContainer(Lcom/googlecode/javaewah/BitmapStorage;[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    .line 1950
    invoke-virtual {v0}, Lcom/googlecode/javaewah/BitCounter;->getCount()I

    move-result p0

    return p0
.end method

.method public static varargs andWithContainer(Lcom/googlecode/javaewah/BitmapStorage;[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 9

    .line 1872
    array-length v0, p1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_40

    .line 1874
    array-length v0, p1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_11

    .line 1875
    aget-object v0, p1, v2

    aget-object p1, p1, v1

    invoke-virtual {v0, p1, p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->andToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V

    return-void

    .line 1879
    :cond_11
    invoke-static {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->calculateInitialSize([Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I

    move-result v0

    .line 1880
    new-instance v4, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v4, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(I)V

    .line 1881
    new-instance v5, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v5, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(I)V

    .line 1883
    aget-object v0, p1, v2

    aget-object v2, p1, v1

    invoke-virtual {v0, v2, v4}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->andToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V

    .line 1884
    :goto_26
    array-length v0, p1

    sub-int/2addr v0, v1

    if-ge v3, v0, :cond_38

    .line 1885
    aget-object v0, p1, v3

    invoke-virtual {v4, v0, v5}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->andToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V

    .line 1889
    invoke-virtual {v4}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->clear()V

    add-int/lit8 v3, v3, 0x1

    move-object v6, v5

    move-object v5, v4

    move-object v4, v6

    goto :goto_26

    .line 1891
    :cond_38
    array-length v0, p1

    sub-int/2addr v0, v1

    aget-object p1, p1, v0

    invoke-virtual {v4, p1, p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->andToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V

    return-void

    .line 1873
    :cond_40
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Need at least one bitmap"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static varargs bitmapOf([I)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 5

    .line 1964
    new-instance v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>()V

    .line 1965
    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_11

    aget v3, p0, v2

    .line 1966
    invoke-virtual {v0, v3}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->set(I)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_11
    return-object v0
.end method

.method private static varargs calculateInitialSize([Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I
    .registers 5

    .line 1896
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v1, v0, :cond_14

    aget-object v3, p0, v1

    .line 1897
    iget-object v3, v3, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v3}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v3

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_14
    return v2
.end method

.method private distanceInWords(I)I
    .registers 3

    add-int/lit8 p1, p1, 0x40

    .line 1512
    div-int/lit8 p1, p1, 0x40

    iget v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    add-int/lit8 v0, v0, 0x40

    add-int/lit8 v0, v0, -0x1

    div-int/lit8 v0, v0, 0x40

    sub-int/2addr p1, v0

    return p1
.end method

.method private extendAndSet(IZ)V
    .registers 11

    .line 1261
    invoke-direct {p0, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->distanceInWords(I)I

    move-result v0

    add-int/lit8 v1, p1, 0x1

    .line 1262
    iput v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    const/4 v1, 0x0

    if-eqz p2, :cond_89

    const-wide/16 v2, 0x1

    const/4 p2, 0x1

    if-lez v0, :cond_46

    .line 1266
    iget-object v4, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v4}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v4

    if-lez v4, :cond_37

    iget-object v4, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v4}, Lcom/googlecode/javaewah/Buffer;->getLastWord()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-nez v4, :cond_37

    .line 1267
    iget-object v4, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v4}, Lcom/googlecode/javaewah/Buffer;->removeLastWord()V

    .line 1268
    iget-object v4, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v4}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v5

    sub-int/2addr v5, p2

    int-to-long v5, v5

    invoke-virtual {v4, v5, v6}, Lcom/googlecode/javaewah/RunningLengthWord;->setNumberOfLiteralWords(J)V

    .line 1269
    invoke-direct {p0, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->insertEmptyWord(Z)V

    :cond_37
    if-le v0, p2, :cond_3e

    sub-int/2addr v0, p2

    int-to-long v4, v0

    .line 1272
    invoke-direct {p0, v1, v4, v5}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->fastaddStreamOfEmptyWords(ZJ)V

    .line 1274
    :cond_3e
    rem-int/lit8 p1, p1, 0x40

    shl-long p1, v2, p1

    invoke-direct {p0, p1, p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->insertLiteralWord(J)V

    return-void

    .line 1277
    :cond_46
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v0

    if-nez v0, :cond_60

    .line 1278
    iget-object p2, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {p2}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v0

    sub-long/2addr v0, v2

    invoke-virtual {p2, v0, v1}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningLength(J)V

    .line 1279
    rem-int/lit8 p1, p1, 0x40

    shl-long p1, v2, p1

    invoke-direct {p0, p1, p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->insertLiteralWord(J)V

    return-void

    .line 1282
    :cond_60
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    rem-int/lit8 p1, p1, 0x40

    shl-long v1, v2, p1

    invoke-interface {v0, v1, v2}, Lcom/googlecode/javaewah/Buffer;->orLastWord(J)V

    .line 1283
    iget-object p1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {p1}, Lcom/googlecode/javaewah/Buffer;->getLastWord()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long p1, v0, v2

    if-nez p1, :cond_8f

    .line 1284
    iget-object p1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {p1}, Lcom/googlecode/javaewah/Buffer;->removeLastWord()V

    .line 1285
    iget-object p1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {p1}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v0

    sub-int/2addr v0, p2

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Lcom/googlecode/javaewah/RunningLengthWord;->setNumberOfLiteralWords(J)V

    .line 1287
    invoke-direct {p0, p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->insertEmptyWord(Z)V

    goto :goto_8f

    :cond_89
    if-lez v0, :cond_8f

    int-to-long p1, v0

    .line 1291
    invoke-direct {p0, v1, p1, p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->fastaddStreamOfEmptyWords(ZJ)V

    :cond_8f
    :goto_8f
    return-void
.end method

.method private fastaddStreamOfEmptyWords(ZJ)V
    .registers 14

    .line 667
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit()Z

    move-result v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x1

    if-eq v0, p1, :cond_1b

    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/RunningLengthWord;->size()J

    move-result-wide v4

    cmp-long v0, v4, v1

    if-nez v0, :cond_1b

    .line 668
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0, p1}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningBit(Z)V

    goto :goto_42

    .line 669
    :cond_1b
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v0

    if-nez v0, :cond_2b

    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit()Z

    move-result v0

    if-eq v0, p1, :cond_42

    .line 670
    :cond_2b
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0, v1, v2}, Lcom/googlecode/javaewah/Buffer;->push_back(J)V

    .line 671
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget-object v4, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v4}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v4

    sub-int/2addr v4, v3

    iput v4, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    if-eqz p1, :cond_42

    .line 673
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0, v3}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningBit(Z)V

    .line 676
    :cond_42
    :goto_42
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v4

    const-wide v6, 0xffffffffL

    sub-long v8, v6, v4

    cmp-long v0, p2, v8

    if-gez v0, :cond_54

    move-wide v8, p2

    .line 680
    :cond_54
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    add-long/2addr v4, v8

    invoke-virtual {v0, v4, v5}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningLength(J)V

    sub-long/2addr p2, v8

    :goto_5b
    cmp-long v0, p2, v6

    if-ltz v0, :cond_7d

    .line 684
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0, v1, v2}, Lcom/googlecode/javaewah/Buffer;->push_back(J)V

    .line 685
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget-object v4, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v4}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v4

    sub-int/2addr v4, v3

    iput v4, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    if-eqz p1, :cond_76

    .line 687
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0, v3}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningBit(Z)V

    .line 688
    :cond_76
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0, v6, v7}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningLength(J)V

    sub-long/2addr p2, v6

    goto :goto_5b

    :cond_7d
    cmp-long v0, p2, v1

    if-lez v0, :cond_9d

    .line 692
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0, v1, v2}, Lcom/googlecode/javaewah/Buffer;->push_back(J)V

    .line 693
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget-object v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v1}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v1

    sub-int/2addr v1, v3

    iput v1, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    if-eqz p1, :cond_98

    .line 695
    iget-object p1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {p1, v3}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningBit(Z)V

    .line 696
    :cond_98
    iget-object p1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {p1, p2, p3}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningLength(J)V

    :cond_9d
    return-void
.end method

.method private getReverseEWAHIterator()Lcom/googlecode/javaewah/ReverseEWAHIterator;
    .registers 3

    .line 721
    new-instance v0, Lcom/googlecode/javaewah/ReverseEWAHIterator;

    iget-object v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah/ReverseEWAHIterator;-><init>(Lcom/googlecode/javaewah/Buffer;)V

    return-object v0
.end method

.method private insertEmptyWord(Z)V
    .registers 12

    .line 243
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_b

    move v0, v1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    .line 244
    :goto_c
    iget-object v2, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v2}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    if-eqz v0, :cond_1f

    cmp-long v6, v2, v4

    if-nez v6, :cond_1f

    .line 246
    iget-object v6, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v6, p1}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningBit(Z)V

    :cond_1f
    const-wide/16 v6, 0x1

    if-eqz v0, :cond_3b

    .line 248
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit()Z

    move-result v0

    if-ne v0, p1, :cond_3b

    const-wide v8, 0xffffffffL

    cmp-long v0, v2, v8

    if-gez v0, :cond_3b

    .line 250
    iget-object p1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    add-long/2addr v2, v6

    invoke-virtual {p1, v2, v3}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningLength(J)V

    return-void

    .line 253
    :cond_3b
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0, v4, v5}, Lcom/googlecode/javaewah/Buffer;->push_back(J)V

    .line 254
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget-object v2, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v2}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v2

    sub-int/2addr v2, v1

    iput v2, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    .line 255
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0, p1}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningBit(Z)V

    .line 256
    iget-object p1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {p1, v6, v7}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningLength(J)V

    return-void
.end method

.method private insertLiteralWord(J)V
    .registers 7

    .line 277
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v0

    const v1, 0x7fffffff

    if-lt v0, v1, :cond_2b

    .line 279
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    const-wide/16 v1, 0x0

    invoke-interface {v0, v1, v2}, Lcom/googlecode/javaewah/Buffer;->push_back(J)V

    .line 280
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget-object v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v1}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    .line 281
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    const-wide/16 v1, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/googlecode/javaewah/RunningLengthWord;->setNumberOfLiteralWords(J)V

    .line 282
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0, p1, p2}, Lcom/googlecode/javaewah/Buffer;->push_back(J)V

    goto :goto_38

    .line 284
    :cond_2b
    iget-object v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    add-int/lit8 v0, v0, 0x1

    int-to-long v2, v0

    invoke-virtual {v1, v2, v3}, Lcom/googlecode/javaewah/RunningLengthWord;->setNumberOfLiteralWords(J)V

    .line 285
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0, p1, p2}, Lcom/googlecode/javaewah/Buffer;->push_back(J)V

    :goto_38
    return-void
.end method

.method private locateAndSet(IZ)V
    .registers 19

    move-object/from16 v10, p0

    .line 1304
    iget-object v0, v10, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v0

    const/4 v1, 0x0

    move v3, v1

    move v4, v3

    :goto_b
    if-ge v4, v0, :cond_54

    .line 1306
    iget-object v1, v10, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-static {v1, v4}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength(Lcom/googlecode/javaewah/Buffer;I)J

    move-result-wide v5

    .line 1307
    iget-object v1, v10, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-static {v1, v4}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit(Lcom/googlecode/javaewah/Buffer;I)Z

    move-result v7

    .line 1308
    iget-object v1, v10, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-static {v1, v4}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords(Lcom/googlecode/javaewah/Buffer;I)I

    move-result v1

    int-to-long v8, v1

    const-wide/16 v1, 0x40

    mul-long v11, v5, v1

    move/from16 v13, p1

    int-to-long v14, v13

    int-to-long v1, v3

    add-long/2addr v1, v11

    cmp-long v1, v14, v1

    if-gez v1, :cond_37

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p1

    .line 1311
    invoke-direct/range {v0 .. v9}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->setInRunningLength(ZIIIJZJ)V

    return-void

    :cond_37
    long-to-int v1, v11

    add-int/2addr v3, v1

    const-wide/16 v1, 0x40

    mul-long/2addr v1, v8

    int-to-long v11, v3

    add-long/2addr v11, v1

    cmp-long v11, v14, v11

    if-gez v11, :cond_4c

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p1

    .line 1317
    invoke-direct/range {v0 .. v9}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->setInLiteralWords(ZIIIJZJ)V

    return-void

    :cond_4c
    long-to-int v1, v1

    add-int/2addr v3, v1

    const-wide/16 v1, 0x1

    add-long/2addr v8, v1

    long-to-int v1, v8

    add-int/2addr v4, v1

    goto :goto_b

    :cond_54
    return-void
.end method

.method static varargs maxSizeInBits([Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I
    .registers 5

    .line 1559
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v1, v0, :cond_12

    aget-object v3, p0, v1

    .line 1560
    invoke-virtual {v3}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_12
    return v2
.end method

.method private mergeLiteralWordInCurrentRunningLength(ZZJI)Z
    .registers 6

    if-eq p1, p2, :cond_8

    const-wide/16 p1, 0x0

    cmp-long p1, p3, p1

    if-nez p1, :cond_c

    :cond_8
    const/4 p1, 0x1

    if-ne p5, p1, :cond_c

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    :goto_d
    return p1
.end method

.method private mergeLiteralWordInNextRunningLength(ZJII)Z
    .registers 10

    int-to-long v0, p4

    add-long/2addr v0, p2

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    long-to-int p4, v0

    int-to-long v0, p5

    cmp-long p2, p2, v0

    const/4 p3, 0x0

    if-nez p2, :cond_29

    .line 1399
    iget-object p2, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {p2}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result p2

    if-ge p4, p2, :cond_29

    .line 1400
    iget-object p2, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-static {p2, p4}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength(Lcom/googlecode/javaewah/Buffer;I)J

    move-result-wide v0

    .line 1401
    iget-object p2, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-static {p2, p4}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit(Lcom/googlecode/javaewah/Buffer;I)Z

    move-result p2

    if-eq p1, p2, :cond_28

    const-wide/16 p1, 0x0

    cmp-long p1, v0, p1

    if-nez p1, :cond_29

    :cond_28
    const/4 p3, 0x1

    :cond_29
    return p3
.end method

.method public static varargs or([Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 7

    .line 2024
    array-length v0, p0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    const/4 v0, 0x0

    .line 2025
    aget-object p0, p0, v0

    return-object p0

    .line 2027
    :cond_8
    invoke-static {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->calculateInitialSize([Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I

    move-result v0

    .line 2028
    new-instance v1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    int-to-double v2, v0

    const-wide/high16 v4, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v2, v4

    double-to-int v0, v2

    invoke-direct {v1, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(I)V

    .line 2029
    invoke-static {v1, p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->orWithContainer(Lcom/googlecode/javaewah/BitmapStorage;[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-object v1
.end method

.method public static varargs orCardinality([Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I
    .registers 3

    .line 2069
    array-length v0, p0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    const/4 v0, 0x0

    .line 2070
    aget-object p0, p0, v0

    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->cardinality()I

    move-result p0

    return p0

    .line 2071
    :cond_c
    new-instance v0, Lcom/googlecode/javaewah/BitCounter;

    invoke-direct {v0}, Lcom/googlecode/javaewah/BitCounter;-><init>()V

    .line 2072
    invoke-static {v0, p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->orWithContainer(Lcom/googlecode/javaewah/BitmapStorage;[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    .line 2073
    invoke-virtual {v0}, Lcom/googlecode/javaewah/BitCounter;->getCount()I

    move-result p0

    return p0
.end method

.method public static varargs orWithContainer(Lcom/googlecode/javaewah/BitmapStorage;[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 4

    .line 1981
    array-length v0, p1

    const/4 v1, 0x2

    if-lt v0, v1, :cond_8

    .line 1986
    invoke-static {p0, p1}, Lcom/googlecode/javaewah/FastAggregation;->orToContainer(Lcom/googlecode/javaewah/BitmapStorage;[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-void

    .line 1982
    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "You should provide at least two bitmaps, provided "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private set(IZ)Z
    .registers 4

    const v0, 0x7fffffbf

    if-gt p1, v0, :cond_14

    if-ltz p1, :cond_14

    .line 1246
    iget v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    if-ge p1, v0, :cond_f

    .line 1247
    invoke-direct {p0, p1, p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->locateAndSet(IZ)V

    goto :goto_12

    .line 1249
    :cond_f
    invoke-direct {p0, p1, p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->extendAndSet(IZ)V

    :goto_12
    const/4 p1, 0x1

    return p1

    .line 1242
    :cond_14
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    const-string p2, "Position should be between 0 and 2147483583"

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private setInLiteralWords(ZIIIJZJ)V
    .registers 29

    move-object/from16 v7, p0

    move/from16 v8, p4

    sub-int v0, p2, p3

    .line 1348
    div-int/lit8 v0, v0, 0x40

    const/4 v9, 0x1

    add-int/lit8 v10, v0, 0x1

    .line 1349
    rem-int/lit8 v0, p2, 0x40

    const-wide/16 v11, 0x1

    shl-long v0, v11, v0

    if-eqz p1, :cond_1b

    .line 1351
    iget-object v2, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    add-int v3, v8, v10

    invoke-interface {v2, v3, v0, v1}, Lcom/googlecode/javaewah/Buffer;->orWord(IJ)V

    goto :goto_23

    .line 1353
    :cond_1b
    iget-object v2, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    add-int v3, v8, v10

    not-long v0, v0

    invoke-interface {v2, v3, v0, v1}, Lcom/googlecode/javaewah/Buffer;->andWord(IJ)V

    :goto_23
    if-eqz p1, :cond_28

    const-wide/16 v0, -0x1

    goto :goto_2a

    :cond_28
    const-wide/16 v0, 0x0

    .line 1356
    :goto_2a
    iget-object v2, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    add-int v13, v8, v10

    invoke-interface {v2, v13}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v2

    cmp-long v0, v2, v0

    if-nez v0, :cond_115

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p7

    move-wide/from16 v3, p5

    move v5, v10

    .line 1357
    invoke-direct/range {v0 .. v5}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->mergeLiteralWordInCurrentRunningLength(ZZJI)Z

    move-result v6

    move-wide/from16 v2, p8

    move/from16 v4, p4

    .line 1358
    invoke-direct/range {v0 .. v5}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->mergeLiteralWordInNextRunningLength(ZJII)Z

    move-result v0

    const/4 v14, 0x2

    if-eqz v6, :cond_80

    if-eqz v0, :cond_80

    .line 1360
    iget-object v0, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    add-int/lit8 v9, v8, 0x2

    invoke-static {v0, v9}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength(Lcom/googlecode/javaewah/Buffer;I)J

    move-result-wide v0

    .line 1361
    iget-object v2, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-static {v2, v9}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords(Lcom/googlecode/javaewah/Buffer;I)I

    move-result v2

    int-to-long v5, v2

    .line 1362
    iget-object v2, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v2, v8, v14}, Lcom/googlecode/javaewah/Buffer;->collapse(II)V

    add-long v2, p5, v11

    add-long v3, v2, v0

    move-object/from16 v0, p0

    move/from16 v1, p4

    move/from16 v2, p1

    .line 1363
    invoke-direct/range {v0 .. v6}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->setRLWInfo(IZJJ)V

    .line 1364
    iget-object v0, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v0, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    if-lt v0, v9, :cond_115

    .line 1365
    iget-object v0, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v1, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    sub-int/2addr v1, v14

    iput v1, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    goto/16 :goto_115

    :cond_80
    if-eqz v6, :cond_a7

    .line 1368
    iget-object v0, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    add-int/lit8 v1, v8, 0x1

    invoke-interface {v0, v1, v9}, Lcom/googlecode/javaewah/Buffer;->collapse(II)V

    add-long v3, p5, v11

    sub-long v5, p8, v11

    move-object/from16 v0, p0

    move/from16 v1, p4

    move/from16 v2, p1

    .line 1369
    invoke-direct/range {v0 .. v6}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->setRLWInfo(IZJJ)V

    .line 1370
    iget-object v0, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v0, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    add-int/lit8 v1, v8, 0x2

    if-lt v0, v1, :cond_115

    .line 1371
    iget-object v0, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v1, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    sub-int/2addr v1, v9

    iput v1, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    goto/16 :goto_115

    :cond_a7
    if-eqz v0, :cond_ed

    int-to-long v0, v8

    add-long v0, v0, p8

    add-long/2addr v0, v11

    long-to-int v14, v0

    .line 1375
    iget-object v0, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-static {v0, v14}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength(Lcom/googlecode/javaewah/Buffer;I)J

    move-result-wide v15

    .line 1376
    iget-object v0, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-static {v0, v14}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords(Lcom/googlecode/javaewah/Buffer;I)I

    move-result v0

    int-to-long v5, v0

    .line 1377
    iget-object v0, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0, v13, v9}, Lcom/googlecode/javaewah/Buffer;->collapse(II)V

    sub-long v17, p8, v11

    move-object/from16 v0, p0

    move/from16 v1, p4

    move/from16 v2, p7

    move-wide/from16 v3, p5

    move-wide v8, v5

    move-wide/from16 v5, v17

    .line 1378
    invoke-direct/range {v0 .. v6}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->setRLWInfo(IZJJ)V

    add-long v3, v15, v11

    move v1, v13

    move/from16 v2, p1

    move-wide v5, v8

    .line 1379
    invoke-direct/range {v0 .. v6}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->setRLWInfo(IZJJ)V

    .line 1380
    iget-object v0, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v0, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    if-lt v0, v14, :cond_115

    .line 1381
    iget-object v0, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v1, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    int-to-long v1, v1

    add-long v3, p8, v11

    int-to-long v5, v10

    sub-long/2addr v3, v5

    sub-long/2addr v1, v3

    long-to-int v1, v1

    iput v1, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    goto :goto_115

    :cond_ed
    add-int/lit8 v0, v10, -0x1

    int-to-long v5, v0

    move-object/from16 v0, p0

    move/from16 v1, p4

    move/from16 v2, p7

    move-wide/from16 v3, p5

    .line 1384
    invoke-direct/range {v0 .. v6}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->setRLWInfo(IZJJ)V

    const-wide/16 v3, 0x1

    int-to-long v0, v10

    sub-long v5, p8, v0

    move-object/from16 v0, p0

    move v1, v13

    move/from16 v2, p1

    .line 1385
    invoke-direct/range {v0 .. v6}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->setRLWInfo(IZJJ)V

    .line 1386
    iget-object v0, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v0, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    if-ne v0, v8, :cond_115

    .line 1387
    iget-object v0, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v1, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    add-int/2addr v1, v10

    iput v1, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    :cond_115
    :goto_115
    return-void
.end method

.method private setInRunningLength(ZIIIJZJ)V
    .registers 25

    move-object v7, p0

    move/from16 v0, p1

    move/from16 v8, p4

    move/from16 v9, p7

    if-eq v0, v9, :cond_6f

    sub-int v1, p2, p3

    .line 1327
    div-int/lit8 v1, v1, 0x40

    const/4 v2, 0x1

    add-int/2addr v1, v2

    int-to-long v10, v1

    cmp-long v3, v10, p5

    const/4 v12, 0x2

    if-nez v3, :cond_17

    move v3, v2

    goto :goto_18

    :cond_17
    move v3, v12

    .line 1329
    :goto_18
    iget-object v4, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    add-int/lit8 v5, v8, 0x1

    invoke-interface {v4, v5, v3}, Lcom/googlecode/javaewah/Buffer;->expand(II)V

    .line 1330
    rem-int/lit8 v4, p2, 0x40

    const-wide/16 v13, 0x1

    move v6, v3

    shl-long v2, v13, v4

    .line 1331
    iget-object v4, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    if-eqz v0, :cond_2b

    goto :goto_2c

    :cond_2b
    not-long v2, v2

    :goto_2c
    invoke-interface {v4, v5, v2, v3}, Lcom/googlecode/javaewah/Buffer;->setWord(IJ)V

    .line 1332
    iget-object v0, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v0, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    if-lt v0, v5, :cond_3c

    .line 1333
    iget-object v0, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v2, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    add-int/2addr v2, v6

    iput v2, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    :cond_3c
    move v2, v6

    const/4 v0, 0x1

    if-ne v2, v0, :cond_4d

    sub-long v3, p5, v13

    add-long v5, p8, v13

    move-object v0, p0

    move/from16 v1, p4

    move/from16 v2, p7

    .line 1336
    invoke-direct/range {v0 .. v6}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->setRLWInfo(IZJJ)V

    goto :goto_6f

    :cond_4d
    sub-int/2addr v1, v0

    int-to-long v3, v1

    const-wide/16 v5, 0x1

    move-object v0, p0

    move/from16 v1, p4

    move/from16 v2, p7

    .line 1338
    invoke-direct/range {v0 .. v6}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->setRLWInfo(IZJJ)V

    add-int/lit8 v1, v8, 0x2

    sub-long v3, p5, v10

    move-wide/from16 v5, p8

    .line 1339
    invoke-direct/range {v0 .. v6}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->setRLWInfo(IZJJ)V

    .line 1340
    iget-object v0, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v0, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    if-ne v0, v8, :cond_6f

    .line 1341
    iget-object v0, v7, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v1, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    add-int/2addr v1, v12

    iput v1, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    :cond_6f
    :goto_6f
    return-void
.end method

.method private setRLWInfo(IZJJ)V
    .registers 8

    .line 1408
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-static {v0, p1, p2}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningBit(Lcom/googlecode/javaewah/Buffer;IZ)V

    .line 1409
    iget-object p2, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-static {p2, p1, p3, p4}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningLength(Lcom/googlecode/javaewah/Buffer;IJ)V

    .line 1410
    iget-object p2, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-static {p2, p1, p5, p6}, Lcom/googlecode/javaewah/RunningLengthWord;->setNumberOfLiteralWords(Lcom/googlecode/javaewah/Buffer;IJ)V

    return-void
.end method

.method public static varargs threshold(I[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 3

    .line 1552
    new-instance v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>()V

    .line 1553
    invoke-static {v0, p0, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->thresholdWithContainer(Lcom/googlecode/javaewah/BitmapStorage;I[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-object v0
.end method

.method public static varargs thresholdWithContainer(Lcom/googlecode/javaewah/BitmapStorage;I[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 5

    .line 1578
    new-instance v0, Lcom/googlecode/javaewah/symmetric/RunningBitmapMerge;

    invoke-direct {v0}, Lcom/googlecode/javaewah/symmetric/RunningBitmapMerge;-><init>()V

    new-instance v1, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;

    invoke-direct {v1, p1}, Lcom/googlecode/javaewah/symmetric/ThresholdFuncBitmap;-><init>(I)V

    invoke-virtual {v0, v1, p0, p2}, Lcom/googlecode/javaewah/symmetric/RunningBitmapMerge;->symmetric(Lcom/googlecode/javaewah/symmetric/UpdateableBitmapFunction;Lcom/googlecode/javaewah/BitmapStorage;[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-void
.end method

.method public static varargs xor([Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 5

    .line 2048
    array-length v0, p0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    const/4 v0, 0x0

    .line 2049
    aget-object p0, p0, v0

    return-object p0

    .line 2051
    :cond_8
    invoke-static {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->calculateInitialSize([Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I

    move-result v0

    int-to-double v0, v0

    const-wide/high16 v2, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v0, v2

    double-to-int v0, v0

    .line 2054
    new-instance v1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v1, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(I)V

    .line 2055
    invoke-static {v1, p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->xorWithContainer(Lcom/googlecode/javaewah/BitmapStorage;[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-object v1
.end method

.method public static varargs xorWithContainer(Lcom/googlecode/javaewah/BitmapStorage;[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 4

    .line 2000
    array-length v0, p1

    const/4 v1, 0x2

    if-lt v0, v1, :cond_8

    .line 2005
    invoke-static {p0, p1}, Lcom/googlecode/javaewah/FastAggregation;->xorToContainer(Lcom/googlecode/javaewah/BitmapStorage;[Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-void

    .line 2001
    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "You should provide at least two bitmaps, provided "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public add(J)V
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 178
    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->addWord(J)V

    return-void
.end method

.method public add(JI)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 189
    invoke-virtual {p0, p1, p2, p3}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->addWord(JI)V

    return-void
.end method

.method public addLiteralWord(J)V
    .registers 4

    .line 267
    iget v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    add-int/lit8 v0, v0, 0x40

    iput v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    .line 268
    invoke-direct {p0, p1, p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->insertLiteralWord(J)V

    return-void
.end method

.method public addStreamOfEmptyWords(ZJ)V
    .registers 7

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-nez v0, :cond_7

    return-void

    .line 331
    :cond_7
    iget v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    const-wide/16 v1, 0x40

    mul-long/2addr v1, p2

    long-to-int v1, v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    .line 332
    invoke-direct {p0, p1, p2, p3}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->fastaddStreamOfEmptyWords(ZJ)V

    return-void
.end method

.method public addStreamOfLiteralWords(Lcom/googlecode/javaewah/Buffer;II)V
    .registers 9

    :cond_0
    :goto_0
    if-lez p3, :cond_39

    .line 303
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v0

    const v1, 0x7fffffff

    sub-int/2addr v1, v0

    if-ge p3, v1, :cond_f

    move v1, p3

    .line 307
    :cond_f
    iget-object v2, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    add-int/2addr v0, v1

    int-to-long v3, v0

    invoke-virtual {v2, v3, v4}, Lcom/googlecode/javaewah/RunningLengthWord;->setNumberOfLiteralWords(J)V

    sub-int/2addr p3, v1

    .line 309
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0, p1, p2, v1}, Lcom/googlecode/javaewah/Buffer;->push_back(Lcom/googlecode/javaewah/Buffer;II)V

    .line 310
    iget v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    mul-int/lit8 v1, v1, 0x40

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    if-lez p3, :cond_0

    .line 312
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    const-wide/16 v1, 0x0

    invoke-interface {v0, v1, v2}, Lcom/googlecode/javaewah/Buffer;->push_back(J)V

    .line 313
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget-object v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v1}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    goto :goto_0

    :cond_39
    return-void
.end method

.method public addStreamOfNegatedLiteralWords(Lcom/googlecode/javaewah/Buffer;II)V
    .registers 9

    :cond_0
    :goto_0
    if-lez p3, :cond_39

    .line 349
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v0

    const v1, 0x7fffffff

    sub-int/2addr v1, v0

    if-ge p3, v1, :cond_f

    move v1, p3

    .line 354
    :cond_f
    iget-object v2, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    add-int/2addr v0, v1

    int-to-long v3, v0

    invoke-virtual {v2, v3, v4}, Lcom/googlecode/javaewah/RunningLengthWord;->setNumberOfLiteralWords(J)V

    sub-int/2addr p3, v1

    .line 356
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0, p1, p2, v1}, Lcom/googlecode/javaewah/Buffer;->negative_push_back(Lcom/googlecode/javaewah/Buffer;II)V

    .line 357
    iget v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    mul-int/lit8 v1, v1, 0x40

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    if-lez p3, :cond_0

    .line 359
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    const-wide/16 v1, 0x0

    invoke-interface {v0, v1, v2}, Lcom/googlecode/javaewah/Buffer;->push_back(J)V

    .line 360
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget-object v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v1}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    goto :goto_0

    :cond_39
    return-void
.end method

.method public addWord(J)V
    .registers 4

    const/16 v0, 0x40

    .line 213
    invoke-virtual {p0, p1, p2, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->addWord(JI)V

    return-void
.end method

.method public addWord(JI)V
    .registers 6

    .line 227
    iget v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    add-int/2addr v0, p3

    iput v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    const-wide/16 v0, 0x0

    cmp-long p3, p1, v0

    if-nez p3, :cond_10

    const/4 p1, 0x0

    .line 229
    invoke-direct {p0, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->insertEmptyWord(Z)V

    goto :goto_1e

    :cond_10
    const-wide/16 v0, -0x1

    cmp-long p3, p1, v0

    if-nez p3, :cond_1b

    const/4 p1, 0x1

    .line 231
    invoke-direct {p0, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->insertEmptyWord(Z)V

    goto :goto_1e

    .line 233
    :cond_1b
    invoke-direct {p0, p1, p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->insertLiteralWord(J)V

    :goto_1e
    return-void
.end method

.method public and(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 4

    .line 383
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v0

    iget-object v1, p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v1}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v1

    if-le v0, v1, :cond_15

    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v0

    goto :goto_1b

    .line 384
    :cond_15
    iget-object v0, p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v0

    .line 385
    :goto_1b
    new-instance v1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v1, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(I)V

    .line 386
    invoke-virtual {p0, p1, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->andToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V

    return-object v1
.end method

.method public bridge synthetic and(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 112
    check-cast p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->and(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    return-object p1
.end method

.method public andCardinality(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I
    .registers 3

    .line 453
    new-instance v0, Lcom/googlecode/javaewah/BitCounter;

    invoke-direct {v0}, Lcom/googlecode/javaewah/BitCounter;-><init>()V

    .line 454
    invoke-virtual {p0, p1, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->andToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V

    .line 455
    invoke-virtual {v0}, Lcom/googlecode/javaewah/BitCounter;->getCount()I

    move-result p1

    return p1
.end method

.method public andNot(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 4

    .line 475
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v0

    iget-object v1, p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v1}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v1

    if-le v0, v1, :cond_11

    .line 476
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    goto :goto_13

    :cond_11
    iget-object v0, p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    :goto_13
    invoke-interface {v0}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v0

    .line 477
    new-instance v1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v1, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(I)V

    .line 478
    invoke-virtual {p0, p1, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->andNotToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V

    return-object v1
.end method

.method public bridge synthetic andNot(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 112
    check-cast p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->andNot(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    return-object p1
.end method

.method public andNotCardinality(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I
    .registers 3

    .line 553
    new-instance v0, Lcom/googlecode/javaewah/BitCounter;

    invoke-direct {v0}, Lcom/googlecode/javaewah/BitCounter;-><init>()V

    .line 554
    invoke-virtual {p0, p1, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->andNotToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V

    .line 555
    invoke-virtual {v0}, Lcom/googlecode/javaewah/BitCounter;->getCount()I

    move-result p1

    return p1
.end method

.method public andNotToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V
    .registers 16

    .line 500
    invoke-interface {p2}, Lcom/googlecode/javaewah/BitmapStorage;->clear()V

    .line 501
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v0

    .line 502
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v1

    .line 503
    new-instance v2, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-direct {v2, v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/EWAHIterator;)V

    .line 504
    new-instance v0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/EWAHIterator;)V

    .line 505
    :cond_15
    :goto_15
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v1, :cond_c2

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v7

    cmp-long v1, v7, v5

    if-lez v1, :cond_c2

    .line 506
    :goto_29
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v7

    cmp-long v1, v7, v5

    if-gtz v1, :cond_62

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v7

    cmp-long v1, v7, v5

    if-lez v1, :cond_3a

    goto :goto_62

    .line 524
    :cond_3a
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v1

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-lez v1, :cond_15

    :goto_48
    if-ge v4, v1, :cond_5a

    .line 527
    invoke-virtual {v2, v4}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getLiteralWordAt(I)J

    move-result-wide v5

    invoke-virtual {v0, v4}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getLiteralWordAt(I)J

    move-result-wide v7

    not-long v7, v7

    and-long/2addr v5, v7

    invoke-interface {p2, v5, v6}, Lcom/googlecode/javaewah/BitmapStorage;->addWord(J)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_48

    :cond_5a
    int-to-long v3, v1

    .line 528
    invoke-virtual {v2, v3, v4}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardLiteralWords(J)V

    .line 529
    invoke-virtual {v0, v3, v4}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardLiteralWords(J)V

    goto :goto_15

    .line 507
    :cond_62
    :goto_62
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v7

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v9

    cmp-long v1, v7, v9

    if-gez v1, :cond_70

    move v1, v3

    goto :goto_71

    :cond_70
    move v1, v4

    :goto_71
    if-eqz v1, :cond_75

    move-object v7, v2

    goto :goto_76

    :cond_75
    move-object v7, v0

    :goto_76
    if-eqz v1, :cond_7a

    move-object v8, v0

    goto :goto_7b

    :cond_7a
    move-object v8, v2

    .line 510
    :goto_7b
    invoke-virtual {v8}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningBit()Z

    move-result v9

    if-eqz v9, :cond_83

    if-nez v1, :cond_8b

    .line 511
    :cond_83
    invoke-virtual {v8}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningBit()Z

    move-result v9

    if-nez v9, :cond_9a

    if-nez v1, :cond_9a

    .line 512
    :cond_8b
    invoke-virtual {v8}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v9

    invoke-interface {p2, v4, v9, v10}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 513
    invoke-virtual {v8}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v9

    invoke-virtual {v7, v9, v10}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardFirstWords(J)V

    goto :goto_bd

    :cond_9a
    if-eqz v1, :cond_ad

    .line 515
    invoke-virtual {v8}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v9

    invoke-virtual {v7, p2, v9, v10}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discharge(Lcom/googlecode/javaewah/BitmapStorage;J)J

    move-result-wide v9

    .line 517
    invoke-virtual {v8}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v11

    sub-long/2addr v11, v9

    invoke-interface {p2, v4, v11, v12}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    goto :goto_bd

    .line 519
    :cond_ad
    invoke-virtual {v8}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v9

    invoke-virtual {v7, p2, v9, v10}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->dischargeNegated(Lcom/googlecode/javaewah/BitmapStorage;J)J

    move-result-wide v9

    .line 520
    invoke-virtual {v8}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v11

    sub-long/2addr v11, v9

    invoke-interface {p2, v3, v11, v12}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 522
    :goto_bd
    invoke-virtual {v8}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardRunningWords()V

    goto/16 :goto_29

    .line 532
    :cond_c2
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v7

    cmp-long v1, v7, v5

    if-lez v1, :cond_cb

    goto :goto_cc

    :cond_cb
    move v3, v4

    :goto_cc
    if-eqz v3, :cond_cf

    goto :goto_d0

    :cond_cf
    move-object v2, v0

    :goto_d0
    if-eqz v3, :cond_d5

    .line 535
    invoke-virtual {v2, p2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discharge(Lcom/googlecode/javaewah/BitmapStorage;)V

    .line 537
    :cond_d5
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result v0

    .line 538
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result p1

    .line 537
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-interface {p2, p1}, Lcom/googlecode/javaewah/BitmapStorage;->setSizeInBitsWithinLastWord(I)V

    return-void
.end method

.method public andToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V
    .registers 14

    .line 406
    invoke-interface {p2}, Lcom/googlecode/javaewah/BitmapStorage;->clear()V

    .line 407
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v0

    .line 408
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v1

    .line 409
    new-instance v2, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-direct {v2, v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/EWAHIterator;)V

    .line 410
    new-instance v0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/EWAHIterator;)V

    .line 411
    :cond_15
    :goto_15
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_a2

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v3

    cmp-long v1, v3, v5

    if-lez v1, :cond_a2

    .line 412
    :goto_27
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v3

    cmp-long v1, v3, v5

    const/4 v3, 0x0

    if-gtz v1, :cond_60

    .line 413
    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v7

    cmp-long v1, v7, v5

    if-lez v1, :cond_39

    goto :goto_60

    .line 426
    :cond_39
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v1

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-lez v1, :cond_15

    :goto_47
    if-ge v3, v1, :cond_58

    .line 429
    invoke-virtual {v2, v3}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getLiteralWordAt(I)J

    move-result-wide v4

    invoke-virtual {v0, v3}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getLiteralWordAt(I)J

    move-result-wide v6

    and-long/2addr v4, v6

    invoke-interface {p2, v4, v5}, Lcom/googlecode/javaewah/BitmapStorage;->addWord(J)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_47

    :cond_58
    int-to-long v3, v1

    .line 431
    invoke-virtual {v2, v3, v4}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardLiteralWords(J)V

    .line 432
    invoke-virtual {v0, v3, v4}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardLiteralWords(J)V

    goto :goto_15

    .line 414
    :cond_60
    :goto_60
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v7

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v9

    cmp-long v1, v7, v9

    if-gez v1, :cond_6e

    const/4 v1, 0x1

    goto :goto_6f

    :cond_6e
    move v1, v3

    :goto_6f
    if-eqz v1, :cond_73

    move-object v4, v2

    goto :goto_74

    :cond_73
    move-object v4, v0

    :goto_74
    if-eqz v1, :cond_78

    move-object v1, v0

    goto :goto_79

    :cond_78
    move-object v1, v2

    .line 417
    :goto_79
    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningBit()Z

    move-result v7

    if-nez v7, :cond_8e

    .line 418
    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v7

    invoke-interface {p2, v3, v7, v8}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 419
    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v7

    invoke-virtual {v4, v7, v8}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardFirstWords(J)V

    goto :goto_9e

    .line 421
    :cond_8e
    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v7

    invoke-virtual {v4, p2, v7, v8}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discharge(Lcom/googlecode/javaewah/BitmapStorage;J)J

    move-result-wide v7

    .line 422
    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v9

    sub-long/2addr v9, v7

    invoke-interface {p2, v3, v9, v10}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 424
    :goto_9e
    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardRunningWords()V

    goto :goto_27

    .line 437
    :cond_a2
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result v0

    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-interface {p2, p1}, Lcom/googlecode/javaewah/BitmapStorage;->setSizeInBitsWithinLastWord(I)V

    return-void
.end method

.method public cardinality()I
    .registers 9

    .line 566
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 567
    :cond_6
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3c

    .line 568
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->next()Lcom/googlecode/javaewah/RunningLengthWord;

    move-result-object v3

    .line 569
    invoke-virtual {v3}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit()Z

    move-result v4

    if-eqz v4, :cond_1f

    const-wide/16 v4, 0x40

    .line 570
    invoke-virtual {v3}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v6

    mul-long/2addr v6, v4

    long-to-int v4, v6

    add-int/2addr v2, v4

    .line 572
    :cond_1f
    invoke-virtual {v3}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v3

    .line 573
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->literalWords()I

    move-result v4

    move v5, v1

    :goto_28
    if-ge v5, v3, :cond_6

    .line 575
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->buffer()Lcom/googlecode/javaewah/Buffer;

    move-result-object v6

    add-int v7, v4, v5

    invoke-interface {v6, v7}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->bitCount(J)I

    move-result v6

    add-int/2addr v2, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_28

    :cond_3c
    return v2
.end method

.method public chunkIterator()Lcom/googlecode/javaewah/ChunkIterator;
    .registers 4

    .line 901
    new-instance v0, Lcom/googlecode/javaewah/ChunkIteratorImpl;

    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v1

    iget v2, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    invoke-direct {v0, v1, v2}, Lcom/googlecode/javaewah/ChunkIteratorImpl;-><init>(Lcom/googlecode/javaewah/EWAHIterator;I)V

    return-object v0
.end method

.method public clear()V
    .registers 3

    const/4 v0, 0x0

    .line 586
    iput v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    .line 587
    iget-object v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v1}, Lcom/googlecode/javaewah/Buffer;->clear()V

    .line 588
    iget-object v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iput v0, v1, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    return-void
.end method

.method public clear(I)Z
    .registers 3

    const/4 v0, 0x0

    .line 1210
    invoke-direct {p0, p1, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->set(IZ)Z

    move-result p1

    return p1
.end method

.method public clearIntIterator()Lcom/googlecode/javaewah/IntIterator;
    .registers 4

    .line 890
    new-instance v0, Lcom/googlecode/javaewah/ClearIntIterator;

    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v1

    iget v2, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    invoke-direct {v0, v1, v2}, Lcom/googlecode/javaewah/ClearIntIterator;-><init>(Lcom/googlecode/javaewah/EWAHIterator;I)V

    return-object v0
.end method

.method public clone()Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 596
    new-instance v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    iget-object v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v1}, Lcom/googlecode/javaewah/Buffer;->clone()Lcom/googlecode/javaewah/Buffer;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(Lcom/googlecode/javaewah/Buffer;)V

    .line 597
    iget v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    iput v1, v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    .line 598
    new-instance v1, Lcom/googlecode/javaewah/RunningLengthWord;

    iget-object v2, v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    iget-object v3, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v3, v3, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    invoke-direct {v1, v2, v3}, Lcom/googlecode/javaewah/RunningLengthWord;-><init>(Lcom/googlecode/javaewah/Buffer;I)V

    iput-object v1, v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 112
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->clone()Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object v0

    return-object v0
.end method

.method public compose(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 4

    .line 1814
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v0

    .line 1815
    new-instance v1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v1, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(I)V

    .line 1816
    invoke-virtual {p0, p1, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->composeToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-object v1
.end method

.method public bridge synthetic compose(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 112
    check-cast p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->compose(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    return-object p1
.end method

.method public composeToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 8

    .line 1839
    invoke-virtual {p2}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->clear()V

    .line 1840
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->chunkIterator()Lcom/googlecode/javaewah/ChunkIterator;

    move-result-object v0

    .line 1841
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->chunkIterator()Lcom/googlecode/javaewah/ChunkIterator;

    move-result-object p1

    const/4 v1, 0x0

    move v2, v1

    .line 1843
    :goto_d
    invoke-interface {v0}, Lcom/googlecode/javaewah/ChunkIterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_46

    invoke-interface {p1}, Lcom/googlecode/javaewah/ChunkIterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_46

    .line 1844
    invoke-interface {v0}, Lcom/googlecode/javaewah/ChunkIterator;->nextBit()Z

    move-result v3

    if-nez v3, :cond_2b

    .line 1845
    invoke-interface {v0}, Lcom/googlecode/javaewah/ChunkIterator;->nextLength()I

    move-result v3

    add-int/2addr v2, v3

    .line 1847
    invoke-virtual {p2, v2, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->setSizeInBits(IZ)Z

    .line 1848
    invoke-interface {v0, v3}, Lcom/googlecode/javaewah/ChunkIterator;->move(I)V

    goto :goto_d

    .line 1850
    :cond_2b
    invoke-interface {v0}, Lcom/googlecode/javaewah/ChunkIterator;->nextLength()I

    move-result v3

    invoke-interface {p1}, Lcom/googlecode/javaewah/ChunkIterator;->nextLength()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int/2addr v2, v3

    .line 1852
    invoke-interface {p1}, Lcom/googlecode/javaewah/ChunkIterator;->nextBit()Z

    move-result v4

    invoke-virtual {p2, v2, v4}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->setSizeInBits(IZ)Z

    .line 1853
    invoke-interface {v0, v3}, Lcom/googlecode/javaewah/ChunkIterator;->move(I)V

    .line 1854
    invoke-interface {p1, v3}, Lcom/googlecode/javaewah/ChunkIterator;->move(I)V

    goto :goto_d

    .line 1857
    :cond_46
    iget p1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    invoke-virtual {p2, p1, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->setSizeInBits(IZ)Z

    return-void
.end method

.method public deserialize(Ljava/io/DataInput;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 627
    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    .line 628
    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result v0

    .line 629
    iget-object v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v1}, Lcom/googlecode/javaewah/Buffer;->clear()V

    .line 630
    iget-object v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v1}, Lcom/googlecode/javaewah/Buffer;->removeLastWord()V

    .line 631
    iget-object v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v1, v0}, Lcom/googlecode/javaewah/Buffer;->ensureCapacity(I)V

    const/4 v1, 0x0

    :goto_1a
    if-ge v1, v0, :cond_28

    .line 633
    iget-object v2, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {p1}, Ljava/io/DataInput;->readLong()J

    move-result-wide v3

    invoke-interface {v2, v3, v4}, Lcom/googlecode/javaewah/Buffer;->push_back(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    .line 635
    :cond_28
    new-instance v0, Lcom/googlecode/javaewah/RunningLengthWord;

    iget-object v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result p1

    invoke-direct {v0, v1, p1}, Lcom/googlecode/javaewah/RunningLengthWord;-><init>(Lcom/googlecode/javaewah/Buffer;I)V

    iput-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 4

    .line 646
    instance-of v0, p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    .line 648
    :try_start_5
    check-cast p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    new-instance v0, Lcom/googlecode/javaewah/NonEmptyVirtualStorage;

    invoke-direct {v0}, Lcom/googlecode/javaewah/NonEmptyVirtualStorage;-><init>()V

    invoke-virtual {p0, p1, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->xorToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V
    :try_end_f
    .catch Lcom/googlecode/javaewah/NonEmptyVirtualStorage$NonEmptyException; {:try_start_5 .. :try_end_f} :catch_11

    const/4 p1, 0x1

    return p1

    :catch_11
    :cond_11
    return v1
.end method

.method public get(I)Z
    .registers 8

    const/4 v0, 0x0

    if-ltz p1, :cond_3f

    .line 1140
    iget v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    if-lt p1, v1, :cond_8

    goto :goto_3f

    .line 1143
    :cond_8
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getIteratingRLW()Lcom/googlecode/javaewah/IteratingRLW;

    move-result-object v1

    .line 1144
    div-int/lit8 v2, p1, 0x40

    move v3, v0

    :goto_f
    if-gt v3, v2, :cond_3f

    .line 1146
    invoke-interface {v1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v4

    long-to-int v4, v4

    add-int/2addr v3, v4

    if-ge v2, v3, :cond_1e

    .line 1148
    invoke-interface {v1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result p1

    return p1

    .line 1150
    :cond_1e
    invoke-interface {v1}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result v4

    add-int/2addr v4, v3

    if-ge v2, v4, :cond_36

    sub-int/2addr v2, v3

    .line 1151
    invoke-interface {v1, v2}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v1

    const-wide/16 v3, 0x1

    shl-long/2addr v3, p1

    and-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-eqz p1, :cond_35

    const/4 v0, 0x1

    :cond_35
    return v0

    .line 1155
    :cond_36
    invoke-interface {v1}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result v4

    add-int/2addr v3, v4

    .line 1156
    invoke-interface {v1}, Lcom/googlecode/javaewah/IteratingRLW;->next()Z

    goto :goto_f

    :cond_3f
    :goto_3f
    return v0
.end method

.method public getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;
    .registers 3

    .line 709
    new-instance v0, Lcom/googlecode/javaewah/EWAHIterator;

    iget-object v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah/EWAHIterator;-><init>(Lcom/googlecode/javaewah/Buffer;)V

    return-object v0
.end method

.method public getFirstSetBit()I
    .registers 14

    .line 1169
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_8
    if-ge v1, v0, :cond_52

    .line 1171
    iget-object v3, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-static {v3, v1}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength(Lcom/googlecode/javaewah/Buffer;I)J

    move-result-wide v3

    .line 1172
    iget-object v5, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-static {v5, v1}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit(Lcom/googlecode/javaewah/Buffer;I)Z

    move-result v5

    const-wide/16 v6, 0x0

    cmp-long v8, v3, v6

    if-lez v8, :cond_21

    if-eqz v5, :cond_21

    mul-int/lit8 v2, v2, 0x40

    return v2

    :cond_21
    long-to-int v3, v3

    add-int/2addr v2, v3

    .line 1177
    iget-object v3, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-static {v3, v1}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords(Lcom/googlecode/javaewah/Buffer;I)I

    move-result v3

    int-to-long v3, v3

    add-int/lit8 v5, v1, 0x1

    move v8, v5

    :goto_2d
    int-to-long v9, v8

    int-to-long v11, v1

    add-long/2addr v11, v3

    cmp-long v9, v9, v11

    if-gtz v9, :cond_50

    .line 1179
    iget-object v9, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v9, v8}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v9

    cmp-long v11, v9, v6

    if-eqz v11, :cond_4b

    neg-long v0, v9

    and-long/2addr v0, v9

    mul-int/lit8 v2, v2, 0x40

    const-wide/16 v3, 0x1

    sub-long/2addr v0, v3

    .line 1185
    invoke-static {v0, v1}, Ljava/lang/Long;->bitCount(J)I

    move-result v0

    add-int/2addr v2, v0

    return v2

    :cond_4b
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v8, v8, 0x1

    goto :goto_2d

    :cond_50
    move v1, v5

    goto :goto_8

    :cond_52
    const/4 v0, -0x1

    return v0
.end method

.method public getIteratingRLW()Lcom/googlecode/javaewah/IteratingRLW;
    .registers 2

    .line 744
    new-instance v0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-object v0
.end method

.method public getPositions()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 753
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->toList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .registers 19

    .line 807
    invoke-virtual/range {p0 .. p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 808
    :goto_6
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_59

    .line 809
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->next()Lcom/googlecode/javaewah/RunningLengthWord;

    .line 810
    iget-object v3, v0, Lcom/googlecode/javaewah/EWAHIterator;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v3}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit()Z

    move-result v3

    const/16 v4, 0x20

    const-wide/16 v5, -0x1

    const-wide/32 v7, -0x61c8864f

    if-eqz v3, :cond_2e

    .line 811
    iget-object v3, v0, Lcom/googlecode/javaewah/EWAHIterator;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v3}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v9

    and-long v11, v9, v5

    mul-long/2addr v11, v7

    long-to-int v3, v11

    add-int/2addr v2, v3

    ushr-long/2addr v9, v4

    and-long/2addr v9, v5

    mul-long/2addr v9, v7

    long-to-int v3, v9

    add-int/2addr v2, v3

    .line 815
    :cond_2e
    iget-object v3, v0, Lcom/googlecode/javaewah/EWAHIterator;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v3}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v3

    .line 816
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->literalWords()I

    move-result v9

    move v10, v1

    :goto_39
    if-ge v10, v3, :cond_56

    move-object/from16 v11, p0

    .line 818
    iget-object v12, v11, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    add-int v13, v9, v10

    invoke-interface {v12, v13}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v12

    int-to-long v14, v2

    and-long v16, v12, v5

    mul-long v16, v16, v7

    add-long v14, v14, v16

    long-to-int v2, v14

    int-to-long v14, v2

    ushr-long/2addr v12, v4

    and-long/2addr v12, v5

    mul-long/2addr v12, v7

    add-long/2addr v14, v12

    long-to-int v2, v14

    add-int/lit8 v10, v10, 0x1

    goto :goto_39

    :cond_56
    move-object/from16 v11, p0

    goto :goto_6

    :cond_59
    move-object/from16 v11, p0

    return v2
.end method

.method public intIterator()Lcom/googlecode/javaewah/IntIterator;
    .registers 3

    .line 858
    new-instance v0, Lcom/googlecode/javaewah/IntIteratorImpl;

    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah/IntIteratorImpl;-><init>(Lcom/googlecode/javaewah/EWAHIterator;)V

    return-object v0
.end method

.method public intersects(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Z
    .registers 3

    .line 839
    new-instance v0, Lcom/googlecode/javaewah/NonEmptyVirtualStorage;

    invoke-direct {v0}, Lcom/googlecode/javaewah/NonEmptyVirtualStorage;-><init>()V

    .line 841
    :try_start_5
    invoke-virtual {p0, p1, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->andToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V
    :try_end_8
    .catch Lcom/googlecode/javaewah/NonEmptyVirtualStorage$NonEmptyException; {:try_start_5 .. :try_end_8} :catch_a

    const/4 p1, 0x0

    return p1

    :catch_a
    const/4 p1, 0x1

    return p1
.end method

.method public isEmpty()Z
    .registers 2

    .line 878
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getFirstSetBit()I

    move-result v0

    if-gez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 914
    new-instance v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap$1;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap$1;-><init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V

    return-object v0
.end method

.method public not()V
    .registers 11

    .line 947
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v0

    .line 948
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_b

    return-void

    .line 952
    :cond_b
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->next()Lcom/googlecode/javaewah/RunningLengthWord;

    move-result-object v1

    .line 953
    invoke-virtual {v1}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningBit(Z)V

    .line 954
    invoke-virtual {v1}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v2

    const/4 v3, 0x0

    :goto_1d
    if-ge v3, v2, :cond_2e

    .line 956
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->literalWords()I

    move-result v4

    add-int/2addr v4, v3

    .line 957
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->buffer()Lcom/googlecode/javaewah/Buffer;

    move-result-object v5

    invoke-interface {v5, v4}, Lcom/googlecode/javaewah/Buffer;->negateWord(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    .line 960
    :cond_2e
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_b

    .line 962
    iget v2, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    rem-int/lit8 v2, v2, 0x40

    if-nez v2, :cond_3b

    return-void

    .line 967
    :cond_3b
    invoke-virtual {v1}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v3

    const-wide/16 v4, -0x1

    if-nez v3, :cond_96

    .line 968
    invoke-virtual {v1}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-lez v0, :cond_95

    .line 969
    invoke-virtual {v1}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit()Z

    move-result v0

    if-eqz v0, :cond_95

    .line 970
    invoke-virtual {v1}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v6

    const-wide/16 v8, 0x1

    cmp-long v0, v6, v8

    if-nez v0, :cond_86

    iget v0, v1, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    if-lez v0, :cond_86

    .line 972
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v0

    .line 973
    iget-object v3, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v3, v3, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    .line 974
    :goto_69
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7c

    .line 975
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->next()Lcom/googlecode/javaewah/RunningLengthWord;

    move-result-object v6

    .line 976
    iget v7, v6, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    iget v8, v1, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    if-ge v7, v8, :cond_7c

    .line 977
    iget v3, v6, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    goto :goto_69

    .line 980
    :cond_7c
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iput v3, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    .line 981
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0}, Lcom/googlecode/javaewah/Buffer;->removeLastWord()V

    goto :goto_8e

    .line 984
    :cond_86
    invoke-virtual {v1}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v6

    sub-long/2addr v6, v8

    .line 983
    invoke-virtual {v1, v6, v7}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningLength(J)V

    :goto_8e
    rsub-int/lit8 v0, v2, 0x40

    ushr-long v0, v4, v0

    .line 986
    invoke-direct {p0, v0, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->insertLiteralWord(J)V

    :cond_95
    return-void

    .line 990
    :cond_96
    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->buffer()Lcom/googlecode/javaewah/Buffer;

    move-result-object v3

    invoke-virtual {v0}, Lcom/googlecode/javaewah/EWAHIterator;->literalWords()I

    move-result v0

    invoke-virtual {v1}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v1

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    rsub-int/lit8 v1, v2, 0x40

    ushr-long v1, v4, v1

    invoke-interface {v3, v0, v1, v2}, Lcom/googlecode/javaewah/Buffer;->andWord(IJ)V

    return-void
.end method

.method public or(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 4

    .line 1014
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v0

    iget-object v1, p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v1}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v1

    add-int/2addr v0, v1

    .line 1015
    new-instance v1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v1, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(I)V

    .line 1016
    invoke-virtual {p0, p1, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->orToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V

    return-object v1
.end method

.method public bridge synthetic or(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 112
    check-cast p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->or(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    return-object p1
.end method

.method public orCardinality(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I
    .registers 3

    .line 1095
    new-instance v0, Lcom/googlecode/javaewah/BitCounter;

    invoke-direct {v0}, Lcom/googlecode/javaewah/BitCounter;-><init>()V

    .line 1096
    invoke-virtual {p0, p1, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->orToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V

    .line 1097
    invoke-virtual {v0}, Lcom/googlecode/javaewah/BitCounter;->getCount()I

    move-result p1

    return p1
.end method

.method public orToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V
    .registers 14

    .line 1034
    invoke-interface {p2}, Lcom/googlecode/javaewah/BitmapStorage;->clear()V

    .line 1035
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v0

    .line 1036
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v1

    .line 1037
    new-instance v2, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-direct {v2, v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/EWAHIterator;)V

    .line 1038
    new-instance v0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/EWAHIterator;)V

    .line 1039
    :cond_15
    :goto_15
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v1, :cond_a3

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v7

    cmp-long v1, v7, v5

    if-lez v1, :cond_a3

    .line 1040
    :goto_29
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v7

    cmp-long v1, v7, v5

    if-gtz v1, :cond_61

    .line 1041
    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v7

    cmp-long v1, v7, v5

    if-lez v1, :cond_3a

    goto :goto_61

    .line 1065
    :cond_3a
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v1

    .line 1066
    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v3

    .line 1064
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-lez v1, :cond_15

    :goto_48
    if-ge v4, v1, :cond_59

    .line 1069
    invoke-virtual {v2, v4}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getLiteralWordAt(I)J

    move-result-wide v5

    .line 1070
    invoke-virtual {v0, v4}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getLiteralWordAt(I)J

    move-result-wide v7

    or-long/2addr v5, v7

    .line 1069
    invoke-interface {p2, v5, v6}, Lcom/googlecode/javaewah/BitmapStorage;->addWord(J)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_48

    :cond_59
    int-to-long v3, v1

    .line 1072
    invoke-virtual {v2, v3, v4}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardLiteralWords(J)V

    .line 1073
    invoke-virtual {v0, v3, v4}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardLiteralWords(J)V

    goto :goto_15

    .line 1043
    :cond_61
    :goto_61
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v7

    .line 1044
    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v9

    cmp-long v1, v7, v9

    if-gez v1, :cond_6f

    move v1, v3

    goto :goto_70

    :cond_6f
    move v1, v4

    :goto_70
    if-eqz v1, :cond_74

    move-object v7, v2

    goto :goto_75

    :cond_74
    move-object v7, v0

    :goto_75
    if-eqz v1, :cond_79

    move-object v1, v0

    goto :goto_7a

    :cond_79
    move-object v1, v2

    .line 1049
    :goto_7a
    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningBit()Z

    move-result v8

    if-eqz v8, :cond_8f

    .line 1051
    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v8

    .line 1050
    invoke-interface {p2, v3, v8, v9}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 1053
    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v8

    .line 1052
    invoke-virtual {v7, v8, v9}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardFirstWords(J)V

    goto :goto_9f

    .line 1056
    :cond_8f
    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v8

    .line 1055
    invoke-virtual {v7, p2, v8, v9}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discharge(Lcom/googlecode/javaewah/BitmapStorage;J)J

    move-result-wide v7

    .line 1058
    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v9

    sub-long/2addr v9, v7

    .line 1057
    invoke-interface {p2, v4, v9, v10}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 1062
    :goto_9f
    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardRunningWords()V

    goto :goto_29

    .line 1076
    :cond_a3
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v7

    cmp-long v1, v7, v5

    if-lez v1, :cond_ac

    goto :goto_ad

    :cond_ac
    move v3, v4

    :goto_ad
    if-eqz v3, :cond_b0

    goto :goto_b1

    :cond_b0
    move-object v2, v0

    .line 1079
    :goto_b1
    invoke-virtual {v2, p2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discharge(Lcom/googlecode/javaewah/BitmapStorage;)V

    .line 1080
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result v0

    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-interface {p2, p1}, Lcom/googlecode/javaewah/BitmapStorage;->setSizeInBitsWithinLastWord(I)V

    return-void
.end method

.method public readExternal(Ljava/io/ObjectInput;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 1105
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->deserialize(Ljava/io/DataInput;)V

    return-void
.end method

.method public reverseIntIterator()Lcom/googlecode/javaewah/IntIterator;
    .registers 4

    .line 869
    new-instance v0, Lcom/googlecode/javaewah/ReverseIntIterator;

    invoke-direct {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getReverseEWAHIterator()Lcom/googlecode/javaewah/ReverseEWAHIterator;

    move-result-object v1

    iget v2, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    invoke-direct {v0, v1, v2}, Lcom/googlecode/javaewah/ReverseIntIterator;-><init>(Lcom/googlecode/javaewah/ReverseEWAHIterator;I)V

    return-object v0
.end method

.method public serialize(Ljava/io/DataOutput;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 611
    iget v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    .line 612
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v0

    .line 613
    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    const/4 v1, 0x0

    :goto_f
    if-ge v1, v0, :cond_1d

    .line 615
    iget-object v2, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v2, v1}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v2

    invoke-interface {p1, v2, v3}, Ljava/io/DataOutput;->writeLong(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 617
    :cond_1d
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v0, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    return-void
.end method

.method public serializedSizeInBytes()I
    .registers 2

    .line 1124
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBytes()I

    move-result v0

    add-int/lit8 v0, v0, 0xc

    return v0
.end method

.method public set(I)Z
    .registers 3

    const/4 v0, 0x1

    .line 1231
    invoke-direct {p0, p1, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->set(IZ)Z

    move-result p1

    return p1
.end method

.method public setSizeInBits(IZ)Z
    .registers 13

    .line 1452
    iget v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    if-gt p1, v0, :cond_6

    const/4 p1, 0x0

    return p1

    .line 1455
    :cond_6
    rem-int/lit8 v0, v0, 0x40

    const-wide/16 v1, -0x1

    const-wide/16 v3, 0x0

    const/4 v5, 0x1

    if-eqz v0, :cond_a1

    if-nez p2, :cond_4d

    .line 1457
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v0

    if-lez v0, :cond_a1

    .line 1458
    iget v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    sub-int v6, p1, v0

    .line 1459
    rem-int/lit8 v0, v0, 0x40

    rsub-int/lit8 v7, v0, 0x40

    .line 1461
    iget-object v8, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v8}, Lcom/googlecode/javaewah/Buffer;->getLastWord()J

    move-result-wide v8

    cmp-long v8, v8, v3

    if-nez v8, :cond_41

    .line 1462
    iget-object v6, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v6}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v7

    sub-int/2addr v7, v5

    int-to-long v7, v7

    invoke-virtual {v6, v7, v8}, Lcom/googlecode/javaewah/RunningLengthWord;->setNumberOfLiteralWords(J)V

    .line 1463
    iget-object v6, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v6}, Lcom/googlecode/javaewah/Buffer;->removeLastWord()V

    .line 1464
    iget v6, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    sub-int/2addr v6, v0

    iput v6, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    goto :goto_a1

    :cond_41
    if-lez v0, :cond_a1

    .line 1466
    iget v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    add-int/2addr v0, v6

    iput v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    goto :goto_a1

    .line 1470
    :cond_4d
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v0

    if-nez v0, :cond_64

    .line 1471
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v6

    const-wide/16 v8, 0x1

    sub-long/2addr v6, v8

    invoke-virtual {v0, v6, v7}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningLength(J)V

    .line 1472
    invoke-direct {p0, v3, v4}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->insertLiteralWord(J)V

    .line 1474
    :cond_64
    iget v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    rem-int/lit8 v6, v0, 0x40

    rsub-int/lit8 v6, v6, 0x40

    sub-int v0, p1, v0

    invoke-static {v6, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1476
    iget v6, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    rem-int/lit8 v6, v6, 0x40

    rsub-int/lit8 v7, v0, 0x40

    ushr-long v7, v1, v7

    shl-long v6, v7, v6

    .line 1478
    iget-object v8, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v8, v6, v7}, Lcom/googlecode/javaewah/Buffer;->orLastWord(J)V

    .line 1479
    iget-object v6, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v6}, Lcom/googlecode/javaewah/Buffer;->getLastWord()J

    move-result-wide v6

    cmp-long v6, v6, v1

    if-nez v6, :cond_9c

    .line 1480
    iget-object v6, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v6}, Lcom/googlecode/javaewah/Buffer;->removeLastWord()V

    .line 1481
    iget-object v6, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v6}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v7

    sub-int/2addr v7, v5

    int-to-long v7, v7

    invoke-virtual {v6, v7, v8}, Lcom/googlecode/javaewah/RunningLengthWord;->setNumberOfLiteralWords(J)V

    .line 1482
    invoke-direct {p0, v5}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->insertEmptyWord(Z)V

    .line 1484
    :cond_9c
    iget v6, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    add-int/2addr v6, v0

    iput v6, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    .line 1487
    :cond_a1
    :goto_a1
    div-int/lit8 v0, p1, 0x40

    iget v6, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    div-int/lit8 v6, v6, 0x40

    sub-int/2addr v0, v6

    int-to-long v6, v0

    invoke-virtual {p0, p2, v6, v7}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->addStreamOfEmptyWords(ZJ)V

    .line 1490
    iget v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    if-ge v0, p1, :cond_cf

    add-int/lit8 v0, p1, -0x1

    .line 1491
    invoke-direct {p0, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->distanceInWords(I)I

    move-result v0

    if-lez v0, :cond_bb

    .line 1493
    invoke-direct {p0, v3, v4}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->insertLiteralWord(J)V

    :cond_bb
    if-eqz p2, :cond_cd

    .line 1496
    iget p2, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    sub-int v0, p1, p2

    .line 1497
    rem-int/lit8 p2, p2, 0x40

    rsub-int/lit8 v0, v0, 0x40

    ushr-long v0, v1, v0

    shl-long/2addr v0, p2

    .line 1499
    iget-object p2, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {p2, v0, v1}, Lcom/googlecode/javaewah/Buffer;->orLastWord(J)V

    .line 1501
    :cond_cd
    iput p1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    :cond_cf
    return v5
.end method

.method public setSizeInBitsWithinLastWord(I)V
    .registers 11

    add-int/lit8 v0, p1, 0x40

    add-int/lit8 v0, v0, -0x1

    .line 1416
    div-int/lit8 v0, v0, 0x40

    iget v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    add-int/lit8 v2, v1, 0x40

    add-int/lit8 v2, v2, -0x1

    div-int/lit8 v2, v2, 0x40

    if-le v0, v2, :cond_15

    const/4 v0, 0x0

    .line 1417
    invoke-virtual {p0, p1, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->setSizeInBits(IZ)Z

    return-void

    :cond_15
    add-int/lit8 v1, v1, 0x40

    add-int/lit8 v1, v1, -0x1

    .line 1420
    div-int/lit8 v1, v1, 0x40

    if-ne v0, v1, :cond_5f

    .line 1423
    iput p1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    .line 1424
    rem-int/lit8 p1, p1, 0x40

    if-nez p1, :cond_24

    return-void

    .line 1427
    :cond_24
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v0

    const-wide/16 v1, -0x1

    if-nez v0, :cond_56

    .line 1428
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-lez v0, :cond_55

    .line 1429
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v3

    const-wide/16 v7, 0x1

    sub-long/2addr v3, v7

    invoke-virtual {v0, v3, v4}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningLength(J)V

    .line 1430
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    invoke-virtual {v0}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit()Z

    move-result v0

    if-eqz v0, :cond_52

    rsub-int/lit8 p1, p1, 0x40

    ushr-long v5, v1, p1

    .line 1431
    :cond_52
    invoke-direct {p0, v5, v6}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->insertLiteralWord(J)V

    :cond_55
    return-void

    .line 1435
    :cond_56
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    rsub-int/lit8 p1, p1, 0x40

    ushr-long/2addr v1, p1

    invoke-interface {v0, v1, v2}, Lcom/googlecode/javaewah/Buffer;->andLastWord(J)V

    return-void

    .line 1421
    :cond_5f
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "You can only reduce the size of the bitmap within the scope of the last word. To extend the bitmap, please call setSizeInBits(int,boolean)."

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public shift(I)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 20

    move-object/from16 v0, p0

    if-ltz p1, :cond_b3

    .line 2091
    iget-object v1, v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v1}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v1

    const/16 v2, 0x40

    if-lez p1, :cond_12

    add-int/lit8 v3, p1, 0x3f

    .line 2092
    div-int/2addr v3, v2

    add-int/2addr v1, v3

    .line 2093
    :cond_12
    new-instance v3, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v3, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(I)V

    .line 2094
    invoke-virtual/range {p0 .. p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getIteratingRLW()Lcom/googlecode/javaewah/IteratingRLW;

    move-result-object v1

    .line 2095
    div-int/lit8 v4, p1, 0x40

    .line 2096
    rem-int/lit8 v5, p1, 0x40

    int-to-long v6, v4

    const/4 v4, 0x0

    .line 2097
    invoke-virtual {v3, v4, v6, v7}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->addStreamOfEmptyWords(ZJ)V

    const-wide/16 v6, 0x0

    if-nez v5, :cond_4f

    .line 2100
    :cond_28
    invoke-interface {v1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v8

    cmp-long v2, v8, v6

    if-lez v2, :cond_37

    .line 2102
    invoke-interface {v1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v2

    invoke-virtual {v3, v2, v8, v9}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->addStreamOfEmptyWords(ZJ)V

    .line 2104
    :cond_37
    invoke-interface {v1}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result v2

    move v5, v4

    :goto_3c
    if-ge v5, v2, :cond_48

    .line 2106
    invoke-interface {v1, v5}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v8

    invoke-virtual {v3, v8, v9}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->addWord(J)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_3c

    .line 2108
    :cond_48
    invoke-interface {v1}, Lcom/googlecode/javaewah/IteratingRLW;->next()Z

    move-result v2

    if-nez v2, :cond_28

    goto :goto_ac

    .line 2114
    :cond_4f
    iget v8, v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    add-int/2addr v8, v2

    const/4 v9, 0x1

    sub-int/2addr v8, v9

    rem-int/2addr v8, v2

    add-int/2addr v8, v5

    if-lt v8, v2, :cond_59

    goto :goto_5a

    :cond_59
    move v9, v4

    :goto_5a
    move-wide v10, v6

    .line 2117
    :cond_5b
    invoke-interface {v1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningLength()J

    move-result-wide v12

    cmp-long v2, v12, v6

    if-lez v2, :cond_89

    .line 2119
    invoke-interface {v1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v2

    if-eqz v2, :cond_77

    const-wide/16 v14, -0x1

    shl-long v16, v14, v5

    or-long v10, v10, v16

    .line 2121
    invoke-virtual {v3, v10, v11}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->addWord(J)V

    rsub-int/lit8 v2, v5, 0x40

    ushr-long v10, v14, v2

    goto :goto_7b

    .line 2124
    :cond_77
    invoke-virtual {v3, v10, v11}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->addWord(J)V

    move-wide v10, v6

    :goto_7b
    const-wide/16 v14, 0x1

    cmp-long v2, v12, v14

    if-lez v2, :cond_89

    .line 2128
    invoke-interface {v1}, Lcom/googlecode/javaewah/IteratingRLW;->getRunningBit()Z

    move-result v2

    sub-long/2addr v12, v14

    invoke-virtual {v3, v2, v12, v13}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->addStreamOfEmptyWords(ZJ)V

    .line 2131
    :cond_89
    invoke-interface {v1}, Lcom/googlecode/javaewah/IteratingRLW;->getNumberOfLiteralWords()I

    move-result v2

    move v8, v4

    :goto_8e
    if-ge v8, v2, :cond_a1

    .line 2133
    invoke-interface {v1, v8}, Lcom/googlecode/javaewah/IteratingRLW;->getLiteralWordAt(I)J

    move-result-wide v12

    shl-long v14, v12, v5

    or-long/2addr v10, v14

    .line 2135
    invoke-virtual {v3, v10, v11}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->addWord(J)V

    rsub-int/lit8 v10, v5, 0x40

    ushr-long v10, v12, v10

    add-int/lit8 v8, v8, 0x1

    goto :goto_8e

    .line 2138
    :cond_a1
    invoke-interface {v1}, Lcom/googlecode/javaewah/IteratingRLW;->next()Z

    move-result v2

    if-nez v2, :cond_5b

    if-eqz v9, :cond_ac

    .line 2139
    invoke-virtual {v3, v10, v11}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->addWord(J)V

    .line 2144
    :cond_ac
    :goto_ac
    iget v1, v0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    add-int v1, v1, p1

    iput v1, v3, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    return-object v3

    .line 2088
    :cond_b3
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Negative shifts unsupported at the moment."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public sizeInBits()I
    .registers 2

    .line 1527
    iget v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    return v0
.end method

.method public sizeInBytes()I
    .registers 2

    .line 1538
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    return v0
.end method

.method public swap(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 5

    .line 1688
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    iget-object v1, p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0, v1}, Lcom/googlecode/javaewah/Buffer;->swap(Lcom/googlecode/javaewah/Buffer;)V

    .line 1690
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v0, v0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    .line 1691
    iget-object v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget-object v2, p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iget v2, v2, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    iput v2, v1, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    .line 1692
    iget-object v1, p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->rlw:Lcom/googlecode/javaewah/RunningLengthWord;

    iput v0, v1, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    .line 1694
    iget v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    .line 1695
    iget v1, p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    iput v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    .line 1696
    iput v0, p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    return-void
.end method

.method public toArray()[I
    .registers 16

    .line 1588
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->cardinality()I

    move-result v0

    new-array v0, v0, [I

    .line 1591
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    .line 1592
    :cond_d
    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHIterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_72

    .line 1593
    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHIterator;->next()Lcom/googlecode/javaewah/RunningLengthWord;

    move-result-object v5

    .line 1594
    invoke-virtual {v5}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v6

    .line 1595
    invoke-virtual {v5}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit()Z

    move-result v8

    if-eqz v8, :cond_3a

    move v8, v2

    :goto_22
    int-to-long v9, v8

    cmp-long v9, v9, v6

    if-gez v9, :cond_40

    move v9, v2

    :goto_28
    const/16 v10, 0x40

    if-ge v9, v10, :cond_37

    add-int/lit8 v10, v4, 0x1

    add-int/lit8 v11, v3, 0x1

    .line 1598
    aput v3, v0, v4

    add-int/lit8 v9, v9, 0x1

    move v4, v10

    move v3, v11

    goto :goto_28

    :cond_37
    add-int/lit8 v8, v8, 0x1

    goto :goto_22

    :cond_3a
    int-to-long v8, v3

    const-wide/16 v10, 0x40

    mul-long/2addr v6, v10

    add-long/2addr v8, v6

    long-to-int v3, v8

    .line 1604
    :cond_40
    invoke-virtual {v5}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v5

    .line 1605
    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHIterator;->literalWords()I

    move-result v6

    move v7, v2

    :goto_49
    if-ge v7, v5, :cond_d

    .line 1607
    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHIterator;->buffer()Lcom/googlecode/javaewah/Buffer;

    move-result-object v8

    add-int v9, v6, v7

    invoke-interface {v8, v9}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v8

    :goto_55
    const-wide/16 v10, 0x0

    cmp-long v10, v8, v10

    if-eqz v10, :cond_6d

    neg-long v10, v8

    and-long/2addr v10, v8

    add-int/lit8 v12, v4, 0x1

    const-wide/16 v13, 0x1

    sub-long v13, v10, v13

    .line 1610
    invoke-static {v13, v14}, Ljava/lang/Long;->bitCount(J)I

    move-result v13

    add-int/2addr v13, v3

    aput v13, v0, v4

    xor-long/2addr v8, v10

    move v4, v12

    goto :goto_55

    :cond_6d
    add-int/lit8 v3, v3, 0x40

    add-int/lit8 v7, v7, 0x1

    goto :goto_49

    :cond_72
    return-object v0
.end method

.method public toDebugString()Ljava/lang/String;
    .registers 11

    .line 1628
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "{\"size in bits\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1630
    iget v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", \"size in words\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1631
    iget-object v1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v1}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", \"content\": ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1632
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v1

    const/4 v2, 0x1

    .line 1635
    :goto_27
    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHIterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b8

    .line 1636
    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHIterator;->next()Lcom/googlecode/javaewah/RunningLengthWord;

    move-result-object v3

    if-nez v2, :cond_38

    const-string v2, ","

    .line 1637
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_38
    const-string v2, "["

    .line 1639
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1641
    invoke-virtual {v3}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit()Z

    move-result v4

    if-eqz v4, :cond_51

    .line 1642
    invoke-virtual {v3}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", \"1x11\", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5e

    .line 1644
    :cond_51
    invoke-virtual {v3}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", \"0x00\", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1646
    :goto_5e
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    move v4, v2

    :goto_63
    add-int/lit8 v5, v4, 0x1

    .line 1648
    invoke-virtual {v3}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v6

    const-string v7, "\"0x"

    if-ge v5, v6, :cond_8d

    .line 1649
    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHIterator;->buffer()Lcom/googlecode/javaewah/Buffer;

    move-result-object v6

    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHIterator;->literalWords()I

    move-result v8

    add-int/2addr v8, v4

    invoke-interface {v6, v8}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v8

    .line 1650
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v8, v9}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "\","

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v4, v5

    goto :goto_63

    .line 1652
    :cond_8d
    invoke-virtual {v3}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v3

    if-ge v4, v3, :cond_b1

    .line 1653
    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHIterator;->buffer()Lcom/googlecode/javaewah/Buffer;

    move-result-object v3

    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHIterator;->literalWords()I

    move-result v5

    add-int/2addr v5, v4

    invoke-interface {v3, v5}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v3

    .line 1654
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v3, v4}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_b1
    const-string v3, "]]"

    .line 1656
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_27

    :cond_b8
    const-string v1, "]}"

    .line 1658
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1659
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toList()Ljava/util/List;
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 767
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 768
    invoke-virtual/range {p0 .. p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    .line 770
    :cond_b
    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHIterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_74

    .line 771
    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHIterator;->next()Lcom/googlecode/javaewah/RunningLengthWord;

    move-result-object v4

    .line 772
    invoke-virtual {v4}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit()Z

    move-result v5

    const-wide/16 v6, 0x1

    const-wide/16 v8, 0x0

    if-eqz v5, :cond_3c

    .line 773
    invoke-virtual {v4}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v10

    move-wide v12, v8

    :goto_24
    cmp-long v5, v12, v10

    if-gez v5, :cond_45

    move v5, v2

    :goto_29
    const/16 v14, 0x40

    if-ge v5, v14, :cond_3a

    add-int/lit8 v14, v3, 0x1

    .line 776
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    move v3, v14

    goto :goto_29

    :cond_3a
    add-long/2addr v12, v6

    goto :goto_24

    :cond_3c
    const-wide/16 v10, 0x40

    .line 779
    invoke-virtual {v4}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v12

    mul-long/2addr v12, v10

    long-to-int v5, v12

    add-int/2addr v3, v5

    .line 781
    :cond_45
    invoke-virtual {v4}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v4

    move v5, v2

    :goto_4a
    if-ge v5, v4, :cond_b

    .line 783
    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHIterator;->buffer()Lcom/googlecode/javaewah/Buffer;

    move-result-object v10

    invoke-virtual {v1}, Lcom/googlecode/javaewah/EWAHIterator;->literalWords()I

    move-result v11

    add-int/2addr v11, v5

    invoke-interface {v10, v11}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide v10

    :goto_59
    cmp-long v12, v10, v8

    if-eqz v12, :cond_6f

    neg-long v12, v10

    and-long/2addr v12, v10

    sub-long v14, v12, v6

    .line 786
    invoke-static {v14, v15}, Ljava/lang/Long;->bitCount(J)I

    move-result v14

    add-int/2addr v14, v3

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    xor-long/2addr v10, v12

    goto :goto_59

    :cond_6f
    add-int/lit8 v3, v3, 0x40

    add-int/lit8 v5, v5, 0x1

    goto :goto_4a

    .line 792
    :cond_74
    :goto_74
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_9a

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move-object/from16 v2, p0

    iget v3, v2, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits:I

    if-lt v1, v3, :cond_9c

    .line 793
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_74

    :cond_9a
    move-object/from16 v2, p0

    :cond_9c
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 1669
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1670
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->intIterator()Lcom/googlecode/javaewah/IntIterator;

    move-result-object v1

    .line 1672
    invoke-interface {v1}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_19

    .line 1673
    invoke-interface {v1}, Lcom/googlecode/javaewah/IntIterator;->next()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1674
    :cond_19
    :goto_19
    invoke-interface {v1}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    const-string v2, ","

    .line 1675
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1676
    invoke-interface {v1}, Lcom/googlecode/javaewah/IntIterator;->next()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_19

    :cond_2c
    const-string/jumbo v1, "}"

    .line 1678
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1679
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public trim()V
    .registers 2

    .line 1704
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0}, Lcom/googlecode/javaewah/Buffer;->trim()V

    return-void
.end method

.method public writeExternal(Ljava/io/ObjectOutput;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1113
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->serialize(Ljava/io/DataOutput;)V

    return-void
.end method

.method public xor(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;
    .registers 4

    .line 1724
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v0}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v0

    iget-object v1, p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->buffer:Lcom/googlecode/javaewah/Buffer;

    invoke-interface {v1}, Lcom/googlecode/javaewah/Buffer;->sizeInWords()I

    move-result v1

    add-int/2addr v0, v1

    .line 1725
    new-instance v1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {v1, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;-><init>(I)V

    .line 1726
    invoke-virtual {p0, p1, v1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->xorToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V

    return-object v1
.end method

.method public bridge synthetic xor(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 112
    check-cast p1, Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->xor(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    move-result-object p1

    return-object p1
.end method

.method public xorCardinality(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)I
    .registers 3

    .line 1789
    new-instance v0, Lcom/googlecode/javaewah/BitCounter;

    invoke-direct {v0}, Lcom/googlecode/javaewah/BitCounter;-><init>()V

    .line 1790
    invoke-virtual {p0, p1, v0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->xorToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V

    .line 1791
    invoke-virtual {v0}, Lcom/googlecode/javaewah/BitCounter;->getCount()I

    move-result p1

    return p1
.end method

.method public xorToContainer(Lcom/googlecode/javaewah/EWAHCompressedBitmap;Lcom/googlecode/javaewah/BitmapStorage;)V
    .registers 15

    .line 1747
    invoke-interface {p2}, Lcom/googlecode/javaewah/BitmapStorage;->clear()V

    .line 1748
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v0

    .line 1749
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->getEWAHIterator()Lcom/googlecode/javaewah/EWAHIterator;

    move-result-object v1

    .line 1750
    new-instance v2, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-direct {v2, v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/EWAHIterator;)V

    .line 1751
    new-instance v0, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;-><init>(Lcom/googlecode/javaewah/EWAHIterator;)V

    .line 1752
    :cond_15
    :goto_15
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v1, :cond_a1

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v7

    cmp-long v1, v7, v5

    if-lez v1, :cond_a1

    .line 1753
    :goto_29
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v7

    cmp-long v1, v7, v5

    if-gtz v1, :cond_61

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v7

    cmp-long v1, v7, v5

    if-lez v1, :cond_3a

    goto :goto_61

    .line 1763
    :cond_3a
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v1

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getNumberOfLiteralWords()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-lez v1, :cond_15

    :goto_48
    if-ge v4, v1, :cond_59

    .line 1766
    invoke-virtual {v2, v4}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getLiteralWordAt(I)J

    move-result-wide v5

    invoke-virtual {v0, v4}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getLiteralWordAt(I)J

    move-result-wide v7

    xor-long/2addr v5, v7

    invoke-interface {p2, v5, v6}, Lcom/googlecode/javaewah/BitmapStorage;->addWord(J)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_48

    :cond_59
    int-to-long v3, v1

    .line 1767
    invoke-virtual {v2, v3, v4}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardLiteralWords(J)V

    .line 1768
    invoke-virtual {v0, v3, v4}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardLiteralWords(J)V

    goto :goto_15

    .line 1754
    :cond_61
    :goto_61
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v7

    invoke-virtual {v0}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v9

    cmp-long v1, v7, v9

    if-gez v1, :cond_6f

    move v1, v3

    goto :goto_70

    :cond_6f
    move v1, v4

    :goto_70
    if-eqz v1, :cond_74

    move-object v7, v2

    goto :goto_75

    :cond_74
    move-object v7, v0

    :goto_75
    if-eqz v1, :cond_79

    move-object v1, v0

    goto :goto_7a

    :cond_79
    move-object v1, v2

    .line 1757
    :goto_7a
    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningBit()Z

    move-result v8

    if-nez v8, :cond_89

    .line 1758
    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v8

    .line 1757
    invoke-virtual {v7, p2, v8, v9}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discharge(Lcom/googlecode/javaewah/BitmapStorage;J)J

    move-result-wide v7

    goto :goto_91

    .line 1759
    :cond_89
    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v8

    .line 1758
    invoke-virtual {v7, p2, v8, v9}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->dischargeNegated(Lcom/googlecode/javaewah/BitmapStorage;J)J

    move-result-wide v7

    .line 1760
    :goto_91
    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningBit()Z

    move-result v9

    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->getRunningLength()J

    move-result-wide v10

    sub-long/2addr v10, v7

    invoke-interface {p2, v9, v10, v11}, Lcom/googlecode/javaewah/BitmapStorage;->addStreamOfEmptyWords(ZJ)V

    .line 1761
    invoke-virtual {v1}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discardRunningWords()V

    goto :goto_29

    .line 1771
    :cond_a1
    invoke-virtual {v2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->size()J

    move-result-wide v7

    cmp-long v1, v7, v5

    if-lez v1, :cond_aa

    goto :goto_ab

    :cond_aa
    move v3, v4

    :goto_ab
    if-eqz v3, :cond_ae

    goto :goto_af

    :cond_ae
    move-object v2, v0

    .line 1773
    :goto_af
    invoke-virtual {v2, p2}, Lcom/googlecode/javaewah/IteratingBufferedRunningLengthWord;->discharge(Lcom/googlecode/javaewah/BitmapStorage;)V

    .line 1774
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result v0

    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->sizeInBits()I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-interface {p2, p1}, Lcom/googlecode/javaewah/BitmapStorage;->setSizeInBitsWithinLastWord(I)V

    return-void
.end method

###### Class com.googlecode.javaewah.EWAHCompressedBitmap.AnonymousClass1 (com.googlecode.javaewah.EWAHCompressedBitmap$1)
.class Lcom/googlecode/javaewah/EWAHCompressedBitmap$1;
.super Ljava/lang/Object;
.source "EWAHCompressedBitmap.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah/EWAHCompressedBitmap;->iterator()Ljava/util/Iterator;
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
.field final synthetic this$0:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

.field private final under:Lcom/googlecode/javaewah/IntIterator;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah/EWAHCompressedBitmap;)V
    .registers 2

    .line 914
    iput-object p1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap$1;->this$0:Lcom/googlecode/javaewah/EWAHCompressedBitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 931
    invoke-virtual {p1}, Lcom/googlecode/javaewah/EWAHCompressedBitmap;->intIterator()Lcom/googlecode/javaewah/IntIterator;

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap$1;->under:Lcom/googlecode/javaewah/IntIterator;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 917
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap$1;->under:Lcom/googlecode/javaewah/IntIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public next()Ljava/lang/Integer;
    .registers 2

    .line 922
    iget-object v0, p0, Lcom/googlecode/javaewah/EWAHCompressedBitmap$1;->under:Lcom/googlecode/javaewah/IntIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IntIterator;->next()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 914
    invoke-virtual {p0}, Lcom/googlecode/javaewah/EWAHCompressedBitmap$1;->next()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .registers 3

    .line 927
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "bitsets do not support remove"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
