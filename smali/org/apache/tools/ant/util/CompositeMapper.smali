###### Class org.apache.tools.ant.util.CompositeMapper (org.apache.tools.ant.util.CompositeMapper)
.class public Lorg/apache/tools/ant/util/CompositeMapper;
.super Lorg/apache/tools/ant/util/ContainerMapper;
.source "CompositeMapper.java"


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

.method public static synthetic $r8$lambda$Pf25rcUIzmj8YtbJxLZrqurxf4k(Ljava/lang/Object;)Z
    .registers 1

    invoke-static {p0}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Lorg/apache/tools/ant/util/ContainerMapper;-><init>()V

    return-void
.end method

.method static synthetic lambda$mapFileName$0(Ljava/lang/String;Lorg/apache/tools/ant/util/FileNameMapper;)[Ljava/lang/String;
    .registers 2

    .line 32
    invoke-interface {p1, p0}, Lorg/apache/tools/ant/util/FileNameMapper;->mapFileName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$mapFileName$1(I)[Ljava/lang/String;
    .registers 1

    .line 33
    new-array p0, p0, [Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public mapFileName(Ljava/lang/String;)[Ljava/lang/String;
    .registers 4

    .line 31
    invoke-virtual {p0}, Lorg/apache/tools/ant/util/CompositeMapper;->getMappers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/util/CompositeMapper$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/apache/tools/ant/util/CompositeMapper$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/util/CompositeMapper$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Lorg/apache/tools/ant/util/CompositeMapper$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    .line 32
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/util/CompositeMapper$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/apache/tools/ant/util/CompositeMapper$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/util/CompositeMapper$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lorg/apache/tools/ant/util/CompositeMapper$$ExternalSyntheticLambda3;-><init>()V

    .line 33
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/util/CompositeMapper$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lorg/apache/tools/ant/util/CompositeMapper$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    .line 34
    array-length v0, p1

    if-nez v0, :cond_3b

    const/4 p1, 0x0

    :cond_3b
    return-object p1
.end method

###### Class org.apache.tools.ant.util.CompositeMapper$$ExternalSyntheticLambda0 (org.apache.tools.ant.util.CompositeMapper$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/util/CompositeMapper$$ExternalSyntheticLambda0;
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

    check-cast p1, Lorg/apache/tools/ant/util/FileNameMapper;

    invoke-static {p1}, Lorg/apache/tools/ant/util/CompositeMapper;->$r8$lambda$Pf25rcUIzmj8YtbJxLZrqurxf4k(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.util.CompositeMapper$$ExternalSyntheticLambda1 (org.apache.tools.ant.util.CompositeMapper$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/util/CompositeMapper$$ExternalSyntheticLambda1;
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

    iput-object p1, p0, Lorg/apache/tools/ant/util/CompositeMapper$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/util/CompositeMapper$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    check-cast p1, Lorg/apache/tools/ant/util/FileNameMapper;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/util/CompositeMapper;->lambda$mapFileName$0(Ljava/lang/String;Lorg/apache/tools/ant/util/FileNameMapper;)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.util.CompositeMapper$$ExternalSyntheticLambda2 (org.apache.tools.ant.util.CompositeMapper$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/util/CompositeMapper$$ExternalSyntheticLambda2;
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

    invoke-static {p1}, Lorg/apache/tools/ant/util/CompositeMapper;->$r8$lambda$5tRu_WZ7A7kfUE1melJVfvZ4wws(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.util.CompositeMapper$$ExternalSyntheticLambda3 (org.apache.tools.ant.util.CompositeMapper$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/apache/tools/ant/util/CompositeMapper$$ExternalSyntheticLambda3;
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

    invoke-static {p1}, Lorg/apache/tools/ant/util/CompositeMapper;->$r8$lambda$FXI71IL-u7K3v79N2wK7KCwB1D4([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.util.CompositeMapper$$ExternalSyntheticLambda4 (org.apache.tools.ant.util.CompositeMapper$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/apache/tools/ant/util/CompositeMapper$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(I)Ljava/lang/Object;
    .registers 2

    invoke-static {p1}, Lorg/apache/tools/ant/util/CompositeMapper;->lambda$mapFileName$1(I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
