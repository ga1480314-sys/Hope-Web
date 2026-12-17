###### Class org.apache.tools.ant.taskdefs.PathConvert (org.apache.tools.ant.taskdefs.PathConvert)
.class public Lorg/apache/tools/ant/taskdefs/PathConvert;
.super Lorg/apache/tools/ant/Task;
.source "PathConvert.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;,
        Lorg/apache/tools/ant/taskdefs/PathConvert$TargetOs;,
        Lorg/apache/tools/ant/taskdefs/PathConvert$Output;
    }
.end annotation


# static fields
.field private static onWindows:Z


# instance fields
.field private dest:Lorg/apache/tools/ant/types/Resource;

.field private dirSep:Ljava/lang/String;

.field private mapper:Lorg/apache/tools/ant/types/Mapper;

.field private path:Lorg/apache/tools/ant/types/resources/Resources;

.field private pathSep:Ljava/lang/String;

.field private prefixMap:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;",
            ">;"
        }
    .end annotation
.end field

.field private preserveDuplicates:Z

.field private property:Ljava/lang/String;

.field private refid:Lorg/apache/tools/ant/types/Reference;

.field private setonempty:Z

.field private targetOS:Ljava/lang/String;

.field private targetWindows:Z


# direct methods
.method public static synthetic $r8$lambda$5tRu_WZ7A7kfUE1melJVfvZ4wws(Ljava/lang/Object;)Z
    .registers 1

    invoke-static {p0}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$FXI71IL-u7K3v79N2wK7KCwB1D4([Ljava/lang/Object;)Ljava/util/stream/Stream;
    .registers 1

    invoke-static {p0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_T4MFyGPNHmdjry2SkuC_67x5Bc(Lorg/apache/tools/ant/taskdefs/PathConvert;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/PathConvert;->mapElement(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$j-mDF0-Lp8zTkRvVZBmkLZsXjLM(Ljava/lang/Object;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    const-string v0, "dos"

    .line 85
    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/condition/Os;->isFamily(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/apache/tools/ant/taskdefs/PathConvert;->onWindows:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 57
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const/4 v0, 0x1

    .line 107
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->setonempty:Z

    .line 115
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->prefixMap:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000()Z
    .registers 1

    .line 57
    sget-boolean v0, Lorg/apache/tools/ant/taskdefs/PathConvert;->onWindows:Z

    return v0
.end method

.method static synthetic access$100(Lorg/apache/tools/ant/taskdefs/PathConvert;)Z
    .registers 1

    .line 57
    iget-boolean p0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->setonempty:Z

    return p0
.end method

.method static synthetic access$200(Lorg/apache/tools/ant/taskdefs/PathConvert;)Ljava/lang/String;
    .registers 1

    .line 57
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->property:Ljava/lang/String;

    return-object p0
.end method

.method private createOutput()Lorg/apache/tools/ant/taskdefs/PathConvert$Output;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/apache/tools/ant/taskdefs/PathConvert$Output<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 418
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->dest:Lorg/apache/tools/ant/types/Resource;

    if-eqz v0, :cond_15

    .line 419
    new-instance v0, Lorg/apache/tools/ant/taskdefs/PathConvert$1;

    new-instance v1, Ljava/io/OutputStreamWriter;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->dest:Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Resource;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v0, p0, v1}, Lorg/apache/tools/ant/taskdefs/PathConvert$1;-><init>(Lorg/apache/tools/ant/taskdefs/PathConvert;Ljava/io/Writer;)V

    return-object v0

    .line 429
    :cond_15
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->property:Ljava/lang/String;

    if-nez v0, :cond_1f

    .line 430
    new-instance v0, Lorg/apache/tools/ant/taskdefs/LogOutputStream;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/LogOutputStream;-><init>(Lorg/apache/tools/ant/ProjectComponent;)V

    goto :goto_2a

    .line 432
    :cond_1f
    new-instance v0, Lorg/apache/tools/ant/taskdefs/PathConvert$2;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->property:Ljava/lang/String;

    invoke-direct {v0, p0, v1, v2}, Lorg/apache/tools/ant/taskdefs/PathConvert$2;-><init>(Lorg/apache/tools/ant/taskdefs/PathConvert;Lorg/apache/tools/ant/Project;Ljava/lang/String;)V

    .line 443
    :goto_2a
    new-instance v1, Lorg/apache/tools/ant/taskdefs/PathConvert$3;

    invoke-direct {v1, p0, v0}, Lorg/apache/tools/ant/taskdefs/PathConvert$3;-><init>(Lorg/apache/tools/ant/taskdefs/PathConvert;Ljava/io/OutputStream;)V

    return-object v1
.end method

.method private declared-synchronized getPath()Lorg/apache/tools/ant/types/resources/Resources;
    .registers 3

    monitor-enter p0

    .line 231
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->path:Lorg/apache/tools/ant/types/resources/Resources;

    if-nez v0, :cond_14

    .line 232
    new-instance v0, Lorg/apache/tools/ant/types/resources/Resources;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/resources/Resources;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->path:Lorg/apache/tools/ant/types/resources/Resources;

    const/4 v1, 0x0

    .line 233
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/resources/Resources;->setCache(Z)V

    .line 235
    :cond_14
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->path:Lorg/apache/tools/ant/types/resources/Resources;
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_18

    monitor-exit p0

    return-object v0

    :catchall_18
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static synthetic lambda$mapElement$1(Ljava/lang/String;Ljava/lang/Object;)Z
    .registers 2

    if-eq p1, p0, :cond_4

    const/4 p0, 0x1

    goto :goto_5

    :cond_4
    const/4 p0, 0x0

    :goto_5
    return p0
.end method

.method static synthetic lambda$mapElement$2(Ljava/lang/String;Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;)Ljava/lang/String;
    .registers 2

    .line 485
    invoke-virtual {p1, p0}, Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;->apply(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private mapElement(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 484
    new-instance v0, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    .line 485
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->prefixMap:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1}, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method private noChildrenAllowed()Lorg/apache/tools/ant/BuildException;
    .registers 3

    .line 551
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "You must not specify nested elements when using the refid attribute."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private streamResources()Ljava/util/stream/Stream;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 453
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->isPreserveDuplicates()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->path:Lorg/apache/tools/ant/types/resources/Resources;

    goto :goto_f

    :cond_9
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->path:Lorg/apache/tools/ant/types/resources/Resources;

    invoke-static {v0}, Lorg/apache/tools/ant/types/resources/Union;->getInstance(Lorg/apache/tools/ant/types/ResourceCollection;)Lorg/apache/tools/ant/types/resources/Union;

    move-result-object v0

    .line 454
    :goto_f
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->mapper:Lorg/apache/tools/ant/types/Mapper;

    if-nez v1, :cond_19

    new-instance v1, Lorg/apache/tools/ant/util/IdentityMapper;

    invoke-direct {v1}, Lorg/apache/tools/ant/util/IdentityMapper;-><init>()V

    goto :goto_1d

    :cond_19
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Mapper;->getImplementation()Lorg/apache/tools/ant/util/FileNameMapper;

    move-result-object v1

    .line 457
    :goto_1d
    invoke-interface {v0}, Lorg/apache/tools/ant/types/ResourceCollection;->spliterator()Ljava/util/Spliterator;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Ljava/util/stream/StreamSupport;->stream(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 458
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda4;

    invoke-direct {v2, v1}, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda4;-><init>(Lorg/apache/tools/ant/util/FileNameMapper;)V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda5;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda7;-><init>(Lorg/apache/tools/ant/taskdefs/PathConvert;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 468
    sget-boolean v1, Lorg/apache/tools/ant/taskdefs/PathConvert;->onWindows:Z

    if-eqz v1, :cond_5d

    const-string v1, "\\"

    goto :goto_5f

    :cond_5d
    const-string v1, "/"

    .line 469
    :goto_5f
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->dirSep:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_68

    return-object v0

    .line 472
    :cond_68
    new-instance v2, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, v1}, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda8;-><init>(Lorg/apache/tools/ant/taskdefs/PathConvert;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method

.method private validateSetup()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 518
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->path:Lorg/apache/tools/ant/types/resources/Resources;

    if-eqz v0, :cond_3c

    .line 521
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->property:Ljava/lang/String;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->dest:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_d

    goto :goto_15

    .line 522
    :cond_d
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "@property and @dest are mutually exclusive"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 526
    :cond_15
    :goto_15
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    .line 527
    sget-object v1, Ljava/io/File;->pathSeparator:Ljava/lang/String;

    .line 529
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->targetOS:Ljava/lang/String;

    if-eqz v2, :cond_2d

    .line 530
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->targetWindows:Z

    if-eqz v0, :cond_24

    const-string v1, ";"

    goto :goto_26

    :cond_24
    const-string v1, ":"

    :goto_26
    if-eqz v0, :cond_2b

    const-string v0, "\\"

    goto :goto_2d

    :cond_2b
    const-string v0, "/"

    .line 533
    :cond_2d
    :goto_2d
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->pathSep:Ljava/lang/String;

    if-eqz v2, :cond_32

    move-object v1, v2

    .line 537
    :cond_32
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->dirSep:Ljava/lang/String;

    if-eqz v2, :cond_37

    move-object v0, v2

    .line 541
    :cond_37
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->pathSep:Ljava/lang/String;

    .line 542
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->dirSep:Ljava/lang/String;

    return-void

    .line 519
    :cond_3c
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "You must specify a path to convert"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .registers 3

    .line 224
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->isReference()Z

    move-result v0

    if-nez v0, :cond_e

    .line 227
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->getPath()Lorg/apache/tools/ant/types/resources/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/Resources;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void

    .line 225
    :cond_e
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public add(Lorg/apache/tools/ant/util/FileNameMapper;)V
    .registers 4

    .line 507
    new-instance v0, Lorg/apache/tools/ant/types/Mapper;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Mapper;-><init>(Lorg/apache/tools/ant/Project;)V

    .line 508
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Mapper;->add(Lorg/apache/tools/ant/util/FileNameMapper;)V

    .line 509
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->addMapper(Lorg/apache/tools/ant/types/Mapper;)V

    return-void
.end method

.method public addMapper(Lorg/apache/tools/ant/types/Mapper;)V
    .registers 3

    .line 494
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->mapper:Lorg/apache/tools/ant/types/Mapper;

    if-nez v0, :cond_7

    .line 498
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->mapper:Lorg/apache/tools/ant/types/Mapper;

    return-void

    .line 495
    :cond_7
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Cannot define more than one mapper"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createMap()Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;
    .registers 3

    .line 243
    new-instance v0, Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;-><init>(Lorg/apache/tools/ant/taskdefs/PathConvert;)V

    .line 244
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->prefixMap:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public createPath()Lorg/apache/tools/ant/types/Path;
    .registers 3

    .line 210
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->isReference()Z

    move-result v0

    if-nez v0, :cond_13

    .line 213
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    .line 214
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-object v0

    .line 211
    :cond_13
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object v0

    throw v0
.end method

.method public execute()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 379
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->path:Lorg/apache/tools/ant/types/resources/Resources;

    .line 380
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->pathSep:Ljava/lang/String;

    .line 381
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->dirSep:Ljava/lang/String;

    .line 385
    :try_start_6
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->isReference()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_38

    .line 386
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->refid:Lorg/apache/tools/ant/types/Reference;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v6

    invoke-virtual {v3, v6}, Lorg/apache/tools/ant/types/Reference;->getReferencedObject(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object v3

    .line 387
    instance-of v6, v3, Lorg/apache/tools/ant/types/ResourceCollection;

    if-eqz v6, :cond_26

    .line 392
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->getPath()Lorg/apache/tools/ant/types/resources/Resources;

    move-result-object v6

    check-cast v3, Lorg/apache/tools/ant/types/ResourceCollection;

    invoke-virtual {v6, v3}, Lorg/apache/tools/ant/types/resources/Resources;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    goto :goto_38

    .line 388
    :cond_26
    new-instance v3, Lorg/apache/tools/ant/BuildException;

    const-string v6, "refid \'%s\' does not refer to a resource collection."

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v7, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->refid:Lorg/apache/tools/ant/types/Reference;

    .line 390
    invoke-virtual {v7}, Lorg/apache/tools/ant/types/Reference;->getRefId()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v4

    invoke-direct {v3, v6, v5}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v3

    .line 394
    :cond_38
    :goto_38
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->validateSetup()V
    :try_end_3b
    .catchall {:try_start_6 .. :try_end_3b} :catchall_87

    .line 397
    :try_start_3b
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->createOutput()Lorg/apache/tools/ant/taskdefs/PathConvert$Output;

    move-result-object v3
    :try_end_3f
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_3f} :catch_80
    .catchall {:try_start_3b .. :try_end_3f} :catchall_87

    .line 398
    :try_start_3f
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->streamResources()Ljava/util/stream/Stream;

    move-result-object v6

    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v7, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda2;

    invoke-direct {v7, v6}, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda2;-><init>(Ljava/util/stream/Stream;)V

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4f
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_68

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-eqz v5, :cond_5f

    move v5, v4

    goto :goto_64

    .line 402
    :cond_5f
    iget-object v8, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->pathSep:Ljava/lang/String;

    invoke-virtual {v3, v8}, Lorg/apache/tools/ant/taskdefs/PathConvert$Output;->accept(Ljava/lang/String;)V

    .line 404
    :goto_64
    invoke-virtual {v3, v7}, Lorg/apache/tools/ant/taskdefs/PathConvert$Output;->accept(Ljava/lang/String;)V
    :try_end_67
    .catchall {:try_start_3f .. :try_end_67} :catchall_74

    goto :goto_4f

    :cond_68
    if-eqz v3, :cond_6d

    .line 406
    :try_start_6a
    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/PathConvert$Output;->close()V
    :try_end_6d
    .catch Ljava/io/IOException; {:try_start_6a .. :try_end_6d} :catch_80
    .catchall {:try_start_6a .. :try_end_6d} :catchall_87

    .line 410
    :cond_6d
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->path:Lorg/apache/tools/ant/types/resources/Resources;

    .line 411
    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->dirSep:Ljava/lang/String;

    .line 412
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->pathSep:Ljava/lang/String;

    return-void

    :catchall_74
    move-exception v4

    if-eqz v3, :cond_7f

    .line 397
    :try_start_77
    invoke-virtual {v3}, Lorg/apache/tools/ant/taskdefs/PathConvert$Output;->close()V
    :try_end_7a
    .catchall {:try_start_77 .. :try_end_7a} :catchall_7b

    goto :goto_7f

    :catchall_7b
    move-exception v3

    :try_start_7c
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7f
    :goto_7f
    throw v4
    :try_end_80
    .catch Ljava/io/IOException; {:try_start_7c .. :try_end_80} :catch_80
    .catchall {:try_start_7c .. :try_end_80} :catchall_87

    :catch_80
    move-exception v3

    .line 407
    :try_start_81
    new-instance v4, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v4, v3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v4
    :try_end_87
    .catchall {:try_start_81 .. :try_end_87} :catchall_87

    :catchall_87
    move-exception v3

    .line 410
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->path:Lorg/apache/tools/ant/types/resources/Resources;

    .line 411
    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->dirSep:Ljava/lang/String;

    .line 412
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->pathSep:Ljava/lang/String;

    .line 413
    throw v3
.end method

.method public isPreserveDuplicates()Z
    .registers 2

    .line 348
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->preserveDuplicates:Z

    return v0
.end method

.method public isReference()Z
    .registers 2

    .line 356
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->refid:Lorg/apache/tools/ant/types/Reference;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method synthetic lambda$streamResources$0$org-apache-tools-ant-taskdefs-PathConvert(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 472
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->dirSep:Ljava/lang/String;

    invoke-virtual {p2, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setDest(Lorg/apache/tools/ant/types/Resource;)V
    .registers 3

    if-eqz p1, :cond_f

    .line 366
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->dest:Lorg/apache/tools/ant/types/Resource;

    if-nez v0, :cond_7

    goto :goto_f

    .line 367
    :cond_7
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "@dest already set"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 370
    :cond_f
    :goto_f
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->dest:Lorg/apache/tools/ant/types/Resource;

    return-void
.end method

.method public setDirSep(Ljava/lang/String;)V
    .registers 2

    .line 330
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->dirSep:Ljava/lang/String;

    return-void
.end method

.method public setPathSep(Ljava/lang/String;)V
    .registers 2

    .line 321
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->pathSep:Ljava/lang/String;

    return-void
.end method

.method public setPreserveDuplicates(Z)V
    .registers 2

    .line 339
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->preserveDuplicates:Z

    return-void
.end method

.method public setProperty(Ljava/lang/String;)V
    .registers 2

    .line 301
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->property:Ljava/lang/String;

    return-void
.end method

.method public setRefid(Lorg/apache/tools/ant/types/Reference;)V
    .registers 3

    .line 309
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->path:Lorg/apache/tools/ant/types/resources/Resources;

    if-nez v0, :cond_7

    .line 312
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->refid:Lorg/apache/tools/ant/types/Reference;

    return-void

    .line 310
    :cond_7
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public setSetonempty(Z)V
    .registers 2

    .line 293
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->setonempty:Z

    return-void
.end method

.method public setTargetos(Ljava/lang/String;)V
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 259
    new-instance v0, Lorg/apache/tools/ant/taskdefs/PathConvert$TargetOs;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/PathConvert$TargetOs;-><init>()V

    .line 260
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/PathConvert$TargetOs;->setValue(Ljava/lang/String;)V

    .line 261
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->setTargetos(Lorg/apache/tools/ant/taskdefs/PathConvert$TargetOs;)V

    return-void
.end method

.method public setTargetos(Lorg/apache/tools/ant/taskdefs/PathConvert$TargetOs;)V
    .registers 3

    .line 273
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/PathConvert$TargetOs;->getValue()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->targetOS:Ljava/lang/String;

    const-string v0, "unix"

    .line 282
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1a

    const-string p1, "tandem"

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->targetOS:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1a

    const/4 p1, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p1, 0x0

    :goto_1b
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert;->targetWindows:Z

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.PathConvert.AnonymousClass1 (org.apache.tools.ant.taskdefs.PathConvert$1)
.class Lorg/apache/tools/ant/taskdefs/PathConvert$1;
.super Lorg/apache/tools/ant/taskdefs/PathConvert$Output;
.source "PathConvert.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/taskdefs/PathConvert;->createOutput()Lorg/apache/tools/ant/taskdefs/PathConvert$Output;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/tools/ant/taskdefs/PathConvert$Output<",
        "Ljava/io/Writer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/PathConvert;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/PathConvert;Ljava/io/Writer;)V
    .registers 3

    .line 419
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$1;->this$0:Lorg/apache/tools/ant/taskdefs/PathConvert;

    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/PathConvert$Output;-><init>(Lorg/apache/tools/ant/taskdefs/PathConvert;Ljava/io/Closeable;)V

    return-void
.end method


# virtual methods
.method doAccept(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 423
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$1;->target:Ljava/io/Closeable;

    check-cast v0, Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.PathConvert.AnonymousClass2 (org.apache.tools.ant.taskdefs.PathConvert$2)
.class Lorg/apache/tools/ant/taskdefs/PathConvert$2;
.super Lorg/apache/tools/ant/util/PropertyOutputStream;
.source "PathConvert.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/taskdefs/PathConvert;->createOutput()Lorg/apache/tools/ant/taskdefs/PathConvert$Output;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/PathConvert;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/PathConvert;Lorg/apache/tools/ant/Project;Ljava/lang/String;)V
    .registers 4

    .line 432
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$2;->this$0:Lorg/apache/tools/ant/taskdefs/PathConvert;

    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/util/PropertyOutputStream;-><init>(Lorg/apache/tools/ant/Project;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 5

    .line 435
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$2;->this$0:Lorg/apache/tools/ant/taskdefs/PathConvert;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/PathConvert;->access$100(Lorg/apache/tools/ant/taskdefs/PathConvert;)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/PathConvert$2;->size()I

    move-result v0

    if-lez v0, :cond_46

    .line 436
    :cond_e
    invoke-super {p0}, Lorg/apache/tools/ant/util/PropertyOutputStream;->close()V

    .line 437
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$2;->this$0:Lorg/apache/tools/ant/taskdefs/PathConvert;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Set property "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$2;->this$0:Lorg/apache/tools/ant/taskdefs/PathConvert;

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/PathConvert;->access$200(Lorg/apache/tools/ant/taskdefs/PathConvert;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$2;->this$0:Lorg/apache/tools/ant/taskdefs/PathConvert;

    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/PathConvert;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$2;->this$0:Lorg/apache/tools/ant/taskdefs/PathConvert;

    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/PathConvert;->access$200(Lorg/apache/tools/ant/taskdefs/PathConvert;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/ant/taskdefs/PathConvert;->log(Ljava/lang/String;I)V

    :cond_46
    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.PathConvert.AnonymousClass3 (org.apache.tools.ant.taskdefs.PathConvert$3)
.class Lorg/apache/tools/ant/taskdefs/PathConvert$3;
.super Lorg/apache/tools/ant/taskdefs/PathConvert$Output;
.source "PathConvert.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/tools/ant/taskdefs/PathConvert;->createOutput()Lorg/apache/tools/ant/taskdefs/PathConvert$Output;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/apache/tools/ant/taskdefs/PathConvert$Output<",
        "Ljava/io/OutputStream;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/PathConvert;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/PathConvert;Ljava/io/OutputStream;)V
    .registers 3

    .line 443
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$3;->this$0:Lorg/apache/tools/ant/taskdefs/PathConvert;

    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/taskdefs/PathConvert$Output;-><init>(Lorg/apache/tools/ant/taskdefs/PathConvert;Ljava/io/Closeable;)V

    return-void
.end method


# virtual methods
.method doAccept(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 447
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$3;->target:Ljava/io/Closeable;

    check-cast v0, Ljava/io/OutputStream;

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.PathConvert.MapEntry (org.apache.tools.ant.taskdefs.PathConvert$MapEntry)
.class public Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;
.super Ljava/lang/Object;
.source "PathConvert.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/PathConvert;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MapEntry"
.end annotation


# instance fields
.field private from:Ljava/lang/String;

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/PathConvert;

.field private to:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/PathConvert;)V
    .registers 2

    .line 140
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;->this$0:Lorg/apache/tools/ant/taskdefs/PathConvert;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 143
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;->from:Ljava/lang/String;

    .line 144
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;->to:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 172
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;->from:Ljava/lang/String;

    if-eqz v0, :cond_53

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;->to:Ljava/lang/String;

    if-eqz v0, :cond_53

    .line 179
    invoke-static {}, Lorg/apache/tools/ant/taskdefs/PathConvert;->access$000()Z

    move-result v0

    const/16 v1, 0x2f

    const/16 v2, 0x5c

    if-eqz v0, :cond_1b

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    goto :goto_1c

    :cond_1b
    move-object v0, p1

    .line 181
    :goto_1c
    invoke-static {}, Lorg/apache/tools/ant/taskdefs/PathConvert;->access$000()Z

    move-result v3

    if-eqz v3, :cond_2d

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;->from:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v2, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    goto :goto_2f

    :cond_2d
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;->from:Ljava/lang/String;

    .line 186
    :goto_2f
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_52

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;->to:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;->from:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_52
    return-object p1

    .line 173
    :cond_53
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Both \'from\' and \'to\' must be set in a map entry"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setFrom(Ljava/lang/String;)V
    .registers 2

    .line 154
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;->from:Ljava/lang/String;

    return-void
.end method

.method public setTo(Ljava/lang/String;)V
    .registers 2

    .line 162
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;->to:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.PathConvert.Output (org.apache.tools.ant.taskdefs.PathConvert$Output)
.class abstract Lorg/apache/tools/ant/taskdefs/PathConvert$Output;
.super Ljava/lang/Object;
.source "PathConvert.java"

# interfaces
.implements Ljava/util/function/Consumer;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/PathConvert;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "Output"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Ljava/io/Closeable;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/function/Consumer<",
        "Ljava/lang/String;",
        ">;",
        "Ljava/io/Closeable;"
    }
.end annotation


# instance fields
.field final target:Ljava/io/Closeable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/PathConvert;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/PathConvert;Ljava/io/Closeable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 61
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$Output;->this$0:Lorg/apache/tools/ant/taskdefs/PathConvert;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$Output;->target:Ljava/io/Closeable;

    return-void
.end method


# virtual methods
.method public bridge synthetic accept(Ljava/lang/Object;)V
    .registers 2

    .line 58
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/PathConvert$Output;->accept(Ljava/lang/String;)V

    return-void
.end method

.method public accept(Ljava/lang/String;)V
    .registers 3

    .line 73
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/PathConvert$Output;->doAccept(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p1

    .line 75
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$Output;->target:Ljava/io/Closeable;

    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    return-void
.end method

.method abstract doAccept(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

###### Class org.apache.tools.ant.taskdefs.PathConvert.TargetOs (org.apache.tools.ant.taskdefs.PathConvert$TargetOs)
.class public Lorg/apache/tools/ant/taskdefs/PathConvert$TargetOs;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "PathConvert.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/PathConvert;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TargetOs"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 195
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    return-void
.end method


# virtual methods
.method public getValues()[Ljava/lang/String;
    .registers 6

    const-string v0, "os/2"

    const-string v1, "tandem"

    const-string/jumbo v2, "windows"

    const-string v3, "unix"

    const-string v4, "netware"

    .line 201
    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.PathConvert$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.PathConvert$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/taskdefs/PathConvert;->lambda$mapElement$1(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.taskdefs.PathConvert$$ExternalSyntheticLambda1 (org.apache.tools.ant.taskdefs.PathConvert$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    check-cast p1, Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/taskdefs/PathConvert;->lambda$mapElement$2(Ljava/lang/String;Lorg/apache/tools/ant/taskdefs/PathConvert$MapEntry;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.PathConvert$$ExternalSyntheticLambda2 (org.apache.tools.ant.taskdefs.PathConvert$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Iterable;


# instance fields
.field public final synthetic f$0:Ljava/util/stream/Stream;


# direct methods
.method public synthetic constructor <init>(Ljava/util/stream/Stream;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda2;->f$0:Ljava/util/stream/Stream;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .registers 2

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda2;->f$0:Ljava/util/stream/Stream;

    invoke-interface {v0}, Ljava/util/stream/BaseStream;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.PathConvert$$ExternalSyntheticLambda3 (org.apache.tools.ant.taskdefs.PathConvert$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda3;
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
    .registers 2

    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/PathConvert;->$r8$lambda$j-mDF0-Lp8zTkRvVZBmkLZsXjLM(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.PathConvert$$ExternalSyntheticLambda5 (org.apache.tools.ant.taskdefs.PathConvert$$ExternalSyntheticLambda5)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda5;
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

    check-cast p1, [Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/PathConvert;->$r8$lambda$5tRu_WZ7A7kfUE1melJVfvZ4wws(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.taskdefs.PathConvert$$ExternalSyntheticLambda6 (org.apache.tools.ant.taskdefs.PathConvert$$ExternalSyntheticLambda6)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda6;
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
    .registers 2

    check-cast p1, [Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/PathConvert;->$r8$lambda$FXI71IL-u7K3v79N2wK7KCwB1D4([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.PathConvert$$ExternalSyntheticLambda7 (org.apache.tools.ant.taskdefs.PathConvert$$ExternalSyntheticLambda7)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/PathConvert;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/PathConvert;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda7;->f$0:Lorg/apache/tools/ant/taskdefs/PathConvert;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda7;->f$0:Lorg/apache/tools/ant/taskdefs/PathConvert;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/taskdefs/PathConvert;->$r8$lambda$_T4MFyGPNHmdjry2SkuC_67x5Bc(Lorg/apache/tools/ant/taskdefs/PathConvert;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.PathConvert$$ExternalSyntheticLambda8 (org.apache.tools.ant.taskdefs.PathConvert$$ExternalSyntheticLambda8)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/PathConvert;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/PathConvert;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda8;->f$0:Lorg/apache/tools/ant/taskdefs/PathConvert;

    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda8;->f$0:Lorg/apache/tools/ant/taskdefs/PathConvert;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/PathConvert$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/apache/tools/ant/taskdefs/PathConvert;->lambda$streamResources$0$org-apache-tools-ant-taskdefs-PathConvert(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
