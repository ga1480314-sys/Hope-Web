###### Class org.eclipse.jgit.hooks.PostCommitHook (org.eclipse.jgit.hooks.PostCommitHook)
.class public Lorg/eclipse/jgit/hooks/PostCommitHook;
.super Lorg/eclipse/jgit/hooks/GitHook;
.source "PostCommitHook.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/hooks/GitHook<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# static fields
.field public static final NAME:Ljava/lang/String; = "post-commit"


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;)V
    .registers 3

    .line 43
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/hooks/GitHook;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/OutputStream;)V

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;Ljava/io/PrintStream;)V
    .registers 4

    .line 61
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/hooks/GitHook;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/OutputStream;Ljava/io/OutputStream;)V

    return-void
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/PostCommitHook;->call()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/Void;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/AbortedByHookException;
        }
    .end annotation

    .line 67
    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/PostCommitHook;->doRun()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public getHookName()Ljava/lang/String;
    .registers 2

    const-string v0, "post-commit"

    return-object v0
.end method

.method protected handleError(Ljava/lang/String;Lorg/eclipse/jgit/util/ProcessResult;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/AbortedByHookException;
        }
    .end annotation

    return-void
.end method
