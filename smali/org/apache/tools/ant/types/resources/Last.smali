###### Class org.apache.tools.ant.types.resources.Last (org.apache.tools.ant.types.resources.Last)
.class public Lorg/apache/tools/ant/types/resources/Last;
.super Lorg/apache/tools/ant/types/resources/SizeLimitCollection;
.source "Last.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/SizeLimitCollection;-><init>()V

    return-void
.end method


# virtual methods
.method protected getCollection()Ljava/util/Collection;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;"
        }
    .end annotation

    .line 42
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/Last;->getValidCount()I

    move-result v0

    .line 43
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/Last;->getResourceCollection()Lorg/apache/tools/ant/types/ResourceCollection;

    move-result-object v1

    .line 44
    invoke-interface {v1}, Lorg/apache/tools/ant/types/ResourceCollection;->size()I

    move-result v2

    sub-int v3, v2, v0

    const/4 v4, 0x0

    .line 45
    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 48
    invoke-interface {v1}, Lorg/apache/tools/ant/types/ResourceCollection;->stream()Ljava/util/stream/Stream;

    move-result-object v5

    int-to-long v6, v3

    invoke-interface {v5, v6, v7}, Ljava/util/stream/Stream;->skip(J)Ljava/util/stream/Stream;

    move-result-object v5

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 50
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    if-eq v6, v0, :cond_5d

    if-ge v2, v0, :cond_31

    if-ne v6, v2, :cond_31

    goto :goto_5d

    :cond_31
    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v1, v7, v4

    .line 57
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v7, v2

    add-int/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x2

    aput-object v1, v7, v3

    const-string v1, "Resource collection %s reports size %d but returns %d elements."

    .line 55
    invoke-static {v1, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    if-le v6, v0, :cond_57

    .line 61
    invoke-virtual {p0, v1, v2}, Lorg/apache/tools/ant/types/resources/Last;->log(Ljava/lang/String;I)V

    sub-int v0, v6, v0

    .line 62
    invoke-interface {v5, v0, v6}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 65
    :cond_57
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5d
    :goto_5d
    return-object v5
.end method
