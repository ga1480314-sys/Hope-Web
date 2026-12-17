###### Class org.apache.tools.ant.types.resources.ResourceList (org.apache.tools.ant.types.resources.ResourceList)
.class public Lorg/apache/tools/ant/types/resources/ResourceList;
.super Lorg/apache/tools/ant/types/DataType;
.source "ResourceList.java"

# interfaces
.implements Lorg/apache/tools/ant/types/ResourceCollection;


# instance fields
.field private baseDir:Ljava/io/File;

.field private cachedResources:Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;

.field private encoding:Ljava/lang/String;

.field private final filterChains:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lorg/apache/tools/ant/types/FilterChain;",
            ">;"
        }
    .end annotation
.end field

.field private preserveDuplicates:Z

.field private final textDocuments:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/apache/tools/ant/types/ResourceCollection;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$Juk_xI3OaaJYfxLYmT8RHmhvGlc(Lorg/apache/tools/ant/types/resources/ResourceList;Ljava/lang/String;)Lorg/apache/tools/ant/types/Resource;
    .registers 2

    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/resources/ResourceList;->parse(Ljava/lang/String;)Lorg/apache/tools/ant/types/Resource;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Xr0kFv5mAU_npKC-a8Y9Iw00qMc(Lorg/apache/tools/ant/types/resources/ResourceList;Lorg/apache/tools/ant/types/Resource;)Lorg/apache/tools/ant/types/ResourceCollection;
    .registers 2

    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/resources/ResourceList;->read(Lorg/apache/tools/ant/types/Resource;)Lorg/apache/tools/ant/types/ResourceCollection;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 47
    invoke-direct {p0}, Lorg/apache/tools/ant/types/DataType;-><init>()V

    .line 48
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->filterChains:Ljava/util/Vector;

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->textDocuments:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 50
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->cachedResources:Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;

    .line 51
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->encoding:Ljava/lang/String;

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->preserveDuplicates:Z

    return-void
.end method

