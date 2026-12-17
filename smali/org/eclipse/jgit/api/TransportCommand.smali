###### Class org.eclipse.jgit.api.TransportCommand (org.eclipse.jgit.api.TransportCommand)
.class public abstract Lorg/eclipse/jgit/api/TransportCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "TransportCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Lorg/eclipse/jgit/api/GitCommand;",
        "T:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/eclipse/jgit/api/GitCommand<",
        "TT;>;"
    }
.end annotation


# instance fields
.field protected credentialsProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

.field protected timeout:I

.field protected transportConfigCallback:Lorg/eclipse/jgit/api/TransportConfigCallback;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 51
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 52
    invoke-static {}, Lorg/eclipse/jgit/transport/CredentialsProvider;->getDefault()Lorg/eclipse/jgit/transport/CredentialsProvider;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/api/TransportCommand;->setCredentialsProvider(Lorg/eclipse/jgit/transport/CredentialsProvider;)Lorg/eclipse/jgit/api/GitCommand;

    return-void
.end method


# virtual methods
.method protected configure(Lorg/eclipse/jgit/api/TransportCommand;)Lorg/eclipse/jgit/api/GitCommand;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/api/TransportCommand;",
            ")TC;"
        }
    .end annotation

    .line 135
    iget-object v0, p0, Lorg/eclipse/jgit/api/TransportCommand;->credentialsProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/api/TransportCommand;->setCredentialsProvider(Lorg/eclipse/jgit/transport/CredentialsProvider;)Lorg/eclipse/jgit/api/GitCommand;

    .line 136
    iget v0, p0, Lorg/eclipse/jgit/api/TransportCommand;->timeout:I

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/api/TransportCommand;->setTimeout(I)Lorg/eclipse/jgit/api/GitCommand;

    .line 137
    iget-object v0, p0, Lorg/eclipse/jgit/api/TransportCommand;->transportConfigCallback:Lorg/eclipse/jgit/api/TransportConfigCallback;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/api/TransportCommand;->setTransportConfigCallback(Lorg/eclipse/jgit/api/TransportConfigCallback;)Lorg/eclipse/jgit/api/GitCommand;

    .line 138
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TransportCommand;->self()Lorg/eclipse/jgit/api/GitCommand;

    move-result-object p1

    return-object p1
.end method

.method protected configure(Lorg/eclipse/jgit/transport/Transport;)Lorg/eclipse/jgit/api/GitCommand;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/Transport;",
            ")TC;"
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lorg/eclipse/jgit/api/TransportCommand;->credentialsProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

    if-eqz v0, :cond_7

    .line 119
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/Transport;->setCredentialsProvider(Lorg/eclipse/jgit/transport/CredentialsProvider;)V

    .line 120
    :cond_7
    iget v0, p0, Lorg/eclipse/jgit/api/TransportCommand;->timeout:I

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/Transport;->setTimeout(I)V

    .line 121
    iget-object v0, p0, Lorg/eclipse/jgit/api/TransportCommand;->transportConfigCallback:Lorg/eclipse/jgit/api/TransportConfigCallback;

    if-eqz v0, :cond_13

    .line 122
    invoke-interface {v0, p1}, Lorg/eclipse/jgit/api/TransportConfigCallback;->configure(Lorg/eclipse/jgit/transport/Transport;)V

    .line 123
    :cond_13
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TransportCommand;->self()Lorg/eclipse/jgit/api/GitCommand;

    move-result-object p1

    return-object p1
.end method

.method protected final self()Lorg/eclipse/jgit/api/GitCommand;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TC;"
        }
    .end annotation

    return-object p0
.end method

.method public setCredentialsProvider(Lorg/eclipse/jgit/transport/CredentialsProvider;)Lorg/eclipse/jgit/api/GitCommand;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/CredentialsProvider;",
            ")TC;"
        }
    .end annotation

    .line 65
    iput-object p1, p0, Lorg/eclipse/jgit/api/TransportCommand;->credentialsProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

    .line 66
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TransportCommand;->self()Lorg/eclipse/jgit/api/GitCommand;

    move-result-object p1

    return-object p1
.end method

.method public setTimeout(I)Lorg/eclipse/jgit/api/GitCommand;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TC;"
        }
    .end annotation

    .line 77
    iput p1, p0, Lorg/eclipse/jgit/api/TransportCommand;->timeout:I

    .line 78
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TransportCommand;->self()Lorg/eclipse/jgit/api/GitCommand;

    move-result-object p1

    return-object p1
.end method

.method public setTransportConfigCallback(Lorg/eclipse/jgit/api/TransportConfigCallback;)Lorg/eclipse/jgit/api/GitCommand;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/api/TransportConfigCallback;",
            ")TC;"
        }
    .end annotation

    .line 95
    iput-object p1, p0, Lorg/eclipse/jgit/api/TransportCommand;->transportConfigCallback:Lorg/eclipse/jgit/api/TransportConfigCallback;

    .line 96
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TransportCommand;->self()Lorg/eclipse/jgit/api/GitCommand;

    move-result-object p1

    return-object p1
.end method
