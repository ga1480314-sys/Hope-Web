###### Class org.eclipse.jgit.transport.TcpTransport (org.eclipse.jgit.transport.TcpTransport)
.class public abstract Lorg/eclipse/jgit/transport/TcpTransport;
.super Lorg/eclipse/jgit/transport/Transport;
.source "TcpTransport.java"


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V
    .registers 3

    .line 34
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/Transport;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/transport/URIish;)V
    .registers 2

    .line 45
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/Transport;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    return-void
.end method
