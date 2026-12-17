###### Class com.googlecode.javaewah32.Buffer32 (com.googlecode.javaewah32.Buffer32)
.class interface abstract Lcom/googlecode/javaewah32/Buffer32;
.super Ljava/lang/Object;
.source "Buffer32.java"


# virtual methods
.method public abstract andLastWord(I)V
.end method

.method public abstract andWord(II)V
.end method

.method public abstract clear()V
.end method

.method public abstract clone()Lcom/googlecode/javaewah32/Buffer32;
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

.method public abstract getLastWord()I
.end method

.method public abstract getWord(I)I
.end method

.method public abstract negateWord(I)V
.end method

.method public abstract negative_push_back(Lcom/googlecode/javaewah32/Buffer32;II)V
.end method

.method public abstract orLastWord(I)V
.end method

.method public abstract orWord(II)V
.end method

.method public abstract push_back(I)V
.end method

.method public abstract push_back(Lcom/googlecode/javaewah32/Buffer32;II)V
.end method

.method public abstract removeLastWord()V
.end method

.method public abstract setLastWord(I)V
.end method

.method public abstract setWord(II)V
.end method

.method public abstract sizeInWords()I
.end method

.method public abstract swap(Lcom/googlecode/javaewah32/Buffer32;)V
.end method

.method public abstract trim()V
.end method
