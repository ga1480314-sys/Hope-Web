###### Class org.apache.tools.ant.taskdefs.PreSetDef (org.apache.tools.ant.taskdefs.PreSetDef)
.class public Lorg/apache/tools/ant/taskdefs/PreSetDef;
.super Lorg/apache/tools/ant/taskdefs/AntlibDefinition;
.source "PreSetDef.java"

# interfaces
.implements Lorg/apache/tools/ant/TaskContainer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;
    }
.end annotation


# instance fields
.field private name:Ljava/lang/String;

.field private nestedTask:Lorg/apache/tools/ant/UnknownElement;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/AntlibDefinition;-><init>()V

    return-void
.end method


# virtual methods
.method public addTask(Lorg/apache/tools/ant/Task;)V
    .registers 3

    .line 61
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->nestedTask:Lorg/apache/tools/ant/UnknownElement;

    if-nez v0, :cond_15

    .line 64
    instance-of v0, p1, Lorg/apache/tools/ant/UnknownElement;

    if-eqz v0, :cond_d

    .line 68
    check-cast p1, Lorg/apache/tools/ant/UnknownElement;

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->nestedTask:Lorg/apache/tools/ant/UnknownElement;

    return-void

    .line 65
    :cond_d
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "addTask called with a task that is not an unknown element"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 62
    :cond_15
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Only one nested element allowed"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public execute()V
    .registers 5

    .line 77
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->nestedTask:Lorg/apache/tools/ant/UnknownElement;

    if-eqz v0, :cond_6d

    .line 80
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->name:Ljava/lang/String;

    if-eqz v0, :cond_65

    .line 83
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/PreSetDef;->getURI()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/apache/tools/ant/ProjectHelper;->genComponentName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->name:Ljava/lang/String;

    .line 86
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/PreSetDef;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    .line 85
    invoke-static {v0}, Lorg/apache/tools/ant/ComponentHelper;->getComponentHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/ComponentHelper;

    move-result-object v0

    .line 88
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->nestedTask:Lorg/apache/tools/ant/UnknownElement;

    .line 89
    invoke-virtual {v1}, Lorg/apache/tools/ant/UnknownElement;->getNamespace()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->nestedTask:Lorg/apache/tools/ant/UnknownElement;

    invoke-virtual {v2}, Lorg/apache/tools/ant/UnknownElement;->getTag()Ljava/lang/String;

    move-result-object v2

    .line 88
    invoke-static {v1, v2}, Lorg/apache/tools/ant/ProjectHelper;->genComponentName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 91
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/ComponentHelper;->getDefinition(Ljava/lang/String;)Lorg/apache/tools/ant/AntTypeDefinition;

    move-result-object v2

    if-eqz v2, :cond_57

    .line 96
    new-instance v1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->nestedTask:Lorg/apache/tools/ant/UnknownElement;

    invoke-direct {v1, v2, v3}, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;-><init>(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/UnknownElement;)V

    .line 98
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->setName(Ljava/lang/String;)V

    .line 100
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/ComponentHelper;->addDataTypeDefinition(Lorg/apache/tools/ant/AntTypeDefinition;)V

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "defining preset "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/PreSetDef;->log(Ljava/lang/String;I)V

    return-void

    .line 93
    :cond_57
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "Unable to find typedef %s"

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 81
    :cond_65
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Name not specified"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 78
    :cond_6d
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Missing nested element"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2

    .line 52
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef;->name:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.PreSetDef.PreSetDefinition (org.apache.tools.ant.taskdefs.PreSetDef$PreSetDefinition)
.class public Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;
.super Lorg/apache/tools/ant/AntTypeDefinition;
.source "PreSetDef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/PreSetDef;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PreSetDefinition"
.end annotation


# instance fields
.field private element:Lorg/apache/tools/ant/UnknownElement;

