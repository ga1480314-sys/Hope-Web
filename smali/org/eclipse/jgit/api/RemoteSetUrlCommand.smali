###### Class org.eclipse.jgit.api.RemoteSetUrlCommand (org.eclipse.jgit.api.RemoteSetUrlCommand)
.class public Lorg/eclipse/jgit/api/RemoteSetUrlCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "RemoteSetUrlCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/transport/RemoteConfig;",
        ">;"
    }
.end annotation


# instance fields
.field private remoteName:Ljava/lang/String;

.field private remoteUri:Lorg/eclipse/jgit/transport/URIish;

.field private type:Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 68
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RemoteSetUrlCommand;->call()Lorg/eclipse/jgit/transport/RemoteConfig;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/transport/RemoteConfig;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 159
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/RemoteSetUrlCommand;->checkCallable()V

    .line 162
    :try_start_3
    iget-object v0, p0, Lorg/eclipse/jgit/api/RemoteSetUrlCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    .line 163
    new-instance v1, Lorg/eclipse/jgit/transport/RemoteConfig;

    iget-object v2, p0, Lorg/eclipse/jgit/api/RemoteSetUrlCommand;->remoteName:Ljava/lang/String;

    invoke-direct {v1, v0, v2}, Lorg/eclipse/jgit/transport/RemoteConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V

    .line 164
    iget-object v2, p0, Lorg/eclipse/jgit/api/RemoteSetUrlCommand;->type:Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;

    sget-object v3, Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;->PUSH:Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v2, v3, :cond_3f

    .line 165
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RemoteConfig;->getPushURIs()Ljava/util/List;

    move-result-object v2

    .line 166
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-gt v3, v5, :cond_37

    .line 169
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ne v3, v5, :cond_31

    .line 170
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/RemoteConfig;->removePushURI(Lorg/eclipse/jgit/transport/URIish;)Z

    .line 172
    :cond_31
    iget-object v2, p0, Lorg/eclipse/jgit/api/RemoteSetUrlCommand;->remoteUri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/RemoteConfig;->addPushURI(Lorg/eclipse/jgit/transport/URIish;)Z

    goto :goto_5d

    .line 167
    :cond_37
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    const-string v1, "remote.newtest.pushurl has multiple values"

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 174
    :cond_3f
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RemoteConfig;->getURIs()Ljava/util/List;

    move-result-object v2

    .line 175
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-gt v3, v5, :cond_64

    .line 178
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ne v3, v5, :cond_58

    .line 179
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/RemoteConfig;->removeURI(Lorg/eclipse/jgit/transport/URIish;)Z

    .line 181
    :cond_58
    iget-object v2, p0, Lorg/eclipse/jgit/api/RemoteSetUrlCommand;->remoteUri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/RemoteConfig;->addURI(Lorg/eclipse/jgit/transport/URIish;)Z

    .line 184
    :goto_5d
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/transport/RemoteConfig;->update(Lorg/eclipse/jgit/lib/Config;)V

    .line 185
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/StoredConfig;->save()V

    return-object v1

    .line 176
    :cond_64
    new-instance v0, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    const-string v1, "remote.newtest.url has multiple values"

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6c
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_6c} :catch_6e
    .catch Ljava/net/URISyntaxException; {:try_start_3 .. :try_end_6c} :catch_6c

    :catch_6c
    move-exception v0

    goto :goto_6f

    :catch_6e
    move-exception v0

    .line 188
    :goto_6f
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 80
    iput-object p1, p0, Lorg/eclipse/jgit/api/RemoteSetUrlCommand;->remoteName:Ljava/lang/String;

    return-void
.end method

.method public setPush(Z)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p1, :cond_8

    .line 132
    sget-object p1, Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;->PUSH:Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/api/RemoteSetUrlCommand;->setUriType(Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;)Lorg/eclipse/jgit/api/RemoteSetUrlCommand;

    goto :goto_d

    .line 134
    :cond_8
    sget-object p1, Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;->FETCH:Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/api/RemoteSetUrlCommand;->setUriType(Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;)Lorg/eclipse/jgit/api/RemoteSetUrlCommand;

    :goto_d
    return-void
.end method

.method public setRemoteName(Ljava/lang/String;)Lorg/eclipse/jgit/api/RemoteSetUrlCommand;
    .registers 2

    .line 92
    iput-object p1, p0, Lorg/eclipse/jgit/api/RemoteSetUrlCommand;->remoteName:Ljava/lang/String;

    return-object p0
.end method

.method public setRemoteUri(Lorg/eclipse/jgit/transport/URIish;)Lorg/eclipse/jgit/api/RemoteSetUrlCommand;
    .registers 2

    .line 117
    iput-object p1, p0, Lorg/eclipse/jgit/api/RemoteSetUrlCommand;->remoteUri:Lorg/eclipse/jgit/transport/URIish;

    return-object p0
.end method

.method public setUri(Lorg/eclipse/jgit/transport/URIish;)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 105
    iput-object p1, p0, Lorg/eclipse/jgit/api/RemoteSetUrlCommand;->remoteUri:Lorg/eclipse/jgit/transport/URIish;

    return-void
.end method

.method public setUriType(Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;)Lorg/eclipse/jgit/api/RemoteSetUrlCommand;
    .registers 2

    .line 147
    iput-object p1, p0, Lorg/eclipse/jgit/api/RemoteSetUrlCommand;->type:Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;

    return-object p0
.end method

###### Class org.eclipse.jgit.api.RemoteSetUrlCommand.UriType (org.eclipse.jgit.api.RemoteSetUrlCommand$UriType)
.class public final enum Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;
.super Ljava/lang/Enum;
.source "RemoteSetUrlCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/RemoteSetUrlCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "UriType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;

.field public static final enum FETCH:Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;

.field public static final enum PUSH:Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 42
    new-instance v0, Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;

    const-string v1, "FETCH"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;-><init>(Ljava/lang/String;I)V

    .line 45
    sput-object v0, Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;->FETCH:Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;

    .line 46
    new-instance v1, Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;

    const-string v3, "PUSH"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;-><init>(Ljava/lang/String;I)V

    .line 49
    sput-object v1, Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;->PUSH:Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 41
    sput-object v3, Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;->ENUM$VALUES:[Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 41
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;->ENUM$VALUES:[Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/api/RemoteSetUrlCommand$UriType;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
