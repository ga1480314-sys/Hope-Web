###### Class org.apache.tools.ant.types.resources.MappedResource (org.apache.tools.ant.types.resources.MappedResource)
.class public Lorg/apache/tools/ant/types/resources/MappedResource;
.super Lorg/apache/tools/ant/types/resources/ResourceDecorator;
.source "MappedResource.java"


# instance fields
.field private final mapper:Lorg/apache/tools/ant/util/FileNameMapper;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/ant/util/FileNameMapper;)V
    .registers 3

    .line 42
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/resources/ResourceDecorator;-><init>(Lorg/apache/tools/ant/types/ResourceCollection;)V

    .line 43
    iput-object p2, p0, Lorg/apache/tools/ant/types/resources/MappedResource;->mapper:Lorg/apache/tools/ant/util/FileNameMapper;

    return-void
.end method


# virtual methods
.method public as(Ljava/lang/Class;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 77
    const-class v0, Lorg/apache/tools/ant/types/resources/FileProvider;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p1, 0x0

    goto :goto_12

    .line 78
    :cond_a
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Resource;->as(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    :goto_12
    return-object p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_32

    .line 98
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_e

    goto :goto_32

    .line 101
    :cond_e
    check-cast p1, Lorg/apache/tools/ant/types/resources/MappedResource;

    .line 102
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResource;->getName()Ljava/lang/String;

    move-result-object v1

    .line 103
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/resources/MappedResource;->getName()Ljava/lang/String;

    move-result-object v2

    if-nez v1, :cond_1d

    if-nez v2, :cond_32

    goto :goto_23

    .line 104
    :cond_1d
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_32

    .line 105
    :goto_23
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object v1

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/resources/MappedResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/apache/tools/ant/types/Resource;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_32

    const/4 v0, 0x1

    :cond_32
    :goto_32
    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 3

    .line 51
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResource;->getResource()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object v0

    .line 52
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResource;->isReference()Z

    move-result v1

    if-eqz v1, :cond_f

    return-object v0

    .line 55
    :cond_f
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/MappedResource;->mapper:Lorg/apache/tools/ant/util/FileNameMapper;

    invoke-interface {v1, v0}, Lorg/apache/tools/ant/util/FileNameMapper;->mapFileName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1e

    .line 56
    array-length v1, v0

    if-lez v1, :cond_1e

    const/4 v1, 0x0

    aget-object v0, v0, v1

    goto :goto_1f

    :cond_1e
    const/4 v0, 0x0

    :goto_1f
    return-object v0
.end method

.method public hashCode()I
    .registers 2

    .line 87
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResource;->getName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    .line 88
    invoke-super {p0}, Lorg/apache/tools/ant/types/resources/ResourceDecorator;->hashCode()I

    move-result v0

    goto :goto_f

    :cond_b
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_f
    return v0
.end method

.method public setRefid(Lorg/apache/tools/ant/types/Reference;)V
    .registers 3

    .line 65
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResource;->mapper:Lorg/apache/tools/ant/util/FileNameMapper;

    if-nez v0, :cond_8

    .line 68
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/resources/ResourceDecorator;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void

    .line 66
    :cond_8
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResource;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 110
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 111
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResource;->getRef()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 113
    :cond_f
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResource;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
