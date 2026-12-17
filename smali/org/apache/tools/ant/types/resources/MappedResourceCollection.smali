###### Class org.apache.tools.ant.types.resources.MappedResourceCollection (org.apache.tools.ant.types.resources.MappedResourceCollection)
.class public Lorg/apache/tools/ant/types/resources/MappedResourceCollection;
.super Lorg/apache/tools/ant/types/DataType;
.source "MappedResourceCollection.java"

# interfaces
.implements Lorg/apache/tools/ant/types/ResourceCollection;
.implements Ljava/lang/Cloneable;


# instance fields
.field private cache:Z

.field private cachedColl:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;"
        }
    .end annotation
.end field

.field private enableMultipleMappings:Z

.field private mapper:Lorg/apache/tools/ant/types/Mapper;

.field private nested:Lorg/apache/tools/ant/types/ResourceCollection;


# direct methods
.method public static synthetic $r8$lambda$RUgTMKBFSM5JmQYe-scT_4CThWo(Ljava/lang/Object;)Z
    .registers 1

    invoke-static {p0}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .registers 3

    .line 44
    invoke-direct {p0}, Lorg/apache/tools/ant/types/DataType;-><init>()V

    const/4 v0, 0x0

    .line 47
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->nested:Lorg/apache/tools/ant/types/ResourceCollection;

    .line 48
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->mapper:Lorg/apache/tools/ant/types/Mapper;

    const/4 v1, 0x0

    .line 49
    iput-boolean v1, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->enableMultipleMappings:Z

    .line 50
    iput-boolean v1, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->cache:Z

    .line 51
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->cachedColl:Ljava/util/Collection;

    return-void
.end method

.method private declared-synchronized cacheCollection()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 227
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->cachedColl:Ljava/util/Collection;

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->cache:Z

    if-nez v0, :cond_f

    .line 228
    :cond_9
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->getCollection()Ljava/util/Collection;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->cachedColl:Ljava/util/Collection;

    .line 230
    :cond_f
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->cachedColl:Ljava/util/Collection;
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_13

    monitor-exit p0

    return-object v0

    :catchall_13
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private checkInitialized()V
    .registers 4

    .line 218
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->nested:Lorg/apache/tools/ant/types/ResourceCollection;

    if-eqz v0, :cond_8

    .line 223
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->dieOnCircularReference()V

    return-void

    .line 219
    :cond_8
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "A nested resource collection element is required"

    .line 221
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method private getCollection()Ljava/util/Collection;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;"
        }
    .end annotation

    .line 235
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->mapper:Lorg/apache/tools/ant/types/Mapper;

    if-nez v0, :cond_a

    new-instance v0, Lorg/apache/tools/ant/util/IdentityMapper;

    invoke-direct {v0}, Lorg/apache/tools/ant/util/IdentityMapper;-><init>()V

    goto :goto_e

    :cond_a
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Mapper;->getImplementation()Lorg/apache/tools/ant/util/FileNameMapper;

    move-result-object v0

    .line 238
    :goto_e
    iget-boolean v1, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->enableMultipleMappings:Z

    if-eqz v1, :cond_22

    .line 239
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->nested:Lorg/apache/tools/ant/types/ResourceCollection;

    invoke-interface {v1}, Lorg/apache/tools/ant/types/ResourceCollection;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda3;-><init>(Lorg/apache/tools/ant/util/FileNameMapper;)V

    .line 240
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    goto :goto_31

    .line 245
    :cond_22
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->nested:Lorg/apache/tools/ant/types/ResourceCollection;

    invoke-interface {v1}, Lorg/apache/tools/ant/types/ResourceCollection;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda4;-><init>(Lorg/apache/tools/ant/util/FileNameMapper;)V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 247
    :goto_31
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    return-object v0
.end method

