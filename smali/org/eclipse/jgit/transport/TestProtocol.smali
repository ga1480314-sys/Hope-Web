###### Class org.eclipse.jgit.transport.TestProtocol (org.eclipse.jgit.transport.TestProtocol)
.class public Lorg/eclipse/jgit/transport/TestProtocol;
.super Lorg/eclipse/jgit/transport/TransportProtocol;
.source "TestProtocol.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/TestProtocol$Handle;,
        Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/eclipse/jgit/transport/TransportProtocol;"
    }
.end annotation


# static fields
.field private static final SCHEME:Ljava/lang/String; = "test"

.field private static fetchConfig:Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;


# instance fields
.field private final handles:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lorg/eclipse/jgit/transport/URIish;",
            "Lorg/eclipse/jgit/transport/TestProtocol<",
            "TC;>.Handle;>;"
        }
    .end annotation
.end field

.field final receivePackFactory:Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory<",
            "TC;>;"
        }
    .end annotation
.end field

.field final uploadPackFactory:Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/transport/resolver/UploadPackFactory<",
            "TC;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/resolver/UploadPackFactory<",
            "TC;>;",
            "Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory<",
            "TC;>;)V"
        }
    .end annotation

    .line 77
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/TransportProtocol;-><init>()V

    .line 79
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TestProtocol;->uploadPackFactory:Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;

    .line 80
    iput-object p2, p0, Lorg/eclipse/jgit/transport/TestProtocol;->receivePackFactory:Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;

    .line 81
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TestProtocol;->handles:Ljava/util/HashMap;

    return-void
.end method

.method static synthetic access$0()Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;
    .registers 1

    .line 49
    sget-object v0, Lorg/eclipse/jgit/transport/TestProtocol;->fetchConfig:Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;

    return-object v0
.end method

.method static setFetchConfig(Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;)V
    .registers 1

    .line 121
    sput-object p0, Lorg/eclipse/jgit/transport/TestProtocol;->fetchConfig:Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    .line 87
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->transportProtoTest:Ljava/lang/String;

    return-object v0
.end method

