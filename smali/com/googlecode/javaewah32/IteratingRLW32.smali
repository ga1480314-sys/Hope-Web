###### Class com.googlecode.javaewah32.IteratingRLW32 (com.googlecode.javaewah32.IteratingRLW32)
.class public interface abstract Lcom/googlecode/javaewah32/IteratingRLW32;
.super Ljava/lang/Object;
.source "IteratingRLW32.java"


# virtual methods
.method public abstract clone()Lcom/googlecode/javaewah32/IteratingRLW32;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation
.end method

.method public abstract discardFirstWords(I)V
.end method

.method public abstract discardLiteralWords(I)V
.end method

.method public abstract discardRunningWords()V
.end method

.method public abstract getLiteralWordAt(I)I
.end method

.method public abstract getNumberOfLiteralWords()I
.end method

.method public abstract getRunningBit()Z
.end method

.method public abstract getRunningLength()I
.end method

.method public abstract next()Z
.end method

.method public abstract size()I
.end method
