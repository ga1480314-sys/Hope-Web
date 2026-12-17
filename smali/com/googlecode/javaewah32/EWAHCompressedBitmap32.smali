###### Class com.googlecode.javaewah32.EWAHCompressedBitmap32 (com.googlecode.javaewah32.EWAHCompressedBitmap32)
.class public final Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
.super Ljava/lang/Object;
.source "EWAHCompressedBitmap32.java"

# interfaces
.implements Ljava/lang/Cloneable;
.implements Ljava/io/Externalizable;
.implements Ljava/lang/Iterable;
.implements Lcom/googlecode/javaewah32/BitmapStorage32;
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
        "Lcom/googlecode/javaewah32/BitmapStorage32;",
        "Lcom/googlecode/javaewah/LogicalElement<",
        "Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;",
        ">;"
    }
.end annotation


# static fields
.field public static final ADJUST_CONTAINER_SIZE_WHEN_AGGREGATING:Z = true

.field public static final WORD_IN_BITS:I = 0x20

.field static final serialVersionUID:J = 0x1L


# instance fields
.field final buffer:Lcom/googlecode/javaewah32/Buffer32;

.field private rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

.field private sizeInBits:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 93
    new-instance v0, Lcom/googlecode/javaewah32/IntArray;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/IntArray;-><init>()V

    invoke-direct {p0, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>(Lcom/googlecode/javaewah32/Buffer32;)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 3

    .line 110
    new-instance v0, Lcom/googlecode/javaewah32/IntArray;

    invoke-direct {v0, p1}, Lcom/googlecode/javaewah32/IntArray;-><init>(I)V

    invoke-direct {p0, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>(Lcom/googlecode/javaewah32/Buffer32;)V

    return-void
.end method

.method private constructor <init>(Lcom/googlecode/javaewah32/Buffer32;)V
    .registers 4

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2162
    iput-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    const/4 v0, 0x0

    .line 2167
    iput v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    .line 142
    iput-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    .line 143
    new-instance v1, Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-direct {v1, p1, v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/Buffer32;I)V

    iput-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .registers 5

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2162
    iput-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    const/4 v0, 0x0

    .line 2167
    iput v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    .line 122
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object p1

    .line 123
    invoke-virtual {p1, v0}, Ljava/nio/IntBuffer;->get(I)I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    const/4 v0, 0x1

    .line 124
    invoke-virtual {p1, v0}, Ljava/nio/IntBuffer;->get(I)I

    move-result v0

    add-int/lit8 v1, v0, 0x2

    .line 125
    invoke-virtual {p1, v1}, Ljava/nio/IntBuffer;->get(I)I

    move-result v1

    const/4 v2, 0x2

    .line 126
    invoke-virtual {p1, v2}, Ljava/nio/IntBuffer;->position(I)Ljava/nio/Buffer;

    .line 127
    new-instance v2, Lcom/googlecode/javaewah32/IntBufferWrapper;

    invoke-virtual {p1}, Ljava/nio/IntBuffer;->slice()Ljava/nio/IntBuffer;

    move-result-object p1

    invoke-direct {v2, p1, v0}, Lcom/googlecode/javaewah32/IntBufferWrapper;-><init>(Ljava/nio/IntBuffer;I)V

    iput-object v2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    .line 128
    new-instance p1, Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-direct {p1, v2, v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/Buffer32;I)V

    iput-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    return-void
.end method

.method public constructor <init>(Ljava/nio/IntBuffer;)V
    .registers 3

    .line 138
    new-instance v0, Lcom/googlecode/javaewah32/IntBufferWrapper;

    invoke-direct {v0, p1}, Lcom/googlecode/javaewah32/IntBufferWrapper;-><init>(Ljava/nio/IntBuffer;)V

    invoke-direct {p0, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>(Lcom/googlecode/javaewah32/Buffer32;)V

    return-void
.end method

.method public static varargs and([Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 7

    .line 1945
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_8

    .line 1946
    aget-object p0, p0, v1

    return-object p0

    .line 1947
    :cond_8
    array-length v0, p0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_15

    .line 1948
    aget-object v0, p0, v1

    aget-object p0, p0, v2

    invoke-virtual {v0, p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->and(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    move-result-object p0

    return-object p0

    .line 1949
    :cond_15
    invoke-static {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->calculateInitialSize([Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I

    move-result v0

    .line 1950
    new-instance v4, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v4, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>(I)V

    .line 1951
    new-instance v5, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v5, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>(I)V

    .line 1952
    aget-object v0, p0, v1

    aget-object v1, p0, v2

    invoke-virtual {v0, v1, v4}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->andToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V

    .line 1953
    :goto_2a
    array-length v0, p0

    if-ge v3, v0, :cond_3b

    .line 1954
    aget-object v0, p0, v3

    invoke-virtual {v4, v0, v5}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->andToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V

    .line 1955
    invoke-virtual {v5, v4}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->swap(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    .line 1956
    invoke-virtual {v5}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->clear()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2a

    :cond_3b
    return-object v4
.end method

.method public static varargs andCardinality([Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I
    .registers 3

    .line 1971
    array-length v0, p0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    const/4 v0, 0x0

    .line 1972
    aget-object p0, p0, v0

    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->cardinality()I

    move-result p0

    return p0

    .line 1973
    :cond_c
    new-instance v0, Lcom/googlecode/javaewah32/BitCounter32;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/BitCounter32;-><init>()V

    .line 1974
    invoke-static {v0, p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->andWithContainer(Lcom/googlecode/javaewah32/BitmapStorage32;[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    .line 1975
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/BitCounter32;->getCount()I

    move-result p0

    return p0
.end method

.method public static varargs andWithContainer(Lcom/googlecode/javaewah32/BitmapStorage32;[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
    .registers 8

    .line 1902
    array-length v0, p1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_40

    .line 1905
    array-length v0, p1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_11

    .line 1906
    aget-object v0, p1, v2

    aget-object p1, p1, v1

    invoke-virtual {v0, p1, p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->andToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V

    return-void

    .line 1909
    :cond_11
    invoke-static {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->calculateInitialSize([Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I

    move-result v0

    .line 1910
    new-instance v4, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v4, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>(I)V

    .line 1911
    new-instance v5, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v5, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>(I)V

    .line 1912
    aget-object v0, p1, v2

    aget-object v2, p1, v1

    invoke-virtual {v0, v2, v4}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->andToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V

    .line 1913
    :goto_26
    array-length v0, p1

    sub-int/2addr v0, v1

    if-ge v3, v0, :cond_38

    .line 1914
    aget-object v0, p1, v3

    invoke-virtual {v4, v0, v5}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->andToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V

    .line 1915
    invoke-virtual {v5, v4}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->swap(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    .line 1916
    invoke-virtual {v5}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->clear()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_26

    .line 1918
    :cond_38
    array-length v0, p1

    sub-int/2addr v0, v1

    aget-object p1, p1, v0

    invoke-virtual {v4, p1, p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->andToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V

    return-void

    .line 1903
    :cond_40
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Need at least one bitmap"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static varargs bitmapOf([I)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 5

    .line 1989
    new-instance v0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>()V

    .line 1990
    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_11

    aget v3, p0, v2

    .line 1991
    invoke-virtual {v0, v3}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->set(I)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_11
    return-object v0
.end method

.method private static varargs calculateInitialSize([Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I
    .registers 5

    .line 1923
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v1, v0, :cond_14

    aget-object v3, p0, v1

    .line 1924
    iget-object v3, v3, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v3}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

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

    add-int/lit8 p1, p1, 0x20

    .line 1521
    div-int/lit8 p1, p1, 0x20

    iget v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    add-int/lit8 v0, v0, 0x20

    add-int/lit8 v0, v0, -0x1

    div-int/lit8 v0, v0, 0x20

    sub-int/2addr p1, v0

    return p1
.end method

.method private extendAndSet(IZ)V
    .registers 7

    .line 1266
    invoke-direct {p0, p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->distanceInWords(I)I

    move-result v0

    add-int/lit8 v1, p1, 0x1

    .line 1267
    iput v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    const/4 v1, 0x0

    if-eqz p2, :cond_7b

    const/4 p2, 0x1

    if-lez v0, :cond_3d

    .line 1271
    iget-object v2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v2}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v2

    if-lez v2, :cond_30

    iget-object v2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v2}, Lcom/googlecode/javaewah32/Buffer32;->getLastWord()I

    move-result v2

    if-nez v2, :cond_30

    .line 1272
    iget-object v2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v2}, Lcom/googlecode/javaewah32/Buffer32;->removeLastWord()V

    .line 1273
    iget-object v2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v2}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v3

    sub-int/2addr v3, p2

    invoke-virtual {v2, v3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setNumberOfLiteralWords(I)V

    .line 1274
    invoke-direct {p0, v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->insertEmptyWord(Z)V

    :cond_30
    if-le v0, p2, :cond_36

    sub-int/2addr v0, p2

    .line 1277
    invoke-direct {p0, v1, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->fastaddStreamOfEmptyWords(ZI)V

    .line 1279
    :cond_36
    rem-int/lit8 v0, p1, 0x20

    shl-int v0, p2, v0

    invoke-direct {p0, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->insertLiteralWord(I)V

    .line 1281
    :cond_3d
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v0

    if-nez v0, :cond_56

    .line 1282
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v1

    sub-int/2addr v1, p2

    invoke-virtual {v0, v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningLength(I)V

    .line 1283
    rem-int/lit8 v0, p1, 0x20

    shl-int v0, p2, v0

    invoke-direct {p0, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->insertLiteralWord(I)V

    .line 1285
    :cond_56
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    rem-int/lit8 p1, p1, 0x20

    shl-int p1, p2, p1

    invoke-interface {v0, p1}, Lcom/googlecode/javaewah32/Buffer32;->orLastWord(I)V

    .line 1286
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {p1}, Lcom/googlecode/javaewah32/Buffer32;->getLastWord()I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_80

    .line 1287
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {p1}, Lcom/googlecode/javaewah32/Buffer32;->removeLastWord()V

    .line 1288
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    .line 1289
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v0

    sub-int/2addr v0, p2

    .line 1288
    invoke-virtual {p1, v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setNumberOfLiteralWords(I)V

    .line 1291
    invoke-direct {p0, p2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->insertEmptyWord(Z)V

    goto :goto_80

    :cond_7b
    if-lez v0, :cond_80

    .line 1295
    invoke-direct {p0, v1, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->fastaddStreamOfEmptyWords(ZI)V

    :cond_80
    :goto_80
    return-void
.end method

.method private fastaddStreamOfEmptyWords(ZI)V
    .registers 9

    .line 675
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, p1, :cond_18

    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->size()I

    move-result v0

    if-nez v0, :cond_18

    .line 676
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0, p1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningBit(Z)V

    goto :goto_3f

    .line 677
    :cond_18
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v0

    if-nez v0, :cond_28

    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    .line 678
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit()Z

    move-result v0

    if-eq v0, p1, :cond_3f

    .line 679
    :cond_28
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0, v1}, Lcom/googlecode/javaewah32/Buffer32;->push_back(I)V

    .line 680
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget-object v3, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v3}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v3

    sub-int/2addr v3, v2

    iput v3, v0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    if-eqz p1, :cond_3f

    .line 682
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0, v2}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningBit(Z)V

    .line 684
    :cond_3f
    :goto_3f
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v0

    const v3, 0xffff

    sub-int v4, v3, v0

    if-ge p2, v4, :cond_4d

    move v4, p2

    .line 689
    :cond_4d
    iget-object v5, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    add-int/2addr v0, v4

    invoke-virtual {v5, v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningLength(I)V

    sub-int/2addr p2, v4

    :goto_54
    if-lt p2, v3, :cond_74

    .line 692
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0, v1}, Lcom/googlecode/javaewah32/Buffer32;->push_back(I)V

    .line 693
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget-object v4, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v4}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v4

    sub-int/2addr v4, v2

    iput v4, v0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    if-eqz p1, :cond_6d

    .line 695
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0, v2}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningBit(Z)V

    .line 696
    :cond_6d
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0, v3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningLength(I)V

    sub-int/2addr p2, v3

    goto :goto_54

    :cond_74
    if-lez p2, :cond_92

    .line 700
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0, v1}, Lcom/googlecode/javaewah32/Buffer32;->push_back(I)V

    .line 701
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v1}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v1

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    if-eqz p1, :cond_8d

    .line 703
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {p1, v2}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningBit(Z)V

    .line 704
    :cond_8d
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {p1, p2}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningLength(I)V

    :cond_92
    return-void
.end method

.method private getReverseEWAHIterator()Lcom/googlecode/javaewah32/ReverseEWAHIterator32;
    .registers 3

    .line 729
    new-instance v0, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;

    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah32/ReverseEWAHIterator32;-><init>(Lcom/googlecode/javaewah32/Buffer32;)V

    return-object v0
.end method

.method private insertEmptyWord(Z)V
    .registers 7

    .line 217
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    .line 218
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_c

    move v0, v2

    goto :goto_d

    :cond_c
    move v0, v1

    .line 219
    :goto_d
    iget-object v3, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v3

    if-eqz v0, :cond_1c

    if-nez v3, :cond_1c

    .line 221
    iget-object v4, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v4, p1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningBit(Z)V

    :cond_1c
    if-eqz v0, :cond_32

    .line 223
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    .line 224
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit()Z

    move-result v0

    if-ne v0, p1, :cond_32

    const v0, 0xffff

    if-ge v3, v0, :cond_32

    .line 226
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    add-int/2addr v3, v2

    invoke-virtual {p1, v3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningLength(I)V

    return-void

    .line 229
    :cond_32
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0, v1}, Lcom/googlecode/javaewah32/Buffer32;->push_back(I)V

    .line 230
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v1}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v1

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    .line 231
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0, p1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningBit(Z)V

    .line 232
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {p1, v2}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningLength(I)V

    return-void
.end method

.method private insertLiteralWord(I)V
    .registers 5

    .line 253
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v0

    const/16 v1, 0x7fff

    const/4 v2, 0x1

    if-lt v0, v1, :cond_27

    .line 255
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/googlecode/javaewah32/Buffer32;->push_back(I)V

    .line 256
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v1}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v1

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    .line 257
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0, v2}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setNumberOfLiteralWords(I)V

    .line 258
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0, p1}, Lcom/googlecode/javaewah32/Buffer32;->push_back(I)V

    goto :goto_32

    .line 260
    :cond_27
    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    add-int/2addr v0, v2

    invoke-virtual {v1, v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setNumberOfLiteralWords(I)V

    .line 261
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0, p1}, Lcom/googlecode/javaewah32/Buffer32;->push_back(I)V

    :goto_32
    return-void
.end method

.method private locateAndSet(IZ)V
    .registers 13

    .line 1308
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v0

    const/4 v1, 0x0

    move v5, v1

    move v6, v5

    :goto_9
    if-ge v6, v0, :cond_3b

    .line 1310
    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-static {v1, v6}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength(Lcom/googlecode/javaewah32/Buffer32;I)I

    move-result v7

    .line 1311
    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-static {v1, v6}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit(Lcom/googlecode/javaewah32/Buffer32;I)Z

    move-result v8

    .line 1312
    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-static {v1, v6}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords(Lcom/googlecode/javaewah32/Buffer32;I)I

    move-result v9

    mul-int/lit8 v1, v7, 0x20

    add-int/2addr v1, v5

    if-ge p1, v1, :cond_29

    move-object v2, p0

    move v3, p2

    move v4, p1

    .line 1315
    invoke-direct/range {v2 .. v9}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->setInRunningLength(ZIIIIZI)V

    return-void

    :cond_29
    mul-int/lit8 v2, v9, 0x20

    add-int v5, v1, v2

    if-ge p1, v5, :cond_37

    move-object v2, p0

    move v3, p2

    move v4, p1

    move v5, v1

    .line 1321
    invoke-direct/range {v2 .. v9}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->setInLiteralWords(ZIIIIZI)V

    return-void

    :cond_37
    add-int/lit8 v9, v9, 0x1

    add-int/2addr v6, v9

    goto :goto_9

    :cond_3b
    return-void
.end method

.method static varargs maxSizeInBits([Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I
    .registers 5

    .line 1569
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v1, v0, :cond_12

    aget-object v3, p0, v1

    .line 1570
    invoke-virtual {v3}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_12
    return v2
.end method

.method private mergeLiteralWordInCurrentRunningLength(ZZII)Z
    .registers 5

    if-eq p1, p2, :cond_4

    if-nez p3, :cond_8

    :cond_4
    const/4 p1, 0x1

    if-ne p4, p1, :cond_8

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    :goto_9
    return p1
.end method

.method private mergeLiteralWordInNextRunningLength(ZIII)Z
    .registers 7

    add-int/2addr p3, p2

    const/4 v0, 0x1

    add-int/2addr p3, v0

    const/4 v1, 0x0

    if-ne p2, p4, :cond_21

    .line 1403
    iget-object p2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {p2}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result p2

    if-ge p3, p2, :cond_21

    .line 1404
    iget-object p2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-static {p2, p3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength(Lcom/googlecode/javaewah32/Buffer32;I)I

    move-result p2

    .line 1405
    iget-object p4, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-static {p4, p3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit(Lcom/googlecode/javaewah32/Buffer32;I)Z

    move-result p3

    if-eq p1, p3, :cond_20

    if-nez p2, :cond_1f

    goto :goto_20

    :cond_1f
    move v0, v1

    :cond_20
    :goto_20
    return v0

    :cond_21
    return v1
.end method

.method public static varargs or([Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 1

    .line 2048
    invoke-static {p0}, Lcom/googlecode/javaewah32/FastAggregation32;->or([Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    move-result-object p0

    return-object p0
.end method

.method public static varargs orCardinality([Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I
    .registers 3

    .line 2078
    array-length v0, p0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    const/4 v0, 0x0

    .line 2079
    aget-object p0, p0, v0

    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->cardinality()I

    move-result p0

    return p0

    .line 2080
    :cond_c
    new-instance v0, Lcom/googlecode/javaewah32/BitCounter32;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/BitCounter32;-><init>()V

    .line 2081
    invoke-static {v0, p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->orWithContainer(Lcom/googlecode/javaewah32/BitmapStorage32;[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    .line 2082
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/BitCounter32;->getCount()I

    move-result p0

    return p0
.end method

.method public static varargs orWithContainer(Lcom/googlecode/javaewah32/BitmapStorage32;[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
    .registers 4

    .line 2006
    array-length v0, p1

    const/4 v1, 0x2

    if-lt v0, v1, :cond_8

    .line 2011
    invoke-static {p0, p1}, Lcom/googlecode/javaewah32/FastAggregation32;->orToContainer(Lcom/googlecode/javaewah32/BitmapStorage32;[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    return-void

    .line 2007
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

    const v0, 0x7fffffdf

    if-gt p1, v0, :cond_14

    if-ltz p1, :cond_14

    .line 1251
    iget v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    if-ge p1, v0, :cond_f

    .line 1252
    invoke-direct {p0, p1, p2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->locateAndSet(IZ)V

    goto :goto_12

    .line 1254
    :cond_f
    invoke-direct {p0, p1, p2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->extendAndSet(IZ)V

    :goto_12
    const/4 p1, 0x1

    return p1

    .line 1247
    :cond_14
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    const-string p2, "Position should be between 0 and 2147483615"

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private setInLiteralWords(ZIIIIZI)V
    .registers 13

    sub-int p3, p2, p3

    .line 1352
    div-int/lit8 p3, p3, 0x20

    const/4 v0, 0x1

    add-int/2addr p3, v0

    .line 1353
    rem-int/lit8 p2, p2, 0x20

    shl-int p2, v0, p2

    if-eqz p1, :cond_14

    .line 1355
    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    add-int v2, p4, p3

    invoke-interface {v1, v2, p2}, Lcom/googlecode/javaewah32/Buffer32;->orWord(II)V

    goto :goto_1c

    .line 1357
    :cond_14
    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    add-int v2, p4, p3

    not-int p2, p2

    invoke-interface {v1, v2, p2}, Lcom/googlecode/javaewah32/Buffer32;->andWord(II)V

    :goto_1c
    if-eqz p1, :cond_20

    const/4 p2, -0x1

    goto :goto_21

    :cond_20
    const/4 p2, 0x0

    .line 1360
    :goto_21
    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    add-int v2, p4, p3

    invoke-interface {v1, v2}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v1

    if-ne v1, p2, :cond_c0

    .line 1361
    invoke-direct {p0, p1, p6, p5, p3}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->mergeLiteralWordInCurrentRunningLength(ZZII)Z

    move-result p2

    .line 1362
    invoke-direct {p0, p1, p7, p4, p3}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->mergeLiteralWordInNextRunningLength(ZIII)Z

    move-result v1

    const/4 v3, 0x2

    if-eqz p2, :cond_5e

    if-eqz v1, :cond_5e

    .line 1364
    iget-object p2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    add-int/lit8 p3, p4, 0x2

    invoke-static {p2, p3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength(Lcom/googlecode/javaewah32/Buffer32;I)I

    move-result p2

    .line 1365
    iget-object p6, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-static {p6, p3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords(Lcom/googlecode/javaewah32/Buffer32;I)I

    move-result p6

    .line 1366
    iget-object p7, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {p7, p4, v3}, Lcom/googlecode/javaewah32/Buffer32;->collapse(II)V

    add-int/2addr p5, v0

    add-int/2addr p5, p2

    .line 1367
    invoke-direct {p0, p4, p1, p5, p6}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->setRLWInfo(IZII)V

    .line 1368
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget p1, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    if-lt p1, p3, :cond_c0

    .line 1369
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget p2, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    sub-int/2addr p2, v3

    iput p2, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    goto :goto_c0

    :cond_5e
    if-eqz p2, :cond_7b

    .line 1372
    iget-object p2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    add-int/lit8 p3, p4, 0x1

    invoke-interface {p2, p3, v0}, Lcom/googlecode/javaewah32/Buffer32;->collapse(II)V

    add-int/2addr p5, v0

    sub-int/2addr p7, v0

    .line 1373
    invoke-direct {p0, p4, p1, p5, p7}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->setRLWInfo(IZII)V

    .line 1374
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget p1, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    add-int/2addr p4, v3

    if-lt p1, p4, :cond_c0

    .line 1375
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget p2, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    sub-int/2addr p2, v0

    iput p2, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    goto :goto_c0

    :cond_7b
    if-eqz v1, :cond_aa

    add-int p2, p4, p7

    add-int/2addr p2, v0

    .line 1379
    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-static {v1, p2}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength(Lcom/googlecode/javaewah32/Buffer32;I)I

    move-result v1

    .line 1380
    iget-object v3, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-static {v3, p2}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords(Lcom/googlecode/javaewah32/Buffer32;I)I

    move-result v3

    .line 1381
    iget-object v4, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v4, v2, v0}, Lcom/googlecode/javaewah32/Buffer32;->collapse(II)V

    add-int/lit8 v4, p7, -0x1

    .line 1382
    invoke-direct {p0, p4, p6, p5, v4}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->setRLWInfo(IZII)V

    add-int/2addr v1, v0

    .line 1383
    invoke-direct {p0, v2, p1, v1, v3}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->setRLWInfo(IZII)V

    .line 1384
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget p1, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    if-lt p1, p2, :cond_c0

    .line 1385
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget p2, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    add-int/2addr p7, v0

    sub-int/2addr p7, p3

    sub-int/2addr p2, p7

    iput p2, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    goto :goto_c0

    :cond_aa
    add-int/lit8 p2, p3, -0x1

    .line 1388
    invoke-direct {p0, p4, p6, p5, p2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->setRLWInfo(IZII)V

    sub-int/2addr p7, p3

    .line 1389
    invoke-direct {p0, v2, p1, v0, p7}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->setRLWInfo(IZII)V

    .line 1390
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget p1, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    if-ne p1, p4, :cond_c0

    .line 1391
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget p2, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    add-int/2addr p2, p3

    iput p2, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    :cond_c0
    :goto_c0
    return-void
.end method

.method private setInRunningLength(ZIIIIZI)V
    .registers 13

    if-eq p1, p6, :cond_4f

    sub-int p3, p2, p3

    .line 1331
    div-int/lit8 p3, p3, 0x20

    const/4 v0, 0x1

    add-int/2addr p3, v0

    const/4 v1, 0x2

    if-ne p3, p5, :cond_d

    move v2, v0

    goto :goto_e

    :cond_d
    move v2, v1

    .line 1333
    :goto_e
    iget-object v3, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    add-int/lit8 v4, p4, 0x1

    invoke-interface {v3, v4, v2}, Lcom/googlecode/javaewah32/Buffer32;->expand(II)V

    .line 1334
    rem-int/lit8 p2, p2, 0x20

    shl-int p2, v0, p2

    .line 1335
    iget-object v3, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    if-eqz p1, :cond_1e

    goto :goto_1f

    :cond_1e
    not-int p2, p2

    :goto_1f
    invoke-interface {v3, v4, p2}, Lcom/googlecode/javaewah32/Buffer32;->setWord(II)V

    .line 1336
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget p1, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    if-lt p1, v4, :cond_2f

    .line 1337
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget p2, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    add-int/2addr p2, v2

    iput p2, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    :cond_2f
    if-ne v2, v0, :cond_37

    sub-int/2addr p5, v0

    add-int/2addr p7, v0

    .line 1340
    invoke-direct {p0, p4, p6, p5, p7}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->setRLWInfo(IZII)V

    goto :goto_4f

    :cond_37
    add-int/lit8 p1, p3, -0x1

    .line 1342
    invoke-direct {p0, p4, p6, p1, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->setRLWInfo(IZII)V

    add-int/lit8 p1, p4, 0x2

    sub-int/2addr p5, p3

    .line 1343
    invoke-direct {p0, p1, p6, p5, p7}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->setRLWInfo(IZII)V

    .line 1344
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget p1, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    if-ne p1, p4, :cond_4f

    .line 1345
    iget-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget p2, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    add-int/2addr p2, v1

    iput p2, p1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    :cond_4f
    :goto_4f
    return-void
.end method

.method private setRLWInfo(IZII)V
    .registers 6

    .line 1412
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-static {v0, p1, p2}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningBit(Lcom/googlecode/javaewah32/Buffer32;IZ)V

    .line 1413
    iget-object p2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-static {p2, p1, p3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningLength(Lcom/googlecode/javaewah32/Buffer32;II)V

    .line 1414
    iget-object p2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-static {p2, p1, p4}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setNumberOfLiteralWords(Lcom/googlecode/javaewah32/Buffer32;II)V

    return-void
.end method

.method public static varargs threshold(I[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 3

    .line 1562
    new-instance v0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>()V

    .line 1563
    invoke-static {v0, p0, p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->thresholdWithContainer(Lcom/googlecode/javaewah32/BitmapStorage32;I[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    return-object v0
.end method

.method public static varargs thresholdWithContainer(Lcom/googlecode/javaewah32/BitmapStorage32;I[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
    .registers 5

    .line 1589
    new-instance v0, Lcom/googlecode/javaewah32/symmetric/RunningBitmapMerge32;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/symmetric/RunningBitmapMerge32;-><init>()V

    new-instance v1, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;

    invoke-direct {v1, p1}, Lcom/googlecode/javaewah32/symmetric/ThresholdFuncBitmap32;-><init>(I)V

    invoke-virtual {v0, v1, p0, p2}, Lcom/googlecode/javaewah32/symmetric/RunningBitmapMerge32;->symmetric(Lcom/googlecode/javaewah32/symmetric/UpdateableBitmapFunction32;Lcom/googlecode/javaewah32/BitmapStorage32;[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    return-void
.end method

.method public static varargs xor([Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 1

    .line 2066
    invoke-static {p0}, Lcom/googlecode/javaewah32/FastAggregation32;->xor([Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    move-result-object p0

    return-object p0
.end method

.method public static varargs xorWithContainer(Lcom/googlecode/javaewah32/BitmapStorage32;[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
    .registers 4

    .line 2025
    array-length v0, p1

    const/4 v1, 0x2

    if-lt v0, v1, :cond_8

    .line 2030
    invoke-static {p0, p1}, Lcom/googlecode/javaewah32/FastAggregation32;->xorToContainer(Lcom/googlecode/javaewah32/BitmapStorage32;[Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    return-void

    .line 2026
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
.method public add(I)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 152
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->addWord(I)V

    return-void
.end method

.method public add(II)V
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 163
    invoke-virtual {p0, p1, p2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->addWord(II)V

    return-void
.end method

.method public addLiteralWord(I)V
    .registers 3

    .line 243
    iget v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    add-int/lit8 v0, v0, 0x20

    iput v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    .line 244
    invoke-direct {p0, p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->insertLiteralWord(I)V

    return-void
.end method

.method public addStreamOfEmptyWords(ZI)V
    .registers 5

    if-nez p2, :cond_3

    return-void

    .line 308
    :cond_3
    iget v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    mul-int/lit8 v1, p2, 0x20

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    .line 309
    invoke-direct {p0, p1, p2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->fastaddStreamOfEmptyWords(ZI)V

    return-void
.end method

.method public addStreamOfLiteralWords(Lcom/googlecode/javaewah32/Buffer32;II)V
    .registers 7

    :cond_0
    :goto_0
    if-lez p3, :cond_35

    .line 279
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v0

    rsub-int v1, v0, 0x7fff

    if-ge p3, v1, :cond_d

    move v1, p3

    .line 284
    :cond_d
    iget-object v2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    add-int/2addr v0, v1

    invoke-virtual {v2, v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setNumberOfLiteralWords(I)V

    sub-int/2addr p3, v1

    .line 286
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0, p1, p2, v1}, Lcom/googlecode/javaewah32/Buffer32;->push_back(Lcom/googlecode/javaewah32/Buffer32;II)V

    .line 287
    iget v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    mul-int/lit8 v1, v1, 0x20

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    if-lez p3, :cond_0

    .line 289
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/googlecode/javaewah32/Buffer32;->push_back(I)V

    .line 290
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v1}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    goto :goto_0

    :cond_35
    return-void
.end method

.method public addStreamOfNegatedLiteralWords(Lcom/googlecode/javaewah32/Buffer32;II)V
    .registers 7

    :cond_0
    :goto_0
    if-lez p3, :cond_35

    .line 326
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    .line 327
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v0

    rsub-int v1, v0, 0x7fff

    if-ge p3, v1, :cond_d

    move v1, p3

    .line 332
    :cond_d
    iget-object v2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    add-int/2addr v0, v1

    invoke-virtual {v2, v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setNumberOfLiteralWords(I)V

    sub-int/2addr p3, v1

    .line 335
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0, p1, p2, v1}, Lcom/googlecode/javaewah32/Buffer32;->negative_push_back(Lcom/googlecode/javaewah32/Buffer32;II)V

    .line 336
    iget v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    mul-int/lit8 v1, v1, 0x20

    add-int/2addr v0, v1

    iput v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    if-lez p3, :cond_0

    .line 338
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/googlecode/javaewah32/Buffer32;->push_back(I)V

    .line 339
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v1}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    goto :goto_0

    :cond_35
    return-void
.end method

.method public addWord(I)V
    .registers 3

    const/16 v0, 0x20

    .line 187
    invoke-virtual {p0, p1, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->addWord(II)V

    return-void
.end method

.method public addWord(II)V
    .registers 4

    .line 201
    iget v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    add-int/2addr v0, p2

    iput v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    if-nez p1, :cond_c

    const/4 p1, 0x0

    .line 203
    invoke-direct {p0, p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->insertEmptyWord(Z)V

    goto :goto_17

    :cond_c
    const/4 p2, -0x1

    if-ne p1, p2, :cond_14

    const/4 p1, 0x1

    .line 205
    invoke-direct {p0, p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->insertEmptyWord(Z)V

    goto :goto_17

    .line 207
    :cond_14
    invoke-direct {p0, p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->insertLiteralWord(I)V

    :goto_17
    return-void
.end method

.method public and(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 4

    .line 360
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v0

    iget-object v1, p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v1}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v1

    if-le v0, v1, :cond_15

    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v0

    goto :goto_1b

    .line 361
    :cond_15
    iget-object v0, p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v0

    .line 362
    :goto_1b
    new-instance v1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v1, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>(I)V

    .line 363
    invoke-virtual {p0, p1, v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->andToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V

    return-object v1
.end method

.method public bridge synthetic and(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 85
    check-cast p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->and(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    move-result-object p1

    return-object p1
.end method

.method public andCardinality(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I
    .registers 3

    .line 444
    new-instance v0, Lcom/googlecode/javaewah32/BitCounter32;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/BitCounter32;-><init>()V

    .line 445
    invoke-virtual {p0, p1, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->andToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V

    .line 446
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/BitCounter32;->getCount()I

    move-result p1

    return p1
.end method

.method public andNot(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 4

    .line 465
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v0

    iget-object v1, p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v1}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v1

    if-le v0, v1, :cond_15

    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v0

    goto :goto_1b

    .line 466
    :cond_15
    iget-object v0, p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v0

    .line 467
    :goto_1b
    new-instance v1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v1, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>(I)V

    .line 468
    invoke-virtual {p0, p1, v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->andNotToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V

    return-object v1
.end method

.method public bridge synthetic andNot(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 85
    check-cast p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->andNot(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    move-result-object p1

    return-object p1
.end method

.method public andNotCardinality(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I
    .registers 3

    .line 560
    new-instance v0, Lcom/googlecode/javaewah32/BitCounter32;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/BitCounter32;-><init>()V

    .line 561
    invoke-virtual {p0, p1, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->andNotToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V

    .line 562
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/BitCounter32;->getCount()I

    move-result p1

    return p1
.end method

.method public andNotToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V
    .registers 11

    .line 487
    invoke-interface {p2}, Lcom/googlecode/javaewah32/BitmapStorage32;->clear()V

    .line 488
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v0

    .line 489
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v1

    .line 490
    new-instance v2, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-direct {v2, v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/EWAHIterator32;)V

    .line 492
    new-instance v0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/EWAHIterator32;)V

    .line 494
    :cond_15
    :goto_15
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v1, :cond_b5

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v1

    if-lez v1, :cond_b5

    .line 495
    :goto_23
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    if-gtz v1, :cond_57

    .line 496
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    if-lez v1, :cond_30

    goto :goto_57

    .line 530
    :cond_30
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v1

    .line 531
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v3

    .line 529
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-lez v1, :cond_15

    :goto_3e
    if-ge v4, v1, :cond_50

    .line 534
    invoke-virtual {v2, v4}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getLiteralWordAt(I)I

    move-result v3

    .line 535
    invoke-virtual {v0, v4}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getLiteralWordAt(I)I

    move-result v5

    not-int v5, v5

    and-int/2addr v3, v5

    .line 534
    invoke-interface {p2, v3}, Lcom/googlecode/javaewah32/BitmapStorage32;->addWord(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_3e

    .line 536
    :cond_50
    invoke-virtual {v2, v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardLiteralWords(I)V

    .line 537
    invoke-virtual {v0, v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardLiteralWords(I)V

    goto :goto_15

    .line 498
    :cond_57
    :goto_57
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    .line 499
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v5

    if-ge v1, v5, :cond_63

    move v1, v3

    goto :goto_64

    :cond_63
    move v1, v4

    :goto_64
    if-eqz v1, :cond_68

    move-object v5, v2

    goto :goto_69

    :cond_68
    move-object v5, v0

    :goto_69
    if-eqz v1, :cond_6d

    move-object v6, v0

    goto :goto_6e

    :cond_6d
    move-object v6, v2

    .line 504
    :goto_6e
    invoke-virtual {v6}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningBit()Z

    move-result v7

    if-eqz v7, :cond_76

    if-nez v1, :cond_7e

    .line 505
    :cond_76
    invoke-virtual {v6}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningBit()Z

    move-result v7

    if-nez v7, :cond_8d

    if-nez v1, :cond_8d

    .line 507
    :cond_7e
    invoke-virtual {v6}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    .line 506
    invoke-interface {p2, v4, v1}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 509
    invoke-virtual {v6}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    .line 508
    invoke-virtual {v5, v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardFirstWords(I)V

    goto :goto_b0

    :cond_8d
    if-eqz v1, :cond_a0

    .line 513
    invoke-virtual {v6}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    .line 512
    invoke-virtual {v5, p2, v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discharge(Lcom/googlecode/javaewah32/BitmapStorage32;I)I

    move-result v1

    .line 515
    invoke-virtual {v6}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v5

    sub-int/2addr v5, v1

    .line 514
    invoke-interface {p2, v4, v5}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    goto :goto_b0

    .line 521
    :cond_a0
    invoke-virtual {v6}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    .line 519
    invoke-virtual {v5, p2, v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->dischargeNegated(Lcom/googlecode/javaewah32/BitmapStorage32;I)I

    move-result v1

    .line 523
    invoke-virtual {v6}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v5

    sub-int/2addr v5, v1

    .line 522
    invoke-interface {p2, v3, v5}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 527
    :goto_b0
    invoke-virtual {v6}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardRunningWords()V

    goto/16 :goto_23

    .line 540
    :cond_b5
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v1

    if-lez v1, :cond_bc

    goto :goto_bd

    :cond_bc
    move v3, v4

    :goto_bd
    if-eqz v3, :cond_c0

    goto :goto_c1

    :cond_c0
    move-object v2, v0

    :goto_c1
    if-eqz v3, :cond_c6

    .line 543
    invoke-virtual {v2, p2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discharge(Lcom/googlecode/javaewah32/BitmapStorage32;)V

    .line 545
    :cond_c6
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits()I

    move-result v0

    .line 546
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits()I

    move-result p1

    .line 545
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-interface {p2, p1}, Lcom/googlecode/javaewah32/BitmapStorage32;->setSizeInBitsWithinLastWord(I)V

    return-void
.end method

.method public andToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V
    .registers 9

    .line 383
    invoke-interface {p2}, Lcom/googlecode/javaewah32/BitmapStorage32;->clear()V

    .line 384
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v0

    .line 385
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v1

    .line 386
    new-instance v2, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-direct {v2, v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/EWAHIterator32;)V

    .line 388
    new-instance v0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/EWAHIterator32;)V

    .line 390
    :cond_15
    :goto_15
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v1

    if-lez v1, :cond_95

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v1

    if-lez v1, :cond_95

    .line 391
    :goto_21
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    const/4 v3, 0x0

    if-gtz v1, :cond_55

    .line 392
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    if-lez v1, :cond_2f

    goto :goto_55

    .line 417
    :cond_2f
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v1

    .line 418
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v4

    .line 416
    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-lez v1, :cond_15

    :goto_3d
    if-ge v3, v1, :cond_4e

    .line 421
    invoke-virtual {v2, v3}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getLiteralWordAt(I)I

    move-result v4

    .line 422
    invoke-virtual {v0, v3}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getLiteralWordAt(I)I

    move-result v5

    and-int/2addr v4, v5

    .line 421
    invoke-interface {p2, v4}, Lcom/googlecode/javaewah32/BitmapStorage32;->addWord(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_3d

    .line 423
    :cond_4e
    invoke-virtual {v2, v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardLiteralWords(I)V

    .line 424
    invoke-virtual {v0, v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardLiteralWords(I)V

    goto :goto_15

    .line 394
    :cond_55
    :goto_55
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    .line 395
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v4

    if-ge v1, v4, :cond_61

    const/4 v1, 0x1

    goto :goto_62

    :cond_61
    move v1, v3

    :goto_62
    if-eqz v1, :cond_66

    move-object v4, v2

    goto :goto_67

    :cond_66
    move-object v4, v0

    :goto_67
    if-eqz v1, :cond_6b

    move-object v1, v0

    goto :goto_6c

    :cond_6b
    move-object v1, v2

    .line 400
    :goto_6c
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningBit()Z

    move-result v5

    if-nez v5, :cond_81

    .line 402
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v5

    .line 401
    invoke-interface {p2, v3, v5}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 404
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v3

    .line 403
    invoke-virtual {v4, v3}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardFirstWords(I)V

    goto :goto_91

    .line 408
    :cond_81
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v5

    .line 406
    invoke-virtual {v4, p2, v5}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discharge(Lcom/googlecode/javaewah32/BitmapStorage32;I)I

    move-result v4

    .line 410
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v5

    sub-int/2addr v5, v4

    .line 409
    invoke-interface {p2, v3, v5}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 414
    :goto_91
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardRunningWords()V

    goto :goto_21

    .line 429
    :cond_95
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits()I

    move-result v0

    .line 430
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits()I

    move-result p1

    .line 429
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-interface {p2, p1}, Lcom/googlecode/javaewah32/BitmapStorage32;->setSizeInBitsWithinLastWord(I)V

    return-void
.end method

.method public cardinality()I
    .registers 9

    .line 573
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 574
    :cond_6
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3a

    .line 575
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->next()Lcom/googlecode/javaewah32/RunningLengthWord32;

    move-result-object v3

    .line 576
    invoke-virtual {v3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit()Z

    move-result v4

    if-eqz v4, :cond_1d

    .line 578
    invoke-virtual {v3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v4

    mul-int/lit8 v4, v4, 0x20

    add-int/2addr v2, v4

    .line 580
    :cond_1d
    invoke-virtual {v3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v3

    .line 581
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->literalWords()I

    move-result v4

    move v5, v1

    :goto_26
    if-ge v5, v3, :cond_6

    .line 583
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->buffer()Lcom/googlecode/javaewah32/Buffer32;

    move-result-object v6

    add-int v7, v4, v5

    invoke-interface {v6, v7}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->bitCount(I)I

    move-result v6

    add-int/2addr v2, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_26

    :cond_3a
    return v2
.end method

.method public chunkIterator()Lcom/googlecode/javaewah/ChunkIterator;
    .registers 4

    .line 908
    new-instance v0, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;

    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v1

    iget v2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    invoke-direct {v0, v1, v2}, Lcom/googlecode/javaewah32/ChunkIteratorImpl32;-><init>(Lcom/googlecode/javaewah32/EWAHIterator32;I)V

    return-object v0
.end method

.method public clear()V
    .registers 3

    const/4 v0, 0x0

    .line 594
    iput v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    .line 595
    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v1}, Lcom/googlecode/javaewah32/Buffer32;->clear()V

    .line 596
    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iput v0, v1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    return-void
.end method

.method public clear(I)Z
    .registers 3

    const/4 v0, 0x0

    .line 1214
    invoke-direct {p0, p1, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->set(IZ)Z

    move-result p1

    return p1
.end method

.method public clearIntIterator()Lcom/googlecode/javaewah/IntIterator;
    .registers 4

    .line 897
    new-instance v0, Lcom/googlecode/javaewah32/ClearIntIterator32;

    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v1

    iget v2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    invoke-direct {v0, v1, v2}, Lcom/googlecode/javaewah32/ClearIntIterator32;-><init>(Lcom/googlecode/javaewah32/EWAHIterator32;I)V

    return-object v0
.end method

.method public clone()Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 604
    new-instance v0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v1}, Lcom/googlecode/javaewah32/Buffer32;->clone()Lcom/googlecode/javaewah32/Buffer32;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>(Lcom/googlecode/javaewah32/Buffer32;)V

    .line 605
    iget v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    iput v1, v0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    .line 606
    new-instance v1, Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget-object v2, v0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    iget-object v3, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget v3, v3, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    invoke-direct {v1, v2, v3}, Lcom/googlecode/javaewah32/RunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/Buffer32;I)V

    iput-object v1, v0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 85
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->clone()Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    move-result-object v0

    return-object v0
.end method

.method public compose(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 4

    .line 1844
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v0

    .line 1845
    new-instance v1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v1, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>(I)V

    .line 1846
    invoke-virtual {p0, p1, v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->composeToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    return-object v1
.end method

.method public bridge synthetic compose(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 85
    check-cast p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->compose(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    move-result-object p1

    return-object p1
.end method

.method public composeToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
    .registers 8

    .line 1870
    invoke-virtual {p2}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->clear()V

    .line 1871
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->chunkIterator()Lcom/googlecode/javaewah/ChunkIterator;

    move-result-object v0

    .line 1872
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->chunkIterator()Lcom/googlecode/javaewah/ChunkIterator;

    move-result-object p1

    const/4 v1, 0x0

    move v2, v1

    .line 1874
    :goto_d
    invoke-interface {v0}, Lcom/googlecode/javaewah/ChunkIterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_46

    invoke-interface {p1}, Lcom/googlecode/javaewah/ChunkIterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_46

    .line 1875
    invoke-interface {v0}, Lcom/googlecode/javaewah/ChunkIterator;->nextBit()Z

    move-result v3

    if-nez v3, :cond_2b

    .line 1876
    invoke-interface {v0}, Lcom/googlecode/javaewah/ChunkIterator;->nextLength()I

    move-result v3

    add-int/2addr v2, v3

    .line 1878
    invoke-virtual {p2, v2, v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->setSizeInBits(IZ)Z

    .line 1879
    invoke-interface {v0, v3}, Lcom/googlecode/javaewah/ChunkIterator;->move(I)V

    goto :goto_d

    .line 1881
    :cond_2b
    invoke-interface {v0}, Lcom/googlecode/javaewah/ChunkIterator;->nextLength()I

    move-result v3

    invoke-interface {p1}, Lcom/googlecode/javaewah/ChunkIterator;->nextLength()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int/2addr v2, v3

    .line 1883
    invoke-interface {p1}, Lcom/googlecode/javaewah/ChunkIterator;->nextBit()Z

    move-result v4

    invoke-virtual {p2, v2, v4}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->setSizeInBits(IZ)Z

    .line 1884
    invoke-interface {v0, v3}, Lcom/googlecode/javaewah/ChunkIterator;->move(I)V

    .line 1885
    invoke-interface {p1, v3}, Lcom/googlecode/javaewah/ChunkIterator;->move(I)V

    goto :goto_d

    .line 1888
    :cond_46
    iget p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    invoke-virtual {p2, p1, v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->setSizeInBits(IZ)Z

    return-void
.end method

.method public deserialize(Ljava/io/DataInput;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 635
    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result v0

    iput v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    .line 636
    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result v0

    .line 637
    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v1}, Lcom/googlecode/javaewah32/Buffer32;->clear()V

    .line 638
    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v1}, Lcom/googlecode/javaewah32/Buffer32;->removeLastWord()V

    .line 639
    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v1, v0}, Lcom/googlecode/javaewah32/Buffer32;->ensureCapacity(I)V

    const/4 v1, 0x0

    :goto_1a
    if-ge v1, v0, :cond_28

    .line 641
    iget-object v2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/googlecode/javaewah32/Buffer32;->push_back(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    .line 643
    :cond_28
    new-instance v0, Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result p1

    invoke-direct {v0, v1, p1}, Lcom/googlecode/javaewah32/RunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/Buffer32;I)V

    iput-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 4

    .line 654
    instance-of v0, p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    .line 656
    :try_start_5
    check-cast p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    new-instance v0, Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32;-><init>()V

    invoke-virtual {p0, p1, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->xorToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V
    :try_end_f
    .catch Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32$NonEmptyException; {:try_start_5 .. :try_end_f} :catch_11

    const/4 p1, 0x1

    return p1

    :catch_11
    :cond_11
    return v1
.end method

.method public get(I)Z
    .registers 7

    const/4 v0, 0x0

    if-ltz p1, :cond_3a

    .line 1144
    iget v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    if-lt p1, v1, :cond_8

    goto :goto_3a

    .line 1147
    :cond_8
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getIteratingRLW()Lcom/googlecode/javaewah32/IteratingRLW32;

    move-result-object v1

    .line 1148
    div-int/lit8 v2, p1, 0x20

    move v3, v0

    :goto_f
    if-gt v3, v2, :cond_3a

    .line 1150
    invoke-interface {v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v4

    add-int/2addr v3, v4

    if-ge v2, v3, :cond_1d

    .line 1152
    invoke-interface {v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result p1

    return p1

    .line 1154
    :cond_1d
    invoke-interface {v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result v4

    add-int/2addr v4, v3

    if-ge v2, v4, :cond_31

    sub-int/2addr v2, v3

    .line 1155
    invoke-interface {v1, v2}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v1

    const/4 v2, 0x1

    shl-int p1, v2, p1

    and-int/2addr p1, v1

    if-eqz p1, :cond_30

    move v0, v2

    :cond_30
    return v0

    .line 1159
    :cond_31
    invoke-interface {v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result v4

    add-int/2addr v3, v4

    .line 1160
    invoke-interface {v1}, Lcom/googlecode/javaewah32/IteratingRLW32;->next()Z

    goto :goto_f

    :cond_3a
    :goto_3a
    return v0
.end method

.method public getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;
    .registers 3

    .line 717
    new-instance v0, Lcom/googlecode/javaewah32/EWAHIterator32;

    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah32/EWAHIterator32;-><init>(Lcom/googlecode/javaewah32/Buffer32;)V

    return-object v0
.end method

.method public getFirstSetBit()I
    .registers 12

    .line 1173
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_8
    if-ge v1, v0, :cond_4b

    .line 1175
    iget-object v3, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-static {v3, v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength(Lcom/googlecode/javaewah32/Buffer32;I)I

    move-result v3

    .line 1176
    iget-object v4, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-static {v4, v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit(Lcom/googlecode/javaewah32/Buffer32;I)Z

    move-result v4

    if-lez v3, :cond_1d

    if-eqz v4, :cond_1d

    mul-int/lit8 v2, v2, 0x20

    return v2

    :cond_1d
    add-int/2addr v2, v3

    .line 1181
    iget-object v3, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-static {v3, v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords(Lcom/googlecode/javaewah32/Buffer32;I)I

    move-result v3

    add-int/lit8 v4, v1, 0x1

    move v5, v4

    :goto_27
    add-int v6, v1, v3

    if-gt v5, v6, :cond_49

    .line 1183
    iget-object v6, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v6, v5}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v6

    int-to-long v7, v6

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-eqz v7, :cond_44

    neg-int v0, v6

    and-int/2addr v0, v6

    mul-int/lit8 v2, v2, 0x20

    add-int/lit8 v0, v0, -0x1

    .line 1189
    invoke-static {v0}, Ljava/lang/Integer;->bitCount(I)I

    move-result v0

    add-int/2addr v2, v0

    return v2

    :cond_44
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_27

    :cond_49
    move v1, v4

    goto :goto_8

    :cond_4b
    const/4 v0, -0x1

    return v0
.end method

.method public getIteratingRLW()Lcom/googlecode/javaewah32/IteratingRLW32;
    .registers 2

    .line 752
    new-instance v0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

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

    .line 761
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->toList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .registers 11

    .line 817
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 818
    :cond_6
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_41

    .line 819
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->next()Lcom/googlecode/javaewah32/RunningLengthWord32;

    .line 820
    iget-object v3, v0, Lcom/googlecode/javaewah32/EWAHIterator32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit()Z

    move-result v3

    if-eqz v3, :cond_22

    .line 821
    iget-object v3, v0, Lcom/googlecode/javaewah32/EWAHIterator32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v3

    const v4, -0x61c8864f

    mul-int/2addr v3, v4

    add-int/2addr v2, v3

    .line 824
    :cond_22
    iget-object v3, v0, Lcom/googlecode/javaewah32/EWAHIterator32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v3

    .line 825
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->literalWords()I

    move-result v4

    move v5, v1

    :goto_2d
    if-ge v5, v3, :cond_6

    .line 827
    iget-object v6, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    add-int v7, v4, v5

    invoke-interface {v6, v7}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v6

    int-to-long v6, v6

    const-wide/32 v8, -0x61c8864f

    mul-long/2addr v6, v8

    long-to-int v6, v6

    add-int/2addr v2, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_2d

    :cond_41
    return v2
.end method

.method public intIterator()Lcom/googlecode/javaewah/IntIterator;
    .registers 3

    .line 865
    new-instance v0, Lcom/googlecode/javaewah32/IntIteratorImpl32;

    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah32/IntIteratorImpl32;-><init>(Lcom/googlecode/javaewah32/EWAHIterator32;)V

    return-object v0
.end method

.method public intersects(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Z
    .registers 3

    .line 846
    new-instance v0, Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32;-><init>()V

    .line 848
    :try_start_5
    invoke-virtual {p0, p1, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->andToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V
    :try_end_8
    .catch Lcom/googlecode/javaewah32/NonEmptyVirtualStorage32$NonEmptyException; {:try_start_5 .. :try_end_8} :catch_a

    const/4 p1, 0x0

    return p1

    :catch_a
    const/4 p1, 0x1

    return p1
.end method

.method public isEmpty()Z
    .registers 2

    .line 885
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getFirstSetBit()I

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

    .line 921
    new-instance v0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32$1;

    invoke-direct {v0, p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32$1;-><init>(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V

    return-object v0
.end method

.method public not()V
    .registers 9

    .line 954
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v0

    .line 955
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->hasNext()Z

    move-result v1

    if-nez v1, :cond_b

    return-void

    .line 958
    :cond_b
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->next()Lcom/googlecode/javaewah32/RunningLengthWord32;

    move-result-object v1

    .line 959
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit()Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    invoke-virtual {v1, v2}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningBit(Z)V

    .line 960
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v2

    const/4 v4, 0x0

    :goto_1d
    if-ge v4, v2, :cond_2e

    .line 962
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->buffer()Lcom/googlecode/javaewah32/Buffer32;

    move-result-object v5

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->literalWords()I

    move-result v6

    add-int/2addr v6, v4

    invoke-interface {v5, v6}, Lcom/googlecode/javaewah32/Buffer32;->negateWord(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1d

    .line 964
    :cond_2e
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->hasNext()Z

    move-result v2

    if-nez v2, :cond_b

    .line 966
    iget v2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    rem-int/lit8 v2, v2, 0x20

    if-nez v2, :cond_3b

    return-void

    .line 970
    :cond_3b
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v4

    const/4 v5, -0x1

    if-nez v4, :cond_8d

    .line 971
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v0

    if-lez v0, :cond_8c

    .line 972
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit()Z

    move-result v0

    if-eqz v0, :cond_8c

    .line 973
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v0

    if-ne v0, v3, :cond_7d

    iget v0, v1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    if-lez v0, :cond_7d

    .line 976
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v0

    .line 977
    iget-object v3, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget v3, v3, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    .line 978
    :goto_60
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_73

    .line 979
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->next()Lcom/googlecode/javaewah32/RunningLengthWord32;

    move-result-object v4

    .line 980
    iget v6, v4, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    iget v7, v1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    if-ge v6, v7, :cond_73

    .line 981
    iget v3, v4, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    goto :goto_60

    .line 984
    :cond_73
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iput v3, v0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    .line 985
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/Buffer32;->removeLastWord()V

    goto :goto_85

    .line 987
    :cond_7d
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v0

    sub-int/2addr v0, v3

    invoke-virtual {v1, v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningLength(I)V

    :goto_85
    rsub-int/lit8 v0, v2, 0x20

    ushr-int v0, v5, v0

    .line 988
    invoke-direct {p0, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->insertLiteralWord(I)V

    :cond_8c
    return-void

    .line 993
    :cond_8d
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->buffer()Lcom/googlecode/javaewah32/Buffer32;

    move-result-object v4

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/EWAHIterator32;->literalWords()I

    move-result v0

    .line 994
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v1

    add-int/2addr v0, v1

    sub-int/2addr v0, v3

    rsub-int/lit8 v1, v2, 0x20

    ushr-int v1, v5, v1

    .line 993
    invoke-interface {v4, v0, v1}, Lcom/googlecode/javaewah32/Buffer32;->andWord(II)V

    return-void
.end method

.method public or(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 4

    .line 1017
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v0

    iget-object v1, p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v1}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v1

    add-int/2addr v0, v1

    .line 1018
    new-instance v1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v1, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>(I)V

    .line 1019
    invoke-virtual {p0, p1, v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->orToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V

    return-object v1
.end method

.method public bridge synthetic or(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 85
    check-cast p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->or(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    move-result-object p1

    return-object p1
.end method

.method public orCardinality(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I
    .registers 3

    .line 1099
    new-instance v0, Lcom/googlecode/javaewah32/BitCounter32;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/BitCounter32;-><init>()V

    .line 1100
    invoke-virtual {p0, p1, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->orToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V

    .line 1101
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/BitCounter32;->getCount()I

    move-result p1

    return p1
.end method

.method public orToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V
    .registers 10

    .line 1036
    invoke-interface {p2}, Lcom/googlecode/javaewah32/BitmapStorage32;->clear()V

    .line 1037
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v0

    .line 1038
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v1

    .line 1039
    new-instance v2, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-direct {v2, v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/EWAHIterator32;)V

    .line 1041
    new-instance v0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/EWAHIterator32;)V

    .line 1043
    :cond_15
    :goto_15
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v1, :cond_96

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v1

    if-lez v1, :cond_96

    .line 1044
    :goto_23
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    if-gtz v1, :cond_56

    .line 1045
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    if-lez v1, :cond_30

    goto :goto_56

    .line 1069
    :cond_30
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v1

    .line 1070
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v3

    .line 1068
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-lez v1, :cond_15

    :goto_3e
    if-ge v4, v1, :cond_4f

    .line 1073
    invoke-virtual {v2, v4}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getLiteralWordAt(I)I

    move-result v3

    .line 1074
    invoke-virtual {v0, v4}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getLiteralWordAt(I)I

    move-result v5

    or-int/2addr v3, v5

    .line 1073
    invoke-interface {p2, v3}, Lcom/googlecode/javaewah32/BitmapStorage32;->addWord(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_3e

    .line 1076
    :cond_4f
    invoke-virtual {v2, v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardLiteralWords(I)V

    .line 1077
    invoke-virtual {v0, v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardLiteralWords(I)V

    goto :goto_15

    .line 1047
    :cond_56
    :goto_56
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    .line 1048
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v5

    if-ge v1, v5, :cond_62

    move v1, v3

    goto :goto_63

    :cond_62
    move v1, v4

    :goto_63
    if-eqz v1, :cond_67

    move-object v5, v2

    goto :goto_68

    :cond_67
    move-object v5, v0

    :goto_68
    if-eqz v1, :cond_6c

    move-object v1, v0

    goto :goto_6d

    :cond_6c
    move-object v1, v2

    .line 1053
    :goto_6d
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningBit()Z

    move-result v6

    if-eqz v6, :cond_82

    .line 1055
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v6

    .line 1054
    invoke-interface {p2, v3, v6}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 1057
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v6

    .line 1056
    invoke-virtual {v5, v6}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardFirstWords(I)V

    goto :goto_92

    .line 1060
    :cond_82
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v6

    .line 1059
    invoke-virtual {v5, p2, v6}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discharge(Lcom/googlecode/javaewah32/BitmapStorage32;I)I

    move-result v5

    .line 1062
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v6

    sub-int/2addr v6, v5

    .line 1061
    invoke-interface {p2, v4, v6}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 1066
    :goto_92
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardRunningWords()V

    goto :goto_23

    .line 1080
    :cond_96
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v1

    if-lez v1, :cond_ab

    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v1

    if-gtz v1, :cond_a3

    goto :goto_ab

    :cond_a3
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "fds"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1081
    :cond_ab
    :goto_ab
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v1

    if-lez v1, :cond_b2

    goto :goto_b3

    :cond_b2
    move v3, v4

    :goto_b3
    if-eqz v3, :cond_b6

    goto :goto_b7

    :cond_b6
    move-object v2, v0

    .line 1084
    :goto_b7
    invoke-virtual {v2, p2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discharge(Lcom/googlecode/javaewah32/BitmapStorage32;)V

    .line 1085
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits()I

    move-result v0

    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits()I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-interface {p2, p1}, Lcom/googlecode/javaewah32/BitmapStorage32;->setSizeInBitsWithinLastWord(I)V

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

    .line 1109
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->deserialize(Ljava/io/DataInput;)V

    return-void
.end method

.method public reverseIntIterator()Lcom/googlecode/javaewah/IntIterator;
    .registers 4

    .line 876
    new-instance v0, Lcom/googlecode/javaewah32/ReverseIntIterator32;

    invoke-direct {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getReverseEWAHIterator()Lcom/googlecode/javaewah32/ReverseEWAHIterator32;

    move-result-object v1

    iget v2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    invoke-direct {v0, v1, v2}, Lcom/googlecode/javaewah32/ReverseIntIterator32;-><init>(Lcom/googlecode/javaewah32/ReverseEWAHIterator32;I)V

    return-object v0
.end method

.method public serialize(Ljava/io/DataOutput;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 619
    iget v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    .line 620
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v0

    .line 621
    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    const/4 v1, 0x0

    :goto_f
    if-ge v1, v0, :cond_1d

    .line 623
    iget-object v2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v2, v1}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v2

    invoke-interface {p1, v2}, Ljava/io/DataOutput;->writeInt(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 625
    :cond_1d
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget v0, v0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    return-void
.end method

.method public serializedSizeInBytes()I
    .registers 2

    .line 1128
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBytes()I

    move-result v0

    add-int/lit8 v0, v0, 0xc

    return v0
.end method

.method public set(I)Z
    .registers 3

    const/4 v0, 0x1

    .line 1236
    invoke-direct {p0, p1, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->set(IZ)Z

    move-result p1

    return p1
.end method

.method public setSizeInBits(IZ)Z
    .registers 10

    .line 1461
    iget v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    const/4 v1, 0x0

    if-gt p1, v0, :cond_6

    return v1

    .line 1464
    :cond_6
    rem-int/lit8 v0, v0, 0x20

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-eqz v0, :cond_96

    if-nez p2, :cond_47

    .line 1466
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v0

    if-lez v0, :cond_96

    .line 1467
    iget v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    sub-int v4, p1, v0

    .line 1468
    rem-int/lit8 v0, v0, 0x20

    rsub-int/lit8 v5, v0, 0x20

    .line 1470
    iget-object v6, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v6}, Lcom/googlecode/javaewah32/Buffer32;->getLastWord()I

    move-result v6

    if-nez v6, :cond_3b

    .line 1471
    iget-object v4, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v4}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v5

    sub-int/2addr v5, v3

    invoke-virtual {v4, v5}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setNumberOfLiteralWords(I)V

    .line 1472
    iget-object v4, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v4}, Lcom/googlecode/javaewah32/Buffer32;->removeLastWord()V

    .line 1473
    iget v4, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    sub-int/2addr v4, v0

    iput v4, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    goto :goto_96

    :cond_3b
    if-lez v0, :cond_96

    .line 1475
    iget v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    add-int/2addr v0, v4

    iput v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    goto :goto_96

    .line 1479
    :cond_47
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v0

    if-nez v0, :cond_5c

    .line 1480
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-virtual {v0, v4}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningLength(I)V

    .line 1481
    invoke-direct {p0, v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->insertLiteralWord(I)V

    .line 1483
    :cond_5c
    iget v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    rem-int/lit8 v4, v0, 0x20

    rsub-int/lit8 v4, v4, 0x20

    sub-int v0, p1, v0

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1485
    iget v4, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    rem-int/lit8 v4, v4, 0x20

    rsub-int/lit8 v5, v0, 0x20

    ushr-int v5, v2, v5

    shl-int v4, v5, v4

    .line 1487
    iget-object v5, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v5, v4}, Lcom/googlecode/javaewah32/Buffer32;->orLastWord(I)V

    .line 1488
    iget-object v4, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v4}, Lcom/googlecode/javaewah32/Buffer32;->getLastWord()I

    move-result v4

    if-ne v4, v2, :cond_91

    .line 1489
    iget-object v4, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v4}, Lcom/googlecode/javaewah32/Buffer32;->removeLastWord()V

    .line 1490
    iget-object v4, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v4}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v5

    sub-int/2addr v5, v3

    invoke-virtual {v4, v5}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setNumberOfLiteralWords(I)V

    .line 1491
    invoke-direct {p0, v3}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->insertEmptyWord(Z)V

    .line 1493
    :cond_91
    iget v4, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    add-int/2addr v4, v0

    iput v4, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    .line 1496
    :cond_96
    :goto_96
    div-int/lit8 v0, p1, 0x20

    iget v4, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    div-int/lit8 v4, v4, 0x20

    sub-int/2addr v0, v4

    invoke-virtual {p0, p2, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->addStreamOfEmptyWords(ZI)V

    .line 1499
    iget v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    if-ge v0, p1, :cond_c4

    add-int/lit8 v0, p1, -0x1

    .line 1500
    invoke-direct {p0, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->distanceInWords(I)I

    move-result v0

    if-lez v0, :cond_af

    .line 1502
    invoke-direct {p0, v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->insertLiteralWord(I)V

    :cond_af
    if-eqz p2, :cond_c2

    .line 1505
    iget p2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    sub-int v0, p1, p2

    .line 1506
    rem-int/lit8 p2, p2, 0x20

    rsub-int/lit8 v0, v0, 0x20

    ushr-int v0, v2, v0

    shl-int p2, v0, p2

    .line 1508
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0, p2}, Lcom/googlecode/javaewah32/Buffer32;->orLastWord(I)V

    .line 1510
    :cond_c2
    iput p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    :cond_c4
    return v3
.end method

.method public setSizeInBitsWithinLastWord(I)V
    .registers 6

    add-int/lit8 v0, p1, 0x20

    add-int/lit8 v0, v0, -0x1

    .line 1423
    div-int/lit8 v0, v0, 0x20

    iget v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    add-int/lit8 v2, v1, 0x20

    add-int/lit8 v2, v2, -0x1

    div-int/lit8 v2, v2, 0x20

    const/4 v3, 0x0

    if-le v0, v2, :cond_15

    .line 1424
    invoke-virtual {p0, p1, v3}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->setSizeInBits(IZ)Z

    return-void

    :cond_15
    add-int/lit8 v1, v1, 0x20

    add-int/lit8 v1, v1, -0x1

    .line 1427
    div-int/lit8 v1, v1, 0x20

    if-ne v0, v1, :cond_5a

    .line 1432
    iput p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    .line 1433
    rem-int/lit8 p1, p1, 0x20

    if-nez p1, :cond_24

    return-void

    .line 1436
    :cond_24
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_50

    .line 1437
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v0

    if-lez v0, :cond_4f

    .line 1438
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningLength(I)V

    .line 1439
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit()Z

    move-result v0

    if-eqz v0, :cond_4c

    rsub-int/lit8 p1, p1, 0x20

    ushr-int v3, v1, p1

    .line 1440
    :cond_4c
    invoke-direct {p0, v3}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->insertLiteralWord(I)V

    :cond_4f
    return-void

    .line 1444
    :cond_50
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    rsub-int/lit8 p1, p1, 0x20

    ushr-int p1, v1, p1

    invoke-interface {v0, p1}, Lcom/googlecode/javaewah32/Buffer32;->andLastWord(I)V

    return-void

    .line 1428
    :cond_5a
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "You can only reduce the size of the bitmap within the scope of the last word. To extend the bitmap, please call setSizeInbits(int,boolean): "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public shift(I)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 13

    if-ltz p1, :cond_a5

    .line 2098
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v0

    const/16 v1, 0x20

    if-lez p1, :cond_10

    add-int/lit8 v2, p1, 0x1f

    .line 2099
    div-int/2addr v2, v1

    add-int/2addr v0, v2

    .line 2100
    :cond_10
    new-instance v2, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v2, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>(I)V

    .line 2101
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getIteratingRLW()Lcom/googlecode/javaewah32/IteratingRLW32;

    move-result-object v0

    .line 2102
    div-int/lit8 v3, p1, 0x20

    .line 2103
    rem-int/lit8 v4, p1, 0x20

    const/4 v5, 0x0

    .line 2104
    invoke-virtual {v2, v5, v3}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->addStreamOfEmptyWords(ZI)V

    if-nez v4, :cond_48

    .line 2107
    :cond_23
    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v1

    if-lez v1, :cond_30

    .line 2109
    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v3

    invoke-virtual {v2, v3, v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->addStreamOfEmptyWords(ZI)V

    .line 2111
    :cond_30
    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result v1

    move v3, v5

    :goto_35
    if-ge v3, v1, :cond_41

    .line 2113
    invoke-interface {v0, v3}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->addWord(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_35

    .line 2115
    :cond_41
    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->next()Z

    move-result v1

    if-nez v1, :cond_23

    goto :goto_9f

    :cond_48
    move v3, v5

    .line 2122
    :cond_49
    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningLength()I

    move-result v6

    .line 2124
    iget v7, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    add-int/2addr v7, v1

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    rem-int/2addr v7, v1

    add-int/2addr v7, v4

    if-lt v7, v1, :cond_58

    move v7, v8

    goto :goto_59

    :cond_58
    move v7, v5

    :goto_59
    if-lez v6, :cond_7c

    .line 2126
    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v9

    if-eqz v9, :cond_6d

    const/4 v9, -0x1

    shl-int v10, v9, v4

    or-int/2addr v3, v10

    .line 2128
    invoke-virtual {v2, v3}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->addWord(I)V

    rsub-int/lit8 v3, v4, 0x20

    ushr-int v3, v9, v3

    goto :goto_71

    .line 2131
    :cond_6d
    invoke-virtual {v2, v3}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->addWord(I)V

    move v3, v5

    :goto_71
    if-le v6, v8, :cond_7c

    .line 2135
    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getRunningBit()Z

    move-result v8

    add-int/lit8 v6, v6, -0x1

    invoke-virtual {v2, v8, v6}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->addStreamOfEmptyWords(ZI)V

    .line 2138
    :cond_7c
    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->getNumberOfLiteralWords()I

    move-result v6

    move v8, v5

    :goto_81
    if-ge v8, v6, :cond_94

    .line 2140
    invoke-interface {v0, v8}, Lcom/googlecode/javaewah32/IteratingRLW32;->getLiteralWordAt(I)I

    move-result v9

    shl-int v10, v9, v4

    or-int/2addr v3, v10

    .line 2142
    invoke-virtual {v2, v3}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->addWord(I)V

    rsub-int/lit8 v3, v4, 0x20

    ushr-int v3, v9, v3

    add-int/lit8 v8, v8, 0x1

    goto :goto_81

    .line 2145
    :cond_94
    invoke-interface {v0}, Lcom/googlecode/javaewah32/IteratingRLW32;->next()Z

    move-result v6

    if-nez v6, :cond_49

    if-eqz v7, :cond_9f

    .line 2146
    invoke-virtual {v2, v3}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->addWord(I)V

    .line 2151
    :cond_9f
    :goto_9f
    iget v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    add-int/2addr v0, p1

    iput v0, v2, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    return-object v2

    .line 2095
    :cond_a5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Negative shifts unsupported at the moment."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public sizeInBits()I
    .registers 2

    .line 1536
    iget v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    return v0
.end method

.method public sizeInBytes()I
    .registers 2

    .line 1547
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    return v0
.end method

.method public swap(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
    .registers 5

    .line 1701
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    iget-object v1, p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0, v1}, Lcom/googlecode/javaewah32/Buffer32;->swap(Lcom/googlecode/javaewah32/Buffer32;)V

    .line 1703
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget v0, v0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    .line 1704
    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget-object v2, p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iget v2, v2, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    iput v2, v1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    .line 1705
    iget-object v1, p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->rlw:Lcom/googlecode/javaewah32/RunningLengthWord32;

    iput v0, v1, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    .line 1707
    iget v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    .line 1708
    iget v1, p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    iput v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    .line 1709
    iput v0, p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    return-void
.end method

.method public toArray()[I
    .registers 13

    .line 1601
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->cardinality()I

    move-result v0

    new-array v0, v0, [I

    .line 1604
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    .line 1605
    :cond_d
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHIterator32;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_66

    .line 1606
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHIterator32;->next()Lcom/googlecode/javaewah32/RunningLengthWord32;

    move-result-object v5

    .line 1607
    invoke-virtual {v5}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v6

    .line 1608
    invoke-virtual {v5}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit()Z

    move-result v7

    if-eqz v7, :cond_37

    move v7, v2

    :goto_22
    if-ge v7, v6, :cond_3a

    move v8, v2

    :goto_25
    const/16 v9, 0x20

    if-ge v8, v9, :cond_34

    add-int/lit8 v9, v4, 0x1

    add-int/lit8 v10, v3, 0x1

    .line 1611
    aput v3, v0, v4

    add-int/lit8 v8, v8, 0x1

    move v4, v9

    move v3, v10

    goto :goto_25

    :cond_34
    add-int/lit8 v7, v7, 0x1

    goto :goto_22

    :cond_37
    mul-int/lit8 v6, v6, 0x20

    add-int/2addr v3, v6

    .line 1617
    :cond_3a
    invoke-virtual {v5}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v5

    .line 1618
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHIterator32;->literalWords()I

    move-result v6

    move v7, v2

    :goto_43
    if-ge v7, v5, :cond_d

    .line 1620
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHIterator32;->buffer()Lcom/googlecode/javaewah32/Buffer32;

    move-result-object v8

    add-int v9, v6, v7

    invoke-interface {v8, v9}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v8

    :goto_4f
    if-eqz v8, :cond_61

    neg-int v9, v8

    and-int/2addr v9, v8

    add-int/lit8 v10, v4, 0x1

    add-int/lit8 v11, v9, -0x1

    .line 1623
    invoke-static {v11}, Ljava/lang/Integer;->bitCount(I)I

    move-result v11

    add-int/2addr v11, v3

    aput v11, v0, v4

    xor-int/2addr v8, v9

    move v4, v10

    goto :goto_4f

    :cond_61
    add-int/lit8 v3, v3, 0x20

    add-int/lit8 v7, v7, 0x1

    goto :goto_43

    :cond_66
    return-object v0
.end method

.method public toDebugString()Ljava/lang/String;
    .registers 10

    .line 1641
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "{\"size in bits\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1643
    iget v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", \"size in words\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1644
    iget-object v1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v1}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", \"content\": ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1645
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v1

    const/4 v2, 0x1

    .line 1648
    :goto_27
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHIterator32;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b8

    .line 1649
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHIterator32;->next()Lcom/googlecode/javaewah32/RunningLengthWord32;

    move-result-object v3

    if-nez v2, :cond_38

    const-string v2, ","

    .line 1650
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_38
    const-string v2, "["

    .line 1652
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1654
    invoke-virtual {v3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit()Z

    move-result v4

    if-eqz v4, :cond_51

    .line 1655
    invoke-virtual {v3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", \"1x11\", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5e

    .line 1657
    :cond_51
    invoke-virtual {v3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", \"0x00\", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1659
    :goto_5e
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    move v4, v2

    :goto_63
    add-int/lit8 v5, v4, 0x1

    .line 1661
    invoke-virtual {v3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v6

    const-string v7, "\"0x"

    if-ge v5, v6, :cond_8d

    .line 1662
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHIterator32;->buffer()Lcom/googlecode/javaewah32/Buffer32;

    move-result-object v6

    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHIterator32;->literalWords()I

    move-result v8

    add-int/2addr v8, v4

    invoke-interface {v6, v8}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v4

    .line 1663
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "\","

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v4, v5

    goto :goto_63

    .line 1665
    :cond_8d
    invoke-virtual {v3}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v3

    if-ge v4, v3, :cond_b1

    .line 1666
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHIterator32;->buffer()Lcom/googlecode/javaewah32/Buffer32;

    move-result-object v3

    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHIterator32;->literalWords()I

    move-result v5

    add-int/2addr v5, v4

    invoke-interface {v3, v5}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v3

    .line 1667
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_b1
    const-string v3, "]]"

    .line 1669
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_27

    :cond_b8
    const-string v1, "]}"

    .line 1671
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1672
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toList()Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 775
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 776
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    .line 778
    :cond_b
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHIterator32;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6a

    .line 779
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHIterator32;->next()Lcom/googlecode/javaewah32/RunningLengthWord32;

    move-result-object v4

    .line 780
    invoke-virtual {v4}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit()Z

    move-result v5

    const/16 v6, 0x20

    if-eqz v5, :cond_37

    .line 781
    invoke-virtual {v4}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v5

    move v7, v2

    :goto_22
    if-ge v7, v5, :cond_3d

    move v8, v2

    :goto_25
    if-ge v8, v6, :cond_34

    add-int/lit8 v9, v3, 0x1

    .line 784
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    move v3, v9

    goto :goto_25

    :cond_34
    add-int/lit8 v7, v7, 0x1

    goto :goto_22

    .line 787
    :cond_37
    invoke-virtual {v4}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v5

    mul-int/2addr v5, v6

    add-int/2addr v3, v5

    .line 789
    :cond_3d
    invoke-virtual {v4}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v4

    move v5, v2

    :goto_42
    if-ge v5, v4, :cond_b

    .line 791
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHIterator32;->buffer()Lcom/googlecode/javaewah32/Buffer32;

    move-result-object v6

    invoke-virtual {v1}, Lcom/googlecode/javaewah32/EWAHIterator32;->literalWords()I

    move-result v7

    add-int/2addr v7, v5

    invoke-interface {v6, v7}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result v6

    :goto_51
    if-eqz v6, :cond_65

    neg-int v7, v6

    and-int/2addr v7, v6

    add-int/lit8 v8, v7, -0x1

    .line 794
    invoke-static {v8}, Ljava/lang/Integer;->bitCount(I)I

    move-result v8

    add-int/2addr v8, v3

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    xor-int/2addr v6, v7

    goto :goto_51

    :cond_65
    add-int/lit8 v3, v3, 0x20

    add-int/lit8 v5, v5, 0x1

    goto :goto_42

    .line 801
    :cond_6a
    :goto_6a
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_8e

    .line 802
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget v2, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits:I

    if-lt v1, v2, :cond_8e

    .line 803
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_6a

    :cond_8e
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 1682
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1683
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->intIterator()Lcom/googlecode/javaewah/IntIterator;

    move-result-object v1

    .line 1685
    invoke-interface {v1}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_19

    .line 1686
    invoke-interface {v1}, Lcom/googlecode/javaewah/IntIterator;->next()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1687
    :cond_19
    :goto_19
    invoke-interface {v1}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    const-string v2, ","

    .line 1688
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1689
    invoke-interface {v1}, Lcom/googlecode/javaewah/IntIterator;->next()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_19

    :cond_2c
    const-string/jumbo v1, "}"

    .line 1691
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1692
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public trim()V
    .registers 2

    .line 1717
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/Buffer32;->trim()V

    return-void
.end method

.method public writeExternal(Ljava/io/ObjectOutput;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1117
    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->serialize(Ljava/io/DataOutput;)V

    return-void
.end method

.method public xor(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;
    .registers 4

    .line 1737
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v0}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v0

    iget-object v1, p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    invoke-interface {v1}, Lcom/googlecode/javaewah32/Buffer32;->sizeInWords()I

    move-result v1

    add-int/2addr v0, v1

    .line 1738
    new-instance v1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {v1, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;-><init>(I)V

    .line 1739
    invoke-virtual {p0, p1, v1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->xorToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V

    return-object v1
.end method

.method public bridge synthetic xor(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 85
    check-cast p1, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-virtual {p0, p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->xor(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    move-result-object p1

    return-object p1
.end method

.method public xorCardinality(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)I
    .registers 3

    .line 1818
    new-instance v0, Lcom/googlecode/javaewah32/BitCounter32;

    invoke-direct {v0}, Lcom/googlecode/javaewah32/BitCounter32;-><init>()V

    .line 1819
    invoke-virtual {p0, p1, v0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->xorToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V

    .line 1820
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/BitCounter32;->getCount()I

    move-result p1

    return p1
.end method

.method public xorToContainer(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;Lcom/googlecode/javaewah32/BitmapStorage32;)V
    .registers 11

    .line 1759
    invoke-interface {p2}, Lcom/googlecode/javaewah32/BitmapStorage32;->clear()V

    .line 1760
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v0

    .line 1761
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->getEWAHIterator()Lcom/googlecode/javaewah32/EWAHIterator32;

    move-result-object v1

    .line 1762
    new-instance v2, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-direct {v2, v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/EWAHIterator32;)V

    .line 1764
    new-instance v0, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;

    invoke-direct {v0, v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;-><init>(Lcom/googlecode/javaewah32/EWAHIterator32;)V

    .line 1766
    :cond_15
    :goto_15
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v1, :cond_94

    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v1

    if-lez v1, :cond_94

    .line 1767
    :goto_23
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    if-gtz v1, :cond_56

    .line 1768
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    if-lez v1, :cond_30

    goto :goto_56

    .line 1787
    :cond_30
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v1

    .line 1788
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v3

    .line 1786
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-lez v1, :cond_15

    :goto_3e
    if-ge v4, v1, :cond_4f

    .line 1791
    invoke-virtual {v2, v4}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getLiteralWordAt(I)I

    move-result v3

    .line 1792
    invoke-virtual {v0, v4}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getLiteralWordAt(I)I

    move-result v5

    xor-int/2addr v3, v5

    .line 1791
    invoke-interface {p2, v3}, Lcom/googlecode/javaewah32/BitmapStorage32;->addWord(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_3e

    .line 1793
    :cond_4f
    invoke-virtual {v2, v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardLiteralWords(I)V

    .line 1794
    invoke-virtual {v0, v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardLiteralWords(I)V

    goto :goto_15

    .line 1770
    :cond_56
    :goto_56
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v1

    .line 1771
    invoke-virtual {v0}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v5

    if-ge v1, v5, :cond_62

    move v1, v3

    goto :goto_63

    :cond_62
    move v1, v4

    :goto_63
    if-eqz v1, :cond_67

    move-object v5, v2

    goto :goto_68

    :cond_67
    move-object v5, v0

    :goto_68
    if-eqz v1, :cond_6c

    move-object v1, v0

    goto :goto_6d

    :cond_6c
    move-object v1, v2

    .line 1776
    :goto_6d
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningBit()Z

    move-result v6

    if-nez v6, :cond_7c

    .line 1777
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v6

    .line 1776
    invoke-virtual {v5, p2, v6}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discharge(Lcom/googlecode/javaewah32/BitmapStorage32;I)I

    move-result v5

    goto :goto_84

    .line 1779
    :cond_7c
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v6

    .line 1777
    invoke-virtual {v5, p2, v6}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->dischargeNegated(Lcom/googlecode/javaewah32/BitmapStorage32;I)I

    move-result v5

    .line 1780
    :goto_84
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningBit()Z

    move-result v6

    .line 1781
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->getRunningLength()I

    move-result v7

    sub-int/2addr v7, v5

    .line 1780
    invoke-interface {p2, v6, v7}, Lcom/googlecode/javaewah32/BitmapStorage32;->addStreamOfEmptyWords(ZI)V

    .line 1784
    invoke-virtual {v1}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discardRunningWords()V

    goto :goto_23

    .line 1797
    :cond_94
    invoke-virtual {v2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->size()I

    move-result v1

    if-lez v1, :cond_9b

    goto :goto_9c

    :cond_9b
    move v3, v4

    :goto_9c
    if-eqz v3, :cond_9f

    goto :goto_a0

    :cond_9f
    move-object v2, v0

    .line 1800
    :goto_a0
    invoke-virtual {v2, p2}, Lcom/googlecode/javaewah32/IteratingBufferedRunningLengthWord32;->discharge(Lcom/googlecode/javaewah32/BitmapStorage32;)V

    .line 1801
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits()I

    move-result v0

    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->sizeInBits()I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-interface {p2, p1}, Lcom/googlecode/javaewah32/BitmapStorage32;->setSizeInBitsWithinLastWord(I)V

    return-void
.end method

###### Class com.googlecode.javaewah32.EWAHCompressedBitmap32.AnonymousClass1 (com.googlecode.javaewah32.EWAHCompressedBitmap32$1)
.class Lcom/googlecode/javaewah32/EWAHCompressedBitmap32$1;
.super Ljava/lang/Object;
.source "EWAHCompressedBitmap32.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->iterator()Ljava/util/Iterator;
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
.field final synthetic this$0:Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

.field private final under:Lcom/googlecode/javaewah/IntIterator;


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;)V
    .registers 2

    .line 921
    iput-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32$1;->this$0:Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 938
    invoke-virtual {p1}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32;->intIterator()Lcom/googlecode/javaewah/IntIterator;

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32$1;->under:Lcom/googlecode/javaewah/IntIterator;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 924
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32$1;->under:Lcom/googlecode/javaewah/IntIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IntIterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public next()Ljava/lang/Integer;
    .registers 2

    .line 929
    iget-object v0, p0, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32$1;->under:Lcom/googlecode/javaewah/IntIterator;

    invoke-interface {v0}, Lcom/googlecode/javaewah/IntIterator;->next()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 921
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/EWAHCompressedBitmap32$1;->next()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .registers 3

    .line 934
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "bitsets do not support remove"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
