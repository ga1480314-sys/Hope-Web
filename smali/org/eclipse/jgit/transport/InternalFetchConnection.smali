###### Class org.eclipse.jgit.transport.InternalFetchConnection (org.eclipse.jgit.transport.InternalFetchConnection)
.class Lorg/eclipse/jgit/transport/InternalFetchConnection;
.super Lorg/eclipse/jgit/transport/BasePackFetchConnection;
.source "InternalFetchConnection.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/eclipse/jgit/transport/BasePackFetchConnection;"
    }
.end annotation


# instance fields
.field private worker:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/transport/PackTransport;Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/PackTransport;",
            "Lorg/eclipse/jgit/transport/resolver/UploadPackFactory<",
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

    .line 45
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;)V

    .line 53
    :try_start_3
    new-instance p1, Ljava/io/PipedInputStream;

    invoke-direct {p1}, Ljava/io/PipedInputStream;-><init>()V

    .line 54
    new-instance v4, Ljava/io/PipedOutputStream;

    invoke-direct {v4, p1}, Ljava/io/PipedOutputStream;-><init>(Ljava/io/PipedInputStream;)V

    .line 56
    new-instance v3, Lorg/eclipse/jgit/transport/InternalFetchConnection$1;

    invoke-direct {v3, p0}, Lorg/eclipse/jgit/transport/InternalFetchConnection$1;-><init>(Lorg/eclipse/jgit/transport/InternalFetchConnection;)V

    .line 65
    new-instance v8, Ljava/io/PipedOutputStream;

    invoke-direct {v8, v3}, Ljava/io/PipedOutputStream;-><init>(Ljava/io/PipedInputStream;)V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_17} :catch_2f

    .line 71
    new-instance v9, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;

    const-string v2, "JGit-Upload-Pack"

    move-object v0, v9

    move-object v1, p0

    move-object v5, p4

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v0 .. v7}, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;-><init>(Lorg/eclipse/jgit/transport/InternalFetchConnection;Ljava/lang/String;Ljava/io/PipedInputStream;Ljava/io/PipedOutputStream;Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;Ljava/lang/Object;)V

    iput-object v9, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection;->worker:Ljava/lang/Thread;

    .line 100
    invoke-virtual {v9}, Ljava/lang/Thread;->start()V

    .line 102
    invoke-virtual {p0, p1, v8}, Lorg/eclipse/jgit/transport/InternalFetchConnection;->init(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 103
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/InternalFetchConnection;->readAdvertisedRefs()Z

    return-void

    :catch_2f
    move-exception p1

    .line 67
    invoke-virtual {p4}, Lorg/eclipse/jgit/lib/Repository;->close()V

    .line 68
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p3, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p4

    iget-object p4, p4, Lorg/eclipse/jgit/internal/JGitText;->cannotConnectPipes:Ljava/lang/String;

    invoke-direct {p2, p3, p4, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 109
    invoke-super {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->close()V

    const/4 v0, 0x0

    .line 112
    :try_start_4
    iget-object v1, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection;->worker:Ljava/lang/Thread;

    if-eqz v1, :cond_10

    .line 113
    invoke-virtual {v1}, Ljava/lang/Thread;->join()V
    :try_end_b
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_b} :catch_10
    .catchall {:try_start_4 .. :try_end_b} :catchall_c

    goto :goto_10

    :catchall_c
    move-exception v1

    .line 118
    iput-object v0, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection;->worker:Ljava/lang/Thread;

    .line 119
    throw v1

    .line 118
    :catch_10
    :cond_10
    :goto_10
    iput-object v0, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection;->worker:Ljava/lang/Thread;

    return-void
.end method

###### Class org.eclipse.jgit.transport.InternalFetchConnection.AnonymousClass1 (org.eclipse.jgit.transport.InternalFetchConnection$1)
.class Lorg/eclipse/jgit/transport/InternalFetchConnection$1;
.super Ljava/io/PipedInputStream;
.source "InternalFetchConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/InternalFetchConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/InternalFetchConnection;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/InternalFetchConnection;)V
    .registers 2

    .line 56
    iput-object p1, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$1;->this$0:Lorg/eclipse/jgit/transport/InternalFetchConnection;

    invoke-direct {p0}, Ljava/io/PipedInputStream;-><init>()V

    const/16 p1, 0xb88

    new-array p1, p1, [B

    .line 62
    iput-object p1, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$1;->buffer:[B

    return-void
.end method

###### Class org.eclipse.jgit.transport.InternalFetchConnection.AnonymousClass2 (org.eclipse.jgit.transport.InternalFetchConnection$2)
.class Lorg/eclipse/jgit/transport/InternalFetchConnection$2;
.super Ljava/lang/Thread;
.source "InternalFetchConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/InternalFetchConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/InternalFetchConnection;

.field private final synthetic val$in_w:Ljava/io/PipedOutputStream;

.field private final synthetic val$out_r:Ljava/io/PipedInputStream;

.field private final synthetic val$remote:Lorg/eclipse/jgit/lib/Repository;

.field private final synthetic val$req:Ljava/lang/Object;

.field private final synthetic val$uploadPackFactory:Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/InternalFetchConnection;Ljava/lang/String;Ljava/io/PipedInputStream;Ljava/io/PipedOutputStream;Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;Ljava/lang/Object;)V
    .registers 8

    .line 71
    iput-object p1, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->this$0:Lorg/eclipse/jgit/transport/InternalFetchConnection;

    iput-object p3, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$out_r:Ljava/io/PipedInputStream;

    iput-object p4, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$in_w:Ljava/io/PipedOutputStream;

    iput-object p5, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$remote:Lorg/eclipse/jgit/lib/Repository;

    iput-object p6, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$uploadPackFactory:Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;

    iput-object p7, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$req:Ljava/lang/Object;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 75
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$uploadPackFactory:Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$req:Ljava/lang/Object;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$remote:Lorg/eclipse/jgit/lib/Repository;

    invoke-interface {v0, v1, v2}, Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;->create(Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/UploadPack;

    move-result-object v0

    .line 76
    iget-object v1, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$out_r:Ljava/io/PipedInputStream;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$in_w:Ljava/io/PipedOutputStream;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lorg/eclipse/jgit/transport/UploadPack;->upload(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/io/OutputStream;)V
    :try_end_12
    .catch Lorg/eclipse/jgit/transport/resolver/ServiceNotEnabledException; {:try_start_0 .. :try_end_12} :catch_3a
    .catch Lorg/eclipse/jgit/transport/resolver/ServiceNotAuthorizedException; {:try_start_0 .. :try_end_12} :catch_3a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_12} :catch_1e
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_12} :catch_1c
    .catchall {:try_start_0 .. :try_end_12} :catchall_1a

    .line 85
    :try_start_12
    iget-object v0, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$out_r:Ljava/io/PipedInputStream;

    invoke-virtual {v0}, Ljava/io/PipedInputStream;->close()V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_17} :catch_17

    .line 91
    :catch_17
    :try_start_17
    iget-object v0, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$in_w:Ljava/io/PipedOutputStream;
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_19} :catch_44

    goto :goto_41

    :catchall_1a
    move-exception v0

    goto :goto_2a

    :catch_1c
    move-exception v0

    goto :goto_1f

    :catch_1e
    move-exception v0

    .line 82
    :goto_1f
    :try_start_1f
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_1a

    .line 85
    :try_start_22
    iget-object v0, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$out_r:Ljava/io/PipedInputStream;

    invoke-virtual {v0}, Ljava/io/PipedInputStream;->close()V
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_27} :catch_27

    .line 91
    :catch_27
    :try_start_27
    iget-object v0, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$in_w:Ljava/io/PipedOutputStream;
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_29} :catch_44

    goto :goto_41

    .line 85
    :goto_2a
    :try_start_2a
    iget-object v1, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$out_r:Ljava/io/PipedInputStream;

    invoke-virtual {v1}, Ljava/io/PipedInputStream;->close()V
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_2f} :catch_2f

    .line 91
    :catch_2f
    :try_start_2f
    iget-object v1, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$in_w:Ljava/io/PipedOutputStream;

    invoke-virtual {v1}, Ljava/io/PipedOutputStream;->close()V
    :try_end_34
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_34} :catch_34

    .line 96
    :catch_34
    iget-object v1, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$remote:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->close()V

    .line 97
    throw v0

    .line 85
    :catch_3a
    :try_start_3a
    iget-object v0, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$out_r:Ljava/io/PipedInputStream;

    invoke-virtual {v0}, Ljava/io/PipedInputStream;->close()V
    :try_end_3f
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_3f} :catch_3f

    .line 91
    :catch_3f
    :try_start_3f
    iget-object v0, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$in_w:Ljava/io/PipedOutputStream;

    :goto_41
    invoke-virtual {v0}, Ljava/io/PipedOutputStream;->close()V
    :try_end_44
    .catch Ljava/io/IOException; {:try_start_3f .. :try_end_44} :catch_44

    .line 96
    :catch_44
    iget-object v0, p0, Lorg/eclipse/jgit/transport/InternalFetchConnection$2;->val$remote:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->close()V

    return-void
.end method
