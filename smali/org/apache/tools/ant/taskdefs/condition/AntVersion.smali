###### Class org.apache.tools.ant.taskdefs.condition.AntVersion (org.apache.tools.ant.taskdefs.condition.AntVersion)
.class public Lorg/apache/tools/ant/taskdefs/condition/AntVersion;
.super Lorg/apache/tools/ant/Task;
.source "AntVersion.java"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/condition/Condition;


# instance fields
.field private atLeast:Ljava/lang/String;

.field private exactly:Ljava/lang/String;

.field private propertyname:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 30
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->atLeast:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->exactly:Ljava/lang/String;

    .line 34
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->propertyname:Ljava/lang/String;

    return-void
.end method

.method private getVersion()Lorg/apache/tools/ant/util/DeweyDecimal;
    .registers 8

    .line 104
    new-instance v0, Lorg/apache/tools/ant/Project;

    invoke-direct {v0}, Lorg/apache/tools/ant/Project;-><init>()V

    .line 105
    invoke-virtual {v0}, Lorg/apache/tools/ant/Project;->init()V

    .line 106
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ant.version"

    .line 108
    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_1a
    if-ge v3, v2, :cond_3d

    aget-char v5, v0, v3

    .line 109
    invoke-static {v5}, Ljava/lang/Character;->isDigit(C)Z

    move-result v6

    if-eqz v6, :cond_28

    .line 110
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    :cond_28
    const/16 v6, 0x2e

    if-ne v5, v6, :cond_31

    if-eqz v4, :cond_31

    .line 114
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 116
    :cond_31
    invoke-static {v5}, Ljava/lang/Character;->isLetter(C)Z

    move-result v5

    if-eqz v5, :cond_3a

    if-eqz v4, :cond_3a

    goto :goto_3d

    :cond_3a
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    .line 120
    :cond_3d
    :goto_3d
    new-instance v0, Lorg/apache/tools/ant/util/DeweyDecimal;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/util/DeweyDecimal;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private validate()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->atLeast:Ljava/lang/String;

    if-eqz v0, :cond_11

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->exactly:Ljava/lang/String;

    if-nez v1, :cond_9

    goto :goto_11

    .line 77
    :cond_9
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Only one of atleast or exactly may be set."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_11
    :goto_11
    if-nez v0, :cond_20

    .line 79
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->exactly:Ljava/lang/String;

    if-eqz v1, :cond_18

    goto :goto_20

    .line 80
    :cond_18
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "One of atleast or exactly must be set."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_20
    :goto_20
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_3a

    .line 85
    :try_start_24
    new-instance v0, Lorg/apache/tools/ant/util/DeweyDecimal;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->atLeast:Ljava/lang/String;

    invoke-direct {v0, v3}, Lorg/apache/tools/ant/util/DeweyDecimal;-><init>(Ljava/lang/String;)V
    :try_end_2b
    .catch Ljava/lang/NumberFormatException; {:try_start_24 .. :try_end_2b} :catch_2c

    goto :goto_41

    .line 87
    :catch_2c
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->atLeast:Ljava/lang/String;

    aput-object v3, v2, v1

    const-string v1, "The \'atleast\' attribute is not a Dewey Decimal eg 1.1.0 : %s"

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 94
    :cond_3a
    :try_start_3a
    new-instance v0, Lorg/apache/tools/ant/util/DeweyDecimal;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->exactly:Ljava/lang/String;

    invoke-direct {v0, v3}, Lorg/apache/tools/ant/util/DeweyDecimal;-><init>(Ljava/lang/String;)V
    :try_end_41
    .catch Ljava/lang/NumberFormatException; {:try_start_3a .. :try_end_41} :catch_42

    :goto_41
    return-void

    .line 96
    :catch_42
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->exactly:Ljava/lang/String;

    aput-object v3, v2, v1

    const-string v1, "The \'exactly\' attribute is not a Dewey Decimal eg 1.1.0 : %s"

    invoke-direct {v0, v1, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method


# virtual methods
.method public eval()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 63
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->validate()V

    .line 64
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->getVersion()Lorg/apache/tools/ant/util/DeweyDecimal;

    move-result-object v0

    .line 65
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->atLeast:Ljava/lang/String;

    if-eqz v1, :cond_17

    .line 66
    new-instance v1, Lorg/apache/tools/ant/util/DeweyDecimal;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->atLeast:Ljava/lang/String;

    invoke-direct {v1, v2}, Lorg/apache/tools/ant/util/DeweyDecimal;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/util/DeweyDecimal;->isGreaterThanOrEqual(Lorg/apache/tools/ant/util/DeweyDecimal;)Z

    move-result v0

    return v0

    .line 68
    :cond_17
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->exactly:Ljava/lang/String;

    if-eqz v1, :cond_27

    .line 69
    new-instance v1, Lorg/apache/tools/ant/util/DeweyDecimal;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->exactly:Ljava/lang/String;

    invoke-direct {v1, v2}, Lorg/apache/tools/ant/util/DeweyDecimal;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/util/DeweyDecimal;->isEqual(Lorg/apache/tools/ant/util/DeweyDecimal;)Z

    move-result v0

    return v0

    :cond_27
    const/4 v0, 0x0

    return v0
.end method

.method public execute()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->propertyname:Ljava/lang/String;

    if-eqz v0, :cond_37

    .line 45
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->atLeast:Ljava/lang/String;

    if-nez v0, :cond_1f

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->exactly:Ljava/lang/String;

    if-eqz v0, :cond_d

    goto :goto_1f

    .line 52
    :cond_d
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->propertyname:Ljava/lang/String;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->getVersion()Lorg/apache/tools/ant/util/DeweyDecimal;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/util/DeweyDecimal;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/ant/Project;->setNewProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_36

    .line 47
    :cond_1f
    :goto_1f
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->eval()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 48
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->propertyname:Ljava/lang/String;

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->getVersion()Lorg/apache/tools/ant/util/DeweyDecimal;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/tools/ant/util/DeweyDecimal;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/ant/Project;->setNewProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_36
    :goto_36
    return-void

    .line 43
    :cond_37
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "\'property\' must be set."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getAtLeast()Ljava/lang/String;
    .registers 2

    .line 128
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->atLeast:Ljava/lang/String;

    return-object v0
.end method

.method public getExactly()Ljava/lang/String;
    .registers 2

    .line 146
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->exactly:Ljava/lang/String;

    return-object v0
.end method

.method public getProperty()Ljava/lang/String;
    .registers 2

    .line 164
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->propertyname:Ljava/lang/String;

    return-object v0
.end method

.method public setAtLeast(Ljava/lang/String;)V
    .registers 2

    .line 138
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->atLeast:Ljava/lang/String;

    return-void
.end method

.method public setExactly(Ljava/lang/String;)V
    .registers 2

    .line 156
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->exactly:Ljava/lang/String;

    return-void
.end method

.method public setProperty(Ljava/lang/String;)V
    .registers 2

    .line 172
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/condition/AntVersion;->propertyname:Ljava/lang/String;

    return-void
.end method
