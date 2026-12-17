###### Class org.eclipse.jgit.api.ReflogCommand (org.eclipse.jgit.api.ReflogCommand)
.class public Lorg/eclipse/jgit/api/ReflogCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "ReflogCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Ljava/util/Collection<",
        "Lorg/eclipse/jgit/lib/ReflogEntry;",
        ">;>;"
    }
.end annotation


# instance fields
.field private ref:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 43
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    const-string p1, "HEAD"

    .line 34
    iput-object p1, p0, Lorg/eclipse/jgit/api/ReflogCommand;->ref:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ReflogCommand;->call()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/Collection;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/ReflogEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/InvalidRefNameException;
        }
    .end annotation

    .line 68
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ReflogCommand;->checkCallable()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 71
    :try_start_5
    iget-object v2, p0, Lorg/eclipse/jgit/api/ReflogCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    iget-object v3, p0, Lorg/eclipse/jgit/api/ReflogCommand;->ref:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/Repository;->getReflogReader(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ReflogReader;

    move-result-object v2

    if-eqz v2, :cond_14

    .line 75
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/ReflogReader;->getReverseEntries()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 73
    :cond_14
    new-instance v2, Lorg/eclipse/jgit/api/errors/RefNotFoundException;

    .line 74
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->refNotResolved:Ljava/lang/String;

    new-array v4, v1, [Ljava/lang/Object;

    iget-object v5, p0, Lorg/eclipse/jgit/api/ReflogCommand;->ref:Ljava/lang/String;

    aput-object v5, v4, v0

    .line 73
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/api/errors/RefNotFoundException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_2a} :catch_2a

    :catch_2a
    move-exception v2

    .line 77
    new-instance v3, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;

    .line 78
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->cannotRead:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v5, p0, Lorg/eclipse/jgit/api/ReflogCommand;->ref:Ljava/lang/String;

    aput-object v5, v1, v0

    .line 77
    invoke-static {v4, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0, v2}, Lorg/eclipse/jgit/api/errors/InvalidRefNameException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

.method public setRef(Ljava/lang/String;)Lorg/eclipse/jgit/api/ReflogCommand;
    .registers 2

    .line 55
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/ReflogCommand;->checkCallable()V

    .line 56
    iput-object p1, p0, Lorg/eclipse/jgit/api/ReflogCommand;->ref:Ljava/lang/String;

    return-object p0
.end method
