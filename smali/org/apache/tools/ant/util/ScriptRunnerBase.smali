###### Class org.apache.tools.ant.util.ScriptRunnerBase (org.apache.tools.ant.util.ScriptRunnerBase)
.class public abstract Lorg/apache/tools/ant/util/ScriptRunnerBase;
.super Ljava/lang/Object;
.source "ScriptRunnerBase.java"


# instance fields
.field private final beans:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private compiled:Z

.field private encoding:Ljava/lang/String;

.field private keepEngine:Z

.field private language:Ljava/lang/String;

.field private project:Lorg/apache/tools/ant/Project;

.field private script:Ljava/lang/String;

.field private scriptLoader:Ljava/lang/ClassLoader;


# direct methods
.method public static synthetic $r8$lambda$VijeYVlrzGR10pndPfJ8-obqzBU(I)Z
    .registers 1

    invoke-static {p0}, Ljava/lang/Character;->isJavaIdentifierPart(I)Z

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 47
    iput-boolean v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->keepEngine:Z

    const-string v0, ""

    .line 53
    iput-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->script:Ljava/lang/String;

    .line 67
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->beans:Ljava/util/Map;

    return-void
.end method

.method private readSource(Ljava/io/InputStream;Ljava/lang/String;Ljava/nio/charset/Charset;)V
    .registers 6

    .line 242
    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p1, p3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_a} :catch_31

    .line 244
    :try_start_a
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->script:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->safeReadFully(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->script:Ljava/lang/String;
    :try_end_23
    .catchall {:try_start_a .. :try_end_23} :catchall_27

    .line 245
    :try_start_23
    invoke-virtual {v0}, Ljava/io/Reader;->close()V
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_26} :catch_31

    return-void

    :catchall_27
    move-exception p1

    .line 242
    :try_start_28
    invoke-virtual {v0}, Ljava/io/Reader;->close()V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_2c

    goto :goto_30

    :catchall_2c
    move-exception p3

    :try_start_2d
    invoke-virtual {p1, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_30
    throw p1
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_31} :catch_31

    :catch_31
    move-exception p1

    .line 246
    new-instance p3, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to read "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p3, p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3
.end method


