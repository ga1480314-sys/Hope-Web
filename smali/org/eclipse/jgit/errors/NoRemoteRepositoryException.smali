###### Class org.eclipse.jgit.errors.NoRemoteRepositoryException (org.eclipse.jgit.errors.NoRemoteRepositoryException)
.class public Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;
.super Lorg/eclipse/jgit/errors/TransportException;
.source "NoRemoteRepositoryException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V
    .registers 3

    .line 30
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .line 45
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
