###### Class org.apache.tools.ant.taskdefs.Exit (org.apache.tools.ant.taskdefs.Exit)
.class public Lorg/apache/tools/ant/taskdefs/Exit;
.super Lorg/apache/tools/ant/Task;
.source "Exit.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;
    }
.end annotation


# instance fields
.field private ifCondition:Ljava/lang/Object;

.field private message:Ljava/lang/String;

.field private nestedCondition:Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;

.field private status:Ljava/lang/Integer;

.field private unlessCondition:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    return-void
.end method

.method private isNullOrEmpty(Ljava/lang/Object;)Z
    .registers 3

    if-eqz p1, :cond_d

    const-string v0, ""

    .line 168
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    goto :goto_d

    :cond_b
    const/4 p1, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 p1, 0x1

    :goto_e
    return p1
.end method

.method private nestedConditionPresent()Z
    .registers 2

    .line 234
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->nestedCondition:Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method private testIfCondition()Z
    .registers 3

    .line 200
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/PropertyHelper;->getPropertyHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/PropertyHelper;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->ifCondition:Ljava/lang/Object;

    .line 201
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/PropertyHelper;->testIfCondition(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private testNestedCondition()Z
    .registers 3

    .line 219
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->nestedConditionPresent()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 221
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->ifCondition:Ljava/lang/Object;

    if-nez v1, :cond_1c

    :cond_a
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->unlessCondition:Ljava/lang/Object;

    if-nez v1, :cond_1c

    if-eqz v0, :cond_1a

    .line 226
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->nestedCondition:Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;->eval()Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    return v0

    .line 222
    :cond_1c
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Nested conditions not permitted in conjunction with if/unless attributes"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private testUnlessCondition()Z
    .registers 3

    .line 210
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/PropertyHelper;->getPropertyHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/PropertyHelper;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->unlessCondition:Ljava/lang/Object;

    .line 211
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/PropertyHelper;->testUnlessCondition(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public addText(Ljava/lang/String;)V
    .registers 4

    .line 176
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->message:Ljava/lang/String;

    if-nez v0, :cond_8

    const-string v0, ""

    .line 177
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->message:Ljava/lang/String;

    .line 179
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/apache/tools/ant/Project;->replaceProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->message:Ljava/lang/String;

    return-void
.end method

.method public createCondition()Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;
    .registers 3

    .line 188
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->nestedCondition:Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;

    if-nez v0, :cond_d

    .line 191
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;-><init>(Lorg/apache/tools/ant/taskdefs/Exit$1;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->nestedCondition:Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;

    return-object v0

    .line 189
    :cond_d
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Only one nested condition is allowed."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public execute()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 137
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->nestedConditionPresent()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->testNestedCondition()Z

    move-result v0

    goto :goto_1a

    .line 138
    :cond_b
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->testIfCondition()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->testUnlessCondition()Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 v0, 0x1

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :goto_1a
    if-eqz v0, :cond_c7

    .line 141
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->message:Ljava/lang/String;

    if-eqz v0, :cond_31

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_31

    .line 142
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_9e

    .line 144
    :cond_31
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->ifCondition:Ljava/lang/Object;

    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/Exit;->isNullOrEmpty(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_51

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->testIfCondition()Z

    move-result v0

    if-eqz v0, :cond_51

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "if="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->ifCondition:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_52

    :cond_51
    const/4 v0, 0x0

    .line 147
    :goto_52
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->unlessCondition:Ljava/lang/Object;

    invoke-direct {p0, v1}, Lorg/apache/tools/ant/taskdefs/Exit;->isNullOrEmpty(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_91

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->testUnlessCondition()Z

    move-result v1

    if-eqz v1, :cond_91

    if-nez v0, :cond_65

    const-string v0, ""

    goto :goto_78

    .line 151
    :cond_65
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " and "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 153
    :goto_78
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "unless="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->unlessCondition:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 155
    :cond_91
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->nestedConditionPresent()Z

    move-result v1

    if-eqz v1, :cond_9a

    const-string v0, "condition satisfied"

    goto :goto_9e

    :cond_9a
    if-nez v0, :cond_9e

    const-string v0, "No message"

    .line 161
    :cond_9e
    :goto_9e
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "failing due to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {p0, v1, v2}, Lorg/apache/tools/ant/taskdefs/Exit;->log(Ljava/lang/String;I)V

    .line 162
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->status:Ljava/lang/Integer;

    if-nez v1, :cond_bb

    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    goto :goto_c6

    .line 163
    :cond_bb
    new-instance v1, Lorg/apache/tools/ant/ExitStatusException;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Exit;->status:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {v1, v0, v2}, Lorg/apache/tools/ant/ExitStatusException;-><init>(Ljava/lang/String;I)V

    :goto_c6
    throw v1

    :cond_c7
    return-void
.end method

.method public setIf(Ljava/lang/Object;)V
    .registers 2

    .line 84
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->ifCondition:Ljava/lang/Object;

    return-void
.end method

.method public setIf(Ljava/lang/String;)V
    .registers 2

    .line 93
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Exit;->setIf(Ljava/lang/Object;)V

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .registers 2

    .line 74
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->message:Ljava/lang/String;

    return-void
.end method

.method public setStatus(I)V
    .registers 2

    .line 120
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->status:Ljava/lang/Integer;

    return-void
.end method

.method public setUnless(Ljava/lang/Object;)V
    .registers 2

    .line 103
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->unlessCondition:Ljava/lang/Object;

    return-void
.end method

.method public setUnless(Ljava/lang/String;)V
    .registers 2

    .line 112
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Exit;->setUnless(Ljava/lang/Object;)V

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Exit.AnonymousClass1 (org.apache.tools.ant.taskdefs.Exit$1)
.class synthetic Lorg/apache/tools/ant/taskdefs/Exit$1;
.super Ljava/lang/Object;
.source "Exit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Exit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class org.apache.tools.ant.taskdefs.Exit.NestedCondition (org.apache.tools.ant.taskdefs.Exit$NestedCondition)
.class Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;
.super Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;
.source "Exit.java"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/condition/Condition;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Exit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NestedCondition"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/Exit$1;)V
    .registers 2

    .line 52
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;-><init>()V

    return-void
.end method


# virtual methods
.method public eval()Z
    .registers 3

    .line 55
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;->countConditions()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_16

    .line 59
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;->getConditions()Ljava/util/Enumeration;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/taskdefs/condition/Condition;

    invoke-interface {v0}, Lorg/apache/tools/ant/taskdefs/condition/Condition;->eval()Z

    move-result v0

    return v0

    .line 56
    :cond_16
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "A single nested condition is required."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
