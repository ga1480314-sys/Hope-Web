###### Class org.eclipse.jgit.api.errors.UnsupportedSigningFormatException (org.eclipse.jgit.api.errors.UnsupportedSigningFormatException)
.class public Lorg/eclipse/jgit/api/errors/UnsupportedSigningFormatException;
.super Lorg/eclipse/jgit/api/errors/GitAPIException;
.source "UnsupportedSigningFormatException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 57
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/api/errors/GitAPIException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
