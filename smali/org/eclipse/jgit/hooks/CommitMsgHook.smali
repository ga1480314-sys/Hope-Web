###### Class org.eclipse.jgit.hooks.CommitMsgHook (org.eclipse.jgit.hooks.CommitMsgHook)
.class public Lorg/eclipse/jgit/hooks/CommitMsgHook;
.super Lorg/eclipse/jgit/hooks/GitHook;
.source "CommitMsgHook.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/hooks/GitHook<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# static fields
.field public static final NAME:Ljava/lang/String; = "commit-msg"


# instance fields
.field private commitMessage:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;)V
    .registers 3

    .line 53
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/hooks/GitHook;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/OutputStream;)V

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;Ljava/io/PrintStream;)V
    .registers 4

    .line 71
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/hooks/GitHook;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/OutputStream;Ljava/io/OutputStream;)V

    return-void
.end method

.method private canRun()Z
    .registers 2

    .line 94
    invoke-direct {p0}, Lorg/eclipse/jgit/hooks/CommitMsgHook;->getCommitEditMessageFilePath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lorg/eclipse/jgit/hooks/CommitMsgHook;->commitMessage:Ljava/lang/String;

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method private getCommitEditMessageFilePath()Ljava/lang/String;
    .registers 5

    .line 119
    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/CommitMsgHook;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_c

    const/4 v0, 0x0

    return-object v0

    .line 123
    :cond_c
    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/CommitMsgHook;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    const-string v3, "COMMIT_EDITMSG"

    .line 124
    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 123
    invoke-static {v1, v2}, Lorg/eclipse/jgit/lib/Repository;->stripWorkDir(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/AbortedByHookException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/CommitMsgHook;->call()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/AbortedByHookException;
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lorg/eclipse/jgit/hooks/CommitMsgHook;->commitMessage:Ljava/lang/String;

    if-eqz v0, :cond_23

    .line 80
    invoke-direct {p0}, Lorg/eclipse/jgit/hooks/CommitMsgHook;->canRun()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 81
    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/CommitMsgHook;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/hooks/CommitMsgHook;->commitMessage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->writeCommitEditMsg(Ljava/lang/String;)V

    .line 82
    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/CommitMsgHook;->doRun()V

    .line 83
    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/CommitMsgHook;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->readCommitEditMsg()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/hooks/CommitMsgHook;->commitMessage:Ljava/lang/String;

    .line 85
    :cond_20
    iget-object v0, p0, Lorg/eclipse/jgit/hooks/CommitMsgHook;->commitMessage:Ljava/lang/String;

    return-object v0

    .line 78
    :cond_23
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public getHookName()Ljava/lang/String;
    .registers 2

    const-string v0, "commit-msg"

    return-object v0
.end method

.method protected getParameters()[Ljava/lang/String;
    .registers 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 111
    invoke-direct {p0}, Lorg/eclipse/jgit/hooks/CommitMsgHook;->getCommitEditMessageFilePath()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    return-object v0
.end method

.method public setCommitMessage(Ljava/lang/String;)Lorg/eclipse/jgit/hooks/CommitMsgHook;
    .registers 2

    .line 136
    iput-object p1, p0, Lorg/eclipse/jgit/hooks/CommitMsgHook;->commitMessage:Ljava/lang/String;

    return-object p0
.end method
