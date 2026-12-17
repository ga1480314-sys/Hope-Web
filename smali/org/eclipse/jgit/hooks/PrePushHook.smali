###### Class org.eclipse.jgit.hooks.PrePushHook (org.eclipse.jgit.hooks.PrePushHook)
.class public Lorg/eclipse/jgit/hooks/PrePushHook;
.super Lorg/eclipse/jgit/hooks/GitHook;
.source "PrePushHook.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/hooks/GitHook<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# static fields
.field public static final NAME:Ljava/lang/String; = "pre-push"


# instance fields
.field private refs:Ljava/lang/String;

.field private remoteLocation:Ljava/lang/String;

.field private remoteName:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;)V
    .registers 3

    .line 54
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/hooks/GitHook;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/OutputStream;)V

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/PrintStream;Ljava/io/PrintStream;)V
    .registers 4

    .line 72
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/hooks/GitHook;-><init>(Lorg/eclipse/jgit/lib/Repository;Ljava/io/OutputStream;Ljava/io/OutputStream;)V

    return-void
.end method

.method private canRun()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/AbortedByHookException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/PrePushHook;->call()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/AbortedByHookException;
        }
    .end annotation

    .line 84
    invoke-direct {p0}, Lorg/eclipse/jgit/hooks/PrePushHook;->canRun()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 85
    invoke-virtual {p0}, Lorg/eclipse/jgit/hooks/PrePushHook;->doRun()V

    :cond_9
    const-string v0, ""

    return-object v0
.end method

.method public getHookName()Ljava/lang/String;
    .registers 2

    const-string v0, "pre-push"

    return-object v0
.end method

.method protected getParameters()[Ljava/lang/String;
    .registers 4

    .line 111
    iget-object v0, p0, Lorg/eclipse/jgit/hooks/PrePushHook;->remoteName:Ljava/lang/String;

    if-nez v0, :cond_8

    .line 112
    iget-object v0, p0, Lorg/eclipse/jgit/hooks/PrePushHook;->remoteLocation:Ljava/lang/String;

    iput-object v0, p0, Lorg/eclipse/jgit/hooks/PrePushHook;->remoteName:Ljava/lang/String;

    :cond_8
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 114
    iget-object v2, p0, Lorg/eclipse/jgit/hooks/PrePushHook;->remoteName:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lorg/eclipse/jgit/hooks/PrePushHook;->remoteLocation:Ljava/lang/String;

    aput-object v2, v0, v1

    return-object v0
.end method

.method protected getRemoteName()Ljava/lang/String;
    .registers 2

    .line 134
    iget-object v0, p0, Lorg/eclipse/jgit/hooks/PrePushHook;->remoteName:Ljava/lang/String;

    return-object v0
.end method

.method protected getStdinArgs()Ljava/lang/String;
    .registers 2

    .line 78
    iget-object v0, p0, Lorg/eclipse/jgit/hooks/PrePushHook;->refs:Ljava/lang/String;

    return-object v0
.end method

.method public setRefs(Ljava/util/Collection;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;)V"
        }
    .end annotation

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 155
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_16

    .line 167
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/hooks/PrePushHook;->refs:Ljava/lang/String;

    return-void

    .line 155
    :cond_16
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    .line 156
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getSrcRef()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    .line 157
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 158
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/ObjectId;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getExpectedOldObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-nez v1, :cond_4f

    .line 163
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectId;->getName()Ljava/lang/String;

    move-result-object v1

    goto :goto_53

    .line 164
    :cond_4f
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectId;->getName()Ljava/lang/String;

    move-result-object v1

    .line 163
    :goto_53
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    .line 165
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9
.end method

.method public setRemoteLocation(Ljava/lang/String;)V
    .registers 2

    .line 144
    iput-object p1, p0, Lorg/eclipse/jgit/hooks/PrePushHook;->remoteLocation:Ljava/lang/String;

    return-void
.end method

.method public setRemoteName(Ljava/lang/String;)V
    .registers 2

    .line 124
    iput-object p1, p0, Lorg/eclipse/jgit/hooks/PrePushHook;->remoteName:Ljava/lang/String;

    return-void
.end method
