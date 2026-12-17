###### Class com.googlecode.javaewah.Buffer (com.googlecode.javaewah.Buffer)
.class interface abstract Lcom/googlecode/javaewah/Buffer;
.super Ljava/lang/Object;
.source "Buffer.java"


# virtual methods
.method public abstract andLastWord(J)V
.end method

.method public abstract andWord(IJ)V
.end method

.method public abstract clear()V
.end method

.method public abstract clone()Lcom/googlecode/javaewah/Buffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation
.end method

.method public abstract collapse(II)V
.end method

.method public abstract ensureCapacity(I)V
.end method

.method public abstract expand(II)V
.end method

.method public abstract getLastWord()J
.end method

.method public abstract getWord(I)J
.end method

.method public abstract negateWord(I)V
.end method

.method public abstract negative_push_back(Lcom/googlecode/javaewah/Buffer;II)V
.end method

.method public abstract orLastWord(J)V
.end method

.method public abstract orWord(IJ)V
.end method

.method public abstract push_back(J)V
.end method

.method public abstract push_back(Lcom/googlecode/javaewah/Buffer;II)V
.end method

.method public abstract removeLastWord()V
.end method

.method public abstract setLastWord(J)V
.end method

.method public abstract setWord(IJ)V
.end method

.method public abstract sizeInWords()I
.end method

.method public abstract swap(Lcom/googlecode/javaewah/Buffer;)V
.end method

.method public abstract trim()V
.end method
