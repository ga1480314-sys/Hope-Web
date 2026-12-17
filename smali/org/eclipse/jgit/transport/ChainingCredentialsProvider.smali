###### Class org.eclipse.jgit.transport.ChainingCredentialsProvider (org.eclipse.jgit.transport.ChainingCredentialsProvider)
.class public Lorg/eclipse/jgit/transport/ChainingCredentialsProvider;
.super Lorg/eclipse/jgit/transport/CredentialsProvider;
.source "ChainingCredentialsProvider.java"


# instance fields
.field private credentialProviders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/CredentialsProvider;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public varargs constructor <init>([Lorg/eclipse/jgit/transport/CredentialsProvider;)V
    .registers 3

    .line 37
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/CredentialsProvider;-><init>()V

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    .line 39
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 38
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ChainingCredentialsProvider;->credentialProviders:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public varargs get(Lorg/eclipse/jgit/transport/URIish;[Lorg/eclipse/jgit/transport/CredentialItem;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/UnsupportedCredentialItem;
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ChainingCredentialsProvider;->credentialProviders:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_e

    return v2

    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/CredentialsProvider;

    .line 72
    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/transport/CredentialsProvider;->supports([Lorg/eclipse/jgit/transport/CredentialItem;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 73
    invoke-virtual {v1, p1, p2}, Lorg/eclipse/jgit/transport/CredentialsProvider;->get(Lorg/eclipse/jgit/transport/URIish;[Lorg/eclipse/jgit/transport/CredentialItem;)Z

    move-result v3

    if-nez v3, :cond_27

    .line 74
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/CredentialsProvider;->isInteractive()Z

    move-result v1

    if-eqz v1, :cond_6

    return v2

    .line 79
    :cond_27
    invoke-static {p2}, Lorg/eclipse/jgit/transport/ChainingCredentialsProvider;->isAnyNull([Lorg/eclipse/jgit/transport/CredentialItem;)Z

    move-result v1

    if-eqz v1, :cond_2e

    goto :goto_6

    :cond_2e
    const/4 p1, 0x1

    return p1
.end method

.method public isInteractive()Z
    .registers 3

    .line 45
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ChainingCredentialsProvider;->credentialProviders:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_e

    const/4 v0, 0x0

    return v0

    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/CredentialsProvider;

    .line 46
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/CredentialsProvider;->isInteractive()Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v0, 0x1

    return v0
.end method

.method public varargs supports([Lorg/eclipse/jgit/transport/CredentialItem;)Z
    .registers 4

    .line 54
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ChainingCredentialsProvider;->credentialProviders:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_e

    const/4 p1, 0x0

    return p1

    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/CredentialsProvider;

    .line 55
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/transport/CredentialsProvider;->supports([Lorg/eclipse/jgit/transport/CredentialItem;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 p1, 0x1

    return p1
.end method
