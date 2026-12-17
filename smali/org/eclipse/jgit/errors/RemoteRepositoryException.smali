###### Class org.eclipse.jgit.errors.RemoteRepositoryException (org.eclipse.jgit.errors.RemoteRepositoryException)
.class public Lorg/eclipse/jgit/errors/RemoteRepositoryException;
.super Lorg/eclipse/jgit/errors/TransportException;
.source "RemoteRepositoryException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V
    .registers 3

    .line 35
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    return-void
.end method
