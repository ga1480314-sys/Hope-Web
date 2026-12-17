###### Class org.eclipse.jgit.api.errors.JGitInternalException (org.eclipse.jgit.api.errors.JGitInternalException)
.class public Lorg/eclipse/jgit/api/errors/JGitInternalException;
.super Ljava/lang/RuntimeException;
.source "JGitInternalException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 71
    invoke-direct {p0, p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
