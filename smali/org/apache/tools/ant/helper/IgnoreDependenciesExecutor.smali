###### Class org.apache.tools.ant.helper.IgnoreDependenciesExecutor (org.apache.tools.ant.helper.IgnoreDependenciesExecutor)
.class public Lorg/apache/tools/ant/helper/IgnoreDependenciesExecutor;
.super Ljava/lang/Object;
.source "IgnoreDependenciesExecutor.java"

# interfaces
.implements Lorg/apache/tools/ant/Executor;


# static fields
.field private static final SUB_EXECUTOR:Lorg/apache/tools/ant/helper/SingleCheckExecutor;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 38
    new-instance v0, Lorg/apache/tools/ant/helper/SingleCheckExecutor;

    invoke-direct {v0}, Lorg/apache/tools/ant/helper/SingleCheckExecutor;-><init>()V

    sput-object v0, Lorg/apache/tools/ant/helper/IgnoreDependenciesExecutor;->SUB_EXECUTOR:Lorg/apache/tools/ant/helper/SingleCheckExecutor;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public executeTargets(Lorg/apache/tools/ant/Project;[Ljava/lang/String;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 43
    invoke-virtual {p1}, Lorg/apache/tools/ant/Project;->getTargets()Ljava/util/Hashtable;

    move-result-object v0

    .line 45
    array-length v1, p2

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_7
    if-ge v3, v1, :cond_3b

    aget-object v4, p2, v3

    .line 47
    :try_start_b
    invoke-virtual {v0, v4}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/apache/tools/ant/Target;

    if-eqz v5, :cond_17

    .line 51
    invoke-virtual {v5}, Lorg/apache/tools/ant/Target;->performTasks()V

    goto :goto_37

    .line 49
    :cond_17
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unknown target "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_30
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_b .. :try_end_30} :catch_30

    :catch_30
    move-exception v2

    .line 53
    invoke-virtual {p1}, Lorg/apache/tools/ant/Project;->isKeepGoingMode()Z

    move-result v4

    if-eqz v4, :cond_3a

    :goto_37
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 56
    :cond_3a
    throw v2

    :cond_3b
    if-nez v2, :cond_3e

    return-void

    .line 61
    :cond_3e
    throw v2
.end method

.method public getSubProjectExecutor()Lorg/apache/tools/ant/Executor;
    .registers 2

    .line 67
    sget-object v0, Lorg/apache/tools/ant/helper/IgnoreDependenciesExecutor;->SUB_EXECUTOR:Lorg/apache/tools/ant/helper/SingleCheckExecutor;

    return-object v0
.end method
