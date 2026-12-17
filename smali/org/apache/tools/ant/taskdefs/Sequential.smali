###### Class org.apache.tools.ant.taskdefs.Sequential (org.apache.tools.ant.taskdefs.Sequential)
.class public Lorg/apache/tools/ant/taskdefs/Sequential;
.super Lorg/apache/tools/ant/Task;
.source "Sequential.java"

# interfaces
.implements Lorg/apache/tools/ant/TaskContainer;


# instance fields
.field private nestedTasks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/Task;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 41
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    .line 44
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sequential;->nestedTasks:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addTask(Lorg/apache/tools/ant/Task;)V
    .registers 3

    .line 53
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Sequential;->nestedTasks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public execute()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 64
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Sequential;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/property/LocalProperties;->get(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/property/LocalProperties;

    move-result-object v0

    .line 65
    invoke-virtual {v0}, Lorg/apache/tools/ant/property/LocalProperties;->enterScope()V

    .line 67
    :try_start_b
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Sequential;->nestedTasks:Ljava/util/List;

    new-instance v2, Lorg/apache/tools/ant/taskdefs/Sequential$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lorg/apache/tools/ant/taskdefs/Sequential$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V
    :try_end_15
    .catchall {:try_start_b .. :try_end_15} :catchall_19

    .line 69
    invoke-virtual {v0}, Lorg/apache/tools/ant/property/LocalProperties;->exitScope()V

    return-void

    :catchall_19
    move-exception v1

    invoke-virtual {v0}, Lorg/apache/tools/ant/property/LocalProperties;->exitScope()V

    .line 70
    throw v1
.end method

###### Class org.apache.tools.ant.taskdefs.Sequential$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.Sequential$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Sequential$$ExternalSyntheticLambda0;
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

    check-cast p1, Lorg/apache/tools/ant/Task;

    invoke-virtual {p1}, Lorg/apache/tools/ant/Task;->perform()V

    return-void
.end method
