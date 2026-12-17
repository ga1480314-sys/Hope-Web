###### Class com.googlecode.javaewah32.RunningLengthWord32 (com.googlecode.javaewah32.RunningLengthWord32)
.class public final Lcom/googlecode/javaewah32/RunningLengthWord32;
.super Ljava/lang/Object;
.source "RunningLengthWord32.java"

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field public static final LARGEST_LITERAL_COUNT:I = 0x7fff

.field public static final LARGEST_RUNNING_LENGTH_COUNT:I = 0xffff

.field private static final LITERAL_BITS:I = 0xf

.field private static final NOT_RUNNING_LENGTH_PLUS_RUNNING_BIT:I = -0x20000

.field private static final NOT_SHIFTED_LARGEST_RUNNING_LENGTH_COUNT:I = -0x1ffff

.field public static final RUNNING_LENGTH_BITS:I = 0x10

.field private static final RUNNING_LENGTH_PLUS_RUNNING_BIT:I = 0x1ffff

.field private static final SHIFTED_LARGEST_RUNNING_LENGTH_COUNT:I = 0x1fffe


# instance fields
.field final buffer:Lcom/googlecode/javaewah32/Buffer32;

.field position:I


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah32/Buffer32;I)V
    .registers 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/googlecode/javaewah32/RunningLengthWord32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    .line 25
    iput p2, p0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    return-void
.end method

.method static getNumberOfLiteralWords(Lcom/googlecode/javaewah32/Buffer32;I)I
    .registers 2

    .line 38
    invoke-interface {p0, p1}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result p0

    ushr-int/lit8 p0, p0, 0x11

    return p0
.end method

.method static getRunningBit(Lcom/googlecode/javaewah32/Buffer32;I)Z
    .registers 2

    .line 51
    invoke-interface {p0, p1}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result p0

    const/4 p1, 0x1

    and-int/2addr p0, p1

    if-eqz p0, :cond_9

    goto :goto_a

    :cond_9
    const/4 p1, 0x0

    :goto_a
    return p1
.end method

.method static getRunningLength(Lcom/googlecode/javaewah32/Buffer32;I)I
    .registers 2

    .line 64
    invoke-interface {p0, p1}, Lcom/googlecode/javaewah32/Buffer32;->getWord(I)I

    move-result p0

    ushr-int/lit8 p0, p0, 0x1

    const p1, 0xffff

    and-int/2addr p0, p1

    return p0
.end method

.method static setNumberOfLiteralWords(Lcom/googlecode/javaewah32/Buffer32;II)V
    .registers 4

    const/high16 v0, -0x20000

    .line 77
    invoke-interface {p0, p1, v0}, Lcom/googlecode/javaewah32/Buffer32;->orWord(II)V

    shl-int/lit8 p2, p2, 0x11

    const v0, 0x1ffff

    or-int/2addr p2, v0

    .line 78
    invoke-interface {p0, p1, p2}, Lcom/googlecode/javaewah32/Buffer32;->andWord(II)V

    return-void
.end method

.method static setRunningBit(Lcom/googlecode/javaewah32/Buffer32;IZ)V
    .registers 3

    if-eqz p2, :cond_7

    const/4 p2, 0x1

    .line 92
    invoke-interface {p0, p1, p2}, Lcom/googlecode/javaewah32/Buffer32;->orWord(II)V

    goto :goto_b

    :cond_7
    const/4 p2, -0x2

    .line 94
    invoke-interface {p0, p1, p2}, Lcom/googlecode/javaewah32/Buffer32;->andWord(II)V

    :goto_b
    return-void
.end method

.method static setRunningLength(Lcom/googlecode/javaewah32/Buffer32;II)V
    .registers 4

    const v0, 0x1fffe

    .line 107
    invoke-interface {p0, p1, v0}, Lcom/googlecode/javaewah32/Buffer32;->orWord(II)V

    shl-int/lit8 p2, p2, 0x1

    const v0, -0x1ffff

    or-int/2addr p2, v0

    .line 108
    invoke-interface {p0, p1, p2}, Lcom/googlecode/javaewah32/Buffer32;->andWord(II)V

    return-void
.end method


# virtual methods
.method public clone()Lcom/googlecode/javaewah32/RunningLengthWord32;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 133
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah32/RunningLengthWord32;

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 14
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->clone()Lcom/googlecode/javaewah32/RunningLengthWord32;

    move-result-object v0

    return-object v0
.end method

.method public getNumberOfLiteralWords()I
    .registers 3

    .line 34
    iget-object v0, p0, Lcom/googlecode/javaewah32/RunningLengthWord32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    iget v1, p0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    invoke-static {v0, v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords(Lcom/googlecode/javaewah32/Buffer32;I)I

    move-result v0

    return v0
.end method

.method public getRunningBit()Z
    .registers 3

    .line 47
    iget-object v0, p0, Lcom/googlecode/javaewah32/RunningLengthWord32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    iget v1, p0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    invoke-static {v0, v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit(Lcom/googlecode/javaewah32/Buffer32;I)Z

    move-result v0

    return v0
.end method

.method public getRunningLength()I
    .registers 3

    .line 60
    iget-object v0, p0, Lcom/googlecode/javaewah32/RunningLengthWord32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    iget v1, p0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    invoke-static {v0, v1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength(Lcom/googlecode/javaewah32/Buffer32;I)I

    move-result v0

    return v0
.end method

.method public setNumberOfLiteralWords(I)V
    .registers 4

    .line 73
    iget-object v0, p0, Lcom/googlecode/javaewah32/RunningLengthWord32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    iget v1, p0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    invoke-static {v0, v1, p1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setNumberOfLiteralWords(Lcom/googlecode/javaewah32/Buffer32;II)V

    return-void
.end method

.method public setRunningBit(Z)V
    .registers 4

    .line 87
    iget-object v0, p0, Lcom/googlecode/javaewah32/RunningLengthWord32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    iget v1, p0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    invoke-static {v0, v1, p1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningBit(Lcom/googlecode/javaewah32/Buffer32;IZ)V

    return-void
.end method

.method public setRunningLength(I)V
    .registers 4

    .line 103
    iget-object v0, p0, Lcom/googlecode/javaewah32/RunningLengthWord32;->buffer:Lcom/googlecode/javaewah32/Buffer32;

    iget v1, p0, Lcom/googlecode/javaewah32/RunningLengthWord32;->position:I

    invoke-static {v0, v1, p1}, Lcom/googlecode/javaewah32/RunningLengthWord32;->setRunningLength(Lcom/googlecode/javaewah32/Buffer32;II)V

    return-void
.end method

.method public size()I
    .registers 3

    .line 118
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v0

    invoke-virtual {p0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 126
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "running bit = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningBit()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " running length = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 127
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getRunningLength()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " number of lit. words "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 128
    invoke-virtual {p0}, Lcom/googlecode/javaewah32/RunningLengthWord32;->getNumberOfLiteralWords()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
