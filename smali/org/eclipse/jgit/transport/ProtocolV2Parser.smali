###### Class org.eclipse.jgit.transport.ProtocolV2Parser (org.eclipse.jgit.transport.ProtocolV2Parser)
.class final Lorg/eclipse/jgit/transport/ProtocolV2Parser;
.super Ljava/lang/Object;
.source "ProtocolV2Parser.java"


# instance fields
.field private final transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransferConfig;)V
    .registers 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ProtocolV2Parser;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    return-void
.end method

.method private static consumeCapabilities(Lorg/eclipse/jgit/transport/PacketLineIn;Ljava/util/function/Consumer;Ljava/util/function/Consumer;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/PacketLineIn;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object v0

    .line 65
    :goto_4
    invoke-static {v0}, Lorg/eclipse/jgit/transport/PacketLineIn;->isDelimiter(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_38

    invoke-static {v0}, Lorg/eclipse/jgit/transport/PacketLineIn;->isEnd(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_38

    :cond_11
    const-string v1, "server-option="

    .line 66
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_23

    const/16 v1, 0xe

    .line 68
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_33

    :cond_23
    const-string v1, "agent="

    .line 69
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_33

    const/4 v1, 0x6

    .line 70
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 74
    :cond_33
    :goto_33
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_38
    :goto_38
    return-object v0
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/transport/FetchV2Request$Builder;Ljava/lang/String;)V
    .registers 2

    .line 103
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->addServerOption(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    return-void
.end method

.method static synthetic lambda$1(Lorg/eclipse/jgit/transport/FetchV2Request$Builder;Ljava/lang/String;)V
    .registers 2

    .line 104
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->setAgent(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    return-void
.end method

.method static synthetic lambda$2(Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;Ljava/lang/String;)V
    .registers 2

    .line 224
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->addServerOption(Ljava/lang/String;)Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;

    return-void
.end method

.method static synthetic lambda$3(Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;Ljava/lang/String;)V
    .registers 2

    .line 225
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->setAgent(Ljava/lang/String;)Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;

    return-void
.end method


# virtual methods
.method parseFetchRequest(Lorg/eclipse/jgit/transport/PacketLineIn;)Lorg/eclipse/jgit/transport/FetchV2Request;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    invoke-static {}, Lorg/eclipse/jgit/transport/FetchV2Request;->builder()Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    move-result-object v0

    const-string v1, "side-band-64k"

    .line 100
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->addClientCapability(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    .line 103
    new-instance v1, Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/transport/FetchV2Request$Builder;)V

    .line 104
    new-instance v2, Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda1;-><init>(Lorg/eclipse/jgit/transport/FetchV2Request$Builder;)V

    .line 102
    invoke-static {p1, v1, v2}, Lorg/eclipse/jgit/transport/ProtocolV2Parser;->consumeCapabilities(Lorg/eclipse/jgit/transport/PacketLineIn;Ljava/util/function/Consumer;Ljava/util/function/Consumer;)Ljava/lang/String;

    move-result-object v1

    .line 106
    invoke-static {v1}, Lorg/eclipse/jgit/transport/PacketLineIn;->isEnd(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 107
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->build()Lorg/eclipse/jgit/transport/FetchV2Request;

    move-result-object p1

    return-object p1

    .line 110
    :cond_22
    invoke-static {v1}, Lorg/eclipse/jgit/transport/PacketLineIn;->isDelimiter(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_225

    .line 117
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PacketLineIn;->readStrings()Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v1, v3

    :goto_33
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_3e

    .line 198
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->build()Lorg/eclipse/jgit/transport/FetchV2Request;

    move-result-object p1

    return-object p1

    .line 117
    :cond_3e
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v5, "want "

    .line 118
    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x5

    if-eqz v5, :cond_59

    .line 119
    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->addWantId(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    goto :goto_33

    .line 120
    :cond_59
    iget-object v5, p0, Lorg/eclipse/jgit/transport/ProtocolV2Parser;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/TransferConfig;->isAllowRefInWant()Z

    move-result v5

    if-eqz v5, :cond_73

    const-string v5, "want-ref "

    .line 121
    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_73

    const/16 v5, 0x9

    .line 123
    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 122
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->addWantedRef(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    goto :goto_33

    :cond_73
    const-string v5, "have "

    .line 124
    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_87

    .line 125
    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->addPeerHas(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    goto :goto_33

    :cond_87
    const-string v5, "done"

    .line 126
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_93

    .line 127
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->setDoneReceived()Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    goto :goto_33

    :cond_93
    const-string v5, "wait-for-done"

    .line 128
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9f

    .line 129
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->setWaitForDone()Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    goto :goto_33

    :cond_9f
    const-string v5, "thin-pack"

    .line 130
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_ab

    .line 131
    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->addClientCapability(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    goto :goto_33

    :cond_ab
    const-string v5, "no-progress"

    .line 132
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b8

    .line 133
    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->addClientCapability(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    goto/16 :goto_33

    :cond_b8
    const-string v5, "include-tag"

    .line 134
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c5

    .line 135
    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->addClientCapability(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    goto/16 :goto_33

    :cond_c5
    const-string v5, "ofs-delta"

    .line 136
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d2

    .line 137
    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->addClientCapability(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    goto/16 :goto_33

    :cond_d2
    const-string v5, "shallow "

    .line 138
    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_e9

    const/16 v5, 0x8

    .line 140
    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    .line 139
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->addClientShallowCommit(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    goto/16 :goto_33

    :cond_e9
    const-string v5, "deepen "

    .line 141
    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x7

    if-eqz v5, :cond_13d

    .line 142
    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_125

    .line 148
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->getDeepenSince()I

    move-result v5

    if-nez v5, :cond_119

    .line 152
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->hasDeepenNotRefs()Z

    move-result v5

    if-nez v5, :cond_10d

    .line 156
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->setDepth(I)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    goto/16 :goto_33

    .line 153
    :cond_10d
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 154
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->deepenNotWithDeepen:Ljava/lang/String;

    .line 153
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 149
    :cond_119
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 150
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->deepenSinceWithDeepen:Ljava/lang/String;

    .line 149
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 144
    :cond_125
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 145
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->invalidDepth:Ljava/lang/String;

    new-array v1, v4, [Ljava/lang/Object;

    .line 146
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    .line 145
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 144
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_13d
    const-string v5, "deepen-not "

    .line 157
    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_162

    const/16 v5, 0xb

    .line 158
    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->addDeepenNotRef(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    .line 159
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->getDepth()I

    move-result v2

    if-nez v2, :cond_156

    goto/16 :goto_33

    .line 160
    :cond_156
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 161
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->deepenNotWithDeepen:Ljava/lang/String;

    .line 160
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_162
    const-string v5, "deepen-relative"

    .line 163
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_16f

    .line 164
    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->addClientCapability(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    goto/16 :goto_33

    :cond_16f
    const-string v5, "deepen-since "

    .line 165
    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1ae

    const/16 v5, 0xd

    .line 166
    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_19a

    .line 171
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->getDepth()I

    move-result v2

    if-nez v2, :cond_18e

    .line 175
    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->setDeepenSince(I)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    goto/16 :goto_33

    .line 172
    :cond_18e
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 173
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->deepenSinceWithDeepen:Ljava/lang/String;

    .line 172
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 168
    :cond_19a
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 169
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->invalidTimestamp:Ljava/lang/String;

    new-array v1, v4, [Ljava/lang/Object;

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 168
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 176
    :cond_1ae
    iget-object v5, p0, Lorg/eclipse/jgit/transport/ProtocolV2Parser;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/TransferConfig;->isAllowFilter()Z

    move-result v5

    if-eqz v5, :cond_1da

    const-string v5, "filter "

    .line 177
    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1da

    if-nez v1, :cond_1ce

    .line 184
    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 183
    invoke-static {v1}, Lorg/eclipse/jgit/transport/FilterSpec;->fromFilterLine(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FilterSpec;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->setFilterSpec(Lorg/eclipse/jgit/transport/FilterSpec;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    move v1, v4

    goto/16 :goto_33

    .line 179
    :cond_1ce
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 180
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->tooManyFilters:Ljava/lang/String;

    .line 179
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 185
    :cond_1da
    iget-object v5, p0, Lorg/eclipse/jgit/transport/ProtocolV2Parser;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/TransferConfig;->isAllowSidebandAll()Z

    move-result v5

    if-eqz v5, :cond_1ef

    const-string v5, "sideband-all"

    .line 186
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1ef

    .line 187
    invoke-virtual {v0, v4}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->setSidebandAll(Z)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    goto/16 :goto_33

    :cond_1ef
    const-string v5, "packfile-uris "

    .line 188
    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_211

    const/16 v5, 0xe

    .line 189
    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const-string v5, ","

    invoke-virtual {v2, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    move v2, v3

    :goto_205
    if-lt v2, v6, :cond_209

    goto/16 :goto_33

    :cond_209
    aget-object v7, v5, v2

    .line 190
    invoke-virtual {v0, v7}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->addPackfileUriProtocol(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_205

    .line 193
    :cond_211
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 194
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unexpectedPacketLine:Ljava/lang/String;

    new-array v1, v4, [Ljava/lang/Object;

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 193
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 111
    :cond_225
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 112
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unexpectedPacketLine:Ljava/lang/String;

    new-array v2, v4, [Ljava/lang/Object;

    aput-object v1, v2, v3

    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 111
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method parseLsRefsRequest(Lorg/eclipse/jgit/transport/PacketLineIn;)Lorg/eclipse/jgit/transport/LsRefsV2Request;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 220
    invoke-static {}, Lorg/eclipse/jgit/transport/LsRefsV2Request;->builder()Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;

    move-result-object v0

    .line 221
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 224
    new-instance v2, Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda2;-><init>(Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;)V

    .line 225
    new-instance v3, Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda3;

    invoke-direct {v3, v0}, Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda3;-><init>(Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;)V

    .line 223
    invoke-static {p1, v2, v3}, Lorg/eclipse/jgit/transport/ProtocolV2Parser;->consumeCapabilities(Lorg/eclipse/jgit/transport/PacketLineIn;Ljava/util/function/Consumer;Ljava/util/function/Consumer;)Ljava/lang/String;

    move-result-object v2

    .line 227
    invoke-static {v2}, Lorg/eclipse/jgit/transport/PacketLineIn;->isEnd(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_22

    .line 228
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->build()Lorg/eclipse/jgit/transport/LsRefsV2Request;

    move-result-object p1

    return-object p1

    .line 231
    :cond_22
    invoke-static {v2}, Lorg/eclipse/jgit/transport/PacketLineIn;->isDelimiter(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_85

    .line 236
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PacketLineIn;->readStrings()Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_32
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_41

    .line 249
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->setRefPrefixes(Ljava/util/List;)Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->build()Lorg/eclipse/jgit/transport/LsRefsV2Request;

    move-result-object p1

    return-object p1

    .line 236
    :cond_41
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "peel"

    .line 237
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_53

    .line 238
    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->setPeel(Z)Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;

    goto :goto_32

    :cond_53
    const-string v3, "symrefs"

    .line 239
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5f

    .line 240
    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->setSymrefs(Z)Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;

    goto :goto_32

    :cond_5f
    const-string v3, "ref-prefix "

    .line 241
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_71

    const/16 v3, 0xb

    .line 242
    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_32

    .line 244
    :cond_71
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 245
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unexpectedPacketLine:Ljava/lang/String;

    new-array v1, v5, [Ljava/lang/Object;

    aput-object v2, v1, v4

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 244
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 232
    :cond_85
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 233
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unexpectedPacketLine:Ljava/lang/String;

    new-array v1, v5, [Ljava/lang/Object;

    aput-object v2, v1, v4

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 232
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method parseObjectInfoRequest(Lorg/eclipse/jgit/transport/PacketLineIn;)Lorg/eclipse/jgit/transport/ObjectInfoRequest;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 254
    invoke-static {}, Lorg/eclipse/jgit/transport/ObjectInfoRequest;->builder()Lorg/eclipse/jgit/transport/ObjectInfoRequest$Builder;

    move-result-object v0

    .line 255
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 257
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object v2

    .line 259
    invoke-static {v2}, Lorg/eclipse/jgit/transport/PacketLineIn;->isEnd(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_18

    .line 260
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/ObjectInfoRequest$Builder;->build()Lorg/eclipse/jgit/transport/ObjectInfoRequest;

    move-result-object p1

    return-object p1

    :cond_18
    const-string v3, "size"

    .line 263
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_7d

    .line 268
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PacketLineIn;->readStrings()Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_39

    .line 284
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/ObjectInfoRequest$Builder;->setObjectIDs(Ljava/util/List;)Lorg/eclipse/jgit/transport/ObjectInfoRequest$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ObjectInfoRequest$Builder;->build()Lorg/eclipse/jgit/transport/ObjectInfoRequest;

    move-result-object p1

    return-object p1

    .line 268
    :cond_39
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "oid "

    .line 269
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_69

    const/4 v3, 0x4

    .line 274
    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 277
    :try_start_4c
    invoke-static {v2}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_53
    .catch Lorg/eclipse/jgit/errors/InvalidObjectIdException; {:try_start_4c .. :try_end_53} :catch_54

    goto :goto_2a

    :catch_54
    move-exception p1

    .line 279
    new-instance v0, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 280
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidObject:Ljava/lang/String;

    new-array v3, v5, [Ljava/lang/Object;

    aput-object v2, v3, v4

    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 279
    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 270
    :cond_69
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 271
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unexpectedPacketLine:Ljava/lang/String;

    new-array v1, v5, [Ljava/lang/Object;

    aput-object v2, v1, v4

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 270
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 264
    :cond_7d
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 265
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unexpectedPacketLine:Ljava/lang/String;

    new-array v1, v5, [Ljava/lang/Object;

    aput-object v2, v1, v4

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 264
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class org.eclipse.jgit.transport.ProtocolV2Parser$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.ProtocolV2Parser$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/transport/FetchV2Request$Builder;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/transport/FetchV2Request$Builder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/ProtocolV2Parser;->lambda$0(Lorg/eclipse/jgit/transport/FetchV2Request$Builder;Ljava/lang/String;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.ProtocolV2Parser$$ExternalSyntheticLambda1 (org.eclipse.jgit.transport.ProtocolV2Parser$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/transport/FetchV2Request$Builder;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/transport/FetchV2Request$Builder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/ProtocolV2Parser;->lambda$1(Lorg/eclipse/jgit/transport/FetchV2Request$Builder;Ljava/lang/String;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.ProtocolV2Parser$$ExternalSyntheticLambda2 (org.eclipse.jgit.transport.ProtocolV2Parser$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda2;->f$0:Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda2;->f$0:Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/ProtocolV2Parser;->lambda$2(Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;Ljava/lang/String;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.ProtocolV2Parser$$ExternalSyntheticLambda3 (org.eclipse.jgit.transport.ProtocolV2Parser$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda3;->f$0:Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/transport/ProtocolV2Parser$$ExternalSyntheticLambda3;->f$0:Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/ProtocolV2Parser;->lambda$3(Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;Ljava/lang/String;)V

    return-void
.end method
