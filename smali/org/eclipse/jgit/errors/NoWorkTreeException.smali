###### Class org.eclipse.jgit.errors.NoWorkTreeException (org.eclipse.jgit.errors.NoWorkTreeException)
.class public Lorg/eclipse/jgit/errors/NoWorkTreeException;
.super Ljava/lang/IllegalStateException;
.source "NoWorkTreeException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 26
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->bareRepositoryNoWorkdirAndIndex:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    return-void
.end method
