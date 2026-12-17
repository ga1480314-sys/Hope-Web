###### Class com.googlecode.javaewah.RunningLengthWord (com.googlecode.javaewah.RunningLengthWord)
.class public final Lcom/googlecode/javaewah/RunningLengthWord;
.super Ljava/lang/Object;
.source "RunningLengthWord.java"

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field public static final LARGEST_LITERAL_COUNT:I = 0x7fffffff

.field public static final LARGEST_RUNNING_LENGTH_COUNT:J = 0xffffffffL

.field private static final LITERAL_BITS:I = 0x1f

.field private static final NOT_RUNNING_LENGTH_PLUS_RUNNING_BIT:J = -0x200000000L

.field private static final NOT_SHIFTED_LARGEST_RUNNING_LENGTH_COUNT:J = -0x1ffffffffL

.field public static final RUNNING_LENGTH_BITS:I = 0x20

.field private static final RUNNING_LENGTH_PLUS_RUNNING_BIT:J = 0x1ffffffffL

.field private static final SHIFTED_LARGEST_RUNNING_LENGTH_COUNT:J = 0x1fffffffeL


# instance fields
.field final buffer:Lcom/googlecode/javaewah/Buffer;

.field position:I


# direct methods
.method constructor <init>(Lcom/googlecode/javaewah/Buffer;I)V
    .registers 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/googlecode/javaewah/RunningLengthWord;->buffer:Lcom/googlecode/javaewah/Buffer;

    .line 25
    iput p2, p0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    return-void
.end method

.method static getNumberOfLiteralWords(Lcom/googlecode/javaewah/Buffer;I)I
    .registers 3

    .line 38
    invoke-interface {p0, p1}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide p0

    const/16 v0, 0x21

    ushr-long/2addr p0, v0

    long-to-int p0, p0

    return p0
.end method

.method static getRunningBit(Lcom/googlecode/javaewah/Buffer;I)Z
    .registers 4

    .line 51
    invoke-interface {p0, p1}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide p0

    const-wide/16 v0, 0x1

    and-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-eqz p0, :cond_f

    const/4 p0, 0x1

    goto :goto_10

    :cond_f
    const/4 p0, 0x0

    :goto_10
    return p0
.end method

.method static getRunningLength(Lcom/googlecode/javaewah/Buffer;I)J
    .registers 4

    .line 64
    invoke-interface {p0, p1}, Lcom/googlecode/javaewah/Buffer;->getWord(I)J

    move-result-wide p0

    const/4 v0, 0x1

    ushr-long/2addr p0, v0

    const-wide v0, 0xffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method

.method static setNumberOfLiteralWords(Lcom/googlecode/javaewah/Buffer;IJ)V
    .registers 6

    const-wide v0, -0x200000000L

    .line 77
    invoke-interface {p0, p1, v0, v1}, Lcom/googlecode/javaewah/Buffer;->orWord(IJ)V

    const/16 v0, 0x21

    shl-long/2addr p2, v0

    const-wide v0, 0x1ffffffffL

    or-long/2addr p2, v0

    .line 78
    invoke-interface {p0, p1, p2, p3}, Lcom/googlecode/javaewah/Buffer;->andWord(IJ)V

    return-void
.end method

.method static setRunningBit(Lcom/googlecode/javaewah/Buffer;IZ)V
    .registers 5

    if-eqz p2, :cond_8

    const-wide/16 v0, 0x1

    .line 92
    invoke-interface {p0, p1, v0, v1}, Lcom/googlecode/javaewah/Buffer;->orWord(IJ)V

    goto :goto_d

    :cond_8
    const-wide/16 v0, -0x2

    .line 94
    invoke-interface {p0, p1, v0, v1}, Lcom/googlecode/javaewah/Buffer;->andWord(IJ)V

    :goto_d
    return-void
.end method

