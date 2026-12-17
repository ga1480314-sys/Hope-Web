###### Class org.apache.commons.text.similarity.JaccardDistance (org.apache.commons.text.similarity.JaccardDistance)
.class public Lorg/apache/commons/text/similarity/JaccardDistance;
.super Ljava/lang/Object;
.source "JaccardDistance.java"

# interfaces
.implements Lorg/apache/commons/text/similarity/EditDistance;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/apache/commons/text/similarity/EditDistance<",
        "Ljava/lang/Double;",
        ">;"
    }
.end annotation


# instance fields
.field private final jaccardSimilarity:Lorg/apache/commons/text/similarity/JaccardSimilarity;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Lorg/apache/commons/text/similarity/JaccardSimilarity;

    invoke-direct {v0}, Lorg/apache/commons/text/similarity/JaccardSimilarity;-><init>()V

    iput-object v0, p0, Lorg/apache/commons/text/similarity/JaccardDistance;->jaccardSimilarity:Lorg/apache/commons/text/similarity/JaccardSimilarity;

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/Double;
    .registers 5

    if-eqz p1, :cond_16

    if-eqz p2, :cond_16

    .line 53
    iget-object v0, p0, Lorg/apache/commons/text/similarity/JaccardDistance;->jaccardSimilarity:Lorg/apache/commons/text/similarity/JaccardSimilarity;

    invoke-virtual {v0, p1, p2}, Lorg/apache/commons/text/similarity/JaccardSimilarity;->apply(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p1

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v0, p1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1

    .line 51
    :cond_16
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Input cannot be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic apply(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/Object;
    .registers 3

    .line 31
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/similarity/JaccardDistance;->apply(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method
