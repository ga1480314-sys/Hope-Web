###### Class org.apache.commons.text.similarity.LevenshteinResults (org.apache.commons.text.similarity.LevenshteinResults)
.class public Lorg/apache/commons/text/similarity/LevenshteinResults;
.super Ljava/lang/Object;
.source "LevenshteinResults.java"


# instance fields
.field private final deleteCount:Ljava/lang/Integer;

.field private final distance:Ljava/lang/Integer;

.field private final insertCount:Ljava/lang/Integer;

.field private final substituteCount:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 5

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-object p1, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->distance:Ljava/lang/Integer;

    .line 64
    iput-object p2, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->insertCount:Ljava/lang/Integer;

    .line 65
    iput-object p3, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->deleteCount:Ljava/lang/Integer;

    .line 66
    iput-object p4, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->substituteCount:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_3f

    .line 74
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_3f

    .line 77
    :cond_12
    check-cast p1, Lorg/apache/commons/text/similarity/LevenshteinResults;

    .line 78
    iget-object v2, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->distance:Ljava/lang/Integer;

    iget-object v3, p1, Lorg/apache/commons/text/similarity/LevenshteinResults;->distance:Ljava/lang/Integer;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3d

    iget-object v2, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->insertCount:Ljava/lang/Integer;

    iget-object v3, p1, Lorg/apache/commons/text/similarity/LevenshteinResults;->insertCount:Ljava/lang/Integer;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3d

    iget-object v2, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->deleteCount:Ljava/lang/Integer;

    iget-object v3, p1, Lorg/apache/commons/text/similarity/LevenshteinResults;->deleteCount:Ljava/lang/Integer;

    .line 79
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3d

    iget-object v2, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->substituteCount:Ljava/lang/Integer;

    iget-object p1, p1, Lorg/apache/commons/text/similarity/LevenshteinResults;->substituteCount:Ljava/lang/Integer;

    .line 80
    invoke-static {v2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3d

    goto :goto_3e

    :cond_3d
    move v0, v1

    :goto_3e
    return v0

    :cond_3f
    :goto_3f
    return v1
.end method

.method public getDeleteCount()Ljava/lang/Integer;
    .registers 2

    .line 89
    iget-object v0, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->deleteCount:Ljava/lang/Integer;

    return-object v0
.end method

.method public getDistance()Ljava/lang/Integer;
    .registers 2

    .line 98
    iget-object v0, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->distance:Ljava/lang/Integer;

    return-object v0
.end method

.method public getInsertCount()Ljava/lang/Integer;
    .registers 2

    .line 107
    iget-object v0, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->insertCount:Ljava/lang/Integer;

    return-object v0
.end method

.method public getSubstituteCount()Ljava/lang/Integer;
    .registers 2

    .line 116
    iget-object v0, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->substituteCount:Ljava/lang/Integer;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 121
    iget-object v2, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->distance:Ljava/lang/Integer;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->insertCount:Ljava/lang/Integer;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    iget-object v2, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->deleteCount:Ljava/lang/Integer;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    iget-object v2, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->substituteCount:Ljava/lang/Integer;

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 126
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Distance: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->distance:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Insert: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->insertCount:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Delete: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->deleteCount:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Substitute: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/commons/text/similarity/LevenshteinResults;->substituteCount:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