.method static setRunningLength(Lcom/googlecode/javaewah/Buffer;IJ)V
    .registers 6

    const-wide v0, 0x1fffffffeL

    .line 107
    invoke-interface {p0, p1, v0, v1}, Lcom/googlecode/javaewah/Buffer;->orWord(IJ)V

    const/4 v0, 0x1

    shl-long/2addr p2, v0

    const-wide v0, -0x1ffffffffL

    or-long/2addr p2, v0

    .line 108
    invoke-interface {p0, p1, p2, p3}, Lcom/googlecode/javaewah/Buffer;->andWord(IJ)V

    return-void
.end method


# virtual methods
.method public clone()Lcom/googlecode/javaewah/RunningLengthWord;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 133
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/googlecode/javaewah/RunningLengthWord;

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
    invoke-virtual {p0}, Lcom/googlecode/javaewah/RunningLengthWord;->clone()Lcom/googlecode/javaewah/RunningLengthWord;

    move-result-object v0

    return-object v0
.end method

.method public getNumberOfLiteralWords()I
    .registers 3

    .line 34
    iget-object v0, p0, Lcom/googlecode/javaewah/RunningLengthWord;->buffer:Lcom/googlecode/javaewah/Buffer;

    iget v1, p0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    invoke-static {v0, v1}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords(Lcom/googlecode/javaewah/Buffer;I)I

    move-result v0

    return v0
.end method

.method public getRunningBit()Z
    .registers 3

    .line 47
    iget-object v0, p0, Lcom/googlecode/javaewah/RunningLengthWord;->buffer:Lcom/googlecode/javaewah/Buffer;

    iget v1, p0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    invoke-static {v0, v1}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit(Lcom/googlecode/javaewah/Buffer;I)Z

    move-result v0

    return v0
.end method

.method public getRunningLength()J
    .registers 3

    .line 60
    iget-object v0, p0, Lcom/googlecode/javaewah/RunningLengthWord;->buffer:Lcom/googlecode/javaewah/Buffer;

    iget v1, p0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    invoke-static {v0, v1}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength(Lcom/googlecode/javaewah/Buffer;I)J

    move-result-wide v0

    return-wide v0
.end method

.method public setNumberOfLiteralWords(J)V
    .registers 5

    .line 73
    iget-object v0, p0, Lcom/googlecode/javaewah/RunningLengthWord;->buffer:Lcom/googlecode/javaewah/Buffer;

    iget v1, p0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    invoke-static {v0, v1, p1, p2}, Lcom/googlecode/javaewah/RunningLengthWord;->setNumberOfLiteralWords(Lcom/googlecode/javaewah/Buffer;IJ)V

    return-void
.end method

.method public setRunningBit(Z)V
    .registers 4

    .line 87
    iget-object v0, p0, Lcom/googlecode/javaewah/RunningLengthWord;->buffer:Lcom/googlecode/javaewah/Buffer;

    iget v1, p0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    invoke-static {v0, v1, p1}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningBit(Lcom/googlecode/javaewah/Buffer;IZ)V

    return-void
.end method

.method public setRunningLength(J)V
    .registers 5

    .line 103
    iget-object v0, p0, Lcom/googlecode/javaewah/RunningLengthWord;->buffer:Lcom/googlecode/javaewah/Buffer;

    iget v1, p0, Lcom/googlecode/javaewah/RunningLengthWord;->position:I

    invoke-static {v0, v1, p1, p2}, Lcom/googlecode/javaewah/RunningLengthWord;->setRunningLength(Lcom/googlecode/javaewah/Buffer;IJ)V

    return-void
.end method

.method public size()J
    .registers 5

    .line 118
    invoke-virtual {p0}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 126
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "running bit = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningBit()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " running length = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 127
    invoke-virtual {p0}, Lcom/googlecode/javaewah/RunningLengthWord;->getRunningLength()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " number of lit. words "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 128
    invoke-virtual {p0}, Lcom/googlecode/javaewah/RunningLengthWord;->getNumberOfLiteralWords()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
