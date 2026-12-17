###### Class org.apache.tools.ant.taskdefs.optional.extension.JarLibAvailableTask (org.apache.tools.ant.taskdefs.optional.extension.JarLibAvailableTask)
.class public Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;
.super Lorg/apache/tools/ant/Task;
.source "JarLibAvailableTask.java"


# instance fields
.field private final extensionFileSets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/taskdefs/optional/extension/ExtensionSet;",
            ">;"
        }
    .end annotation
.end field

.field private libraryFile:Ljava/io/File;

.field private propertyName:Ljava/lang/String;

.field private requiredExtension:Lorg/apache/tools/ant/taskdefs/optional/extension/ExtensionAdapter;


# direct methods
.method public static synthetic $r8$lambda$wAxYTcxHRejbaeWbktjp9hDZDzw([Ljava/lang/Object;)Ljava/util/stream/Stream;
    .registers 1

    invoke-static {p0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 34
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    .line 44
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->extensionFileSets:Ljava/util/List;

    return-void
.end method

.method static synthetic lambda$execute$0(Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/taskdefs/optional/extension/ExtensionSet;)[Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;
    .registers 2

    .line 111
    invoke-virtual {p1, p0}, Lorg/apache/tools/ant/taskdefs/optional/extension/ExtensionSet;->toExtensions(Lorg/apache/tools/ant/Project;)[Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$execute$1(Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;)Z
    .registers 2

    .line 117
    invoke-virtual {p1, p0}, Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;->isCompatibleWith(Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;)Z

    move-result p0

    return p0
.end method

.method private validate()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 128
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->requiredExtension:Lorg/apache/tools/ant/taskdefs/optional/extension/ExtensionAdapter;

    if-eqz v0, :cond_46

    .line 131
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->libraryFile:Ljava/io/File;

    if-nez v0, :cond_19

    .line 132
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->extensionFileSets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_29

    .line 133
    :cond_11
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "File attribute not specified."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 135
    :cond_19
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_38

    .line 137
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->libraryFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_2a

    :goto_29
    return-void

    .line 138
    :cond_2a
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->libraryFile:Ljava/io/File;

    aput-object v3, v2, v1

    const-string v1, "\'%s\' is not a file."

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 136
    :cond_38
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->libraryFile:Ljava/io/File;

    aput-object v3, v2, v1

    const-string v1, "File \'%s\' does not exist."

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 129
    :cond_46
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Extension element must be specified."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public addConfiguredExtension(Lorg/apache/tools/ant/taskdefs/optional/extension/ExtensionAdapter;)V
    .registers 3

    .line 80
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->requiredExtension:Lorg/apache/tools/ant/taskdefs/optional/extension/ExtensionAdapter;

    if-nez v0, :cond_7

    .line 84
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->requiredExtension:Lorg/apache/tools/ant/taskdefs/optional/extension/ExtensionAdapter;

    return-void

    .line 81
    :cond_7
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Can not specify extension to search for multiple times."

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addConfiguredExtensionSet(Lorg/apache/tools/ant/taskdefs/optional/extension/ExtensionSet;)V
    .registers 3

    .line 93
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->extensionFileSets:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public execute()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 103
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->validate()V

    .line 105
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    .line 109
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->extensionFileSets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_28

    .line 110
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->extensionFileSets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/ant/Project;)V

    .line 111
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    goto :goto_36

    .line 113
    :cond_28
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->libraryFile:Ljava/io/File;

    .line 114
    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/optional/extension/ExtensionUtil;->getManifest(Ljava/io/File;)Ljava/util/jar/Manifest;

    move-result-object v1

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;->getAvailable(Ljava/util/jar/Manifest;)[Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;

    move-result-object v1

    .line 113
    invoke-static {v1}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 116
    :goto_36
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->requiredExtension:Lorg/apache/tools/ant/taskdefs/optional/extension/ExtensionAdapter;

    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/optional/extension/ExtensionAdapter;->toExtension()Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;

    move-result-object v2

    .line 117
    new-instance v3, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask$$ExternalSyntheticLambda2;

    invoke-direct {v3, v2}, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask$$ExternalSyntheticLambda2;-><init>(Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;)V

    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v1

    if-eqz v1, :cond_4e

    .line 118
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->propertyName:Ljava/lang/String;

    const-string v2, "true"

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/ant/Project;->setNewProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4e
    return-void
.end method

.method public setFile(Ljava/io/File;)V
    .registers 2

    .line 71
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->libraryFile:Ljava/io/File;

    return-void
.end method

.method public setProperty(Ljava/lang/String;)V
    .registers 2

    .line 62
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->propertyName:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.optional.extension.JarLibAvailableTask$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.optional.extension.JarLibAvailableTask$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/Project;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/Project;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/Project;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/Project;

    check-cast p1, Lorg/apache/tools/ant/taskdefs/optional/extension/ExtensionSet;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->lambda$execute$0(Lorg/apache/tools/ant/Project;Lorg/apache/tools/ant/taskdefs/optional/extension/ExtensionSet;)[Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.optional.extension.JarLibAvailableTask$$ExternalSyntheticLambda1 (org.apache.tools.ant.taskdefs.optional.extension.JarLibAvailableTask$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask$$ExternalSyntheticLambda1;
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

    check-cast p1, [Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;

    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->$r8$lambda$wAxYTcxHRejbaeWbktjp9hDZDzw([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.taskdefs.optional.extension.JarLibAvailableTask$$ExternalSyntheticLambda2 (org.apache.tools.ant.taskdefs.optional.extension.JarLibAvailableTask$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask$$ExternalSyntheticLambda2;->f$0:Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask$$ExternalSyntheticLambda2;->f$0:Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;

    check-cast p1, Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/taskdefs/optional/extension/JarLibAvailableTask;->lambda$execute$1(Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;Lorg/apache/tools/ant/taskdefs/optional/extension/Extension;)Z

    move-result p1

    return p1
.end method
