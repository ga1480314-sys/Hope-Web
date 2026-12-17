###### Class org.eclipse.jgit.transport.HttpTransport (org.eclipse.jgit.transport.HttpTransport)
.class public abstract Lorg/eclipse/jgit/transport/HttpTransport;
.super Lorg/eclipse/jgit/transport/Transport;
.source "HttpTransport.java"


# static fields
.field protected static volatile connectionFactory:Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 29
    new-instance v0, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/http/JDKHttpConnectionFactory;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/HttpTransport;->connectionFactory:Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V
    .registers 3

    .line 67
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/Transport;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/transport/URIish;)V
    .registers 2

    .line 76
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/Transport;-><init>(Lorg/eclipse/jgit/transport/URIish;)V

    return-void
.end method

.method public static getConnectionFactory()Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;
    .registers 1

    .line 40
    sget-object v0, Lorg/eclipse/jgit/transport/HttpTransport;->connectionFactory:Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;

    return-object v0
.end method

.method public static setConnectionFactory(Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;)V
    .registers 1

    .line 52
    sput-object p0, Lorg/eclipse/jgit/transport/HttpTransport;->connectionFactory:Lorg/eclipse/jgit/transport/http/HttpConnectionFactory;

    return-void
.end method
