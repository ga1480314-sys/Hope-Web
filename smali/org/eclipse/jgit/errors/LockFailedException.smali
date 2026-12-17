###### Class org.eclipse.jgit.errors.LockFailedException (org.eclipse.jgit.errors.LockFailedException)
.class public Lorg/eclipse/jgit/errors/LockFailedException;
.super Ljava/io/IOException;
.source "LockFailedException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private file:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .registers 5

    .line 63
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->cannotLock:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/errors/LockFailedException;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Ljava/lang/String;)V
    .registers 3

    .line 52
    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 53
    iput-object p1, p0, Lorg/eclipse/jgit/errors/LockFailedException;->file:Ljava/io/File;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .line 39
    invoke-direct {p0, p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 40
    iput-object p1, p0, Lorg/eclipse/jgit/errors/LockFailedException;->file:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public getFile()Ljava/io/File;
    .registers 2

    .line 72
    iget-object v0, p0, Lorg/eclipse/jgit/errors/LockFailedException;->file:Ljava/io/File;

    return-object v0
.end method
