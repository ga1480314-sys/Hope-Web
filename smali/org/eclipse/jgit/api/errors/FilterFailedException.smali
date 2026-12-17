###### Class org.eclipse.jgit.api.errors.FilterFailedException (org.eclipse.jgit.api.errors.FilterFailedException)
.class public Lorg/eclipse/jgit/api/errors/FilterFailedException;
.super Lorg/eclipse/jgit/api/errors/GitAPIException;
.source "FilterFailedException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private filterCommand:Ljava/lang/String;

.field private path:Ljava/lang/String;

.field private rc:I

.field private stderr:Ljava/lang/String;

.field private stdout:[B


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;)V
    .registers 10

    .line 99
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->filterExecutionFailedRc:Ljava/lang/String;

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const/4 v2, 0x1

    aput-object p3, v1, v2

    const/4 v2, 0x2

    .line 100
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x3

    aput-object p5, v1, v2

    .line 99
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;)V

    .line 101
    iput p1, p0, Lorg/eclipse/jgit/api/errors/FilterFailedException;->rc:I

    .line 102
    iput-object p2, p0, Lorg/eclipse/jgit/api/errors/FilterFailedException;->filterCommand:Ljava/lang/String;

    .line 103
    iput-object p3, p0, Lorg/eclipse/jgit/api/errors/FilterFailedException;->path:Ljava/lang/String;

    .line 104
    iput-object p4, p0, Lorg/eclipse/jgit/api/errors/FilterFailedException;->stdout:[B

    .line 105
    iput-object p5, p0, Lorg/eclipse/jgit/api/errors/FilterFailedException;->stderr:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 75
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->filterExecutionFailed:Ljava/lang/String;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const/4 v2, 0x1

    aput-object p3, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 76
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 77
    iput-object p2, p0, Lorg/eclipse/jgit/api/errors/FilterFailedException;->filterCommand:Ljava/lang/String;

    .line 78
    iput-object p3, p0, Lorg/eclipse/jgit/api/errors/FilterFailedException;->path:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getError()Ljava/lang/String;
    .registers 2

    .line 142
    iget-object v0, p0, Lorg/eclipse/jgit/api/errors/FilterFailedException;->stderr:Ljava/lang/String;

    return-object v0
.end method

.method public getFilterCommand()Ljava/lang/String;
    .registers 2

    .line 114
    iget-object v0, p0, Lorg/eclipse/jgit/api/errors/FilterFailedException;->filterCommand:Ljava/lang/String;

    return-object v0
.end method

.method public getOutput()[B
    .registers 2

    .line 133
    iget-object v0, p0, Lorg/eclipse/jgit/api/errors/FilterFailedException;->stdout:[B

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .registers 2

    .line 123
    iget-object v0, p0, Lorg/eclipse/jgit/api/errors/FilterFailedException;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getReturnCode()I
    .registers 2

    .line 151
    iget v0, p0, Lorg/eclipse/jgit/api/errors/FilterFailedException;->rc:I

    return v0
.end method
