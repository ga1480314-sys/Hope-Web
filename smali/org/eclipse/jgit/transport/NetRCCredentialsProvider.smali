###### Class org.eclipse.jgit.transport.NetRCCredentialsProvider (org.eclipse.jgit.transport.NetRCCredentialsProvider)
.class public Lorg/eclipse/jgit/transport/NetRCCredentialsProvider;
.super Lorg/eclipse/jgit/transport/CredentialsProvider;
.source "NetRCCredentialsProvider.java"


# instance fields
.field netrc:Lorg/eclipse/jgit/transport/NetRC;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 60
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/CredentialsProvider;-><init>()V

    .line 55
    new-instance v0, Lorg/eclipse/jgit/transport/NetRC;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/NetRC;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/NetRCCredentialsProvider;->netrc:Lorg/eclipse/jgit/transport/NetRC;

    return-void
.end method

.method public static install()V
    .registers 1

    .line 67
    new-instance v0, Lorg/eclipse/jgit/transport/NetRCCredentialsProvider;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/NetRCCredentialsProvider;-><init>()V

    invoke-static {v0}, Lorg/eclipse/jgit/transport/CredentialsProvider;->setDefault(Lorg/eclipse/jgit/transport/CredentialsProvider;)V

    return-void
.end method


# virtual methods
.method public varargs get(Lorg/eclipse/jgit/transport/URIish;[Lorg/eclipse/jgit/transport/CredentialItem;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/UnsupportedCredentialItem;
        }
    .end annotation

    .line 88
    iget-object v0, p0, Lorg/eclipse/jgit/transport/NetRCCredentialsProvider;->netrc:Lorg/eclipse/jgit/transport/NetRC;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/NetRC;->getEntry(Ljava/lang/String;)Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    return v1

    .line 93
    :cond_e
    array-length v2, p2

    :goto_f
    if-lt v1, v2, :cond_18

    .line 112
    invoke-static {p2}, Lorg/eclipse/jgit/transport/NetRCCredentialsProvider;->isAnyNull([Lorg/eclipse/jgit/transport/CredentialItem;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1

    .line 93
    :cond_18
    aget-object v3, p2, v1

    .line 94
    instance-of v4, v3, Lorg/eclipse/jgit/transport/CredentialItem$Username;

    if-eqz v4, :cond_26

    .line 95
    check-cast v3, Lorg/eclipse/jgit/transport/CredentialItem$Username;

    iget-object v4, v0, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->login:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/transport/CredentialItem$Username;->setValue(Ljava/lang/String;)V

    goto :goto_4e

    .line 98
    :cond_26
    instance-of v4, v3, Lorg/eclipse/jgit/transport/CredentialItem$Password;

    if-eqz v4, :cond_32

    .line 99
    check-cast v3, Lorg/eclipse/jgit/transport/CredentialItem$Password;

    iget-object v4, v0, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->password:[C

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/transport/CredentialItem$Password;->setValue([C)V

    goto :goto_4e

    .line 102
    :cond_32
    instance-of v4, v3, Lorg/eclipse/jgit/transport/CredentialItem$StringType;

    if-eqz v4, :cond_51

    .line 103
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/CredentialItem;->getPromptText()Ljava/lang/String;

    move-result-object v4

    const-string v5, "Password: "

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_51

    .line 104
    check-cast v3, Lorg/eclipse/jgit/transport/CredentialItem$StringType;

    new-instance v4, Ljava/lang/String;

    .line 105
    iget-object v5, v0, Lorg/eclipse/jgit/transport/NetRC$NetRCEntry;->password:[C

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>([C)V

    .line 104
    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/transport/CredentialItem$StringType;->setValue(Ljava/lang/String;)V

    :goto_4e
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 109
    :cond_51
    new-instance p2, Lorg/eclipse/jgit/errors/UnsupportedCredentialItem;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ":"

    .line 110
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/CredentialItem;->getPromptText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 109
    invoke-direct {p2, p1, v0}, Lorg/eclipse/jgit/errors/UnsupportedCredentialItem;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p2
.end method

.method public isInteractive()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public varargs supports([Lorg/eclipse/jgit/transport/CredentialItem;)Z
    .registers 7

    .line 73
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-lt v2, v0, :cond_7

    const/4 p1, 0x1

    return p1

    :cond_7
    aget-object v3, p1, v2

    .line 74
    instance-of v4, v3, Lorg/eclipse/jgit/transport/CredentialItem$Username;

    if-eqz v4, :cond_e

    goto :goto_12

    .line 76
    :cond_e
    instance-of v3, v3, Lorg/eclipse/jgit/transport/CredentialItem$Password;

    if-eqz v3, :cond_15

    :goto_12
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_15
    return v1
.end method
