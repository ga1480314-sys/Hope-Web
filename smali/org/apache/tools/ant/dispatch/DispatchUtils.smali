###### Class org.apache.tools.ant.dispatch.DispatchUtils (org.apache.tools.ant.dispatch.DispatchUtils)
.class public Lorg/apache/tools/ant/dispatch/DispatchUtils;
.super Ljava/lang/Object;
.source "DispatchUtils.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final execute(Ljava/lang/Object;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    const-string v0, "() in "

    const-string v1, "No public "

    const-string v2, "get"

    const-string v3, "No public execute() in "

    const-string v4, "execute"

    .line 41
    :try_start_a
    instance-of v5, p0, Lorg/apache/tools/ant/dispatch/Dispatchable;

    const/4 v6, 0x0

    if-eqz v5, :cond_13

    .line 42
    move-object v5, p0

    check-cast v5, Lorg/apache/tools/ant/dispatch/Dispatchable;

    goto :goto_2a

    .line 43
    :cond_13
    instance-of v5, p0, Lorg/apache/tools/ant/UnknownElement;

    if-eqz v5, :cond_29

    .line 44
    move-object v5, p0

    check-cast v5, Lorg/apache/tools/ant/UnknownElement;

    .line 45
    invoke-virtual {v5}, Lorg/apache/tools/ant/UnknownElement;->getRealThing()Ljava/lang/Object;

    move-result-object v5

    .line 46
    instance-of v7, v5, Lorg/apache/tools/ant/dispatch/Dispatchable;

    if-eqz v7, :cond_29

    instance-of v7, v5, Lorg/apache/tools/ant/Task;

    if-eqz v7, :cond_29

    .line 48
    check-cast v5, Lorg/apache/tools/ant/dispatch/Dispatchable;
    :try_end_28
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_a .. :try_end_28} :catch_170
    .catch Ljava/lang/NoSuchMethodException; {:try_start_a .. :try_end_28} :catch_169
    .catch Ljava/lang/IllegalAccessException; {:try_start_a .. :try_end_28} :catch_167

    goto :goto_2a

    :cond_29
    move-object v5, v6

    :goto_2a
    const/4 v7, 0x0

    if-eqz v5, :cond_135

    .line 54
    :try_start_2d
    invoke-interface {v5}, Lorg/apache/tools/ant/dispatch/Dispatchable;->getActionParameterName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_10e

    .line 55
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_10e

    .line 59
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const/4 v8, 0x1

    invoke-virtual {v2, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_57
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2d .. :try_end_57} :catch_116
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_2d .. :try_end_57} :catch_170
    .catch Ljava/lang/IllegalAccessException; {:try_start_2d .. :try_end_57} :catch_167

    .line 60
    :try_start_57
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v8, :cond_72

    .line 61
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 63
    :cond_72
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    new-array v8, v7, [Ljava/lang/Class;

    .line 64
    invoke-virtual {v4, v2, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    if-eqz v4, :cond_14f

    .line 66
    move-object v8, v6

    check-cast v8, [Ljava/lang/Object;

    invoke-virtual {v4, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_85
    .catch Ljava/lang/NoSuchMethodException; {:try_start_57 .. :try_end_85} :catch_10c
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_57 .. :try_end_85} :catch_170
    .catch Ljava/lang/IllegalAccessException; {:try_start_57 .. :try_end_85} :catch_167

    const-string v8, "\' not set or value is empty."

    const-string v9, "Dispatchable Task attribute \'"

    if-eqz v4, :cond_f1

    .line 72
    :try_start_8b
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 73
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_d6

    .line 78
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    new-array v7, v7, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    if-eqz v3, :cond_b7

    .line 84
    move-object v4, v6

    check-cast v4, [Ljava/lang/Object;

    invoke-virtual {v3, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    instance-of v3, p0, Lorg/apache/tools/ant/UnknownElement;

    if-eqz v3, :cond_14f

    .line 86
    move-object v3, p0

    check-cast v3, Lorg/apache/tools/ant/UnknownElement;

    invoke-virtual {v3, v6}, Lorg/apache/tools/ant/UnknownElement;->setRealThing(Ljava/lang/Object;)V

    goto/16 :goto_14f

    .line 80
    :cond_b7
    new-instance v3, Lorg/apache/tools/ant/BuildException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 82
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 74
    :cond_d6
    new-instance v4, Lorg/apache/tools/ant/BuildException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 75
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 68
    :cond_f1
    new-instance v4, Lorg/apache/tools/ant/BuildException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 69
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_10c
    .catch Ljava/lang/NoSuchMethodException; {:try_start_8b .. :try_end_10c} :catch_10c
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_8b .. :try_end_10c} :catch_170
    .catch Ljava/lang/IllegalAccessException; {:try_start_8b .. :try_end_10c} :catch_167

    :catch_10c
    move-object v6, v2

    goto :goto_116

    .line 56
    :cond_10e
    :try_start_10e
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    const-string v3, "Action Parameter Name must not be empty for Dispatchable Task."

    invoke-direct {v2, v3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_116
    .catch Ljava/lang/NoSuchMethodException; {:try_start_10e .. :try_end_116} :catch_116
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_10e .. :try_end_116} :catch_170
    .catch Ljava/lang/IllegalAccessException; {:try_start_10e .. :try_end_116} :catch_167

    .line 90
    :catch_116
    :goto_116
    :try_start_116
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 94
    :cond_135
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-array v1, v7, [Ljava/lang/Class;

    invoke-virtual {v0, v4, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_150

    new-array v1, v7, [Ljava/lang/Object;

    .line 99
    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    instance-of v0, p0, Lorg/apache/tools/ant/UnknownElement;

    if-eqz v0, :cond_14f

    .line 101
    check-cast p0, Lorg/apache/tools/ant/UnknownElement;

    invoke-virtual {p0, v6}, Lorg/apache/tools/ant/UnknownElement;->setRealThing(Ljava/lang/Object;)V

    :cond_14f
    :goto_14f
    return-void

    .line 96
    :cond_150
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 97
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_167
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_116 .. :try_end_167} :catch_170
    .catch Ljava/lang/NoSuchMethodException; {:try_start_116 .. :try_end_167} :catch_169
    .catch Ljava/lang/IllegalAccessException; {:try_start_116 .. :try_end_167} :catch_167

    :catch_167
    move-exception p0

    goto :goto_16a

    :catch_169
    move-exception p0

    .line 112
    :goto_16a
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :catch_170
    move-exception p0

    .line 105
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p0

    .line 106
    instance-of v0, p0, Lorg/apache/tools/ant/BuildException;

    if-eqz v0, :cond_17c

    .line 107
    check-cast p0, Lorg/apache/tools/ant/BuildException;

    throw p0

    .line 109
    :cond_17c
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
