###### Class org.apache.commons.text.similarity.EditDistance (org.apache.commons.text.similarity.EditDistance)
.class public interface abstract Lorg/apache/commons/text/similarity/EditDistance;
.super Ljava/lang/Object;
.source "EditDistance.java"

# interfaces
.implements Lorg/apache/commons/text/similarity/SimilarityScore;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/apache/commons/text/similarity/SimilarityScore<",
        "TR;>;"
    }
.end annotation


# virtual methods
.method public abstract apply(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            ")TR;"
        }
    .end annotation
.end method
