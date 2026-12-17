###### Class org.eclipse.jgit.hooks.Hooks (org.eclipse.jgit.hooks.Hooks)
.class public Lorg/eclipse/jgit/hooks/Hooks;
.super Ljava/lang/Object;
.source "Hooks.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static commitMsg(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;)Lorg/eclipse/jgit/hooks/CommitMsgHook;
    .registers 3

    .line 103
    new-instance v0, Lorg/eclipse/jgit/hooks/CommitMsgHook;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/hooks/CommitMsgHook;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;)V

    return-object v0
.end method

.method public static commitMsg(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;Ljava/io/PrintStream;)Lorg/eclipse/jgit/hooks/CommitMsgHook;
    .registers 4

    .line 120
    new-instance v0, Lorg/eclipse/jgit/hooks/CommitMsgHook;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/hooks/CommitMsgHook;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;Ljava/io/PrintStream;)V

    return-object v0
.end method

.method public static postCommit(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;)Lorg/eclipse/jgit/hooks/PostCommitHook;
    .registers 3

    .line 71
    new-instance v0, Lorg/eclipse/jgit/hooks/PostCommitHook;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/hooks/PostCommitHook;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;)V

    return-object v0
.end method

.method public static postCommit(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;Ljava/io/PrintStream;)Lorg/eclipse/jgit/hooks/PostCommitHook;
    .registers 4

    .line 88
    new-instance v0, Lorg/eclipse/jgit/hooks/PostCommitHook;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/hooks/PostCommitHook;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;Ljava/io/PrintStream;)V

    return-object v0
.end method

.method public static preCommit(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;)Lorg/eclipse/jgit/hooks/PreCommitHook;
    .registers 3

    .line 38
    new-instance v0, Lorg/eclipse/jgit/hooks/PreCommitHook;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/hooks/PreCommitHook;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;)V

    return-object v0
.end method

.method public static preCommit(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;Ljava/io/PrintStream;)Lorg/eclipse/jgit/hooks/PreCommitHook;
    .registers 4

    .line 55
    new-instance v0, Lorg/eclipse/jgit/hooks/PreCommitHook;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/hooks/PreCommitHook;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;Ljava/io/PrintStream;)V

    return-object v0
.end method

.method public static prePush(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;)Lorg/eclipse/jgit/hooks/PrePushHook;
    .registers 6

    .line 135
    invoke-static {}, Lorg/eclipse/jgit/util/LfsFactory;->getInstance()Lorg/eclipse/jgit/util/LfsFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/LfsFactory;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 136
    invoke-static {}, Lorg/eclipse/jgit/util/LfsFactory;->getInstance()Lorg/eclipse/jgit/util/LfsFactory;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lorg/eclipse/jgit/util/LfsFactory;->getPrePushHook(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;)Lorg/eclipse/jgit/hooks/PrePushHook;

    move-result-object v0

    if-eqz v0, :cond_32

    .line 139
    invoke-virtual {v0}, Lorg/eclipse/jgit/hooks/PrePushHook;->isNativeHookPresent()Z

    move-result v1

    if-eqz v1, :cond_31

    if-nez p1, :cond_1e

    .line 142
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    .line 145
    :cond_1e
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->lfsHookConflict:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 144
    invoke-virtual {p1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_31
    return-object v0

    .line 150
    :cond_32
    new-instance v0, Lorg/eclipse/jgit/hooks/PrePushHook;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/hooks/PrePushHook;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;)V

    return-object v0
.end method

.method public static prePush(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;Ljava/io/PrintStream;)Lorg/eclipse/jgit/hooks/PrePushHook;
    .registers 6

    .line 167
    invoke-static {}, Lorg/eclipse/jgit/util/LfsFactory;->getInstance()Lorg/eclipse/jgit/util/LfsFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/LfsFactory;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 168
    invoke-static {}, Lorg/eclipse/jgit/util/LfsFactory;->getInstance()Lorg/eclipse/jgit/util/LfsFactory;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lorg/eclipse/jgit/util/LfsFactory;->getPrePushHook(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;Ljava/io/PrintStream;)Lorg/eclipse/jgit/hooks/PrePushHook;

    move-result-object v0

    if-eqz v0, :cond_32

    .line 171
    invoke-virtual {v0}, Lorg/eclipse/jgit/hooks/PrePushHook;->isNativeHookPresent()Z

    move-result p2

    if-eqz p2, :cond_31

    if-nez p1, :cond_1e

    .line 174
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    .line 177
    :cond_1e
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->lfsHookConflict:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    invoke-static {p2, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 176
    invoke-virtual {p1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_31
    return-object v0

    .line 182
    :cond_32
    new-instance v0, Lorg/eclipse/jgit/hooks/PrePushHook;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/hooks/PrePushHook;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;Ljava/io/PrintStream;)V

    return-object v0
.end method
