###### Class org.eclipse.jgit.hooks.GitHook (org.eclipse.jgit.hooks.GitHook)
.class public abstract Lorg/eclipse/jgit/hooks/GitHook;
.super Ljava/lang/Object;
.source "GitHook.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final errorStream:Ljava/io/OutputStream;

.field private final outputStream:Ljava/io/OutputStream;

.field private final repo:Lorg/eclipse/jgit/lib/Repository;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/OutputStream;)V
    .registers 4

    const/4 v0, 0x0

    .line 65
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/hooks/GitHook;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/OutputStream;Ljava/io/OutputStream;)V

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/OutputStream;Ljava/io/OutputStream;)V
    .registers 4

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput-object p1, p0, Lorg/eclipse/jgit/hooks/GitHook;->repo:Lorg/eclipse/jgit/lib/Repository;

    .line 83
    iput-object p2, p0, Lorg/eclipse/jgit/hooks/GitHook;->outputStream:Ljava/io/OutputStream;

    .line 84
    iput-object p3, p0, Lorg/eclipse/jgit/hooks/GitHook;->errorStream:Ljava/io/OutputStream;

    return-void
.end method


# virtual methods
.method public abstract call()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/AbortedByHookException;
        }
    .end annotation
.end method

.method protected doRun()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/AbortedByHookException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 161
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 162
    new-instance v6, Lorg/eclipse/jgit/util/io/TeeOutputStream;

    .line 163
    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/GitHook;->getErrorStream()Ljava/io/OutputStream;

    move-result-object v1

    .line 162
    invoke-direct {v6, v0, v1}, Lorg/eclipse/jgit/util/io/TeeOutputStream;-><init>(Ljava/io/OutputStream;Ljava/io/OutputStream;)V

    .line 164
    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/GitHook;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v2

    .line 165
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v1

    if-nez v1, :cond_1a

    .line 167
    sget-object v1, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    .line 169
    :cond_1a
    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/GitHook;->getHookName()Ljava/lang/String;

    move-result-object v3

    .line 170
    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/GitHook;->getParameters()[Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/GitHook;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    .line 171
    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/GitHook;->getStdinArgs()Ljava/lang/String;

    move-result-object v7

    .line 169
    invoke-virtual/range {v1 .. v7}, Lorg/eclipse/jgit/util/FS;->runHookIfPresent(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;[Ljava/lang/String;Ljava/io/OutputStream;Ljava/io/OutputStream;Ljava/lang/String;)Lorg/eclipse/jgit/util/ProcessResult;

    move-result-object v1

    .line 172
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/ProcessResult;->isExecutedWithError()Z

    move-result v2

    if-eqz v2, :cond_48

    .line 173
    new-instance v2, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 174
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 173
    invoke-virtual {p0, v2, v1}, Lorg/eclipse/jgit/hooks/GitHook;->handleError(Ljava/lang/String;Lorg/eclipse/jgit/util/ProcessResult;)V

    :cond_48
    return-void
.end method

.method protected getErrorStream()Ljava/io/OutputStream;
    .registers 2

    .line 149
    iget-object v0, p0, Lorg/eclipse/jgit/hooks/GitHook;->errorStream:Ljava/io/OutputStream;

    if-nez v0, :cond_6

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    :cond_6
    return-object v0
.end method

.method public abstract getHookName()Ljava/lang/String;
.end method

.method protected getOutputStream()Ljava/io/OutputStream;
    .registers 2

    .line 139
    iget-object v0, p0, Lorg/eclipse/jgit/hooks/GitHook;->outputStream:Ljava/io/OutputStream;

    if-nez v0, :cond_6

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    :cond_6
    return-object v0
.end method

.method protected getParameters()[Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method

.method protected getRepository()Lorg/eclipse/jgit/lib/Repository;
    .registers 2

    .line 108
    iget-object v0, p0, Lorg/eclipse/jgit/hooks/GitHook;->repo:Lorg/eclipse/jgit/lib/Repository;

    return-object v0
.end method

.method protected getStdinArgs()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method protected handleError(Ljava/lang/String;Lorg/eclipse/jgit/util/ProcessResult;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/AbortedByHookException;
        }
    .end annotation

    .line 194
    new-instance v0, Lorg/eclipse/jgit/api/errors/AbortedByHookException;

    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/GitHook;->getHookName()Ljava/lang/String;

    move-result-object v1

    .line 195
    invoke-virtual {p2}, Lorg/eclipse/jgit/util/ProcessResult;->getExitCode()I

    move-result p2

    .line 194
    invoke-direct {v0, p1, v1, p2}, Lorg/eclipse/jgit/api/errors/AbortedByHookException;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    throw v0
.end method

.method public isNativeHookPresent()Z
    .registers 4

    .line 206
    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/GitHook;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v0

    if-nez v0, :cond_c

    .line 208
    sget-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    .line 210
    :cond_c
    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/GitHook;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/GitHook;->getHookName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/util/FS;->findHook(Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1c

    const/4 v0, 0x1

    return v0

    :cond_1c
    const/4 v0, 0x0

    return v0
.end method
