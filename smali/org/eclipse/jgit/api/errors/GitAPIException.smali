###### Class org.eclipse.jgit.api.errors.GitAPIException (org.eclipse.jgit.api.errors.GitAPIException)
.class public abstract Lorg/eclipse/jgit/api/errors/GitAPIException;
.super Ljava/lang/Exception;
.source "GitAPIException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method protected constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 69
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 57
    invoke-direct {p0, p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