# virtual methods
.method public addBean(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6

    .line 95
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2b

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isJavaIdentifierStart(C)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 96
    invoke-virtual {p1}, Ljava/lang/String;->chars()Ljava/util/stream/IntStream;

    move-result-object v0

    const-wide/16 v1, 0x1

    invoke-interface {v0, v1, v2}, Ljava/util/stream/IntStream;->skip(J)Ljava/util/stream/IntStream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/IntStream;->allMatch(Ljava/util/function/IntPredicate;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 97
    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->beans:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2b
    return-void
.end method

.method public addBeans(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "*>;)V"
        }
    .end annotation

    .line 76
    new-instance v0, Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda2;-><init>(Lorg/apache/tools/ant/util/ScriptRunnerBase;)V

    invoke-interface {p1, v0}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    return-void
.end method

.method public addText(Ljava/lang/String;)V
    .registers 4

    .line 293
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->script:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->script:Ljava/lang/String;

    return-void
.end method

.method public bindToComponent(Lorg/apache/tools/ant/ProjectComponent;)V
    .registers 5

    .line 334
    invoke-virtual {p1}, Lorg/apache/tools/ant/ProjectComponent;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->project:Lorg/apache/tools/ant/Project;

    .line 336
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 337
    iget-object v1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v1}, Lorg/apache/tools/ant/Project;->getPropertyNames()Ljava/util/Set;

    move-result-object v1

    new-instance v2, Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda1;-><init>(Lorg/apache/tools/ant/util/ScriptRunnerBase;Ljava/util/Map;)V

    invoke-interface {v1, v2}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    .line 338
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->addBeans(Ljava/util/Map;)V

    .line 339
    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->getCopyOfTargets()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->addBeans(Ljava/util/Map;)V

    .line 340
    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->getCopyOfReferences()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->addBeans(Ljava/util/Map;)V

    const-string v0, "project"

    .line 341
    iget-object v1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->addBean(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "self"

    .line 342
    invoke-virtual {p0, v0, p1}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->addBean(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public bindToComponentMinimum(Lorg/apache/tools/ant/ProjectComponent;)V
    .registers 4

    .line 351
    invoke-virtual {p1}, Lorg/apache/tools/ant/ProjectComponent;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->project:Lorg/apache/tools/ant/Project;

    const-string v1, "project"

    .line 352
    invoke-virtual {p0, v1, v0}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->addBean(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "self"

    .line 353
    invoke-virtual {p0, v0, p1}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->addBean(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method protected checkLanguage()V
    .registers 3

    .line 361
    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->language:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-void

    .line 362
    :cond_5
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "script language must be specified"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public clearScript()V
    .registers 2

    const-string v0, ""

    .line 308
    iput-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->script:Ljava/lang/String;

    return-void
.end method

.method public abstract evaluateScript(Ljava/lang/String;)Ljava/lang/Object;
.end method

.method public abstract executeScript(Ljava/lang/String;)V
.end method

.method protected getBeans()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 106
    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->beans:Ljava/util/Map;

    return-object v0
.end method

.method public final getCompiled()Z
    .registers 2

    .line 202
    iget-boolean v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->compiled:Z

    return v0
.end method

.method public getKeepEngine()Z
    .registers 2

    .line 184
    iget-boolean v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->keepEngine:Z

    return v0
.end method

.method public getLanguage()Ljava/lang/String;
    .registers 2

    .line 152
    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->language:Ljava/lang/String;

    return-object v0
.end method

.method public abstract getManagerName()Ljava/lang/String;
.end method

.method public getProject()Lorg/apache/tools/ant/Project;
    .registers 2

    .line 324
    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->project:Lorg/apache/tools/ant/Project;

    return-object v0
.end method

.method public getScript()Ljava/lang/String;
    .registers 2

    .line 301
    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->script:Ljava/lang/String;

    return-object v0
.end method

.method protected getScriptClassLoader()Ljava/lang/ClassLoader;
    .registers 2

    .line 168
    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->scriptLoader:Ljava/lang/ClassLoader;

    return-object v0
.end method

.method synthetic lambda$addBeans$0$org-apache-tools-ant-util-ScriptRunnerBase(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3

    .line 78
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->addBean(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_3
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_0 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method

.method synthetic lambda$bindToComponent$1$org-apache-tools-ant-util-ScriptRunnerBase(Ljava/util/Map;Ljava/lang/String;)V
    .registers 4

    .line 337
    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {v0, p2}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public loadResource(Lorg/apache/tools/ant/types/Resource;)V
    .registers 6

    const-string v0, "Failed to open "

    .line 257
    instance-of v1, p1, Lorg/apache/tools/ant/types/resources/StringResource;

    if-eqz v1, :cond_22

    .line 258
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->script:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    check-cast p1, Lorg/apache/tools/ant/types/resources/StringResource;

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/resources/StringResource;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->script:Ljava/lang/String;

    return-void

    .line 261
    :cond_22
    instance-of v1, p1, Lorg/apache/tools/ant/types/resources/PropertyResource;

    if-eqz v1, :cond_42

    .line 262
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->script:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    check-cast p1, Lorg/apache/tools/ant/types/resources/PropertyResource;

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/resources/PropertyResource;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->script:Ljava/lang/String;

    return-void

    .line 266
    :cond_42
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->toLongString()Ljava/lang/String;

    move-result-object v1

    .line 267
    :try_start_46
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->getInputStream()Ljava/io/InputStream;

    move-result-object p1
    :try_end_4a
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_4a} :catch_7d
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_46 .. :try_end_4a} :catch_63

    .line 268
    :try_start_4a
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {p0, p1, v1, v2}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->readSource(Ljava/io/InputStream;Ljava/lang/String;Ljava/nio/charset/Charset;)V
    :try_end_51
    .catchall {:try_start_4a .. :try_end_51} :catchall_57

    if-eqz p1, :cond_56

    .line 269
    :try_start_53
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_56
    .catch Ljava/io/IOException; {:try_start_53 .. :try_end_56} :catch_7d
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_53 .. :try_end_56} :catch_63

    :cond_56
    return-void

    :catchall_57
    move-exception v2

    if-eqz p1, :cond_62

    .line 267
    :try_start_5a
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5d
    .catchall {:try_start_5a .. :try_end_5d} :catchall_5e

    goto :goto_62

    :catchall_5e
    move-exception p1

    :try_start_5f
    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_62
    :goto_62
    throw v2
    :try_end_63
    .catch Ljava/io/IOException; {:try_start_5f .. :try_end_63} :catch_7d
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_5f .. :try_end_63} :catch_63

    :catch_63
    move-exception p1

    .line 272
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " - it is not readable"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :catch_7d
    move-exception p1

    .line 270
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method public loadResources(Lorg/apache/tools/ant/types/ResourceCollection;)V
    .registers 3

    .line 284
    new-instance v0, Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/ant/util/ScriptRunnerBase;)V

    invoke-interface {p1, v0}, Lorg/apache/tools/ant/types/ResourceCollection;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method protected replaceContextLoader()Ljava/lang/ClassLoader;
    .registers 4

    .line 373
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 374
    invoke-virtual {p0}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->getScriptClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    if-nez v1, :cond_19

    .line 375
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->setScriptClassLoader(Ljava/lang/ClassLoader;)V

    .line 377
    :cond_19
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {p0}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->getScriptClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Thread;->setContextClassLoader(Ljava/lang/ClassLoader;)V

    return-object v0
.end method

.method protected restoreContextLoader(Ljava/lang/ClassLoader;)V
    .registers 3

    .line 388
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Thread;->setContextClassLoader(Ljava/lang/ClassLoader;)V

    return-void
.end method

.method public final setCompiled(Z)V
    .registers 2

    .line 193
    iput-boolean p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->compiled:Z

    return-void
.end method

.method public setEncoding(Ljava/lang/String;)V
    .registers 2

    .line 211
    iput-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->encoding:Ljava/lang/String;

    return-void
.end method

.method public setKeepEngine(Z)V
    .registers 2

    .line 176
    iput-boolean p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->keepEngine:Z

    return-void
.end method

.method public setLanguage(Ljava/lang/String;)V
    .registers 2

    .line 144
    iput-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->language:Ljava/lang/String;

    return-void
.end method

.method public setProject(Lorg/apache/tools/ant/Project;)V
    .registers 2

    .line 316
    iput-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->project:Lorg/apache/tools/ant/Project;

    return-void
.end method

.method public setScriptClassLoader(Ljava/lang/ClassLoader;)V
    .registers 2

    .line 160
    iput-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->scriptLoader:Ljava/lang/ClassLoader;

    return-void
.end method

.method public setSrc(Ljava/io/File;)V
    .registers 7

    .line 219
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 220
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    const-string v2, " not found."

    const-string v3, "file "

    if-eqz v1, :cond_53

    .line 224
    :try_start_e
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/nio/file/OpenOption;

    invoke-static {p1, v1}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_19} :catch_3b

    .line 225
    :try_start_19
    iget-object v1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase;->encoding:Ljava/lang/String;

    if-nez v1, :cond_22

    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v1

    goto :goto_26

    .line 226
    :cond_22
    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    .line 228
    :goto_26
    invoke-direct {p0, p1, v0, v1}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->readSource(Ljava/io/InputStream;Ljava/lang/String;Ljava/nio/charset/Charset;)V
    :try_end_29
    .catchall {:try_start_19 .. :try_end_29} :catchall_2f

    if-eqz p1, :cond_2e

    .line 229
    :try_start_2b
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2e
    .catch Ljava/io/IOException; {:try_start_2b .. :try_end_2e} :catch_3b

    :cond_2e
    return-void

    :catchall_2f
    move-exception v1

    if-eqz p1, :cond_3a

    .line 224
    :try_start_32
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_36

    goto :goto_3a

    :catchall_36
    move-exception p1

    :try_start_37
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3a
    :goto_3a
    throw v1
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_3b} :catch_3b

    :catch_3b
    move-exception p1

    .line 231
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 221
    :cond_53
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public abstract supportsLanguage()Z
.end method

