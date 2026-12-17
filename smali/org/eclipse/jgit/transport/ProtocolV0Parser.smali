###### Class org.eclipse.jgit.transport.ProtocolV0Parser (org.eclipse.jgit.transport.ProtocolV0Parser)
.class final Lorg/eclipse/jgit/transport/ProtocolV0Parser;
.super Ljava/lang/Object;
.source "ProtocolV0Parser.java"


# instance fields
.field private final transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransferConfig;)V
    .registers 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ProtocolV0Parser;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    return-void
.end method


# virtual methods
.method recvWants(Lorg/eclipse/jgit/transport/PacketLineIn;)Lorg/eclipse/jgit/transport/FetchV0Request;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    new-instance v0, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;-><init>()V

    const/4 v1, 0x1

    const/4 v2, 0x0

    move v3, v1

    move v4, v2

    .line 61
    :goto_9
    :try_start_9
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object v5
    :try_end_d
    .catch Ljava/io/EOFException; {:try_start_9 .. :try_end_d} :catch_db

    .line 69
    invoke-static {v5}, Lorg/eclipse/jgit/transport/PacketLineIn;->isEnd(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_15

    goto/16 :goto_de

    :cond_15
    const-string v6, "deepen "

    .line 73
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x7

    if-eqz v6, :cond_44

    .line 74
    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_2c

    .line 80
    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->setDepth(I)Lorg/eclipse/jgit/transport/FetchV0Request$Builder;

    goto :goto_9

    .line 76
    :cond_2c
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 77
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->invalidDepth:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    .line 78
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    .line 77
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 76
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_44
    const-string v6, "shallow "

    .line 84
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5a

    const/16 v6, 0x8

    .line 86
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    .line 85
    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->addClientShallowCommit(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/transport/FetchV0Request$Builder;

    goto :goto_9

    .line 90
    :cond_5a
    iget-object v6, p0, Lorg/eclipse/jgit/transport/ProtocolV0Parser;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-virtual {v6}, Lorg/eclipse/jgit/transport/TransferConfig;->isAllowFilter()Z

    move-result v6

    if-eqz v6, :cond_85

    const-string v6, "filter "

    .line 91
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_85

    .line 92
    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    if-nez v4, :cond_79

    .line 100
    invoke-static {v5}, Lorg/eclipse/jgit/transport/FilterSpec;->fromFilterLine(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FilterSpec;

    move-result-object v4

    invoke-virtual {v0, v4}, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->setFilterSpec(Lorg/eclipse/jgit/transport/FilterSpec;)Lorg/eclipse/jgit/transport/FetchV0Request$Builder;

    move v4, v1

    goto :goto_9

    .line 95
    :cond_79
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 96
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->tooManyFilters:Ljava/lang/String;

    .line 95
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_85
    const-string v6, "want "

    .line 104
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_c2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x2d

    if-lt v6, v7, :cond_c2

    if-eqz v3, :cond_b3

    .line 110
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v7, :cond_b3

    .line 111
    invoke-static {v5}, Lorg/eclipse/jgit/internal/transport/parser/FirstWant;->fromLine(Ljava/lang/String;)Lorg/eclipse/jgit/internal/transport/parser/FirstWant;

    move-result-object v3

    .line 112
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/transport/parser/FirstWant;->getCapabilities()Ljava/util/Set;

    move-result-object v5

    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->addClientCapabilities(Ljava/util/Collection;)Lorg/eclipse/jgit/transport/FetchV0Request$Builder;

    .line 113
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/transport/parser/FirstWant;->getAgent()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->setAgent(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV0Request$Builder;

    .line 114
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/transport/parser/FirstWant;->getLine()Ljava/lang/String;

    move-result-object v5

    :cond_b3
    const/4 v3, 0x5

    .line 118
    invoke-virtual {v5, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->addWantId(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/transport/FetchV0Request$Builder;

    move v3, v2

    goto/16 :goto_9

    .line 105
    :cond_c2
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 106
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->expectedGot:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "want"

    aput-object v4, v3, v2

    aput-object v5, v3, v1

    invoke-static {v0, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 105
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_db
    move-exception p1

    if-eqz v3, :cond_e3

    .line 122
    :goto_de
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->build()Lorg/eclipse/jgit/transport/FetchV0Request;

    move-result-object p1

    return-object p1

    .line 66
    :cond_e3
    throw p1
.end method
