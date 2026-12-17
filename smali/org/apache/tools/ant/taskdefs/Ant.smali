###### Class org.apache.tools.ant.taskdefs.Ant (org.apache.tools.ant.taskdefs.Ant)
.class public Lorg/apache/tools/ant/taskdefs/Ant;
.super Lorg/apache/tools/ant/Task;
.source "Ant.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;,
        Lorg/apache/tools/ant/taskdefs/Ant$Reference;,
        Lorg/apache/tools/ant/taskdefs/Ant$TargetElement;
    }
.end annotation


# static fields
.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;


# instance fields
.field private antFile:Ljava/lang/String;

.field private dir:Ljava/io/File;

.field private inheritAll:Z

.field private inheritRefs:Z

.field private newProject:Lorg/apache/tools/ant/Project;

.field private out:Ljava/io/PrintStream;

.field private output:Ljava/lang/String;

.field private properties:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/Property;",
            ">;"
        }
    .end annotation
.end field

.field private propertySets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/types/PropertySet;",
            ">;"
        }
    .end annotation
.end field

.field private references:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/Ant$Reference;",
            ">;"
        }
    .end annotation
.end field

.field private targetAttributeSet:Z

.field private targets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private useNativeBasedir:Z


# direct methods
.method public static synthetic $r8$lambda$LN6VJxjnleXzjUvA117vWd3lDRw(Ljava/lang/Object;)Z
    .registers 1

    invoke-static {p0}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 70
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Ant;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 123
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const/4 v0, 0x0

    .line 73
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->dir:Ljava/io/File;

    .line 79
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->antFile:Ljava/lang/String;

    .line 82
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->output:Ljava/lang/String;

    const/4 v1, 0x1

    .line 85
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->inheritAll:Z

    const/4 v1, 0x0

    .line 88
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->inheritRefs:Z

    .line 91
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Ant;->properties:Ljava/util/List;

    .line 94
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Ant;->references:Ljava/util/List;

    .line 100
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->out:Ljava/io/PrintStream;

    .line 103
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->propertySets:Ljava/util/List;

    .line 106
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->targets:Ljava/util/List;

    .line 109
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->targetAttributeSet:Z

    .line 118
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->useNativeBasedir:Z

    return-void
.end method

.method public constructor <init>(Lorg/apache/tools/ant/Task;)V
    .registers 5

    .line 131
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const/4 v0, 0x0

    .line 73
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->dir:Ljava/io/File;

    .line 79
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->antFile:Ljava/lang/String;

    .line 82
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->output:Ljava/lang/String;

    const/4 v1, 0x1

    .line 85
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->inheritAll:Z

    const/4 v1, 0x0

    .line 88
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->inheritRefs:Z

    .line 91
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Ant;->properties:Ljava/util/List;

    .line 94
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Ant;->references:Ljava/util/List;

    .line 100
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->out:Ljava/io/PrintStream;

    .line 103
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->propertySets:Ljava/util/List;

    .line 106
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->targets:Ljava/util/List;

    .line 109
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->targetAttributeSet:Z

    .line 118
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->useNativeBasedir:Z

    .line 132
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Ant;->bindToOwner(Lorg/apache/tools/ant/Task;)V

    return-void
.end method

.method private addAlmostAll(Ljava/util/Map;Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "**>;",
            "Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;",
            ")V"
        }
    .end annotation

    .line 613
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p2}, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda5;-><init>(Lorg/apache/tools/ant/taskdefs/Ant;Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;)V

    invoke-interface {p1, v0}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    return-void
.end method

