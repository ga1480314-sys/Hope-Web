###### Class org.apache.tools.ant.taskdefs.ExecuteJava (org.apache.tools.ant.taskdefs.ExecuteJava)
.class public Lorg/apache/tools/ant/taskdefs/ExecuteJava;
.super Ljava/lang/Object;
.source "ExecuteJava.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Lorg/apache/tools/ant/util/TimeoutObserver;


# instance fields
.field private volatile caught:Ljava/lang/Throwable;

.field private classpath:Lorg/apache/tools/ant/types/Path;

.field private done:Z

.field private javaCommand:Lorg/apache/tools/ant/types/Commandline;

.field private main:Ljava/lang/reflect/Method;

.field private perm:Lorg/apache/tools/ant/types/Permissions;

.field private sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

.field private thread:Ljava/lang/Thread;

.field private volatile timedOut:Z

.field private timeout:Ljava/lang/Long;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->javaCommand:Lorg/apache/tools/ant/types/Commandline;

    .line 49
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->classpath:Lorg/apache/tools/ant/types/Path;

    .line 50
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    .line 51
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->perm:Lorg/apache/tools/ant/types/Permissions;

    .line 52
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->main:Ljava/lang/reflect/Method;

    .line 53
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->timeout:Ljava/lang/Long;

    .line 54
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->caught:Ljava/lang/Throwable;

    const/4 v1, 0x0

    .line 55
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->timedOut:Z

    .line 56
    iput-boolean v1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->done:Z

    .line 57
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->thread:Ljava/lang/Thread;

    return-void
.end method

