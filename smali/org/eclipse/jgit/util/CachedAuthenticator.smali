###### Class org.eclipse.jgit.util.CachedAuthenticator (org.eclipse.jgit.util.CachedAuthenticator)
.class public abstract Lorg/eclipse/jgit/util/CachedAuthenticator;
.super Ljava/net/Authenticator;
.source "CachedAuthenticator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/CachedAuthenticator$CachedAuthentication;
    }
.end annotation


# static fields
.field private static final cached:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/util/CachedAuthenticator$CachedAuthentication;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 23
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/util/CachedAuthenticator;->cached:Ljava/util/Collection;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/net/Authenticator;-><init>()V

    return-void
.end method

.method public static add(Lorg/eclipse/jgit/util/CachedAuthenticator$CachedAuthentication;)V
    .registers 2

    .line 32
    sget-object v0, Lorg/eclipse/jgit/util/CachedAuthenticator;->cached:Ljava/util/Collection;

    invoke-interface {v0, p0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method protected final getPasswordAuthentication()Ljava/net/PasswordAuthentication;
    .registers 7

    .line 38
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/CachedAuthenticator;->getRequestingHost()Ljava/lang/String;

    move-result-object v0

    .line 39
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/CachedAuthenticator;->getRequestingPort()I

    move-result v1

    .line 40
    sget-object v2, Lorg/eclipse/jgit/util/CachedAuthenticator;->cached:Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_36

    .line 44
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/CachedAuthenticator;->promptPasswordAuthentication()Ljava/net/PasswordAuthentication;

    move-result-object v2

    if-eqz v2, :cond_34

    .line 46
    new-instance v3, Lorg/eclipse/jgit/util/CachedAuthenticator$CachedAuthentication;

    .line 47
    invoke-virtual {v2}, Ljava/net/PasswordAuthentication;->getUserName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/net/PasswordAuthentication;->getPassword()[C

    move-result-object v2

    invoke-direct {v5, v2}, Ljava/lang/String;-><init>([C)V

    .line 46
    invoke-direct {v3, v0, v1, v4, v5}, Lorg/eclipse/jgit/util/CachedAuthenticator$CachedAuthentication;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 48
    invoke-static {v3}, Lorg/eclipse/jgit/util/CachedAuthenticator;->add(Lorg/eclipse/jgit/util/CachedAuthenticator$CachedAuthentication;)V

    .line 49
    invoke-virtual {v3}, Lorg/eclipse/jgit/util/CachedAuthenticator$CachedAuthentication;->toPasswordAuthentication()Ljava/net/PasswordAuthentication;

    move-result-object v0

    return-object v0

    :cond_34
    const/4 v0, 0x0

    return-object v0

    .line 40
    :cond_36
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/util/CachedAuthenticator$CachedAuthentication;

    .line 41
    iget-object v4, v3, Lorg/eclipse/jgit/util/CachedAuthenticator$CachedAuthentication;->host:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    iget v4, v3, Lorg/eclipse/jgit/util/CachedAuthenticator$CachedAuthentication;->port:I

    if-ne v4, v1, :cond_e

    .line 42
    invoke-virtual {v3}, Lorg/eclipse/jgit/util/CachedAuthenticator$CachedAuthentication;->toPasswordAuthentication()Ljava/net/PasswordAuthentication;

    move-result-object v0

    return-object v0
.end method

.method protected abstract promptPasswordAuthentication()Ljava/net/PasswordAuthentication;
.end method

###### Class org.eclipse.jgit.util.CachedAuthenticator.CachedAuthentication (org.eclipse.jgit.util.CachedAuthenticator$CachedAuthentication)
.class public Lorg/eclipse/jgit/util/CachedAuthenticator$CachedAuthentication;
.super Ljava/lang/Object;
.source "CachedAuthenticator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/CachedAuthenticator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CachedAuthentication"
.end annotation


# instance fields
.field final host:Ljava/lang/String;

.field final pass:Ljava/lang/String;

.field final port:I

.field final user:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    iput-object p1, p0, Lorg/eclipse/jgit/util/CachedAuthenticator$CachedAuthentication;->host:Ljava/lang/String;

    .line 87
    iput p2, p0, Lorg/eclipse/jgit/util/CachedAuthenticator$CachedAuthentication;->port:I

    .line 88
    iput-object p3, p0, Lorg/eclipse/jgit/util/CachedAuthenticator$CachedAuthentication;->user:Ljava/lang/String;

    .line 89
    iput-object p4, p0, Lorg/eclipse/jgit/util/CachedAuthenticator$CachedAuthentication;->pass:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method toPasswordAuthentication()Ljava/net/PasswordAuthentication;
    .registers 4

    .line 93
    new-instance v0, Ljava/net/PasswordAuthentication;

    iget-object v1, p0, Lorg/eclipse/jgit/util/CachedAuthenticator$CachedAuthentication;->user:Ljava/lang/String;

    iget-object v2, p0, Lorg/eclipse/jgit/util/CachedAuthenticator$CachedAuthentication;->pass:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/net/PasswordAuthentication;-><init>(Ljava/lang/String;[C)V

    return-object v0
.end method
