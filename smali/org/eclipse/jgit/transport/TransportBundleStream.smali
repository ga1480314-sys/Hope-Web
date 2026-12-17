###### Class org.eclipse.jgit.transport.TransportBundleStream (org.eclipse.jgit.transport.TransportBundleStream)
.class public Lorg/eclipse/jgit/transport/TransportBundleStream;
.super Lorg/eclipse/jgit/transport/Transport;
.source "TransportBundleStream.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/TransportBundle;


# instance fields
.field private src:Ljava/io/InputStream;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;Ljava/io/InputStream;)V
    .registers 4

    .line 56
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/Transport;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V

    .line 57
    iput-object p3, p0, Lorg/eclipse/jgit/transport/TransportBundleStream;->src:Ljava/io/InputStream;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 82
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportBundleStream;->src:Ljava/io/InputStream;

    if-eqz v0, :cond_f

    const/4 v1, 0x0

    .line 84
    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_8} :catch_d
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    goto :goto_d

    :catchall_9
    move-exception v0

    .line 88
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportBundleStream;->src:Ljava/io/InputStream;

    .line 89
    throw v0

    .line 88
    :catch_d
    :goto_d
    iput-object v1, p0, Lorg/eclipse/jgit/transport/TransportBundleStream;->src:Ljava/io/InputStream;

    :cond_f
    return-void
.end method

.method public openFetch()Lorg/eclipse/jgit/transport/FetchConnection;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransportBundleStream;->src:Ljava/io/InputStream;

    if-eqz v0, :cond_13

    const/4 v0, 0x0

    .line 66
    :try_start_5
    new-instance v1, Lorg/eclipse/jgit/transport/BundleFetchConnection;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransportBundleStream;->src:Ljava/io/InputStream;

    invoke-direct {v1, p0, v2}, Lorg/eclipse/jgit/transport/BundleFetchConnection;-><init>(Lorg/eclipse/jgit/transport/Transport;Ljava/io/InputStream;)V
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_f

    .line 68
    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportBundleStream;->src:Ljava/io/InputStream;

    return-object v1

    :catchall_f
    move-exception v1

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransportBundleStream;->src:Ljava/io/InputStream;

    .line 69
    throw v1

    .line 64
    :cond_13
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TransportBundleStream;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->onlyOneFetchSupported:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v0
.end method

.method public openPush()Lorg/eclipse/jgit/transport/PushConnection;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;
        }
    .end annotation

    .line 75
    new-instance v0, Lorg/eclipse/jgit/errors/NotSupportedException;

    .line 76
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->pushIsNotSupportedForBundleTransport:Ljava/lang/String;

    .line 75
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/NotSupportedException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
