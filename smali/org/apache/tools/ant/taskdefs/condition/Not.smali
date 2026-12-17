###### Class org.apache.tools.ant.taskdefs.condition.Not (org.apache.tools.ant.taskdefs.condition.Not)
.class public Lorg/apache/tools/ant/taskdefs/condition/Not;
.super Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;
.source "Not.java"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/condition/Condition;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;-><init>()V

    return-void
.end method


# virtual methods
.method public eval()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 41
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/condition/Not;->countConditions()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_25

    .line 45
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/condition/Not;->countConditions()I

    move-result v0

    if-lt v0, v1, :cond_1d

    .line 48
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/condition/Not;->getConditions()Ljava/util/Enumeration;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/taskdefs/condition/Condition;

    invoke-interface {v0}, Lorg/apache/tools/ant/taskdefs/condition/Condition;->eval()Z

    move-result v0

    xor-int/2addr v0, v1

    return v0

    .line 46
    :cond_1d
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "You must nest a condition into <not>"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 42
    :cond_25
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "You must not nest more than one condition into <not>"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