.method private getRef()Lorg/apache/tools/ant/types/resources/MappedResourceCollection;
    .registers 2

    .line 264
    const-class v0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->getCheckedRef(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;

    return-object v0
.end method

.method static synthetic lambda$getCollection$0(Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/ant/util/MergingMapper;)Lorg/apache/tools/ant/types/resources/MappedResource;
    .registers 3

    .line 243
    new-instance v0, Lorg/apache/tools/ant/types/resources/MappedResource;

    invoke-direct {v0, p0, p1}, Lorg/apache/tools/ant/types/resources/MappedResource;-><init>(Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/ant/util/FileNameMapper;)V

    return-object v0
.end method

.method static synthetic lambda$getCollection$1(Lorg/apache/tools/ant/util/FileNameMapper;Lorg/apache/tools/ant/types/Resource;)Ljava/util/stream/Stream;
    .registers 3

    .line 240
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lorg/apache/tools/ant/util/FileNameMapper;->mapFileName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda0;-><init>()V

    .line 241
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda1;-><init>()V

    .line 242
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda2;-><init>(Lorg/apache/tools/ant/types/Resource;)V

    .line 243
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getCollection$2(Lorg/apache/tools/ant/util/FileNameMapper;Lorg/apache/tools/ant/types/Resource;)Lorg/apache/tools/ant/types/resources/MappedResource;
    .registers 3

    .line 245
    new-instance v0, Lorg/apache/tools/ant/types/resources/MappedResource;

    invoke-direct {v0, p1, p0}, Lorg/apache/tools/ant/types/resources/MappedResource;-><init>(Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/ant/util/FileNameMapper;)V

    return-object v0
.end method


# virtual methods
.method public declared-synchronized add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    monitor-enter p0

    .line 59
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->isReference()Z

    move-result v0

    if-nez v0, :cond_22

    .line 62
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->nested:Lorg/apache/tools/ant/types/ResourceCollection;

    if-nez v0, :cond_16

    const/4 v0, 0x0

    .line 67
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->setChecked(Z)V

    const/4 v0, 0x0

    .line 68
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->cachedColl:Ljava/util/Collection;

    .line 69
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->nested:Lorg/apache/tools/ant/types/ResourceCollection;
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_27

    .line 70
    monitor-exit p0

    return-void

    .line 63
    :cond_16
    :try_start_16
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Only one resource collection can be nested into mappedresources"

    .line 65
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw p1

    .line 60
    :cond_22
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
    :try_end_27
    .catchall {:try_start_16 .. :try_end_27} :catchall_27

    :catchall_27
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public add(Lorg/apache/tools/ant/util/FileNameMapper;)V
    .registers 3

    .line 97
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->createMapper()Lorg/apache/tools/ant/types/Mapper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Mapper;->add(Lorg/apache/tools/ant/util/FileNameMapper;)V

    return-void
.end method

.method public clone()Ljava/lang/Object;
    .registers 3

    .line 180
    :try_start_0
    invoke-super {p0}, Lorg/apache/tools/ant/types/DataType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;

    .line 181
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->nested:Lorg/apache/tools/ant/types/ResourceCollection;

    iput-object v1, v0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->nested:Lorg/apache/tools/ant/types/ResourceCollection;

    .line 182
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->mapper:Lorg/apache/tools/ant/types/Mapper;

    iput-object v1, v0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->mapper:Lorg/apache/tools/ant/types/Mapper;

    const/4 v1, 0x0

    .line 183
    iput-object v1, v0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->cachedColl:Ljava/util/Collection;
    :try_end_11
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_11} :catch_12

    return-object v0

    :catch_12
    move-exception v0

    .line 186
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public createMapper()Lorg/apache/tools/ant/types/Mapper;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 78
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->isReference()Z

    move-result v0

    if-nez v0, :cond_29

    .line 81
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->mapper:Lorg/apache/tools/ant/types/Mapper;

    if-nez v0, :cond_1d

    const/4 v0, 0x0

    .line 85
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->setChecked(Z)V

    .line 86
    new-instance v0, Lorg/apache/tools/ant/types/Mapper;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Mapper;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->mapper:Lorg/apache/tools/ant/types/Mapper;

    const/4 v1, 0x0

    .line 87
    iput-object v1, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->cachedColl:Ljava/util/Collection;

    return-object v0

    .line 82
    :cond_1d
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Cannot define more than one mapper"

    .line 83
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 79
    :cond_29
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object v0

    throw v0
.end method

