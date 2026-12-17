###### Class org.eclipse.jgit.transport.RemoteConfig (org.eclipse.jgit.transport.RemoteConfig)
.class public Lorg/eclipse/jgit/transport/RemoteConfig;
.super Ljava/lang/Object;
.source "RemoteConfig.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final DEFAULT_MIRROR:Z = false

.field public static final DEFAULT_RECEIVE_PACK:Ljava/lang/String; = "git-receive-pack"

.field public static final DEFAULT_UPLOAD_PACK:Ljava/lang/String; = "git-upload-pack"

.field private static final KEY_FETCH:Ljava/lang/String; = "fetch"

.field private static final KEY_INSTEADOF:Ljava/lang/String; = "insteadof"

.field private static final KEY_MIRROR:Ljava/lang/String; = "mirror"

.field private static final KEY_PUSH:Ljava/lang/String; = "push"

.field private static final KEY_PUSHINSTEADOF:Ljava/lang/String; = "pushinsteadof"

.field private static final KEY_PUSHURL:Ljava/lang/String; = "pushurl"

.field private static final KEY_RECEIVEPACK:Ljava/lang/String; = "receivepack"

.field private static final KEY_TAGOPT:Ljava/lang/String; = "tagopt"

.field private static final KEY_TIMEOUT:Ljava/lang/String; = "timeout"

.field private static final KEY_UPLOADPACK:Ljava/lang/String; = "uploadpack"

.field private static final KEY_URL:Ljava/lang/String; = "url"

.field private static final SECTION:Ljava/lang/String; = "remote"

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private fetch:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;"
        }
    .end annotation
.end field

.field private mirror:Z

.field private name:Ljava/lang/String;

.field private push:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;"
        }
    .end annotation
.end field

.field private pushURIs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/URIish;",
            ">;"
        }
    .end annotation
.end field

.field private receivepack:Ljava/lang/String;

.field private tagopt:Lorg/eclipse/jgit/transport/TagOpt;

.field private timeout:I

.field private uploadpack:Ljava/lang/String;

