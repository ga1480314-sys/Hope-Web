###### Class org.eclipse.jgit.api.errors.ConcurrentRefUpdateException (org.eclipse.jgit.api.errors.ConcurrentRefUpdateException)
.class public Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;
.super Lorg/eclipse/jgit/api/errors/GitAPIException;
.source "ConcurrentRefUpdateException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private rc:Lorg/eclipse/jgit/lib/RefUpdate$Result;

.field private ref:Lorg/eclipse/jgit/lib/Ref;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/RefUpdate$Result;)V
    .registers 7

    if-nez p3, :cond_3

    goto :goto_2a

    .line 89
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, ". "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 90
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->refUpdateReturnCodeWas:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p3, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_2a
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;)V

    .line 91
    iput-object p3, p0, Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;->rc:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 92
    iput-object p2, p0, Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;->ref:Lorg/eclipse/jgit/lib/Ref;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/RefUpdate$Result;Ljava/lang/Throwable;)V
    .registers 8

    if-nez p3, :cond_3

    goto :goto_2a

    .line 71
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, ". "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 72
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->refUpdateReturnCodeWas:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p3, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_2a
    invoke-direct {p0, p1, p4}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 73
    iput-object p3, p0, Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;->rc:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    .line 74
    iput-object p2, p0, Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;->ref:Lorg/eclipse/jgit/lib/Ref;

    return-void
.end method


# virtual methods
.method public getRef()Lorg/eclipse/jgit/lib/Ref;
    .registers 2

    .line 102
    iget-object v0, p0, Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;->ref:Lorg/eclipse/jgit/lib/Ref;

    return-object v0
.end method

.method public getResult()Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 2

    .line 113
    iget-object v0, p0, Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;->rc:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object v0
.end method
