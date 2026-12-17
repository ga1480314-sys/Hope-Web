###### Class org.apache.tools.ant.taskdefs.optional.script.ScriptDef (org.apache.tools.ant.taskdefs.optional.script.ScriptDef)
.class public Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;
.super Lorg/apache/tools/ant/taskdefs/DefBase;
.source "ScriptDef.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;,
        Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;
    }
.end annotation


# instance fields
.field private attributeSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private attributes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;",
            ">;"
        }
    .end annotation
.end field

.field private helper:Lorg/apache/tools/ant/util/ScriptRunnerHelper;

.field private name:Ljava/lang/String;

.field private nestedElementMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;",
            ">;"
        }
    .end annotation
.end field

.field private nestedElements:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$Rr5wHpoNM5boD4b5K8greFBFLF8()Ljava/util/LinkedHashMap;
    .registers 1

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    return-object v0
.end method

.method public constructor <init>()V
    .registers 3

    .line 73
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/DefBase;-><init>()V

    .line 53
    new-instance v0, Lorg/apache/tools/ant/util/ScriptRunnerHelper;

    invoke-direct {v0}, Lorg/apache/tools/ant/util/ScriptRunnerHelper;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->helper:Lorg/apache/tools/ant/util/ScriptRunnerHelper;

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->attributes:Ljava/util/List;

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->nestedElements:Ljava/util/List;

    .line 74
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->helper:Lorg/apache/tools/ant/util/ScriptRunnerHelper;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/util/ScriptRunnerHelper;->setSetBeans(Z)V

    return-void
.end method

