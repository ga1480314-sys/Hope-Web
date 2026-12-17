###### Class org.eclipse.jgit.errors.IndexWriteException (org.eclipse.jgit.errors.IndexWriteException)
.class public Lorg/eclipse/jgit/errors/IndexWriteException;
.super Ljava/io/IOException;
.source "IndexWriteException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 55
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->indexWriteException:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 64
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 74
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 75
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/errors/IndexWriteException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    return-void
.end method