.method protected declared-synchronized dieOnCircularReference(Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Stack<",
            "Ljava/lang/Object;",
            ">;",
            "Lorg/apache/tools/ant/Project;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    monitor-enter p0

    .line 200
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->isChecked()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_2e

    if-eqz v0, :cond_9

    .line 201
    monitor-exit p0

    return-void

    .line 203
    :cond_9
    :try_start_9
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->isReference()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 204
    invoke-super {p0, p1, p2}, Lorg/apache/tools/ant/types/DataType;->dieOnCircularReference(Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V

    goto :goto_2c

    .line 206
    :cond_13
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->checkInitialized()V

    .line 207
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->mapper:Lorg/apache/tools/ant/types/Mapper;

    if-eqz v0, :cond_1d

    .line 208
    invoke-static {v0, p1, p2}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->pushAndInvokeCircularReferenceCheck(Lorg/apache/tools/ant/types/DataType;Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V

    .line 210
    :cond_1d
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->nested:Lorg/apache/tools/ant/types/ResourceCollection;

    instance-of v1, v0, Lorg/apache/tools/ant/types/DataType;

    if-eqz v1, :cond_28

    .line 211
    check-cast v0, Lorg/apache/tools/ant/types/DataType;

    invoke-static {v0, p1, p2}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->pushAndInvokeCircularReferenceCheck(Lorg/apache/tools/ant/types/DataType;Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V

    :cond_28
    const/4 p1, 0x1

    .line 213
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->setChecked(Z)V
    :try_end_2c
    .catchall {:try_start_9 .. :try_end_2c} :catchall_2e

    .line 215
    :goto_2c
    monitor-exit p0

    return-void

    :catchall_2e
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public isFilesystemOnly()Z
    .registers 2

    .line 129
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->isReference()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 130
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->getRef()Lorg/apache/tools/ant/types/resources/MappedResourceCollection;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->isFilesystemOnly()Z

    move-result v0

    return v0

    .line 132
    :cond_f
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->checkInitialized()V

    const/4 v0, 0x0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;"
        }
    .end annotation

    .line 153
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->isReference()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 154
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->getRef()Lorg/apache/tools/ant/types/resources/MappedResourceCollection;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0

    .line 156
    :cond_f
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->checkInitialized()V

    .line 157
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->cacheCollection()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public setCache(Z)V
    .registers 2

    .line 121
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->cache:Z

    return-void
.end method

.method public setEnableMultipleMappings(Z)V
    .registers 2

    .line 112
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->enableMultipleMappings:Z

    return-void
.end method

.method public setRefid(Lorg/apache/tools/ant/types/Reference;)V
    .registers 3

    .line 166
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->nested:Lorg/apache/tools/ant/types/ResourceCollection;

    if-nez v0, :cond_c

    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->mapper:Lorg/apache/tools/ant/types/Mapper;

    if-nez v0, :cond_c

    .line 169
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/DataType;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void

    .line 167
    :cond_c
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public size()I
    .registers 2

    .line 141
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->isReference()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 142
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->getRef()Lorg/apache/tools/ant/types/resources/MappedResourceCollection;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->size()I

    move-result v0

    return v0

    .line 144
    :cond_f
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->checkInitialized()V

    .line 145
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->cacheCollection()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 256
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->isReference()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 257
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->getRef()Lorg/apache/tools/ant/types/resources/MappedResourceCollection;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 259
    :cond_f
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18

    const-string v0, ""

    goto :goto_31

    :cond_18
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/types/resources/AbstractResourceCollectionWrapper$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/resources/AbstractResourceCollectionWrapper$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    sget-object v1, Ljava/io/File;->pathSeparator:Ljava/lang/String;

    .line 260
    invoke-static {v1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :goto_31
    return-object v0
.end method

###### Class org.apache.tools.ant.types.resources.MappedResourceCollection$$ExternalSyntheticLambda0 (org.apache.tools.ant.types.resources.MappedResourceCollection$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->$r8$lambda$RUgTMKBFSM5JmQYe-scT_4CThWo(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.types.resources.MappedResourceCollection$$ExternalSyntheticLambda1 (org.apache.tools.ant.types.resources.MappedResourceCollection$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    new-instance v0, Lorg/apache/tools/ant/util/MergingMapper;

    check-cast p1, Ljava/lang/String;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/util/MergingMapper;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

###### Class org.apache.tools.ant.types.resources.MappedResourceCollection$$ExternalSyntheticLambda2 (org.apache.tools.ant.types.resources.MappedResourceCollection$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/types/Resource;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/types/Resource;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda2;->f$0:Lorg/apache/tools/ant/types/Resource;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda2;->f$0:Lorg/apache/tools/ant/types/Resource;

    check-cast p1, Lorg/apache/tools/ant/util/MergingMapper;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->lambda$getCollection$0(Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/ant/util/MergingMapper;)Lorg/apache/tools/ant/types/resources/MappedResource;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.types.resources.MappedResourceCollection$$ExternalSyntheticLambda3 (org.apache.tools.ant.types.resources.MappedResourceCollection$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/util/FileNameMapper;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/util/FileNameMapper;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda3;->f$0:Lorg/apache/tools/ant/util/FileNameMapper;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda3;->f$0:Lorg/apache/tools/ant/util/FileNameMapper;

    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->lambda$getCollection$1(Lorg/apache/tools/ant/util/FileNameMapper;Lorg/apache/tools/ant/types/Resource;)Ljava/util/stream/Stream;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.types.resources.MappedResourceCollection$$ExternalSyntheticLambda4 (org.apache.tools.ant.types.resources.MappedResourceCollection$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/util/FileNameMapper;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/util/FileNameMapper;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda4;->f$0:Lorg/apache/tools/ant/util/FileNameMapper;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/MappedResourceCollection$$ExternalSyntheticLambda4;->f$0:Lorg/apache/tools/ant/util/FileNameMapper;

    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/types/resources/MappedResourceCollection;->lambda$getCollection$2(Lorg/apache/tools/ant/util/FileNameMapper;Lorg/apache/tools/ant/types/Resource;)Lorg/apache/tools/ant/types/resources/MappedResource;

    move-result-object p1

    return-object p1
.end method