###### Class org.apache.tools.ant.util.ScriptRunnerBase$$ExternalSyntheticLambda0 (org.apache.tools.ant.util.ScriptRunnerBase$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/util/ScriptRunnerBase;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/util/ScriptRunnerBase;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/util/ScriptRunnerBase;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/util/ScriptRunnerBase;

    check-cast p1, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->loadResource(Lorg/apache/tools/ant/types/Resource;)V

    return-void
.end method

###### Class org.apache.tools.ant.util.ScriptRunnerBase$$ExternalSyntheticLambda1 (org.apache.tools.ant.util.ScriptRunnerBase$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/util/ScriptRunnerBase;

.field public final synthetic f$1:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/util/ScriptRunnerBase;Ljava/util/Map;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda1;->f$0:Lorg/apache/tools/ant/util/ScriptRunnerBase;

    iput-object p2, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda1;->f$1:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda1;->f$0:Lorg/apache/tools/ant/util/ScriptRunnerBase;

    iget-object v1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda1;->f$1:Ljava/util/Map;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->lambda$bindToComponent$1$org-apache-tools-ant-util-ScriptRunnerBase(Ljava/util/Map;Ljava/lang/String;)V

    return-void
.end method

###### Class org.apache.tools.ant.util.ScriptRunnerBase$$ExternalSyntheticLambda2 (org.apache.tools.ant.util.ScriptRunnerBase$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/util/ScriptRunnerBase;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/util/ScriptRunnerBase;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda2;->f$0:Lorg/apache/tools/ant/util/ScriptRunnerBase;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda2;->f$0:Lorg/apache/tools/ant/util/ScriptRunnerBase;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->lambda$addBeans$0$org-apache-tools-ant-util-ScriptRunnerBase(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

###### Class org.apache.tools.ant.util.ScriptRunnerBase$$ExternalSyntheticLambda3 (org.apache.tools.ant.util.ScriptRunnerBase$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/apache/tools/ant/util/ScriptRunnerBase$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntPredicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(I)Z
    .registers 2

    invoke-static {p1}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->$r8$lambda$VijeYVlrzGR10pndPfJ8-obqzBU(I)Z

    move-result p1

    return p1
.end method
