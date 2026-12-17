###### Class org.eclipse.jgit.transport.UsernamePasswordCredentialsProvider (org.eclipse.jgit.transport.UsernamePasswordCredentialsProvider)
.class public Lorg/eclipse/jgit/transport/UsernamePasswordCredentialsProvider;
.super Lorg/eclipse/jgit/transport/CredentialsProvider;
.source "UsernamePasswordCredentialsProvider.java"


# instance fields
.field private password:[C

.field private username:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 35
    invoke-virtual {p2}, Ljava/lang/String;->toCharArray()[C

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/UsernamePasswordCredentialsProvider;-><init>(Ljava/lang/String;[C)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[C)V
    .registers 3

    .line 46
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/CredentialsProvider;-><init>()V

    .line 47
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UsernamePasswordCredentialsProvider;->username:Ljava/lang/String;

    .line 48
    iput-object p2, p0, Lorg/eclipse/jgit/transport/UsernamePasswordCredentialsProvider;->password:[C

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 4

    const/4 v0, 0x0

    .line 113
    iput-object v0, p0, Lorg/eclipse/jgit/transport/UsernamePasswordCredentialsProvider;->username:Ljava/lang/String;

    .line 115
    iget-object v1, p0, Lorg/eclipse/jgit/transport/UsernamePasswordCredentialsProvider;->password:[C

    if-eqz v1, :cond_d

    const/4 v2, 0x0

    .line 116
    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([CC)V

    .line 117
    iput-object v0, p0, Lorg/eclipse/jgit/transport/UsernamePasswordCredentialsProvider;->password:[C

    :cond_d
    return-void
.end method

.method public varargs get(Lorg/eclipse/jgit/transport/URIish;[Lorg/eclipse/jgit/transport/CredentialItem;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/UnsupportedCredentialItem;
        }
    .end annotation

    .line 84
    array-length v0, p2

    const/4 v1, 0x0

    :goto_2
    if-lt v1, v0, :cond_6

    const/4 p1, 0x1

    return p1

    :cond_6
    aget-object v2, p2, v1

    .line 85
    instance-of v3, v2, Lorg/eclipse/jgit/transport/CredentialItem$InformationalMessage;

    if-eqz v3, :cond_d

    goto :goto_41

    .line 88
    :cond_d
    instance-of v3, v2, Lorg/eclipse/jgit/transport/CredentialItem$Username;

    if-eqz v3, :cond_19

    .line 89
    check-cast v2, Lorg/eclipse/jgit/transport/CredentialItem$Username;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/UsernamePasswordCredentialsProvider;->username:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/transport/CredentialItem$Username;->setValue(Ljava/lang/String;)V

    goto :goto_41

    .line 92
    :cond_19
    instance-of v3, v2, Lorg/eclipse/jgit/transport/CredentialItem$Password;

    if-eqz v3, :cond_25

    .line 93
    check-cast v2, Lorg/eclipse/jgit/transport/CredentialItem$Password;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/UsernamePasswordCredentialsProvider;->password:[C

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/transport/CredentialItem$Password;->setValue([C)V

    goto :goto_41

    .line 96
    :cond_25
    instance-of v3, v2, Lorg/eclipse/jgit/transport/CredentialItem$StringType;

    if-eqz v3, :cond_44

    .line 97
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/CredentialItem;->getPromptText()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Password: "

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_44

    .line 98
    check-cast v2, Lorg/eclipse/jgit/transport/CredentialItem$StringType;

    new-instance v3, Ljava/lang/String;

    .line 99
    iget-object v4, p0, Lorg/eclipse/jgit/transport/UsernamePasswordCredentialsProvider;->password:[C

    invoke-direct {v3, v4}, Ljava/lang/String;-><init>([C)V

    .line 98
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/transport/CredentialItem$StringType;->setValue(Ljava/lang/String;)V

    :goto_41
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 103
    :cond_44
    new-instance p2, Lorg/eclipse/jgit/errors/UnsupportedCredentialItem;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ":"

    .line 104
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/CredentialItem;->getPromptText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 103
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

    .line 60
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-lt v2, v0, :cond_7

    const/4 p1, 0x1

    return p1

    :cond_7
    aget-object v3, p1, v2

    .line 61
    instance-of v4, v3, Lorg/eclipse/jgit/transport/CredentialItem$InformationalMessage;

    if-eqz v4, :cond_e

    goto :goto_28

    .line 64
    :cond_e
    instance-of v4, v3, Lorg/eclipse/jgit/transport/CredentialItem$Username;

    if-eqz v4, :cond_13

    goto :goto_28

    .line 67
    :cond_13
    instance-of v4, v3, Lorg/eclipse/jgit/transport/CredentialItem$Password;

    if-eqz v4, :cond_18

    goto :goto_28

    .line 70
    :cond_18
    instance-of v4, v3, Lorg/eclipse/jgit/transport/CredentialItem$StringType;

    if-eqz v4, :cond_2b

    .line 71
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/CredentialItem;->getPromptText()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Password: "

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b

    :goto_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_2b
    return v1
.end method