.field private parent:Lorg/apache/tools/ant/AntTypeDefinition;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/UnknownElement;)V
    .registers 4

    .line 119
    invoke-direct {p0}, Lorg/apache/tools/ant/AntTypeDefinition;-><init>()V

    .line 120
    instance-of v0, p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;

    if-eqz v0, :cond_10

    .line 121
    check-cast p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;

    .line 122
    iget-object v0, p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->element:Lorg/apache/tools/ant/UnknownElement;

    invoke-virtual {p2, v0}, Lorg/apache/tools/ant/UnknownElement;->applyPreSet(Lorg/apache/tools/ant/UnknownElement;)V

    .line 123
    iget-object p1, p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    .line 125
    :cond_10
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    .line 126
    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->element:Lorg/apache/tools/ant/UnknownElement;

    return-void
.end method


# virtual methods
.method public checkClass(Lorg/apache/tools/ant/Project;)V
    .registers 3

    .line 225
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/AntTypeDefinition;->checkClass(Lorg/apache/tools/ant/Project;)V

    return-void
.end method

.method public create(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;
    .registers 2

    return-object p0
.end method

.method public createObject(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;
    .registers 3

    .line 236
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/AntTypeDefinition;->create(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getClassLoader()Ljava/lang/ClassLoader;
    .registers 2

    .line 195
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-virtual {v0}, Lorg/apache/tools/ant/AntTypeDefinition;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    return-object v0
.end method

.method public getClassName()Ljava/lang/String;
    .registers 2

    .line 155
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-virtual {v0}, Lorg/apache/tools/ant/AntTypeDefinition;->getClassName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getExposedClass(Lorg/apache/tools/ant/Project;)Ljava/lang/Class;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/tools/ant/Project;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 205
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/AntTypeDefinition;->getExposedClass(Lorg/apache/tools/ant/Project;)Ljava/lang/Class;

    move-result-object p1

    return-object p1
.end method

.method public getPreSets()Lorg/apache/tools/ant/UnknownElement;
    .registers 2

    .line 245
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->element:Lorg/apache/tools/ant/UnknownElement;

    return-object v0
.end method

.method public getTypeClass(Lorg/apache/tools/ant/Project;)Ljava/lang/Class;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/tools/ant/Project;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 215
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/AntTypeDefinition;->getTypeClass(Lorg/apache/tools/ant/Project;)Ljava/lang/Class;

    move-result-object p1

    return-object p1
.end method

.method public sameDefinition(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/Project;)Z
    .registers 5

    if-eqz p1, :cond_26

    .line 269
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_26

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    if-eqz v0, :cond_26

    check-cast p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;

    iget-object v1, p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    .line 270
    invoke-virtual {v0, v1, p2}, Lorg/apache/tools/ant/AntTypeDefinition;->sameDefinition(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/Project;)Z

    move-result p2

    if-eqz p2, :cond_26

    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->element:Lorg/apache/tools/ant/UnknownElement;

    iget-object p1, p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->element:Lorg/apache/tools/ant/UnknownElement;

    .line 271
    invoke-virtual {p2, p1}, Lorg/apache/tools/ant/UnknownElement;->similar(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_26

    const/4 p1, 0x1

    goto :goto_27

    :cond_26
    const/4 p1, 0x0

    :goto_27
    return p1
.end method

.method public setAdaptToClass(Ljava/lang/Class;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 175
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Not supported"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setAdapterClass(Ljava/lang/Class;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 165
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Not supported"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setClass(Ljava/lang/Class;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 136
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Not supported"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setClassLoader(Ljava/lang/ClassLoader;)V
    .registers 3

    .line 186
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Not supported"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setClassName(Ljava/lang/String;)V
    .registers 3

    .line 146
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Not supported"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public similarDefinition(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/Project;)Z
    .registers 5

    if-eqz p1, :cond_32

    .line 284
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 285
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 284
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    if-eqz v0, :cond_32

    check-cast p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;

    iget-object v1, p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    .line 286
    invoke-virtual {v0, v1, p2}, Lorg/apache/tools/ant/AntTypeDefinition;->similarDefinition(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/Project;)Z

    move-result p2

    if-eqz p2, :cond_32

    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->element:Lorg/apache/tools/ant/UnknownElement;

    iget-object p1, p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->element:Lorg/apache/tools/ant/UnknownElement;

    .line 287
    invoke-virtual {p2, p1}, Lorg/apache/tools/ant/UnknownElement;->similar(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_32

    const/4 p1, 0x1

    goto :goto_33

    :cond_32
    const/4 p1, 0x0

    :goto_33
    return p1
.end method