.method private declared-synchronized cache()Lorg/apache/tools/ant/types/ResourceCollection;
    .registers 4

    monitor-enter p0

    .line 235
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->cachedResources:Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;

    if-nez v0, :cond_33

    .line 236
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->dieOnCircularReference()V

    .line 237
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->newResourceCollection()Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->cachedResources:Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;

    .line 238
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->textDocuments:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda3;-><init>(Lorg/apache/tools/ant/types/resources/ResourceList;)V

    .line 239
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->cachedResources:Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda4;

    invoke-direct {v2, v1}, Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda4;-><init>(Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;)V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 241
    :cond_33
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->cachedResources:Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;
    :try_end_35
    .catchall {:try_start_1 .. :try_end_35} :catchall_37

    monitor-exit p0

    return-object v0

    :catchall_37
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private getRef()Lorg/apache/tools/ant/types/resources/ResourceList;
    .registers 2

    .line 219
    const-class v0, Lorg/apache/tools/ant/types/resources/ResourceList;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/ResourceList;->getCheckedRef(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/ResourceList;

    return-object v0
.end method

.method private newResourceCollection()Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;
    .registers 3

    .line 223
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->preserveDuplicates:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_e

    .line 224
    new-instance v0, Lorg/apache/tools/ant/types/resources/Resources;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Resources;-><init>()V

    .line 225
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/resources/Resources;->setCache(Z)V

    return-object v0

    .line 228
    :cond_e
    new-instance v0, Lorg/apache/tools/ant/types/resources/Union;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/resources/Union;-><init>()V

    .line 229
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/resources/Union;->setCache(Z)V

    return-object v0
.end method

.method private open(Lorg/apache/tools/ant/types/Resource;)Ljava/io/Reader;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 256
    new-instance v0, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;

    invoke-direct {v0}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;-><init>()V

    .line 257
    new-instance v1, Ljava/io/InputStreamReader;

    new-instance v2, Ljava/io/BufferedInputStream;

    .line 258
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    iget-object p1, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->encoding:Ljava/lang/String;

    if-nez p1, :cond_19

    .line 259
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object p1

    goto :goto_1d

    :cond_19
    invoke-static {p1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p1

    :goto_1d
    invoke-direct {v1, v2, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    .line 257
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setPrimaryReader(Ljava/io/Reader;)V

    .line 260
    iget-object p1, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->filterChains:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setFilterChains(Ljava/util/Vector;)V

    .line 261
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 262
    invoke-virtual {v0}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->getAssembledReader()Lorg/apache/tools/ant/filters/util/ChainReaderHelper$ChainReader;

    move-result-object p1

    return-object p1
.end method

.method private parse(Ljava/lang/String;)Lorg/apache/tools/ant/types/Resource;
    .registers 4

    .line 267
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/PropertyHelper;->getPropertyHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/PropertyHelper;

    move-result-object v0

    .line 268
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/PropertyHelper;->parseProperties(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 269
    instance-of v0, p1, Lorg/apache/tools/ant/types/Resource;

    if-eqz v0, :cond_13

    .line 270
    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    return-object p1

    .line 272
    :cond_13
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ":"

    .line 273
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 276
    :try_start_1f
    new-instance v0, Lorg/apache/tools/ant/types/resources/URLResource;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/types/resources/URLResource;-><init>(Ljava/lang/String;)V
    :try_end_24
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_1f .. :try_end_24} :catch_25

    return-object v0

    .line 284
    :catch_25
    :cond_25
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->baseDir:Ljava/io/File;

    if-eqz v0, :cond_38

    .line 285
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResource;

    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->baseDir:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 286
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/FileResource;->setProject(Lorg/apache/tools/ant/Project;)V

    return-object v0

    .line 289
    :cond_38
    new-instance v0, Lorg/apache/tools/ant/types/resources/FileResource;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Lorg/apache/tools/ant/Project;Ljava/lang/String;)V

    return-object v0
.end method

.method private read(Lorg/apache/tools/ant/types/Resource;)Lorg/apache/tools/ant/types/ResourceCollection;
    .registers 6

    .line 245
    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/resources/ResourceList;->open(Lorg/apache/tools/ant/types/Resource;)Ljava/io/Reader;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_9} :catch_33

    .line 246
    :try_start_9
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->newResourceCollection()Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;

    move-result-object v1

    .line 247
    invoke-virtual {v0}, Ljava/io/BufferedReader;->lines()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/ant/types/resources/ResourceList;)V

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda1;

    invoke-direct {v3, v1}, Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda1;-><init>(Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;)V

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V
    :try_end_25
    .catchall {:try_start_9 .. :try_end_25} :catchall_29

    .line 249
    :try_start_25
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_28} :catch_33

    return-object v1

    :catchall_29
    move-exception v1

    .line 245
    :try_start_2a
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_2e

    goto :goto_32

    :catchall_2e
    move-exception v0

    :try_start_2f
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_32
    throw v1
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_33} :catch_33

    :catch_33
    move-exception v0

    .line 250
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unable to read resource "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ": "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 251
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    invoke-direct {v1, p1, v0, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v1
.end method


# virtual methods
.method public add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .registers 3

    .line 61
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->isReference()Z

    move-result v0

    if-nez v0, :cond_10

    .line 64
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->textDocuments:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 65
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/ResourceList;->setChecked(Z)V

    return-void

    .line 62
    :cond_10
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public final addFilterChain(Lorg/apache/tools/ant/types/FilterChain;)V
    .registers 3

    .line 74
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->isReference()Z

    move-result v0

    if-nez v0, :cond_10

    .line 77
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->filterChains:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 78
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/ResourceList;->setChecked(Z)V

    return-void

    .line 75
    :cond_10
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method protected declared-synchronized dieOnCircularReference(Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V
    .registers 6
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
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->isChecked()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_4b

    if-eqz v0, :cond_9

    .line 201
    monitor-exit p0

    return-void

    .line 203
    :cond_9
    :try_start_9
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->isReference()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 204
    invoke-super {p0, p1, p2}, Lorg/apache/tools/ant/types/DataType;->dieOnCircularReference(Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V

    goto :goto_49

    .line 206
    :cond_13
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->textDocuments:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_19
    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/ResourceCollection;

    .line 207
    instance-of v2, v1, Lorg/apache/tools/ant/types/DataType;

    if-eqz v2, :cond_19

    .line 208
    check-cast v1, Lorg/apache/tools/ant/types/DataType;

    invoke-static {v1, p1, p2}, Lorg/apache/tools/ant/types/resources/ResourceList;->pushAndInvokeCircularReferenceCheck(Lorg/apache/tools/ant/types/DataType;Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V

    goto :goto_19

    .line 211
    :cond_2f
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->filterChains:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_35
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_45

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/FilterChain;

    .line 212
    invoke-static {v1, p1, p2}, Lorg/apache/tools/ant/types/resources/ResourceList;->pushAndInvokeCircularReferenceCheck(Lorg/apache/tools/ant/types/DataType;Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V

    goto :goto_35

    :cond_45
    const/4 p1, 0x1

    .line 214
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/ResourceList;->setChecked(Z)V
    :try_end_49
    .catchall {:try_start_9 .. :try_end_49} :catchall_4b

    .line 216
    :goto_49
    monitor-exit p0

    return-void

    :catchall_4b
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized isFilesystemOnly()Z
    .registers 2

    monitor-enter p0

    .line 183
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->isReference()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 184
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->getRef()Lorg/apache/tools/ant/types/resources/ResourceList;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/ResourceList;->isFilesystemOnly()Z

    move-result v0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_1b

    monitor-exit p0

    return v0

    .line 186
    :cond_11
    :try_start_11
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->cache()Lorg/apache/tools/ant/types/ResourceCollection;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/tools/ant/types/ResourceCollection;->isFilesystemOnly()Z

    move-result v0
    :try_end_19
    .catchall {:try_start_11 .. :try_end_19} :catchall_1b

    monitor-exit p0

    return v0

    :catchall_1b
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 157
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->isReference()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 158
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->getRef()Lorg/apache/tools/ant/types/resources/ResourceList;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/ResourceList;->iterator()Ljava/util/Iterator;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_1b

    monitor-exit p0

    return-object v0

    .line 160
    :cond_11
    :try_start_11
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->cache()Lorg/apache/tools/ant/types/ResourceCollection;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/tools/ant/types/ResourceCollection;->iterator()Ljava/util/Iterator;

    move-result-object v0
    :try_end_19
    .catchall {:try_start_11 .. :try_end_19} :catchall_1b

    monitor-exit p0

    return-object v0

    :catchall_1b
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final setBasedir(Ljava/io/File;)V
    .registers 3

    .line 109
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->isReference()Z

    move-result v0

    if-nez v0, :cond_9

    .line 112
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->baseDir:Ljava/io/File;

    return-void

    .line 110
    :cond_9
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public final setEncoding(Ljava/lang/String;)V
    .registers 3

    .line 94
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->isReference()Z

    move-result v0

    if-nez v0, :cond_9

    .line 97
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->encoding:Ljava/lang/String;

    return-void

    .line 95
    :cond_9
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public final setPreserveDuplicates(Z)V
    .registers 3

    .line 125
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->isReference()Z

    move-result v0

    if-nez v0, :cond_9

    .line 128
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->preserveDuplicates:Z

    return-void

    .line 126
    :cond_9
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public setRefid(Lorg/apache/tools/ant/types/Reference;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->encoding:Ljava/lang/String;

    if-nez v0, :cond_1d

    .line 142
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->filterChains:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList;->textDocuments:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 145
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/DataType;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void

    .line 143
    :cond_18
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1

    .line 140
    :cond_1d
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public declared-synchronized size()I
    .registers 2

    monitor-enter p0

    .line 170
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->isReference()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 171
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->getRef()Lorg/apache/tools/ant/types/resources/ResourceList;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/ResourceList;->size()I

    move-result v0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_1b

    monitor-exit p0

    return v0

    .line 173
    :cond_11
    :try_start_11
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/ResourceList;->cache()Lorg/apache/tools/ant/types/ResourceCollection;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/tools/ant/types/ResourceCollection;->size()I

    move-result v0
    :try_end_19
    .catchall {:try_start_11 .. :try_end_19} :catchall_1b

    monitor-exit p0

    return v0

    :catchall_1b
    move-exception v0

    monitor-exit p0

    throw v0
.end method

###### Class org.apache.tools.ant.types.resources.ResourceList$$ExternalSyntheticLambda0 (org.apache.tools.ant.types.resources.ResourceList$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/types/resources/ResourceList;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/types/resources/ResourceList;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/types/resources/ResourceList;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/types/resources/ResourceList;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/types/resources/ResourceList;->$r8$lambda$Juk_xI3OaaJYfxLYmT8RHmhvGlc(Lorg/apache/tools/ant/types/resources/ResourceList;Ljava/lang/String;)Lorg/apache/tools/ant/types/Resource;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.types.resources.ResourceList$$ExternalSyntheticLambda1 (org.apache.tools.ant.types.resources.ResourceList$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda1;->f$0:Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda1;->f$0:Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;

    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    invoke-interface {v0, p1}, Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

###### Class org.apache.tools.ant.types.resources.ResourceList$$ExternalSyntheticLambda3 (org.apache.tools.ant.types.resources.ResourceList$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/types/resources/ResourceList;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/types/resources/ResourceList;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda3;->f$0:Lorg/apache/tools/ant/types/resources/ResourceList;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda3;->f$0:Lorg/apache/tools/ant/types/resources/ResourceList;

    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/types/resources/ResourceList;->$r8$lambda$Xr0kFv5mAU_npKC-a8Y9Iw00qMc(Lorg/apache/tools/ant/types/resources/ResourceList;Lorg/apache/tools/ant/types/Resource;)Lorg/apache/tools/ant/types/ResourceCollection;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.types.resources.ResourceList$$ExternalSyntheticLambda4 (org.apache.tools.ant.types.resources.ResourceList$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda4;->f$0:Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/ResourceList$$ExternalSyntheticLambda4;->f$0:Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;

    check-cast p1, Lorg/apache/tools/ant/types/ResourceCollection;

    invoke-interface {v0, p1}, Lorg/apache/tools/ant/types/resources/AppendableResourceCollection;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method
