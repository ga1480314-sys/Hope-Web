###### Class org.eclipse.jgit.transport.CredentialsProvider (org.eclipse.jgit.transport.CredentialsProvider)
.class public abstract Lorg/eclipse/jgit/transport/CredentialsProvider;
.super Ljava/lang/Object;
.source "CredentialsProvider.java"


# static fields
.field private static volatile defaultProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDefault()Lorg/eclipse/jgit/transport/CredentialsProvider;
    .registers 1

    .line 42
    sget-object v0, Lorg/eclipse/jgit/transport/CredentialsProvider;->defaultProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

    return-object v0
.end method

.method protected static varargs isAnyNull([Lorg/eclipse/jgit/transport/CredentialItem;)Z
    .registers 5

    .line 65
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-lt v2, v0, :cond_6

    return v1

    :cond_6
    aget-object v3, p0, v2

    if-nez v3, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    add-int/lit8 v2, v2, 0x1

    goto :goto_3
.end method

.method public static setDefault(Lorg/eclipse/jgit/transport/CredentialsProvider;)V
    .registers 1

    .line 52
    sput-object p0, Lorg/eclipse/jgit/transport/CredentialsProvider;->defaultProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

    return-void
.end method


# virtual methods
.method public get(Lorg/eclipse/jgit/transport/URIish;Ljava/util/List;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/URIish;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/CredentialItem;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/UnsupportedCredentialItem;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [Lorg/eclipse/jgit/transport/CredentialItem;

    .line 125
    invoke-interface {p2, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lorg/eclipse/jgit/transport/CredentialItem;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/transport/CredentialsProvider;->get(Lorg/eclipse/jgit/transport/URIish;[Lorg/eclipse/jgit/transport/CredentialItem;)Z

    move-result p1

    return p1
.end method

.method public varargs abstract get(Lorg/eclipse/jgit/transport/URIish;[Lorg/eclipse/jgit/transport/CredentialItem;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/UnsupportedCredentialItem;
        }
    .end annotation
.end method

.method public abstract isInteractive()Z
.end method

.method public reset(Lorg/eclipse/jgit/transport/URIish;)V
    .registers 2

    return-void
.end method

.method public varargs abstract supports([Lorg/eclipse/jgit/transport/CredentialItem;)Z
.end method