.method public static setupCommandLineForVMS(Lorg/apache/tools/ant/taskdefs/Execute;[Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x1

    .line 317
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Execute;->setVMLauncher(Z)V

    .line 320
    :try_start_4
    array-length v1, p1

    sub-int/2addr v1, v0

    new-array v1, v1, [Ljava/lang/String;

    .line 321
    array-length v2, p1

    sub-int/2addr v2, v0

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 322
    invoke-static {v1}, Lorg/apache/tools/ant/util/JavaEnvUtils;->createVmsJavaOptionFile([Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 327
    invoke-virtual {v1}, Ljava/io/File;->deleteOnExit()V

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    .line 328
    aget-object p1, p1, v3

    aput-object p1, v2, v3

    const-string p1, "-V"

    aput-object p1, v2, v0

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x2

    aput-object p1, v2, v0

    .line 329
    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/taskdefs/Execute;->setCommandline([Ljava/lang/String;)V
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_2a} :catch_2b

    return-void

    .line 331
    :catch_2b
    new-instance p0, Lorg/apache/tools/ant/BuildException;

    const-string p1, "Failed to create a temporary file for \"-V\" switch"

    invoke-direct {p0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public execute(Lorg/apache/tools/ant/Project;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 119
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->javaCommand:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Commandline;->getExecutable()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 123
    :try_start_7
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    if-eqz v2, :cond_e

    .line 124
    invoke-virtual {v2}, Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;->setSystem()V
    :try_end_e
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_7 .. :try_end_e} :catch_103
    .catch Ljava/lang/ThreadDeath; {:try_start_7 .. :try_end_e} :catch_101
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_e} :catch_ff
    .catchall {:try_start_7 .. :try_end_e} :catchall_f8

    :cond_e
    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 128
    :try_start_10
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v4, :cond_1a

    .line 129
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    move-object v5, v1

    goto :goto_3b

    .line 131
    :cond_1a
    invoke-virtual {p1, v4}, Lorg/apache/tools/ant/Project;->createClassLoader(Lorg/apache/tools/ant/types/Path;)Lorg/apache/tools/ant/AntClassLoader;

    move-result-object v4
    :try_end_1e
    .catch Ljava/lang/ClassNotFoundException; {:try_start_10 .. :try_end_1e} :catch_ec
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_10 .. :try_end_1e} :catch_103
    .catch Ljava/lang/ThreadDeath; {:try_start_10 .. :try_end_1e} :catch_101
    .catch Ljava/lang/SecurityException; {:try_start_10 .. :try_end_1e} :catch_ff
    .catchall {:try_start_10 .. :try_end_1e} :catchall_f8

    .line 132
    :try_start_1e
    invoke-virtual {p1}, Lorg/apache/tools/ant/Project;->getCoreLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/apache/tools/ant/AntClassLoader;->setParent(Ljava/lang/ClassLoader;)V

    .line 133
    invoke-virtual {v4, v2}, Lorg/apache/tools/ant/AntClassLoader;->setParentFirst(Z)V

    .line 134
    invoke-virtual {v4}, Lorg/apache/tools/ant/AntClassLoader;->addJavaLibraries()V

    .line 135
    invoke-virtual {v4, v3}, Lorg/apache/tools/ant/AntClassLoader;->setIsolated(Z)V

    .line 136
    invoke-virtual {v4}, Lorg/apache/tools/ant/AntClassLoader;->setThreadContextLoader()V

    .line 137
    invoke-virtual {v4, v0}, Lorg/apache/tools/ant/AntClassLoader;->forceLoadClass(Ljava/lang/String;)Ljava/lang/Class;

    .line 138
    invoke-static {v0, v3, v4}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v5
    :try_end_38
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1e .. :try_end_38} :catch_eb
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_1e .. :try_end_38} :catch_e8
    .catch Ljava/lang/ThreadDeath; {:try_start_1e .. :try_end_38} :catch_e6
    .catch Ljava/lang/SecurityException; {:try_start_1e .. :try_end_38} :catch_e4
    .catchall {:try_start_1e .. :try_end_38} :catchall_e1

    move-object v9, v5

    move-object v5, v4

    move-object v4, v9

    :goto_3b
    :try_start_3b
    const-string v6, "main"

    new-array v7, v3, [Ljava/lang/Class;

    .line 145
    const-class v8, [Ljava/lang/String;

    aput-object v8, v7, v2

    invoke-virtual {v4, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    iput-object v4, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->main:Ljava/lang/reflect/Method;

    if-eqz v4, :cond_cb

    .line 150
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v4

    and-int/lit8 v4, v4, 0x8

    if-eqz v4, :cond_bf

    .line 154
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->timeout:Ljava/lang/Long;

    if-nez v0, :cond_5b

    .line 155
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->run()V

    goto :goto_a5

    .line 157
    :cond_5b
    new-instance v0, Ljava/lang/Thread;

    const-string v2, "ExecuteJava"

    invoke-direct {v0, p0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->thread:Ljava/lang/Thread;

    .line 159
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/Project;->getThreadTask(Ljava/lang/Thread;)Lorg/apache/tools/ant/Task;

    move-result-object v0

    .line 161
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->thread:Ljava/lang/Thread;

    invoke-virtual {p1, v2, v0}, Lorg/apache/tools/ant/Project;->registerThreadTask(Ljava/lang/Thread;Lorg/apache/tools/ant/Task;)V

    .line 166
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->thread:Ljava/lang/Thread;

    invoke-virtual {v0, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 167
    new-instance v0, Lorg/apache/tools/ant/util/Watchdog;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->timeout:Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-direct {v0, v6, v7}, Lorg/apache/tools/ant/util/Watchdog;-><init>(J)V

    .line 168
    invoke-virtual {v0, p0}, Lorg/apache/tools/ant/util/Watchdog;->addTimeoutObserver(Lorg/apache/tools/ant/util/TimeoutObserver;)V

    .line 169
    monitor-enter p0
    :try_end_85
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_3b .. :try_end_85} :catch_de
    .catch Ljava/lang/ThreadDeath; {:try_start_3b .. :try_end_85} :catch_dc
    .catch Ljava/lang/SecurityException; {:try_start_3b .. :try_end_85} :catch_da
    .catchall {:try_start_3b .. :try_end_85} :catchall_d7

    .line 170
    :try_start_85
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->thread:Ljava/lang/Thread;

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 171
    invoke-virtual {v0}, Lorg/apache/tools/ant/util/Watchdog;->start()V
    :try_end_8d
    .catchall {:try_start_85 .. :try_end_8d} :catchall_bc

    .line 173
    :goto_8d
    :try_start_8d
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->done:Z

    if-nez v2, :cond_95

    .line 174
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_94
    .catch Ljava/lang/InterruptedException; {:try_start_8d .. :try_end_94} :catch_95
    .catchall {:try_start_8d .. :try_end_94} :catchall_bc

    goto :goto_8d

    .line 179
    :catch_95
    :cond_95
    :try_start_95
    iget-boolean v2, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->timedOut:Z

    if-eqz v2, :cond_9f

    const-string v0, "Timeout: sub-process interrupted"

    .line 180
    invoke-virtual {p1, v0, v3}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    goto :goto_a4

    .line 183
    :cond_9f
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->thread:Ljava/lang/Thread;

    .line 184
    invoke-virtual {v0}, Lorg/apache/tools/ant/util/Watchdog;->stop()V

    .line 186
    :goto_a4
    monitor-exit p0
    :try_end_a5
    .catchall {:try_start_95 .. :try_end_a5} :catchall_bc

    .line 188
    :goto_a5
    :try_start_a5
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->caught:Ljava/lang/Throwable;
    :try_end_a7
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_a5 .. :try_end_a7} :catch_de
    .catch Ljava/lang/ThreadDeath; {:try_start_a5 .. :try_end_a7} :catch_dc
    .catch Ljava/lang/SecurityException; {:try_start_a5 .. :try_end_a7} :catch_da
    .catchall {:try_start_a5 .. :try_end_a7} :catchall_d7

    if-nez p1, :cond_b9

    if-eqz v5, :cond_b1

    .line 197
    invoke-virtual {v5}, Lorg/apache/tools/ant/AntClassLoader;->resetThreadContextLoader()V

    .line 198
    invoke-virtual {v5}, Lorg/apache/tools/ant/AntClassLoader;->cleanup()V

    .line 201
    :cond_b1
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    if-eqz p1, :cond_b8

    .line 202
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;->restoreSystem()V

    :cond_b8
    return-void

    .line 189
    :cond_b9
    :try_start_b9
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->caught:Ljava/lang/Throwable;

    throw p1
    :try_end_bc
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_b9 .. :try_end_bc} :catch_de
    .catch Ljava/lang/ThreadDeath; {:try_start_b9 .. :try_end_bc} :catch_dc
    .catch Ljava/lang/SecurityException; {:try_start_b9 .. :try_end_bc} :catch_da
    .catchall {:try_start_b9 .. :try_end_bc} :catchall_d7

    :catchall_bc
    move-exception p1

    .line 186
    :try_start_bd
    monitor-exit p0
    :try_end_be
    .catchall {:try_start_bd .. :try_end_be} :catchall_bc

    :try_start_be
    throw p1

    .line 151
    :cond_bf
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v1, "main() method in %s is not declared static"

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    invoke-direct {p1, v1, v3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    .line 147
    :cond_cb
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Could not find main() method in %s"

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    invoke-direct {p1, v1, v3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1
    :try_end_d7
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_be .. :try_end_d7} :catch_de
    .catch Ljava/lang/ThreadDeath; {:try_start_be .. :try_end_d7} :catch_dc
    .catch Ljava/lang/SecurityException; {:try_start_be .. :try_end_d7} :catch_da
    .catchall {:try_start_be .. :try_end_d7} :catchall_d7

    :catchall_d7
    move-exception p1

    move-object v1, v5

    goto :goto_f9

    :catch_da
    move-exception p1

    goto :goto_df

    :catch_dc
    move-exception p1

    goto :goto_df

    :catch_de
    move-exception p1

    :goto_df
    move-object v1, v5

    goto :goto_104

    :catchall_e1
    move-exception p1

    move-object v1, v4

    goto :goto_f9

    :catch_e4
    move-exception p1

    goto :goto_e9

    :catch_e6
    move-exception p1

    goto :goto_e9

    :catch_e8
    move-exception p1

    :goto_e9
    move-object v1, v4

    goto :goto_104

    :catch_eb
    move-object v1, v4

    .line 141
    :catch_ec
    :try_start_ec
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v4, "Could not find %s. Make sure you have it in your classpath"

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    invoke-direct {p1, v4, v3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1
    :try_end_f8
    .catch Lorg/apache/tools/ant/BuildException; {:try_start_ec .. :try_end_f8} :catch_103
    .catch Ljava/lang/ThreadDeath; {:try_start_ec .. :try_end_f8} :catch_101
    .catch Ljava/lang/SecurityException; {:try_start_ec .. :try_end_f8} :catch_ff
    .catchall {:try_start_ec .. :try_end_f8} :catchall_f8

    :catchall_f8
    move-exception p1

    .line 194
    :goto_f9
    :try_start_f9
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :catch_ff
    move-exception p1

    goto :goto_104

    :catch_101
    move-exception p1

    goto :goto_104

    :catch_103
    move-exception p1

    .line 192
    :goto_104
    throw p1
    :try_end_105
    .catchall {:try_start_f9 .. :try_end_105} :catchall_105

    :catchall_105
    move-exception p1

    if-eqz v1, :cond_10e

    .line 197
    invoke-virtual {v1}, Lorg/apache/tools/ant/AntClassLoader;->resetThreadContextLoader()V

    .line 198
    invoke-virtual {v1}, Lorg/apache/tools/ant/AntClassLoader;->cleanup()V

    .line 201
    :cond_10e
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    if-eqz v0, :cond_115

    .line 202
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;->restoreSystem()V

    .line 204
    :cond_115
    throw p1
.end method

.method public fork(Lorg/apache/tools/ant/ProjectComponent;)I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 273
    new-instance v0, Lorg/apache/tools/ant/types/CommandlineJava;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/CommandlineJava;-><init>()V

    .line 274
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->javaCommand:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Commandline;->getExecutable()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/CommandlineJava;->setClassname(Ljava/lang/String;)V

    .line 275
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->javaCommand:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Commandline;->getArguments()[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_16
    if-ge v3, v2, :cond_24

    aget-object v4, v1, v3

    .line 276
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/CommandlineJava;->createArgument()Lorg/apache/tools/ant/types/Commandline$Argument;

    move-result-object v5

    invoke-virtual {v5, v4}, Lorg/apache/tools/ant/types/Commandline$Argument;->setValue(Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    .line 278
    :cond_24
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->classpath:Lorg/apache/tools/ant/types/Path;

    if-eqz v1, :cond_35

    .line 279
    invoke-virtual {p1}, Lorg/apache/tools/ant/ProjectComponent;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/CommandlineJava;->createClasspath(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/types/Path;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->classpath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/Path;->append(Lorg/apache/tools/ant/types/Path;)V

    .line 281
    :cond_35
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    if-eqz v1, :cond_3c

    .line 282
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/CommandlineJava;->addSysproperties(Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;)V

    .line 284
    :cond_3c
    new-instance v1, Lorg/apache/tools/ant/taskdefs/Redirector;

    invoke-direct {v1, p1}, Lorg/apache/tools/ant/taskdefs/Redirector;-><init>(Lorg/apache/tools/ant/ProjectComponent;)V

    .line 285
    new-instance v2, Lorg/apache/tools/ant/taskdefs/Execute;

    .line 286
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Redirector;->createHandler()Lorg/apache/tools/ant/taskdefs/ExecuteStreamHandler;

    move-result-object v3

    .line 287
    iget-object v4, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->timeout:Ljava/lang/Long;

    if-nez v4, :cond_4d

    const/4 v4, 0x0

    goto :goto_58

    .line 289
    :cond_4d
    new-instance v4, Lorg/apache/tools/ant/taskdefs/ExecuteWatchdog;

    iget-object v5, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->timeout:Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-direct {v4, v5, v6}, Lorg/apache/tools/ant/taskdefs/ExecuteWatchdog;-><init>(J)V

    :goto_58
    invoke-direct {v2, v3, v4}, Lorg/apache/tools/ant/taskdefs/Execute;-><init>(Lorg/apache/tools/ant/taskdefs/ExecuteStreamHandler;Lorg/apache/tools/ant/taskdefs/ExecuteWatchdog;)V

    .line 290
    invoke-virtual {p1}, Lorg/apache/tools/ant/ProjectComponent;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {v2, p1}, Lorg/apache/tools/ant/taskdefs/Execute;->setAntRun(Lorg/apache/tools/ant/Project;)V

    const-string p1, "openvms"

    .line 291
    invoke-static {p1}, Lorg/apache/tools/ant/taskdefs/condition/Os;->isFamily(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_72

    .line 292
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/CommandlineJava;->getCommandline()[Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->setupCommandLineForVMS(Lorg/apache/tools/ant/taskdefs/Execute;[Ljava/lang/String;)V

    goto :goto_79

    .line 294
    :cond_72
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/CommandlineJava;->getCommandline()[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lorg/apache/tools/ant/taskdefs/Execute;->setCommandline([Ljava/lang/String;)V

    .line 297
    :goto_79
    :try_start_79
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Execute;->execute()I

    move-result p1

    .line 298
    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Redirector;->complete()V
    :try_end_80
    .catch Ljava/io/IOException; {:try_start_79 .. :try_end_80} :catch_89
    .catchall {:try_start_79 .. :try_end_80} :catchall_87

    .line 303
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Execute;->killedProcess()Z

    move-result v0

    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->timedOut:Z

    return p1

    :catchall_87
    move-exception p1

    goto :goto_90

    :catch_89
    move-exception p1

    .line 301
    :try_start_8a
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v0
    :try_end_90
    .catchall {:try_start_8a .. :try_end_90} :catchall_87

    .line 303
    :goto_90
    invoke-virtual {v2}, Lorg/apache/tools/ant/taskdefs/Execute;->killedProcess()Z

    move-result v0

    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->timedOut:Z

    .line 304
    throw p1
.end method

.method public declared-synchronized killedProcess()Z
    .registers 2

    monitor-enter p0

    .line 260
    :try_start_1
    iget-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->timedOut:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public run()V
    .registers 6

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 213
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->javaCommand:Lorg/apache/tools/ant/types/Commandline;

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Commandline;->getArguments()[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 216
    :try_start_c
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->perm:Lorg/apache/tools/ant/types/Permissions;

    if-eqz v2, :cond_14

    .line 217
    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Permissions;->setSecurityManager()V

    move v3, v0

    .line 220
    :cond_14
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->main:Ljava/lang/reflect/Method;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1a
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_c .. :try_end_1a} :catch_45
    .catchall {:try_start_c .. :try_end_1a} :catchall_2e

    .line 229
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->perm:Lorg/apache/tools/ant/types/Permissions;

    if-eqz v1, :cond_23

    if-eqz v3, :cond_23

    .line 230
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Permissions;->restoreSecurityManager()V

    .line 232
    :cond_23
    monitor-enter p0

    .line 233
    :try_start_24
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->done:Z

    .line 234
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 235
    monitor-exit p0

    goto :goto_60

    :catchall_2b
    move-exception v0

    monitor-exit p0
    :try_end_2d
    .catchall {:try_start_24 .. :try_end_2d} :catchall_2b

    throw v0

    :catchall_2e
    move-exception v1

    .line 227
    :try_start_2f
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->caught:Ljava/lang/Throwable;
    :try_end_31
    .catchall {:try_start_2f .. :try_end_31} :catchall_64

    .line 229
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->perm:Lorg/apache/tools/ant/types/Permissions;

    if-eqz v1, :cond_3a

    if-eqz v3, :cond_3a

    .line 230
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Permissions;->restoreSecurityManager()V

    .line 232
    :cond_3a
    monitor-enter p0

    .line 233
    :try_start_3b
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->done:Z

    .line 234
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 235
    monitor-exit p0

    goto :goto_60

    :catchall_42
    move-exception v0

    monitor-exit p0
    :try_end_44
    .catchall {:try_start_3b .. :try_end_44} :catchall_42

    throw v0

    :catch_45
    move-exception v1

    .line 222
    :try_start_46
    invoke-virtual {v1}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object v1

    .line 223
    instance-of v2, v1, Ljava/lang/InterruptedException;

    if-nez v2, :cond_50

    .line 224
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->caught:Ljava/lang/Throwable;
    :try_end_50
    .catchall {:try_start_46 .. :try_end_50} :catchall_64

    .line 229
    :cond_50
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->perm:Lorg/apache/tools/ant/types/Permissions;

    if-eqz v1, :cond_59

    if-eqz v3, :cond_59

    .line 230
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Permissions;->restoreSecurityManager()V

    .line 232
    :cond_59
    monitor-enter p0

    .line 233
    :try_start_5a
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->done:Z

    .line 234
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 235
    monitor-exit p0

    :goto_60
    return-void

    :catchall_61
    move-exception v0

    monitor-exit p0
    :try_end_63
    .catchall {:try_start_5a .. :try_end_63} :catchall_61

    throw v0

    :catchall_64
    move-exception v1

    .line 229
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->perm:Lorg/apache/tools/ant/types/Permissions;

    if-eqz v2, :cond_6e

    if-eqz v3, :cond_6e

    .line 230
    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Permissions;->restoreSecurityManager()V

    .line 232
    :cond_6e
    monitor-enter p0

    .line 233
    :try_start_6f
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->done:Z

    .line 234
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 235
    monitor-exit p0
    :try_end_75
    .catchall {:try_start_6f .. :try_end_75} :catchall_76

    .line 236
    throw v1

    :catchall_76
    move-exception v0

    .line 235
    :try_start_77
    monitor-exit p0
    :try_end_78
    .catchall {:try_start_77 .. :try_end_78} :catchall_76

    throw v0
.end method

.method public setClasspath(Lorg/apache/tools/ant/types/Path;)V
    .registers 2

    .line 73
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->classpath:Lorg/apache/tools/ant/types/Path;

    return-void
.end method

.method public setJavaCommand(Lorg/apache/tools/ant/types/Commandline;)V
    .registers 2

    .line 64
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->javaCommand:Lorg/apache/tools/ant/types/Commandline;

    return-void
.end method

.method public setOutput(Ljava/io/PrintStream;)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public setPermissions(Lorg/apache/tools/ant/types/Permissions;)V
    .registers 2

    .line 90
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->perm:Lorg/apache/tools/ant/types/Permissions;

    return-void
.end method

.method public setSystemProperties(Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;)V
    .registers 2

    .line 81
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->sysProperties:Lorg/apache/tools/ant/types/CommandlineJava$SysProperties;

    return-void
.end method

.method public setTimeout(Ljava/lang/Long;)V
    .registers 2

    .line 110
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->timeout:Ljava/lang/Long;

    return-void
.end method

.method public declared-synchronized timeoutOccured(Lorg/apache/tools/ant/util/Watchdog;)V
    .registers 3

    monitor-enter p0

    .line 246
    :try_start_1
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->thread:Ljava/lang/Thread;

    const/4 v0, 0x1

    if-eqz p1, :cond_d

    .line 247
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->timedOut:Z

    .line 248
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->thread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    .line 250
    :cond_d
    iput-boolean v0, p0, Lorg/apache/tools/ant/taskdefs/ExecuteJava;->done:Z

    .line 251
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_14

    .line 252
    monitor-exit p0

    return-void

    :catchall_14
    move-exception p1

    monitor-exit p0

    throw p1
.end method
