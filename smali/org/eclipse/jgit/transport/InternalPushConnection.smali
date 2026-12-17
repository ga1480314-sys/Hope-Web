###### Class org.eclipse.jgit.transport.InternalPushConnection (org.eclipse.jgit.transport.InternalPushConnection)
.class Lorg/eclipse/jgit/transport/InternalPushConnection;
.super Lorg/eclipse/jgit/transport/BasePackPushConnection;
.source "InternalPushConnection.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/eclipse/jgit/transport/BasePackPushConnection;"
    }
.end annotation


# instance fields
.field private worker:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/transport/PackTransport;Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/PackTransport;",
            "Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory<",
            "TC;>;TC;",
            "Lorg/eclipse/jgit/lib/Repository;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 46
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/BasePackPushConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;)V

    .line 54
    :try_start_3
    new-instance p1, Ljava/io/PipedInputStream;

    invoke-direct {p1}, Ljava/io/PipedInputStream;-><init>()V

    .line 55
    new-instance v4, Ljava/io/PipedOutputStream;

    invoke-direct {v4, p1}, Ljava/io/PipedOutputStream;-><init>(Ljava/io/PipedInputStream;)V

    .line 57
    new-instance v3, Ljava/io/PipedInputStream;

    invoke-direct {v3}, Ljava/io/PipedInputStream;-><init>()V

    .line 58
    new-instance v8, Ljava/io/PipedOutputStream;

    invoke-direct {v8, v3}, Ljava/io/PipedOutputStream;-><init>(Ljava/io/PipedInputStream;)V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_17} :catch_2f

    .line 64
    new-instance v9, Lorg/eclipse/jgit/transport/InternalPushConnection$1;

    const-string v2, "JGit-Receive-Pack"

    move-object v0, v9

    move-object v1, p0

    move-object v5, p4

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v0 .. v7}, Lorg/eclipse/jgit/transport/InternalPushConnection$1;-><init>(Lorg/eclipse/jgit/transport/InternalPushConnection;Ljava/lang/String;Ljava/io/PipedInputStream;Ljava/io/PipedOutputStream;Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;Ljava/lang/Object;)V

    iput-object v9, p0, Lorg/eclipse/jgit/transport/InternalPushConnection;->worker:Ljava/lang/Thread;

    .line 96
    invoke-virtual {v9}, Ljava/lang/Thread;->start()V

    .line 98
    invoke-virtual {p0, p1, v8}, Lorg/eclipse/jgit/transport/InternalPushConnection;->init(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 99
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/InternalPushConnection;->readAdvertisedRefs()Z

    return-void

    :catch_2f
    move-exception p1

    .line 60
    invoke-virtual {p4}, Lorg/eclipse/jgit/lib/Repository;->close()V

    .line 61
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p3, p0, Lorg/eclipse/jgit/transport/InternalPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p4

    iget-object p4, p4, Lorg/eclipse/jgit/internal/JGitText;->cannotConnectPipes:Ljava/lang/String;

    invoke-direct {p2, p3, p4, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 105
    invoke-super {p0}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->close()V

    .line 107
    iget-object v0, p0, Lorg/eclipse/jgit/transport/InternalPushConnection;->worker:Ljava/lang/Thread;

    if-eqz v0, :cond_12

    const/4 v1, 0x0

    .line 109
    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_b
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_b} :catch_10
    .catchall {:try_start_8 .. :try_end_b} :catchall_c

    goto :goto_10

    :catchall_c
    move-exception v0

    .line 113
    iput-object v1, p0, Lorg/eclipse/jgit/transport/InternalPushConnection;->worker:Ljava/lang/Thread;

    .line 114
    throw v0

    .line 113
    :catch_10
    :goto_10
    iput-object v1, p0, Lorg/eclipse/jgit/transport/InternalPushConnection;->worker:Ljava/lang/Thread;

    :cond_12
    return-void
.end method

###### Class org.eclipse.jgit.transport.InternalPushConnection.AnonymousClass1 (org.eclipse.jgit.transport.InternalPushConnection$1)
.class Lorg/eclipse/jgit/transport/InternalPushConnection$1;
.super Ljava/lang/Thread;
.source "InternalPushConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/InternalPushConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/InternalPushConnection;

.field private final synthetic val$in_w:Ljava/io/PipedOutputStream;

.field private final synthetic val$out_r:Ljava/io/PipedInputStream;

.field private final synthetic val$receivePackFactory:Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;

.field private final synthetic val$remote:Lorg/eclipse/jgit/lib/Repository;

.field private final synthetic val$req:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/InternalPushConnection;Ljava/lang/String;Ljava/io/PipedInputStream;Ljava/io/PipedOutputStream;Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;Ljava/lang/Object;)V
    .registers 8

    .line 64
    iput-object p1, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->this$0:Lorg/eclipse/jgit/transport/InternalPushConnection;

    iput-object p3, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->val$out_r:Ljava/io/PipedInputStream;

    iput-object p4, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->val$in_w:Ljava/io/PipedOutputStream;

    iput-object p5, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->val$remote:Lorg/eclipse/jgit/lib/Repository;

    iput-object p6, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->val$receivePackFactory:Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;

    iput-object p7, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->val$req:Ljava/lang/Object;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 68
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->val$receivePackFactory:Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->val$req:Ljava/lang/Object;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->val$remote:Lorg/eclipse/jgit/lib/Repository;

    invoke-interface {v0, v1, v2}, Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;->create(Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/ReceivePack;

    move-result-object v0

    .line 69
    iget-object v1, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->val$out_r:Ljava/io/PipedInputStream;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->val$in_w:Ljava/io/PipedOutputStream;

    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, v1, v2, v3}, Lorg/eclipse/jgit/transport/ReceivePack;->receive(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/io/OutputStream;)V
    :try_end_13
    .catch Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException; {:try_start_0 .. :try_end_13} :catch_34
    .catch Lorg/eclipse/jgit/transport/resolver/ServiceNotAuthorizedException; {:try_start_0 .. :try_end_13} :catch_34
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_13} :catch_1d
    .catchall {:try_start_0 .. :try_end_13} :catchall_1b

    .line 81
    :try_start_13
    iget-object v0, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->val$out_r:Ljava/io/PipedInputStream;

    invoke-virtual {v0}, Ljava/io/PipedInputStream;->close()V
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_18} :catch_18

    .line 87
    :catch_18
    :try_start_18
    iget-object v0, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->val$in_w:Ljava/io/PipedOutputStream;
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_1a} :catch_3e

    goto :goto_3b

    :catchall_1b
    move-exception v0

    goto :goto_24

    :catch_1d
    move-exception v0

    .line 78
    :try_start_1e
    new-instance v1, Ljava/io/UncheckedIOException;

    invoke-direct {v1, v0}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v1
    :try_end_24
    .catchall {:try_start_1e .. :try_end_24} :catchall_1b

    .line 81
    :goto_24
    :try_start_24
    iget-object v1, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->val$out_r:Ljava/io/PipedInputStream;

    invoke-virtual {v1}, Ljava/io/PipedInputStream;->close()V
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_29} :catch_29

    .line 87
    :catch_29
    :try_start_29
    iget-object v1, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->val$in_w:Ljava/io/PipedOutputStream;

    invoke-virtual {v1}, Ljava/io/PipedOutputStream;->close()V
    :try_end_2e
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_2e} :catch_2e

    .line 92
    :catch_2e
    iget-object v1, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->val$remote:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->close()V

    .line 93
    throw v0

    .line 81
    :catch_34
    :try_start_34
    iget-object v0, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->val$out_r:Ljava/io/PipedInputStream;

    invoke-virtual {v0}, Ljava/io/PipedInputStream;->close()V
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_39} :catch_39

    .line 87
    :catch_39
    :try_start_39
    iget-object v0, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->val$in_w:Ljava/io/PipedOutputStream;

    :goto_3b
    invoke-virtual {v0}, Ljava/io/PipedOutputStream;->close()V
    :try_end_3e
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_3e} :catch_3e

    .line 92
    :catch_3e
    iget-object v0, p0, Lorg/eclipse/jgit/transport/InternalPushConnection$1;->val$remote:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->close()V

    return-void
.end method