.method static synthetic lambda$withDefault$1(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 496
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "@"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$withDefault$2(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    return-object p1
.end method

.method private lookupScriptRepository()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;",
            ">;"
        }
    .end annotation

    .line 313
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    .line 314
    monitor-enter v0

    :try_start_5
    const-string v1, "org.apache.ant.scriptrepo"

    .line 316
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->getReference(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    if-nez v1, :cond_19

    .line 318
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "org.apache.ant.scriptrepo"

    .line 319
    invoke-virtual {v0, v2, v1}, Lorg/apache/tools/ant/Project;->addReference(Ljava/lang/String;Ljava/lang/Object;)V

    .line 322
    :cond_19
    monitor-exit v0

    return-object v1

    :catchall_1b
    move-exception v1

    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_1b

    throw v1
.end method

.method private withDefault(Ljava/util/Map;)Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 495
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->attributeSet:Ljava/util/Set;

    .line 496
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 497
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    .line 499
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_62

    .line 502
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->attributes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_31

    return-object p1

    .line 505
    :cond_31
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->attributes:Ljava/util/List;

    .line 506
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda3;-><init>()V

    new-instance v2, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda4;

    invoke-direct {v2}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda4;-><init>()V

    new-instance v3, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda5;

    invoke-direct {v3}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda5;-><init>()V

    new-instance v4, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda6;

    invoke-direct {v4}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda6;-><init>()V

    .line 507
    invoke-static {v1, v2, v3, v4}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;Ljava/util/function/BinaryOperator;Ljava/util/function/Supplier;)Ljava/util/stream/Collector;

    move-result-object v1

    .line 506
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 509
    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-object v0

    .line 500
    :cond_62
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Found unsupported attributes "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public add(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .registers 3

    .line 487
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->helper:Lorg/apache/tools/ant/util/ScriptRunnerHelper;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/util/ScriptRunnerHelper;->add(Lorg/apache/tools/ant/types/ResourceCollection;)V

    return-void
.end method

.method public addAttribute(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;)V
    .registers 3

    .line 172
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->attributes:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addElement(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;)V
    .registers 3

    .line 228
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->nestedElements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addText(Ljava/lang/String;)V
    .registers 3

    .line 478
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->helper:Lorg/apache/tools/ant/util/ScriptRunnerHelper;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/util/ScriptRunnerHelper;->addText(Ljava/lang/String;)V

    return-void
.end method

.method public createNestedElement(Ljava/lang/String;)Ljava/lang/Object;
    .registers 8

    .line 333
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->nestedElementMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v0, :cond_5d

    .line 341
    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;->access$200(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_2e

    .line 343
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v4

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;->access$300(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/apache/tools/ant/Project;->createTask(Ljava/lang/String;)Lorg/apache/tools/ant/Task;

    move-result-object v4

    if-nez v4, :cond_4a

    .line 345
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v4

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;->access$300(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Lorg/apache/tools/ant/Project;->createDataType(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    goto :goto_4a

    .line 348
    :cond_2e
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->createLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 351
    :try_start_32
    invoke-static {v4, v0}, Lorg/apache/tools/ant/util/ClasspathUtils;->newInstance(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0
    :try_end_36
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_32 .. :try_end_36} :catch_38

    :goto_36
    move-object v4, v0

    goto :goto_43

    .line 353
    :catch_38
    const-class v0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {v4, v0}, Lorg/apache/tools/ant/util/ClasspathUtils;->newInstance(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_36

    .line 355
    :goto_43
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v0, v4}, Lorg/apache/tools/ant/Project;->setProjectReference(Ljava/lang/Object;)V

    :cond_4a
    :goto_4a
    if-eqz v4, :cond_4d

    return-object v4

    .line 359
    :cond_4d
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->name:Ljava/lang/String;

    aput-object v4, v3, v2

    aput-object p1, v3, v1

    const-string p1, "<%s> is unable to create the <%s> nested element"

    invoke-direct {v0, p1, v3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 335
    :cond_5d
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->name:Ljava/lang/String;

    aput-object v4, v3, v2

    aput-object p1, v3, v1

    const-string p1, "<%s> does not support the <%s> nested element"

    invoke-direct {v0, p1, v3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method public execute()V
    .registers 8

    .line 236
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->name:Ljava/lang/String;

    if-eqz v0, :cond_13f

    .line 241
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->helper:Lorg/apache/tools/ant/util/ScriptRunnerHelper;

    invoke-virtual {v0}, Lorg/apache/tools/ant/util/ScriptRunnerHelper;->getLanguage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_137

    .line 246
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->helper:Lorg/apache/tools/ant/util/ScriptRunnerHelper;

    invoke-virtual {v0}, Lorg/apache/tools/ant/util/ScriptRunnerHelper;->getSrc()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->helper:Lorg/apache/tools/ant/util/ScriptRunnerHelper;

    invoke-virtual {v0}, Lorg/apache/tools/ant/util/ScriptRunnerHelper;->getEncoding()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1d

    goto :goto_25

    .line 247
    :cond_1d
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "scriptdef requires a src attribute if the encoding is set"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 252
    :cond_25
    :goto_25
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->getAntlibClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    if-nez v0, :cond_31

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->hasCpDelegate()Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 253
    :cond_31
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->helper:Lorg/apache/tools/ant/util/ScriptRunnerHelper;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->createLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/util/ScriptRunnerHelper;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 256
    :cond_3a
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->attributeSet:Ljava/util/Set;

    .line 257
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->attributes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_47
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-eqz v1, :cond_8e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;

    .line 258
    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;->access$000(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_86

    .line 262
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->attributeSet:Ljava/util/Set;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;->access$000(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_72

    .line 267
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->attributeSet:Ljava/util/Set;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;->access$000(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_47

    .line 263
    :cond_72
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->name:Ljava/lang/String;

    aput-object v5, v4, v3

    .line 265
    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;->access$000(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v2

    const-string v1, "scriptdef <%s> declares the %s attribute more than once"

    invoke-direct {v0, v1, v4}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 259
    :cond_86
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "scriptdef <attribute> elements must specify an attribute name"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 270
    :cond_8e
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->nestedElementMap:Ljava/util/Map;

    .line 271
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->nestedElements:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_109

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;

    .line 272
    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;->access$100(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_101

    .line 276
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->nestedElementMap:Ljava/util/Map;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;->access$100(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_ed

    .line 282
    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;->access$200(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_ce

    .line 283
    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;->access$300(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_c6

    goto :goto_ce

    .line 284
    :cond_c6
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "scriptdef <element> elements must specify either a classname or type attribute"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 287
    :cond_ce
    :goto_ce
    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;->access$200(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_e3

    .line 288
    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;->access$300(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_db

    goto :goto_e3

    .line 289
    :cond_db
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "scriptdef <element> elements must specify only one of the classname and type attributes"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 292
    :cond_e3
    :goto_e3
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->nestedElementMap:Ljava/util/Map;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;->access$100(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9b

    .line 277
    :cond_ed
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->name:Ljava/lang/String;

    aput-object v5, v4, v3

    .line 279
    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;->access$100(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v2

    const-string v1, "scriptdef <%s> declares the %s nested element more than once"

    invoke-direct {v0, v1, v4}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 273
    :cond_101
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "scriptdef <element> elements must specify an element name"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 296
    :cond_109
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->lookupScriptRepository()Ljava/util/Map;

    move-result-object v0

    .line 297
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->getURI()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->name:Ljava/lang/String;

    invoke-static {v1, v2}, Lorg/apache/tools/ant/ProjectHelper;->genComponentName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->name:Ljava/lang/String;

    .line 298
    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    new-instance v0, Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-direct {v0}, Lorg/apache/tools/ant/AntTypeDefinition;-><init>()V

    .line 300
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/AntTypeDefinition;->setName(Ljava/lang/String;)V

    .line 301
    const-class v1, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDefBase;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/AntTypeDefinition;->setClass(Ljava/lang/Class;)V

    .line 303
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    .line 302
    invoke-static {v1}, Lorg/apache/tools/ant/ComponentHelper;->getComponentHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/ComponentHelper;

    move-result-object v1

    .line 303
    invoke-virtual {v1, v0}, Lorg/apache/tools/ant/ComponentHelper;->addDataTypeDefinition(Lorg/apache/tools/ant/AntTypeDefinition;)V

    return-void

    .line 242
    :cond_137
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "scriptdef requires a language attribute to specify the script language"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 237
    :cond_13f
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "scriptdef requires a name attribute to name the script"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public executeScript(Ljava/util/Map;Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;>;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 377
    invoke-virtual {p0, p1, p2, v0}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->executeScript(Ljava/util/Map;Ljava/util/Map;Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDefBase;)V

    return-void
.end method

.method public executeScript(Ljava/util/Map;Ljava/util/Map;Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDefBase;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;>;",
            "Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDefBase;",
            ")V"
        }
    .end annotation

    .line 391
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->helper:Lorg/apache/tools/ant/util/ScriptRunnerHelper;

    invoke-virtual {v0}, Lorg/apache/tools/ant/util/ScriptRunnerHelper;->getScriptRunner()Lorg/apache/tools/ant/util/ScriptRunnerBase;

    move-result-object v0

    const-string v1, "attributes"

    .line 393
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->withDefault(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->addBean(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "elements"

    .line 394
    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->addBean(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "project"

    .line 395
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->addBean(Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz p3, :cond_24

    const-string p1, "self"

    .line 397
    invoke-virtual {v0, p1, p3}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->addBean(Ljava/lang/String;Ljava/lang/Object;)V

    .line 399
    :cond_24
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "scriptdef_"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->executeScript(Ljava/lang/String;)V

    return-void
.end method

.method public isAttributeSupported(Ljava/lang/String;)Z
    .registers 3

    .line 105
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->attributeSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$withDefault$0$org-apache-tools-ant-taskdefs-optional-script-ScriptDef(Ljava/lang/String;)Z
    .registers 2

    .line 496
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->isAttributeSupported(Ljava/lang/String;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public setCompiled(Z)V
    .registers 3

    .line 436
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->helper:Lorg/apache/tools/ant/util/ScriptRunnerHelper;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/util/ScriptRunnerHelper;->setCompiled(Z)V

    return-void
.end method

.method public setEncoding(Ljava/lang/String;)V
    .registers 3

    .line 455
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->helper:Lorg/apache/tools/ant/util/ScriptRunnerHelper;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/util/ScriptRunnerHelper;->setEncoding(Ljava/lang/String;)V

    return-void
.end method

.method public setLanguage(Ljava/lang/String;)V
    .registers 3

    .line 426
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->helper:Lorg/apache/tools/ant/util/ScriptRunnerHelper;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/util/ScriptRunnerHelper;->setLanguage(Ljava/lang/String;)V

    return-void
.end method

.method public setManager(Ljava/lang/String;)V
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 409
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->helper:Lorg/apache/tools/ant/util/ScriptRunnerHelper;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/util/ScriptRunnerHelper;->setManager(Ljava/lang/String;)V

    return-void
.end method

.method public setManager(Lorg/apache/tools/ant/util/ScriptManager;)V
    .registers 3

    .line 417
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->helper:Lorg/apache/tools/ant/util/ScriptRunnerHelper;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/util/ScriptRunnerHelper;->setManager(Lorg/apache/tools/ant/util/ScriptManager;)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2

    .line 94
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->name:Ljava/lang/String;

    return-void
.end method

.method public setProject(Lorg/apache/tools/ant/Project;)V
    .registers 2

    .line 83
    invoke-super {p0, p1}, Lorg/apache/tools/ant/taskdefs/DefBase;->setProject(Lorg/apache/tools/ant/Project;)V

    .line 84
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->helper:Lorg/apache/tools/ant/util/ScriptRunnerHelper;

    invoke-virtual {p1, p0}, Lorg/apache/tools/ant/util/ScriptRunnerHelper;->setProjectComponent(Lorg/apache/tools/ant/ProjectComponent;)V

    return-void
.end method

.method public setSetBeans(Z)V
    .registers 3

    .line 469
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->helper:Lorg/apache/tools/ant/util/ScriptRunnerHelper;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/util/ScriptRunnerHelper;->setSetBeans(Z)V

    return-void
.end method

.method public setSrc(Ljava/io/File;)V
    .registers 3

    .line 445
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->helper:Lorg/apache/tools/ant/util/ScriptRunnerHelper;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/util/ScriptRunnerHelper;->setSrc(Ljava/io/File;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.optional.script.ScriptDef.Attribute (org.apache.tools.ant.taskdefs.optional.script.ScriptDef$Attribute)
.class public Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;
.super Ljava/lang/Object;
.source "ScriptDef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Attribute"
.end annotation


# instance fields
.field private defaultValue:Ljava/lang/String;

.field private name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;)Ljava/lang/String;
    .registers 1

    .line 111
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;->name:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method getDefault()Ljava/lang/String;
    .registers 2

    .line 154
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;->defaultValue:Ljava/lang/String;

    return-object v0
.end method

.method getName()Ljava/lang/String;
    .registers 2

    .line 133
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;->name:Ljava/lang/String;

    return-object v0
.end method

.method hasDefault()Z
    .registers 2

    .line 162
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;->defaultValue:Ljava/lang/String;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public setDefault(Ljava/lang/String;)V
    .registers 2

    .line 143
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;->defaultValue:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .registers 3

    .line 124
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;->name:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.optional.script.ScriptDef.NestedElement (org.apache.tools.ant.taskdefs.optional.script.ScriptDef$NestedElement)
.class public Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;
.super Ljava/lang/Object;
.source "ScriptDef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NestedElement"
.end annotation


# instance fields
.field private className:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;)Ljava/lang/String;
    .registers 1

    .line 178
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;->name:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;)Ljava/lang/String;
    .registers 1

    .line 178
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;->className:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;)Ljava/lang/String;
    .registers 1

    .line 178
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;->type:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public setClassName(Ljava/lang/String;)V
    .registers 2

    .line 218
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;->className:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .registers 3

    .line 194
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;->name:Ljava/lang/String;

    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .registers 2

    .line 206
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$NestedElement;->type:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->lambda$withDefault$0$org-apache-tools-ant-taskdefs-optional-script-ScriptDef(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda1 (org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda1;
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

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->lambda$withDefault$1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda2 (org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda2;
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

    check-cast p1, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;->hasDefault()Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda3 (org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda3;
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

    check-cast p1, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;->getName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda4 (org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda4;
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

    check-cast p1, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$Attribute;->getDefault()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda5 (org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda5)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BinaryOperator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/String;

    invoke-static {p1, p2}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->lambda$withDefault$2(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda6 (org.apache.tools.ant.taskdefs.optional.script.ScriptDef$$ExternalSyntheticLambda6)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    invoke-static {}, Lorg/apache/tools/ant/taskdefs/optional/script/ScriptDef;->$r8$lambda$Rr5wHpoNM5boD4b5K8greFBFLF8()Ljava/util/LinkedHashMap;

    move-result-object v0

    return-object v0
.end method