.method public getOptionalFields()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;",
            ">;"
        }
    .end annotation

    .line 117
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getRequiredFields()Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;",
            ">;"
        }
    .end annotation

    .line 111
    sget-object v0, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->HOST:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    sget-object v1, Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;->PATH:Lorg/eclipse/jgit/transport/TransportProtocol$URIishField;

    invoke-static {v0, v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    return-object v0
.end method

.method public getSchemes()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "test"

    .line 93
    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public open(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/lib/Repository;Ljava/lang/String;)Lorg/eclipse/jgit/transport/Transport;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 100
    iget-object p3, p0, Lorg/eclipse/jgit/transport/TestProtocol;->handles:Ljava/util/HashMap;

    invoke-virtual {p3, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/eclipse/jgit/transport/TestProtocol$Handle;

    if-eqz p3, :cond_10

    .line 105
    new-instance v0, Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;

    invoke-direct {v0, p0, p2, p1, p3}, Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;-><init>(Lorg/eclipse/jgit/transport/TestProtocol;Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/transport/TestProtocol$Handle;)V

    return-object v0

    .line 102
    :cond_10
    new-instance p2, Lorg/eclipse/jgit/errors/NotSupportedException;

    .line 103
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->URINotSupported:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 102
    invoke-static {p3, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/eclipse/jgit/errors/NotSupportedException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public declared-synchronized register(Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/transport/URIish;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TC;",
            "Lorg/eclipse/jgit/lib/Repository;",
            ")",
            "Lorg/eclipse/jgit/transport/URIish;"
        }
    .end annotation

    monitor-enter p0

    .line 140
    :try_start_1
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TestProtocol;->handles:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    .line 141
    new-instance v1, Lorg/eclipse/jgit/transport/URIish;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "test://test/conn"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/transport/URIish;-><init>(Ljava/lang/String;)V
    :try_end_1b
    .catch Ljava/net/URISyntaxException; {:try_start_1 .. :try_end_1b} :catch_29
    .catchall {:try_start_1 .. :try_end_1b} :catchall_27

    .line 145
    :try_start_1b
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TestProtocol;->handles:Ljava/util/HashMap;

    new-instance v2, Lorg/eclipse/jgit/transport/TestProtocol$Handle;

    invoke-direct {v2, p0, p1, p2}, Lorg/eclipse/jgit/transport/TestProtocol$Handle;-><init>(Lorg/eclipse/jgit/transport/TestProtocol;Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_25
    .catchall {:try_start_1b .. :try_end_25} :catchall_27

    .line 146
    monitor-exit p0

    return-object v1

    :catchall_27
    move-exception p1

    goto :goto_30

    :catch_29
    move-exception p1

    .line 143
    :try_start_2a
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p2
    :try_end_30
    .catchall {:try_start_2a .. :try_end_30} :catchall_27

    :goto_30
    monitor-exit p0

    throw p1
.end method

###### Class org.eclipse.jgit.transport.TestProtocol.Handle (org.eclipse.jgit.transport.TestProtocol$Handle)
.class Lorg/eclipse/jgit/transport/TestProtocol$Handle;
.super Ljava/lang/Object;
.source "TestProtocol.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TestProtocol;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Handle"
.end annotation


# instance fields
.field final remote:Lorg/eclipse/jgit/lib/Repository;

.field final req:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TC;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/eclipse/jgit/transport/TestProtocol;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TestProtocol;Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TC;",
            "Lorg/eclipse/jgit/lib/Repository;",
            ")V"
        }
    .end annotation

    .line 55
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TestProtocol$Handle;->this$0:Lorg/eclipse/jgit/transport/TestProtocol;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p2, p0, Lorg/eclipse/jgit/transport/TestProtocol$Handle;->req:Ljava/lang/Object;

    .line 57
    iput-object p3, p0, Lorg/eclipse/jgit/transport/TestProtocol$Handle;->remote:Lorg/eclipse/jgit/lib/Repository;

    return-void
.end method

###### Class org.eclipse.jgit.transport.TestProtocol.TransportInternal (org.eclipse.jgit.transport.TestProtocol$TransportInternal)
.class Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;
.super Lorg/eclipse/jgit/transport/Transport;
.source "TestProtocol.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/PackTransport;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TestProtocol;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TransportInternal"
.end annotation


# instance fields
.field private final handle:Lorg/eclipse/jgit/transport/TestProtocol$Handle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/transport/TestProtocol<",
            "TC;>.Handle;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/eclipse/jgit/transport/TestProtocol;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TestProtocol;Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/transport/TestProtocol$Handle;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Repository;",
            "Lorg/eclipse/jgit/transport/URIish;",
            "Lorg/eclipse/jgit/transport/TestProtocol<",
            "TC;>.Handle;)V"
        }
    .end annotation

    .line 152
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;->this$0:Lorg/eclipse/jgit/transport/TestProtocol;

    .line 153
    invoke-direct {p0, p2, p3}, Lorg/eclipse/jgit/transport/Transport;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/URIish;)V

    .line 154
    iput-object p4, p0, Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;->handle:Lorg/eclipse/jgit/transport/TestProtocol$Handle;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method public openFetch()Lorg/eclipse/jgit/transport/FetchConnection;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 160
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;->handle:Lorg/eclipse/jgit/transport/TestProtocol$Handle;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/TestProtocol$Handle;->remote:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->incrementOpen()V

    .line 161
    new-instance v0, Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal$1;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;->this$0:Lorg/eclipse/jgit/transport/TestProtocol;

    iget-object v4, v1, Lorg/eclipse/jgit/transport/TestProtocol;->uploadPackFactory:Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;

    .line 162
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;->handle:Lorg/eclipse/jgit/transport/TestProtocol$Handle;

    iget-object v5, v1, Lorg/eclipse/jgit/transport/TestProtocol$Handle;->req:Ljava/lang/Object;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;->handle:Lorg/eclipse/jgit/transport/TestProtocol$Handle;

    iget-object v6, v1, Lorg/eclipse/jgit/transport/TestProtocol$Handle;->remote:Lorg/eclipse/jgit/lib/Repository;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p0

    .line 161
    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal$1;-><init>(Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;Lorg/eclipse/jgit/transport/PackTransport;Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public openPush()Lorg/eclipse/jgit/transport/PushConnection;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 174
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;->handle:Lorg/eclipse/jgit/transport/TestProtocol$Handle;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/TestProtocol$Handle;->remote:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->incrementOpen()V

    .line 175
    new-instance v0, Lorg/eclipse/jgit/transport/InternalPushConnection;

    .line 176
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;->this$0:Lorg/eclipse/jgit/transport/TestProtocol;

    iget-object v1, v1, Lorg/eclipse/jgit/transport/TestProtocol;->receivePackFactory:Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;->handle:Lorg/eclipse/jgit/transport/TestProtocol$Handle;

    iget-object v2, v2, Lorg/eclipse/jgit/transport/TestProtocol$Handle;->req:Ljava/lang/Object;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;->handle:Lorg/eclipse/jgit/transport/TestProtocol$Handle;

    iget-object v3, v3, Lorg/eclipse/jgit/transport/TestProtocol$Handle;->remote:Lorg/eclipse/jgit/lib/Repository;

    .line 175
    invoke-direct {v0, p0, v1, v2, v3}, Lorg/eclipse/jgit/transport/InternalPushConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;Lorg/eclipse/jgit/transport/resolver/ReceivePackFactory;Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.TestProtocol.TransportInternal.AnonymousClass1 (org.eclipse.jgit.transport.TestProtocol$TransportInternal$1)
.class Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal$1;
.super Lorg/eclipse/jgit/transport/InternalFetchConnection;
.source "TestProtocol.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;->openFetch()Lorg/eclipse/jgit/transport/FetchConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/transport/InternalFetchConnection<",
        "TC;>;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;Lorg/eclipse/jgit/transport/PackTransport;Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 161
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal$1;->this$1:Lorg/eclipse/jgit/transport/TestProtocol$TransportInternal;

    invoke-direct {p0, p2, p3, p4, p5}, Lorg/eclipse/jgit/transport/InternalFetchConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;Lorg/eclipse/jgit/transport/resolver/UploadPackFactory;Ljava/lang/Object;Lorg/eclipse/jgit/lib/Repository;)V

    return-void
.end method


# virtual methods
.method getFetchConfig()Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;
    .registers 2

    .line 165
    invoke-static {}, Lorg/eclipse/jgit/transport/TestProtocol;->access$0()Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-static {}, Lorg/eclipse/jgit/transport/TestProtocol;->access$0()Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;

    move-result-object v0

    goto :goto_f

    .line 166
    :cond_b
    invoke-super {p0}, Lorg/eclipse/jgit/transport/InternalFetchConnection;->getFetchConfig()Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;

    move-result-object v0

    :goto_f
    return-object v0
.end method