.field private uris:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/URIish;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    iput-object p2, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->name:Ljava/lang/String;

    const-string v0, "url"

    const-string v1, "remote"

    .line 137
    invoke-virtual {p1, v1, p2, v0}, Lorg/eclipse/jgit/lib/Config;->getStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    const-string v0, "insteadof"

    .line 138
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getReplacements(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    .line 139
    new-instance v2, Ljava/util/ArrayList;

    array-length v3, p2

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v2, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->uris:Ljava/util/List;

    .line 140
    array-length v2, p2

    const/4 v3, 0x0

    move v4, v3

    :goto_1e
    if-lt v4, v2, :cond_ce

    .line 143
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->name:Ljava/lang/String;

    const-string v2, "pushurl"

    invoke-virtual {p1, v1, v0, v2}, Lorg/eclipse/jgit/lib/Config;->getStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 144
    new-instance v0, Ljava/util/ArrayList;

    array-length v2, v5

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->pushURIs:Ljava/util/List;

    .line 145
    array-length v6, v5

    move v0, v3

    :goto_32
    if-lt v0, v6, :cond_be

    .line 148
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->pushURIs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_66

    const-string v0, "pushinsteadof"

    .line 151
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getReplacements(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    .line 153
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_66

    .line 154
    array-length v2, p2

    move v4, v3

    :goto_4a
    if-lt v4, v2, :cond_4d

    goto :goto_66

    :cond_4d
    aget-object v5, p2, v4

    .line 155
    invoke-direct {p0, v5, v0}, Lorg/eclipse/jgit/transport/RemoteConfig;->replaceUri(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v6

    .line 156
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_63

    .line 157
    iget-object v5, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->pushURIs:Ljava/util/List;

    new-instance v7, Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {v7, v6}, Lorg/eclipse/jgit/transport/URIish;-><init>(Ljava/lang/String;)V

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_63
    add-int/lit8 v4, v4, 0x1

    goto :goto_4a

    .line 162
    :cond_66
    :goto_66
    iget-object p2, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->name:Ljava/lang/String;

    const-string v0, "fetch"

    invoke-virtual {p1, v1, p2, v0}, Lorg/eclipse/jgit/lib/Config;->getRefSpecs(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->fetch:Ljava/util/List;

    .line 163
    iget-object p2, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->name:Ljava/lang/String;

    const-string v0, "push"

    invoke-virtual {p1, v1, p2, v0}, Lorg/eclipse/jgit/lib/Config;->getRefSpecs(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->push:Ljava/util/List;

    .line 164
    iget-object p2, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->name:Ljava/lang/String;

    const-string v0, "uploadpack"

    invoke-virtual {p1, v1, p2, v0}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_86

    const-string p2, "git-upload-pack"

    .line 168
    :cond_86
    iput-object p2, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->uploadpack:Ljava/lang/String;

    .line 170
    iget-object p2, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->name:Ljava/lang/String;

    const-string v0, "receivepack"

    invoke-virtual {p1, v1, p2, v0}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_94

    const-string p2, "git-receive-pack"

    .line 174
    :cond_94
    iput-object p2, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->receivepack:Ljava/lang/String;

    .line 177
    :try_start_96
    iget-object p2, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->name:Ljava/lang/String;

    const-string v0, "tagopt"

    invoke-virtual {p1, v1, p2, v0}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 178
    invoke-static {p2}, Lorg/eclipse/jgit/transport/TagOpt;->fromOption(Ljava/lang/String;)Lorg/eclipse/jgit/transport/TagOpt;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->tagopt:Lorg/eclipse/jgit/transport/TagOpt;
    :try_end_a4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_96 .. :try_end_a4} :catch_a5

    goto :goto_a9

    .line 181
    :catch_a5
    sget-object p2, Lorg/eclipse/jgit/transport/TagOpt;->AUTO_FOLLOW:Lorg/eclipse/jgit/transport/TagOpt;

    iput-object p2, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->tagopt:Lorg/eclipse/jgit/transport/TagOpt;

    .line 183
    :goto_a9
    iget-object p2, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->name:Ljava/lang/String;

    const-string v0, "mirror"

    invoke-virtual {p1, v1, p2, v0, v3}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p2

    iput-boolean p2, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->mirror:Z

    .line 184
    iget-object p2, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->name:Ljava/lang/String;

    const-string v0, "timeout"

    invoke-virtual {p1, v1, p2, v0, v3}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->timeout:I

    return-void

    .line 145
    :cond_be
    aget-object v2, v5, v0

    .line 146
    iget-object v4, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->pushURIs:Ljava/util/List;

    new-instance v7, Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {v7, v2}, Lorg/eclipse/jgit/transport/URIish;-><init>(Ljava/lang/String;)V

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_32

    .line 140
    :cond_ce
    aget-object v5, p2, v4

    .line 141
    iget-object v6, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->uris:Ljava/util/List;

    new-instance v7, Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {p0, v5, v0}, Lorg/eclipse/jgit/transport/RemoteConfig;->replaceUri(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v7, v5}, Lorg/eclipse/jgit/transport/URIish;-><init>(Ljava/lang/String;)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1e
.end method

.method public static getAllRemoteConfigs(Lorg/eclipse/jgit/lib/Config;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Config;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RemoteConfig;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    const-string v1, "remote"

    .line 85
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/lib/Config;->getSubsections(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 84
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 86
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 88
    new-instance v1, Ljava/util/ArrayList;

    .line 89
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    .line 88
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 90
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_22

    return-object v1

    :cond_22
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 91
    new-instance v3, Lorg/eclipse/jgit/transport/RemoteConfig;

    invoke-direct {v3, p0, v2}, Lorg/eclipse/jgit/transport/RemoteConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1b
.end method

.method private getReplacements(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)Ljava/util/Map;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Config;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 253
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "url"

    .line 254
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/lib/Config;->getSubsections(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_16

    return-object v0

    :cond_16
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 255
    invoke-virtual {p1, v1, v3, p2}, Lorg/eclipse/jgit/lib/Config;->getStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x0

    :goto_22
    if-lt v6, v5, :cond_25

    goto :goto_f

    :cond_25
    aget-object v7, v4, v6

    .line 256
    invoke-interface {v0, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v6, v6, 0x1

    goto :goto_22
.end method

.method private replaceUri(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 262
    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-object p1

    .line 266
    :cond_7
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    :goto_10
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_3e

    if-eqz v0, :cond_3d

    .line 279
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_3d
    return-object p1

    .line 266
    :cond_3e
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    if-eqz v0, :cond_5d

    .line 269
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 270
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v2, v3, :cond_5d

    goto :goto_10

    .line 273
    :cond_5d
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6a

    goto :goto_10

    :cond_6a
    move-object v0, v1

    goto :goto_10
.end method

.method private set(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;II)V
    .registers 6

    if-ne p4, p3, :cond_6

    .line 242
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/RemoteConfig;->unset(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V

    goto :goto_f

    :cond_6
    const-string p4, "remote"

    .line 244
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p4, v0, p2, p3}, Lorg/eclipse/jgit/lib/Config;->setInt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :goto_f
    return-void
.end method

.method private set(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 225
    invoke-virtual {p4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_a

    .line 226
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/RemoteConfig;->unset(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V

    goto :goto_13

    :cond_a
    const-string p4, "remote"

    .line 228
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p4, v0, p2, p3}, Lorg/eclipse/jgit/lib/Config;->setString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_13
    return-void
.end method

.method private set(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;ZZ)V
    .registers 6

    if-ne p4, p3, :cond_6

    .line 234
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/RemoteConfig;->unset(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V

    goto :goto_f

    :cond_6
    const-string p4, "remote"

    .line 236
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p4, v0, p2, p3}, Lorg/eclipse/jgit/lib/Config;->setBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    :goto_f
    return-void
.end method

.method private unset(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V
    .registers 5

    const-string v0, "remote"

    .line 248
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1, p2}, Lorg/eclipse/jgit/lib/Config;->unset(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public addFetchRefSpec(Lorg/eclipse/jgit/transport/RefSpec;)Z
    .registers 3

    .line 376
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->fetch:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p1, 0x0

    return p1

    .line 378
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->fetch:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public addPushRefSpec(Lorg/eclipse/jgit/transport/RefSpec;)Z
    .registers 3

    .line 433
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->push:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p1, 0x0

    return p1

    .line 435
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->push:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public addPushURI(Lorg/eclipse/jgit/transport/URIish;)Z
    .registers 3

    .line 343
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->pushURIs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p1, 0x0

    return p1

    .line 345
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->pushURIs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public addURI(Lorg/eclipse/jgit/transport/URIish;)Z
    .registers 3

    .line 310
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->uris:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p1, 0x0

    return p1

    .line 312
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->uris:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getFetchRefSpecs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;"
        }
    .end annotation

    .line 365
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->fetch:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 290
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPushRefSpecs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;"
        }
    .end annotation

    .line 422
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->push:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getPushURIs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/URIish;",
            ">;"
        }
    .end annotation

    .line 332
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->pushURIs:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getReceivePack()Ljava/lang/String;
    .registers 2

    .line 476
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->receivepack:Ljava/lang/String;

    return-object v0
.end method

.method public getTagOpt()Lorg/eclipse/jgit/transport/TagOpt;
    .registers 2

    .line 485
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->tagopt:Lorg/eclipse/jgit/transport/TagOpt;

    return-object v0
.end method

.method public getTimeout()I
    .registers 2

    .line 525
    iget v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->timeout:I

    return v0
.end method

.method public getURIs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/URIish;",
            ">;"
        }
    .end annotation

    .line 299
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->uris:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getUploadPack()Ljava/lang/String;
    .registers 2

    .line 461
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->uploadpack:Ljava/lang/String;

    return-object v0
.end method

.method public isMirror()Z
    .registers 2

    .line 506
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->mirror:Z

    return v0
.end method

.method public removeFetchRefSpec(Lorg/eclipse/jgit/transport/RefSpec;)Z
    .registers 3

    .line 413
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->fetch:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public removePushRefSpec(Lorg/eclipse/jgit/transport/RefSpec;)Z
    .registers 3

    .line 446
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->push:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public removePushURI(Lorg/eclipse/jgit/transport/URIish;)Z
    .registers 3

    .line 356
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->pushURIs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public removeURI(Lorg/eclipse/jgit/transport/URIish;)Z
    .registers 3

    .line 323
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->uris:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public setFetchRefSpecs(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;)V"
        }
    .end annotation

    .line 389
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->fetch:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 390
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->fetch:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public setMirror(Z)V
    .registers 2

    .line 516
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->mirror:Z

    return-void
.end method

.method public setPushRefSpecs(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;)V"
        }
    .end annotation

    .line 401
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->push:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 402
    iget-object v0, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->push:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public setTagOpt(Lorg/eclipse/jgit/transport/TagOpt;)V
    .registers 2

    if-eqz p1, :cond_3

    goto :goto_5

    .line 495
    :cond_3
    sget-object p1, Lorg/eclipse/jgit/transport/TagOpt;->AUTO_FOLLOW:Lorg/eclipse/jgit/transport/TagOpt;

    :goto_5
    iput-object p1, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->tagopt:Lorg/eclipse/jgit/transport/TagOpt;

    return-void
.end method

.method public setTimeout(I)V
    .registers 2

    .line 537
    iput p1, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->timeout:I

    return-void
.end method

.method public update(Lorg/eclipse/jgit/lib/Config;)V
    .registers 6

    .line 194
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 196
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 197
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getURIs()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_d3

    .line 199
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "url"

    const-string v3, "remote"

    invoke-virtual {p1, v3, v1, v2, v0}, Lorg/eclipse/jgit/lib/Config;->setStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 201
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 202
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getPushURIs()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_c4

    .line 204
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pushurl"

    invoke-virtual {p1, v3, v1, v2, v0}, Lorg/eclipse/jgit/lib/Config;->setStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 206
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 207
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getFetchRefSpecs()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_46
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_b6

    .line 209
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "fetch"

    invoke-virtual {p1, v3, v1, v2, v0}, Lorg/eclipse/jgit/lib/Config;->setStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 211
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 212
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getPushRefSpecs()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_60
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_a8

    .line 214
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "push"

    invoke-virtual {p1, v3, v1, v2, v0}, Lorg/eclipse/jgit/lib/Config;->setStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 216
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getUploadPack()Ljava/lang/String;

    move-result-object v0

    const-string v1, "git-upload-pack"

    const-string v2, "uploadpack"

    invoke-direct {p0, p1, v2, v0, v1}, Lorg/eclipse/jgit/transport/RemoteConfig;->set(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getReceivePack()Ljava/lang/String;

    move-result-object v0

    const-string v1, "git-receive-pack"

    const-string v2, "receivepack"

    invoke-direct {p0, p1, v2, v0, v1}, Lorg/eclipse/jgit/transport/RemoteConfig;->set(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteConfig;->getTagOpt()Lorg/eclipse/jgit/transport/TagOpt;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TagOpt;->option()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/transport/TagOpt;->AUTO_FOLLOW:Lorg/eclipse/jgit/transport/TagOpt;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/TagOpt;->option()Ljava/lang/String;

    move-result-object v1

    const-string v2, "tagopt"

    invoke-direct {p0, p1, v2, v0, v1}, Lorg/eclipse/jgit/transport/RemoteConfig;->set(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "mirror"

    .line 219
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->mirror:Z

    const/4 v2, 0x0

    invoke-direct {p0, p1, v0, v1, v2}, Lorg/eclipse/jgit/transport/RemoteConfig;->set(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;ZZ)V

    const-string v0, "timeout"

    .line 220
    iget v1, p0, Lorg/eclipse/jgit/transport/RemoteConfig;->timeout:I

    invoke-direct {p0, p1, v0, v1, v2}, Lorg/eclipse/jgit/transport/RemoteConfig;->set(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;II)V

    return-void

    .line 212
    :cond_a8
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/RefSpec;

    .line 213
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RefSpec;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_60

    .line 207
    :cond_b6
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/RefSpec;

    .line 208
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/RefSpec;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_46

    .line 202
    :cond_c4
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/URIish;

    .line 203
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/URIish;->toPrivateString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2c

    .line 197
    :cond_d3
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/URIish;

    .line 198
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/URIish;->toPrivateString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_10
.end method