.method private addReferences()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 513
    new-instance v0, Ljava/util/HashMap;

    .line 514
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/tools/ant/Project;->getReferences()Ljava/util/Hashtable;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 515
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->references:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/tools/ant/taskdefs/Ant$Reference;

    .line 516
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Ant$Reference;->getRefId()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_53

    .line 521
    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_45

    .line 522
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Parent project doesn\'t contain any reference \'"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {p0, v2, v3}, Lorg/apache/tools/ant/taskdefs/Ant;->log(Ljava/lang/String;I)V

    goto :goto_13

    .line 528
    :cond_45
    invoke-interface {v0, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 529
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Ant$Reference;->getToRefid()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_4f

    move-object v2, v3

    .line 533
    :cond_4f
    invoke-direct {p0, v3, v2}, Lorg/apache/tools/ant/taskdefs/Ant;->copyReference(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_13

    .line 518
    :cond_53
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "the refid attribute is required for reference elements"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 538
    :cond_5b
    iget-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->inheritRefs:Z

    if-eqz v1, :cond_8d

    .line 539
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {v1}, Lorg/apache/tools/ant/Project;->getReferences()Ljava/util/Hashtable;

    move-result-object v1

    .line 540
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 541
    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_80

    goto :goto_6d

    .line 544
    :cond_80
    invoke-direct {p0, v2, v2}, Lorg/apache/tools/ant/taskdefs/Ant;->copyReference(Ljava/lang/String;Ljava/lang/String;)V

    .line 545
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/apache/tools/ant/Project;->inheritIDReferences(Lorg/apache/tools/ant/Project;)V

    goto :goto_6d

    :cond_8d
    return-void
.end method

.method private copyReference(Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    const-string v0, "Adding clone of reference "

    .line 560
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/apache/tools/ant/Project;->getReference(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x1

    if-nez v1, :cond_2a

    .line 562
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No object referenced by "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ". Can\'t copy to "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Lorg/apache/tools/ant/taskdefs/Ant;->log(Ljava/lang/String;I)V

    return-void

    .line 568
    :cond_2a
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const/4 v4, 0x0

    :try_start_2f
    const-string v5, "clone"

    new-array v6, v4, [Ljava/lang/Class;

    .line 571
    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    if-eqz v5, :cond_50

    new-array v6, v4, [Ljava/lang/Object;

    .line 573
    invoke-virtual {v5, v1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 574
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x4

    invoke-virtual {p0, v0, v5}, Lorg/apache/tools/ant/taskdefs/Ant;->log(Ljava/lang/String;I)V
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_50} :catch_50

    .line 580
    :catch_50
    :cond_50
    instance-of v0, v1, Lorg/apache/tools/ant/ProjectComponent;

    if-eqz v0, :cond_5d

    .line 581
    move-object p1, v1

    check-cast p1, Lorg/apache/tools/ant/ProjectComponent;

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/ProjectComponent;->setProject(Lorg/apache/tools/ant/Project;)V

    goto :goto_8f

    :cond_5d
    :try_start_5d
    const-string v0, "setProject"

    new-array v5, v2, [Ljava/lang/Class;

    .line 584
    const-class v6, Lorg/apache/tools/ant/Project;

    aput-object v6, v5, v4

    .line 585
    invoke-virtual {v3, v0, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_8f

    new-array v2, v2, [Ljava/lang/Object;

    .line 587
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_74
    .catch Ljava/lang/NoSuchMethodException; {:try_start_5d .. :try_end_74} :catch_8f
    .catch Ljava/lang/Exception; {:try_start_5d .. :try_end_74} :catch_75

    goto :goto_8f

    :catch_75
    move-exception p2

    .line 593
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error setting new project instance for reference with id "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 596
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    invoke-direct {v0, p1, p2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 599
    :catch_8f
    :cond_8f
    :goto_8f
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {p1, p2, v1}, Lorg/apache/tools/ant/Project;->addReference(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private initializeProject()V
    .registers 4

    .line 196
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/tools/ant/Project;->getInputHandler()Lorg/apache/tools/ant/input/InputHandler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->setInputHandler(Lorg/apache/tools/ant/input/InputHandler;)V

    .line 198
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->getBuildListeners()Ljava/util/Vector;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda6;-><init>(Lorg/apache/tools/ant/taskdefs/Ant;)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->forEach(Ljava/util/function/Consumer;)V

    .line 200
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->output:Ljava/lang/String;

    if-eqz v0, :cond_75

    .line 202
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->dir:Ljava/io/File;

    if-eqz v1, :cond_2c

    .line 203
    sget-object v2, Lorg/apache/tools/ant/taskdefs/Ant;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v2, v1, v0}, Lorg/apache/tools/ant/util/FileUtils;->resolveFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    goto :goto_36

    .line 205
    :cond_2c
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->output:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->resolveFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 208
    :goto_36
    :try_start_36
    new-instance v1, Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/nio/file/OpenOption;

    invoke-static {v0, v2}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->out:Ljava/io/PrintStream;

    .line 209
    new-instance v0, Lorg/apache/tools/ant/DefaultLogger;

    invoke-direct {v0}, Lorg/apache/tools/ant/DefaultLogger;-><init>()V

    const/4 v1, 0x2

    .line 210
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/DefaultLogger;->setMessageOutputLevel(I)V

    .line 211
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/DefaultLogger;->setOutputPrintStream(Ljava/io/PrintStream;)V

    .line 212
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/DefaultLogger;->setErrorPrintStream(Ljava/io/PrintStream;)V

    .line 213
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {v1, v0}, Lorg/apache/tools/ant/Project;->addBuildListener(Lorg/apache/tools/ant/BuildListener;)V
    :try_end_60
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_60} :catch_61

    goto :goto_75

    .line 215
    :catch_61
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ant: Can\'t set output to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->output:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Ant;->log(Ljava/lang/String;)V

    .line 219
    :cond_75
    :goto_75
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->useNativeBasedir:Z

    if-eqz v0, :cond_87

    .line 220
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->getUserProperties()Ljava/util/Hashtable;

    move-result-object v0

    sget-object v1, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->USER:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    invoke-direct {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Ant;->addAlmostAll(Ljava/util/Map;Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;)V

    goto :goto_90

    .line 222
    :cond_87
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->copyUserProperties(Lorg/apache/tools/ant/Project;)V

    .line 225
    :goto_90
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->inheritAll:Z

    if-nez v0, :cond_9a

    .line 228
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->initProperties()V

    goto :goto_a7

    .line 232
    :cond_9a
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->getProperties()Ljava/util/Hashtable;

    move-result-object v0

    sget-object v1, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->PLAIN:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    invoke-direct {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Ant;->addAlmostAll(Ljava/util/Map;Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;)V

    .line 235
    :goto_a7
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->propertySets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_ad
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/PropertySet;

    .line 236
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/PropertySet;->getProperties()Ljava/util/Properties;

    move-result-object v1

    sget-object v2, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->PLAIN:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    invoke-direct {p0, v1, v2}, Lorg/apache/tools/ant/taskdefs/Ant;->addAlmostAll(Ljava/util/Map;Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;)V

    goto :goto_ad

    :cond_c3
    return-void
.end method

.method static synthetic lambda$execute$1(Ljava/lang/String;Lorg/apache/tools/ant/Target;)Z
    .registers 2

    .line 422
    invoke-virtual {p1, p0}, Lorg/apache/tools/ant/Target;->dependsOn(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private overrideProperties()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 483
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 484
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->properties:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_d
    if-ltz v1, :cond_41

    .line 485
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Ant;->properties:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/tools/ant/taskdefs/Property;

    .line 486
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Property;->getName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3e

    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Property;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3e

    .line 487
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Property;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    .line 488
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Ant;->properties:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_3e

    .line 490
    :cond_37
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Property;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_3e
    :goto_3e
    add-int/lit8 v1, v1, -0x1

    goto :goto_d

    .line 494
    :cond_41
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->properties:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda3;-><init>(Lorg/apache/tools/ant/taskdefs/Ant;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->peek(Ljava/util/function/Consumer;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda4;-><init>()V

    .line 495
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 497
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->useNativeBasedir:Z

    if-eqz v0, :cond_6a

    .line 498
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->getInheritedProperties()Ljava/util/Hashtable;

    move-result-object v0

    sget-object v1, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->INHERITED:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    invoke-direct {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/Ant;->addAlmostAll(Ljava/util/Map;Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;)V

    goto :goto_73

    .line 501
    :cond_6a
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->copyInheritedProperties(Lorg/apache/tools/ant/Project;)V

    :goto_73
    return-void
.end method

.method private reinit()V
    .registers 1

    .line 185
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->init()V

    return-void
.end method


# virtual methods
.method public addConfiguredTarget(Lorg/apache/tools/ant/taskdefs/Ant$TargetElement;)V
    .registers 3

    .line 713
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->targetAttributeSet:Z

    if-nez v0, :cond_1c

    .line 717
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Ant$TargetElement;->getName()Ljava/lang/String;

    move-result-object p1

    .line 718
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_14

    .line 721
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->targets:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 719
    :cond_14
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "target name must not be empty"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 714
    :cond_1c
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "nested target is incompatible with the target attribute"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addPropertyset(Lorg/apache/tools/ant/types/PropertySet;)V
    .registers 3

    .line 731
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->propertySets:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addReference(Lorg/apache/tools/ant/taskdefs/Ant$Reference;)V
    .registers 3

    .line 704
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->references:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public createProperty()Lorg/apache/tools/ant/taskdefs/Property;
    .registers 4

    .line 691
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Property;

    const/4 v1, 0x1

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/taskdefs/Property;-><init>(ZLorg/apache/tools/ant/Project;)V

    .line 692
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getNewProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Property;->setProject(Lorg/apache/tools/ant/Project;)V

    const-string v1, "property"

    .line 693
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/taskdefs/Property;->setTaskName(Ljava/lang/String;)V

    .line 694
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->properties:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public execute()V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const-string v0, "."

    const-string v1, "ant.file"

    const-string v2, "Exiting "

    const-string v3, "Entering "

    const-string v4, "calling target(s) "

    .line 339
    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/Ant;->dir:Ljava/io/File;

    .line 340
    iget-object v6, p0, Lorg/apache/tools/ant/taskdefs/Ant;->antFile:Ljava/lang/String;

    .line 341
    new-instance v7, Lorg/apache/tools/ant/util/VectorSet;

    iget-object v8, p0, Lorg/apache/tools/ant/taskdefs/Ant;->targets:Ljava/util/List;

    invoke-direct {v7, v8}, Lorg/apache/tools/ant/util/VectorSet;-><init>(Ljava/util/Collection;)V

    const/4 v8, 0x0

    .line 343
    :try_start_16
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getNewProject()Lorg/apache/tools/ant/Project;

    .line 345
    iget-object v9, p0, Lorg/apache/tools/ant/taskdefs/Ant;->dir:Ljava/io/File;

    if-nez v9, :cond_2b

    iget-boolean v9, p0, Lorg/apache/tools/ant/taskdefs/Ant;->inheritAll:Z

    if-eqz v9, :cond_2b

    .line 346
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v9

    invoke-virtual {v9}, Lorg/apache/tools/ant/Project;->getBaseDir()Ljava/io/File;

    move-result-object v9

    iput-object v9, p0, Lorg/apache/tools/ant/taskdefs/Ant;->dir:Ljava/io/File;

    .line 349
    :cond_2b
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->initializeProject()V

    .line 351
    iget-object v9, p0, Lorg/apache/tools/ant/taskdefs/Ant;->dir:Ljava/io/File;

    if-eqz v9, :cond_4b

    .line 352
    iget-boolean v10, p0, Lorg/apache/tools/ant/taskdefs/Ant;->useNativeBasedir:Z

    if-nez v10, :cond_55

    .line 353
    iget-object v10, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {v10, v9}, Lorg/apache/tools/ant/Project;->setBaseDir(Ljava/io/File;)V

    if-eqz v5, :cond_55

    .line 356
    iget-object v9, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    const-string v10, "basedir"

    iget-object v11, p0, Lorg/apache/tools/ant/taskdefs/Ant;->dir:Ljava/io/File;

    .line 357
    invoke-virtual {v11}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    .line 356
    invoke-virtual {v9, v10, v11}, Lorg/apache/tools/ant/Project;->setInheritedProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_55

    .line 361
    :cond_4b
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v9

    invoke-virtual {v9}, Lorg/apache/tools/ant/Project;->getBaseDir()Ljava/io/File;

    move-result-object v9

    iput-object v9, p0, Lorg/apache/tools/ant/taskdefs/Ant;->dir:Ljava/io/File;

    .line 364
    :cond_55
    :goto_55
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->overrideProperties()V

    .line 366
    iget-object v9, p0, Lorg/apache/tools/ant/taskdefs/Ant;->antFile:Ljava/lang/String;

    if-nez v9, :cond_62

    .line 367
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getDefaultBuildFile()Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lorg/apache/tools/ant/taskdefs/Ant;->antFile:Ljava/lang/String;

    .line 370
    :cond_62
    sget-object v9, Lorg/apache/tools/ant/taskdefs/Ant;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    iget-object v10, p0, Lorg/apache/tools/ant/taskdefs/Ant;->dir:Ljava/io/File;

    iget-object v11, p0, Lorg/apache/tools/ant/taskdefs/Ant;->antFile:Ljava/lang/String;

    invoke-virtual {v9, v10, v11}, Lorg/apache/tools/ant/util/FileUtils;->resolveFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v9

    .line 371
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    iput-object v10, p0, Lorg/apache/tools/ant/taskdefs/Ant;->antFile:Ljava/lang/String;

    .line 373
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 374
    invoke-virtual {v7}, Ljava/util/Vector;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_80

    const-string v4, "[default]"

    goto :goto_84

    :cond_80
    invoke-virtual {v7}, Ljava/util/Vector;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_84
    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v10, " in build file "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v10, p0, Lorg/apache/tools/ant/taskdefs/Ant;->antFile:Ljava/lang/String;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v10, 0x3

    .line 373
    invoke-virtual {p0, v4, v10}, Lorg/apache/tools/ant/taskdefs/Ant;->log(Ljava/lang/String;I)V

    .line 376
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    iget-object v11, p0, Lorg/apache/tools/ant/taskdefs/Ant;->antFile:Ljava/lang/String;

    invoke-virtual {v4, v1, v11}, Lorg/apache/tools/ant/Project;->setUserProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v4

    invoke-virtual {v4, v1}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-eqz v4, :cond_f5

    .line 381
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v13

    invoke-virtual {v13, v4}, Lorg/apache/tools/ant/Project;->resolveFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v9, v4}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f5

    .line 382
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getOwningTarget()Lorg/apache/tools/ant/Target;

    move-result-object v4

    if-eqz v4, :cond_f5

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getOwningTarget()Lorg/apache/tools/ant/Target;

    move-result-object v4

    invoke-virtual {v4}, Lorg/apache/tools/ant/Target;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_f5

    const-string v0, "antcall"

    .line 383
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getTaskName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e5

    .line 384
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "antcall must not be used at the top level."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 387
    :cond_e5
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "%s task at the top level must not invoke its own build file."

    new-array v2, v11, [Ljava/lang/Object;

    .line 389
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getTaskName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v12

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
    :try_end_f5
    .catchall {:try_start_16 .. :try_end_f5} :catchall_241

    .line 393
    :cond_f5
    :try_start_f5
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-static {v4, v9}, Lorg/apache/tools/ant/ProjectHelper;->configureProject(Lorg/apache/tools/ant/Project;Ljava/io/File;)V
    :try_end_fa
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_f5 .. :try_end_fa} :catch_237
    .catchall {:try_start_f5 .. :try_end_fa} :catchall_241

    .line 399
    :try_start_fa
    invoke-virtual {v7}, Ljava/util/Vector;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_10b

    .line 400
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {v4}, Lorg/apache/tools/ant/Project;->getDefaultTarget()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_10b

    .line 402
    invoke-virtual {v7, v4}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 406
    :cond_10b
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {v4, v1}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 407
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v9

    invoke-virtual {v9, v1}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_183

    .line 408
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getOwningTarget()Lorg/apache/tools/ant/Target;

    move-result-object v1

    if-eqz v1, :cond_183

    .line 410
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getOwningTarget()Lorg/apache/tools/ant/Target;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/tools/ant/Target;->getName()Ljava/lang/String;

    move-result-object v1

    .line 412
    invoke-virtual {v7, v1}, Ljava/util/Vector;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_173

    .line 418
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v4

    invoke-virtual {v4}, Lorg/apache/tools/ant/Project;->getTargets()Ljava/util/Hashtable;

    move-result-object v4

    .line 420
    invoke-virtual {v7}, Ljava/util/Vector;->stream()Ljava/util/stream/Stream;

    move-result-object v9

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v13, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda0;

    invoke-direct {v13, v4}, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda0;-><init>(Ljava/util/Map;)V

    invoke-interface {v9, v13}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v9, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda1;

    invoke-direct {v9}, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda1;-><init>()V

    .line 421
    invoke-interface {v4, v9}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v9, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda2;

    invoke-direct {v9, v1}, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    .line 422
    invoke-interface {v4, v9}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v4

    if-nez v4, :cond_160

    goto :goto_183

    .line 423
    :cond_160
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v2, "%s task calling a target that depends on its parent target \'%s\'."

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    .line 425
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getTaskName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v12

    aput-object v1, v3, v11

    invoke-direct {v0, v2, v3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 413
    :cond_173
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "%s task calling its own parent target."

    new-array v2, v11, [Ljava/lang/Object;

    .line 415
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getTaskName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v12

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 429
    :cond_183
    :goto_183
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->addReferences()V

    .line 431
    invoke-virtual {v7}, Ljava/util/Vector;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_20f

    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v1

    if-ne v1, v11, :cond_1a4

    .line 432
    invoke-virtual {v7, v12}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1a4

    invoke-virtual {v7, v12}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_1a2
    .catchall {:try_start_fa .. :try_end_1a2} :catchall_241

    if-nez v1, :cond_20f

    .line 435
    :cond_1a4
    :try_start_1a4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Ant;->antFile:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "..."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v10}, Lorg/apache/tools/ant/taskdefs/Ant;->log(Ljava/lang/String;I)V

    .line 436
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {v1}, Lorg/apache/tools/ant/Project;->fireSubBuildStarted()V

    .line 437
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {v1, v7}, Lorg/apache/tools/ant/Project;->executeTargets(Ljava/util/Vector;)V
    :try_end_1c6
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_1a4 .. :try_end_1c6} :catch_1e5
    .catchall {:try_start_1a4 .. :try_end_1c6} :catchall_1e2

    .line 443
    :try_start_1c6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Ant;->antFile:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v10}, Lorg/apache/tools/ant/taskdefs/Ant;->log(Ljava/lang/String;I)V

    .line 444
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {v0, v8}, Lorg/apache/tools/ant/Project;->fireSubBuildFinished(Ljava/lang/Throwable;)V
    :try_end_1e1
    .catchall {:try_start_1c6 .. :try_end_1e1} :catchall_241

    goto :goto_20f

    :catchall_1e2
    move-exception v1

    move-object v3, v8

    goto :goto_1f3

    :catch_1e5
    move-exception v1

    .line 440
    :try_start_1e6
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v3

    invoke-static {v1, v3}, Lorg/apache/tools/ant/ProjectHelper;->addLocationToBuildException(Lorg/apache/tools/ant/BuildException;Lorg/apache/tools/ant/Location;)Lorg/apache/tools/ant/BuildException;

    move-result-object v1
    :try_end_1ee
    .catchall {:try_start_1e6 .. :try_end_1ee} :catchall_1e2

    .line 441
    :try_start_1ee
    throw v1
    :try_end_1ef
    .catchall {:try_start_1ee .. :try_end_1ef} :catchall_1ef

    :catchall_1ef
    move-exception v3

    move-object v14, v3

    move-object v3, v1

    move-object v1, v14

    .line 443
    :goto_1f3
    :try_start_1f3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Ant;->antFile:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v10}, Lorg/apache/tools/ant/taskdefs/Ant;->log(Ljava/lang/String;I)V

    .line 444
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {v0, v3}, Lorg/apache/tools/ant/Project;->fireSubBuildFinished(Ljava/lang/Throwable;)V

    .line 445
    throw v1
    :try_end_20f
    .catchall {:try_start_1f3 .. :try_end_20f} :catchall_241

    .line 449
    :cond_20f
    :goto_20f
    iput-object v8, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    .line 450
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->properties:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_217
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_227

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/taskdefs/Property;

    .line 451
    invoke-virtual {v1, v8}, Lorg/apache/tools/ant/taskdefs/Property;->setProject(Lorg/apache/tools/ant/Project;)V

    goto :goto_217

    .line 454
    :cond_227
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->output:Ljava/lang/String;

    if-eqz v0, :cond_232

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->out:Ljava/io/PrintStream;

    if-eqz v0, :cond_232

    .line 455
    invoke-static {v0}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    .line 457
    :cond_232
    iput-object v5, p0, Lorg/apache/tools/ant/taskdefs/Ant;->dir:Ljava/io/File;

    .line 458
    iput-object v6, p0, Lorg/apache/tools/ant/taskdefs/Ant;->antFile:Ljava/lang/String;

    return-void

    :catch_237
    move-exception v0

    .line 396
    :try_start_238
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    .line 395
    invoke-static {v0, v1}, Lorg/apache/tools/ant/ProjectHelper;->addLocationToBuildException(Lorg/apache/tools/ant/BuildException;Lorg/apache/tools/ant/Location;)Lorg/apache/tools/ant/BuildException;

    move-result-object v0

    throw v0
    :try_end_241
    .catchall {:try_start_238 .. :try_end_241} :catchall_241

    :catchall_241
    move-exception v0

    .line 449
    iput-object v8, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    .line 450
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->properties:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_24a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/tools/ant/taskdefs/Property;

    .line 451
    invoke-virtual {v2, v8}, Lorg/apache/tools/ant/taskdefs/Property;->setProject(Lorg/apache/tools/ant/Project;)V

    goto :goto_24a

    .line 454
    :cond_25a
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->output:Ljava/lang/String;

    if-eqz v1, :cond_265

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->out:Ljava/io/PrintStream;

    if-eqz v1, :cond_265

    .line 455
    invoke-static {v1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/OutputStream;)V

    .line 457
    :cond_265
    iput-object v5, p0, Lorg/apache/tools/ant/taskdefs/Ant;->dir:Ljava/io/File;

    .line 458
    iput-object v6, p0, Lorg/apache/tools/ant/taskdefs/Ant;->antFile:Ljava/lang/String;

    .line 459
    throw v0
.end method

.method protected getDefaultBuildFile()Ljava/lang/String;
    .registers 2

    const-string v0, "build.xml"

    return-object v0
.end method

.method protected getNewProject()Lorg/apache/tools/ant/Project;
    .registers 2

    .line 740
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    if-nez v0, :cond_7

    .line 741
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->reinit()V

    .line 743
    :cond_7
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    return-object v0
.end method

.method public handleErrorFlush(Ljava/lang/String;)V
    .registers 4

    .line 325
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    if-eqz v0, :cond_9

    const/4 v1, 0x1

    .line 326
    invoke-virtual {v0, p1, v1}, Lorg/apache/tools/ant/Project;->demuxFlush(Ljava/lang/String;Z)V

    goto :goto_c

    .line 328
    :cond_9
    invoke-super {p0, p1}, Lorg/apache/tools/ant/Task;->handleErrorFlush(Ljava/lang/String;)V

    :goto_c
    return-void
.end method

.method public handleErrorOutput(Ljava/lang/String;)V
    .registers 4

    .line 308
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    if-eqz v0, :cond_9

    const/4 v1, 0x1

    .line 309
    invoke-virtual {v0, p1, v1}, Lorg/apache/tools/ant/Project;->demuxOutput(Ljava/lang/String;Z)V

    goto :goto_c

    .line 311
    :cond_9
    invoke-super {p0, p1}, Lorg/apache/tools/ant/Task;->handleErrorOutput(Ljava/lang/String;)V

    :goto_c
    return-void
.end method

.method public handleFlush(Ljava/lang/String;)V
    .registers 4

    .line 290
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    if-eqz v0, :cond_9

    const/4 v1, 0x0

    .line 291
    invoke-virtual {v0, p1, v1}, Lorg/apache/tools/ant/Project;->demuxFlush(Ljava/lang/String;Z)V

    goto :goto_c

    .line 293
    :cond_9
    invoke-super {p0, p1}, Lorg/apache/tools/ant/Task;->handleFlush(Ljava/lang/String;)V

    :goto_c
    return-void
.end method

.method public handleInput([BII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 274
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    if-eqz v0, :cond_9

    .line 275
    invoke-virtual {v0, p1, p2, p3}, Lorg/apache/tools/ant/Project;->demuxInput([BII)I

    move-result p1

    return p1

    .line 277
    :cond_9
    invoke-super {p0, p1, p2, p3}, Lorg/apache/tools/ant/Task;->handleInput([BII)I

    move-result p1

    return p1
.end method

.method public handleOutput(Ljava/lang/String;)V
    .registers 4

    .line 250
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    if-eqz v0, :cond_9

    const/4 v1, 0x0

    .line 251
    invoke-virtual {v0, p1, v1}, Lorg/apache/tools/ant/Project;->demuxOutput(Ljava/lang/String;Z)V

    goto :goto_c

    .line 253
    :cond_9
    invoke-super {p0, p1}, Lorg/apache/tools/ant/Task;->handleOutput(Ljava/lang/String;)V

    :goto_c
    return-void
.end method

.method public init()V
    .registers 2

    .line 170
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Ant;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->createSubProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    .line 171
    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->setJavaVersionProperty()V

    return-void
.end method

.method synthetic lambda$addAlmostAll$3$org-apache-tools-ant-taskdefs-Ant(Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 614
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "basedir"

    .line 615
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_44

    const-string v0, "ant.file"

    .line 616
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_44

    .line 620
    :cond_15
    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    .line 621
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Ant$1;->$SwitchMap$org$apache$tools$ant$taskdefs$Ant$PropertyType:[I

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_37

    const/4 v0, 0x2

    if-eq p1, v0, :cond_31

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2b

    goto :goto_44

    .line 633
    :cond_2b
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {p1, p2, p3}, Lorg/apache/tools/ant/Project;->setInheritedProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_44

    .line 630
    :cond_31
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {p1, p2, p3}, Lorg/apache/tools/ant/Project;->setUserProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_44

    .line 624
    :cond_37
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {p1, p2}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_44

    .line 626
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {p1, p2, p3}, Lorg/apache/tools/ant/Project;->setNewProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_44
    :goto_44
    return-void
.end method

.method synthetic lambda$initializeProject$0$org-apache-tools-ant-taskdefs-Ant(Lorg/apache/tools/ant/BuildListener;)V
    .registers 3

    .line 198
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/Project;->addBuildListener(Lorg/apache/tools/ant/BuildListener;)V

    return-void
.end method

.method synthetic lambda$overrideProperties$2$org-apache-tools-ant-taskdefs-Ant(Lorg/apache/tools/ant/taskdefs/Property;)V
    .registers 3

    .line 494
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->newProject:Lorg/apache/tools/ant/Project;

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/taskdefs/Property;->setProject(Lorg/apache/tools/ant/Project;)V

    return-void
.end method

.method public setAntfile(Ljava/lang/String;)V
    .registers 2

    .line 659
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->antFile:Ljava/lang/String;

    return-void
.end method

.method public setDir(Ljava/io/File;)V
    .registers 2

    .line 647
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->dir:Ljava/io/File;

    return-void
.end method

.method public setInheritAll(Z)V
    .registers 2

    .line 153
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->inheritAll:Z

    return-void
.end method

.method public setInheritRefs(Z)V
    .registers 2

    .line 162
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->inheritRefs:Z

    return-void
.end method

.method public setOutput(Ljava/lang/String;)V
    .registers 2

    .line 682
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->output:Ljava/lang/String;

    return-void
.end method

.method public setTarget(Ljava/lang/String;)V
    .registers 3

    .line 668
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    .line 671
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant;->targets:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    .line 672
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->targetAttributeSet:Z

    return-void

    .line 669
    :cond_f
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "target attribute must not be empty"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setUseNativeBasedir(Z)V
    .registers 2

    .line 144
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Ant;->useNativeBasedir:Z

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Ant.AnonymousClass1 (org.apache.tools.ant.taskdefs.Ant$1)
.class synthetic Lorg/apache/tools/ant/taskdefs/Ant$1;
.super Ljava/lang/Object;
.source "Ant.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Ant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$org$apache$tools$ant$taskdefs$Ant$PropertyType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 621
    invoke-static {}, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->values()[Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Ant$1;->$SwitchMap$org$apache$tools$ant$taskdefs$Ant$PropertyType:[I

    :try_start_9
    sget-object v1, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->PLAIN:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Ant$1;->$SwitchMap$org$apache$tools$ant$taskdefs$Ant$PropertyType:[I

    sget-object v1, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->USER:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Ant$1;->$SwitchMap$org$apache$tools$ant$taskdefs$Ant$PropertyType:[I

    sget-object v1, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->INHERITED:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Ant.PropertyType (org.apache.tools.ant.taskdefs.Ant$PropertyType)
.class final enum Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;
.super Ljava/lang/Enum;
.source "Ant.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Ant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "PropertyType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

.field public static final enum INHERITED:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

.field public static final enum PLAIN:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

.field public static final enum USER:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;


# direct methods
.method private static synthetic $values()[Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;
    .registers 3

    const/4 v0, 0x3

    new-array v0, v0, [Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    const/4 v1, 0x0

    .line 809
    sget-object v2, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->PLAIN:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->INHERITED:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->USER:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 810
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    const-string v1, "PLAIN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->PLAIN:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    new-instance v0, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    const-string v1, "INHERITED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->INHERITED:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    new-instance v0, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    const-string v1, "USER"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->USER:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    .line 809
    invoke-static {}, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->$values()[Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->$VALUES:[Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 809
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;
    .registers 2

    .line 809
    const-class v0, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    return-object p0
.end method

.method public static values()[Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;
    .registers 1

    .line 809
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->$VALUES:[Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    invoke-virtual {v0}, [Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    return-object v0
.end method

###### Class org.apache.tools.ant.taskdefs.Ant.Reference (org.apache.tools.ant.taskdefs.Ant$Reference)
.class public Lorg/apache/tools/ant/taskdefs/Ant$Reference;
.super Lorg/apache/tools/ant/types/Reference;
.source "Ant.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Ant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Reference"
.end annotation


# instance fields
.field private targetid:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 751
    invoke-direct {p0}, Lorg/apache/tools/ant/types/Reference;-><init>()V

    const/4 v0, 0x0

    .line 754
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant$Reference;->targetid:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getToRefid()Ljava/lang/String;
    .registers 2

    .line 773
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant$Reference;->targetid:Ljava/lang/String;

    return-object v0
.end method

.method public setToRefid(Ljava/lang/String;)V
    .registers 2

    .line 763
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Ant$Reference;->targetid:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Ant.TargetElement (org.apache.tools.ant.taskdefs.Ant$TargetElement)
.class public Lorg/apache/tools/ant/taskdefs/Ant$TargetElement;
.super Ljava/lang/Object;
.source "Ant.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Ant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TargetElement"
.end annotation


# instance fields
.field private name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 788
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    .line 805
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant$TargetElement;->name:Ljava/lang/String;

    return-object v0
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2

    .line 797
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Ant$TargetElement;->name:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Ant$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.Ant$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Map;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda0;->f$0:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda0;->f$0:Ljava/util/Map;

    check-cast p1, Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/Target;

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.Ant$$ExternalSyntheticLambda1 (org.apache.tools.ant.taskdefs.Ant$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda1;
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

    check-cast p1, Lorg/apache/tools/ant/Target;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/Ant;->$r8$lambda$LN6VJxjnleXzjUvA117vWd3lDRw(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.taskdefs.Ant$$ExternalSyntheticLambda2 (org.apache.tools.ant.taskdefs.Ant$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda2;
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

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda2;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda2;->f$0:Ljava/lang/String;

    check-cast p1, Lorg/apache/tools/ant/Target;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/taskdefs/Ant;->lambda$execute$1(Ljava/lang/String;Lorg/apache/tools/ant/Target;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.taskdefs.Ant$$ExternalSyntheticLambda3 (org.apache.tools.ant.taskdefs.Ant$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/Ant;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/Ant;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda3;->f$0:Lorg/apache/tools/ant/taskdefs/Ant;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda3;->f$0:Lorg/apache/tools/ant/taskdefs/Ant;

    check-cast p1, Lorg/apache/tools/ant/taskdefs/Property;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Ant;->lambda$overrideProperties$2$org-apache-tools-ant-taskdefs-Ant(Lorg/apache/tools/ant/taskdefs/Property;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Ant$$ExternalSyntheticLambda4 (org.apache.tools.ant.taskdefs.Ant$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lorg/apache/tools/ant/taskdefs/Property;

    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/Property;->execute()V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Ant$$ExternalSyntheticLambda5 (org.apache.tools.ant.taskdefs.Ant$$ExternalSyntheticLambda5)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/Ant;

.field public final synthetic f$1:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/Ant;Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda5;->f$0:Lorg/apache/tools/ant/taskdefs/Ant;

    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda5;->f$1:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda5;->f$0:Lorg/apache/tools/ant/taskdefs/Ant;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda5;->f$1:Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;

    invoke-virtual {v0, v1, p1, p2}, Lorg/apache/tools/ant/taskdefs/Ant;->lambda$addAlmostAll$3$org-apache-tools-ant-taskdefs-Ant(Lorg/apache/tools/ant/taskdefs/Ant$PropertyType;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Ant$$ExternalSyntheticLambda6 (org.apache.tools.ant.taskdefs.Ant$$ExternalSyntheticLambda6)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/Ant;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/Ant;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda6;->f$0:Lorg/apache/tools/ant/taskdefs/Ant;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Ant$$ExternalSyntheticLambda6;->f$0:Lorg/apache/tools/ant/taskdefs/Ant;

    check-cast p1, Lorg/apache/tools/ant/BuildListener;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/taskdefs/Ant;->lambda$initializeProject$0$org-apache-tools-ant-taskdefs-Ant(Lorg/apache/tools/ant/BuildListener;)V

    return-void
.end method
