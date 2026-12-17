###### Class org.apache.tools.ant.taskdefs.PropertyHelperTask (org.apache.tools.ant.taskdefs.PropertyHelperTask)
.class public Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;
.super Lorg/apache/tools/ant/Task;
.source "PropertyHelperTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$DelegateElement;
    }
.end annotation


# instance fields
.field private delegates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private propertyHelper:Lorg/apache/tools/ant/PropertyHelper;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    return-void
.end method

.method private declared-synchronized getAddDelegateList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 139
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->delegates:Ljava/util/List;

    if-nez v0, :cond_c

    .line 140
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->delegates:Ljava/util/List;

    .line 142
    :cond_c
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->delegates:Ljava/util/List;
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    monitor-exit p0

    return-object v0

    :catchall_10
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public declared-synchronized addConfigured(Lorg/apache/tools/ant/PropertyHelper$Delegate;)V
    .registers 3

    monitor-enter p0

    .line 89
    :try_start_1
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->getAddDelegateList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    .line 90
    monitor-exit p0

    return-void

    :catchall_a
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized addConfigured(Lorg/apache/tools/ant/PropertyHelper;)V
    .registers 3

    monitor-enter p0

    .line 78
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->propertyHelper:Lorg/apache/tools/ant/PropertyHelper;

    if-nez v0, :cond_9

    .line 81
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->propertyHelper:Lorg/apache/tools/ant/PropertyHelper;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_11

    .line 82
    monitor-exit p0

    return-void

    .line 79
    :cond_9
    :try_start_9
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Only one PropertyHelper can be installed"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_11
    .catchall {:try_start_9 .. :try_end_11} :catchall_11

    :catchall_11
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public createDelegate()Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$DelegateElement;
    .registers 3

    .line 97
    new-instance v0, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$DelegateElement;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$DelegateElement;-><init>(Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$1;)V

    .line 98
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->getAddDelegateList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public execute()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 108
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    if-eqz v0, :cond_84

    .line 111
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->propertyHelper:Lorg/apache/tools/ant/PropertyHelper;

    if-nez v0, :cond_17

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->delegates:Ljava/util/List;

    if-eqz v1, :cond_f

    goto :goto_17

    .line 112
    :cond_f
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Either a new PropertyHelper or one or more PropertyHelper delegates are required"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_17
    :goto_17
    if-nez v0, :cond_21

    .line 117
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/PropertyHelper;->getPropertyHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/PropertyHelper;

    move-result-object v0

    .line 121
    :cond_21
    monitor-enter v0

    .line 122
    :try_start_22
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->delegates:Ljava/util/List;

    const/4 v2, 0x4

    if-eqz v1, :cond_5c

    .line 123
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 124
    instance-of v4, v3, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$DelegateElement;

    if-eqz v4, :cond_40

    .line 125
    check-cast v3, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$DelegateElement;

    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$DelegateElement;->access$100(Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$DelegateElement;)Lorg/apache/tools/ant/PropertyHelper$Delegate;

    move-result-object v3

    goto :goto_42

    :cond_40
    check-cast v3, Lorg/apache/tools/ant/PropertyHelper$Delegate;

    .line 126
    :goto_42
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Adding PropertyHelper delegate "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4, v2}, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->log(Ljava/lang/String;I)V

    .line 127
    invoke-virtual {v0, v3}, Lorg/apache/tools/ant/PropertyHelper;->add(Lorg/apache/tools/ant/PropertyHelper$Delegate;)V

    goto :goto_2b

    .line 130
    :cond_5c
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_22 .. :try_end_5d} :catchall_81

    .line 131
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->propertyHelper:Lorg/apache/tools/ant/PropertyHelper;

    if-eqz v0, :cond_80

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Installing PropertyHelper "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->propertyHelper:Lorg/apache/tools/ant/PropertyHelper;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v2}, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->log(Ljava/lang/String;I)V

    .line 134
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    const-string v1, "ant.PropertyHelper"

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->propertyHelper:Lorg/apache/tools/ant/PropertyHelper;

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/ant/Project;->addReference(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_80
    return-void

    :catchall_81
    move-exception v1

    .line 130
    :try_start_82
    monitor-exit v0
    :try_end_83
    .catchall {:try_start_82 .. :try_end_83} :catchall_81

    throw v1

    .line 109
    :cond_84
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Project instance not set"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class org.apache.tools.ant.taskdefs.PropertyHelperTask.AnonymousClass1 (org.apache.tools.ant.taskdefs.PropertyHelperTask$1)
.class synthetic Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$1;
.super Ljava/lang/Object;
.source "PropertyHelperTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class org.apache.tools.ant.taskdefs.PropertyHelperTask.DelegateElement (org.apache.tools.ant.taskdefs.PropertyHelperTask$DelegateElement)
.class public final Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$DelegateElement;
.super Ljava/lang/Object;
.source "PropertyHelperTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "DelegateElement"
.end annotation


# instance fields
.field private refid:Ljava/lang/String;

.field final synthetic this$0:Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;


# direct methods
.method private constructor <init>(Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;)V
    .registers 2

    .line 43
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$DelegateElement;->this$0:Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$1;)V
    .registers 3

    .line 40
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$DelegateElement;-><init>(Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;)V

    return-void
.end method

.method static synthetic access$100(Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$DelegateElement;)Lorg/apache/tools/ant/PropertyHelper$Delegate;
    .registers 1

    .line 40
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$DelegateElement;->resolve()Lorg/apache/tools/ant/PropertyHelper$Delegate;

    move-result-object p0

    return-object p0
.end method

.method private resolve()Lorg/apache/tools/ant/PropertyHelper$Delegate;
    .registers 3

    .line 63
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$DelegateElement;->refid:Ljava/lang/String;

    if-eqz v0, :cond_13

    .line 66
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$DelegateElement;->this$0:Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$DelegateElement;->refid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->getReference(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/PropertyHelper$Delegate;

    return-object v0

    .line 64
    :cond_13
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "refid required for generic delegate"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getRefid()Ljava/lang/String;
    .registers 2

    .line 51
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$DelegateElement;->refid:Ljava/lang/String;

    return-object v0
.end method

.method public setRefid(Ljava/lang/String;)V
    .registers 2

    .line 59
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PropertyHelperTask$DelegateElement;->refid:Ljava/lang/String;

    return-void
.end method
