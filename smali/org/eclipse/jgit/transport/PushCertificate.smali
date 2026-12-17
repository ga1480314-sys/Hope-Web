###### Class org.eclipse.jgit.transport.PushCertificate (org.eclipse.jgit.transport.PushCertificate)
.class public Lorg/eclipse/jgit/transport/PushCertificate;
.super Ljava/lang/Object;
.source "PushCertificate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;
    }
.end annotation


# instance fields
.field private final commands:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;"
        }
    .end annotation
.end field

.field private final nonce:Ljava/lang/String;

.field private final nonceStatus:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

.field private final pushee:Ljava/lang/String;

.field private final pusher:Lorg/eclipse/jgit/transport/PushCertificateIdent;

.field private final signature:Ljava/lang/String;

.field private final version:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/transport/PushCertificateIdent;Ljava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;Ljava/util/List;Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/PushCertificateIdent;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_b8

    .line 61
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_b8

    if-eqz p2, :cond_a2

    if-eqz p4, :cond_8c

    .line 69
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8c

    if-eqz p5, :cond_76

    if-eqz p6, :cond_60

    .line 78
    invoke-interface {p6}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_60

    if-eqz p7, :cond_54

    .line 83
    invoke-virtual {p7}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_54

    const-string v0, "-----BEGIN PGP SIGNATURE-----"

    .line 87
    invoke-virtual {p7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_48

    const-string v0, "-----END PGP SIGNATURE-----\n"

    .line 88
    invoke-virtual {p7, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_48

    .line 92
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PushCertificate;->version:Ljava/lang/String;

    .line 93
    iput-object p2, p0, Lorg/eclipse/jgit/transport/PushCertificate;->pusher:Lorg/eclipse/jgit/transport/PushCertificateIdent;

    .line 94
    iput-object p3, p0, Lorg/eclipse/jgit/transport/PushCertificate;->pushee:Ljava/lang/String;

    .line 95
    iput-object p4, p0, Lorg/eclipse/jgit/transport/PushCertificate;->nonce:Ljava/lang/String;

    .line 96
    iput-object p5, p0, Lorg/eclipse/jgit/transport/PushCertificate;->nonceStatus:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    .line 97
    iput-object p6, p0, Lorg/eclipse/jgit/transport/PushCertificate;->commands:Ljava/util/List;

    .line 98
    iput-object p7, p0, Lorg/eclipse/jgit/transport/PushCertificate;->signature:Ljava/lang/String;

    return-void

    .line 89
    :cond_48
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 90
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->pushCertificateInvalidSignature:Ljava/lang/String;

    .line 89
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 84
    :cond_54
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 85
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->pushCertificateInvalidSignature:Ljava/lang/String;

    .line 84
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 79
    :cond_60
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 80
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->pushCertificateInvalidField:Ljava/lang/String;

    new-array p3, v1, [Ljava/lang/Object;

    const-string p4, "command"

    aput-object p4, p3, v0

    .line 79
    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 74
    :cond_76
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 75
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->pushCertificateInvalidField:Ljava/lang/String;

    new-array p3, v1, [Ljava/lang/Object;

    const-string p4, "nonce status"

    aput-object p4, p3, v0

    .line 74
    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 70
    :cond_8c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 71
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->pushCertificateInvalidField:Ljava/lang/String;

    new-array p3, v1, [Ljava/lang/Object;

    const-string p4, "nonce"

    aput-object p4, p3, v0

    .line 70
    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 66
    :cond_a2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 67
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->pushCertificateInvalidField:Ljava/lang/String;

    new-array p3, v1, [Ljava/lang/Object;

    const-string p4, "pusher"

    aput-object p4, p3, v0

    .line 66
    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 62
    :cond_b8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 63
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->pushCertificateInvalidField:Ljava/lang/String;

    new-array p3, v1, [Ljava/lang/Object;

    const-string p4, "certificate version"

    aput-object p4, p3, v0

    .line 62
    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static commandsEqual(Lorg/eclipse/jgit/transport/PushCertificate;Lorg/eclipse/jgit/transport/PushCertificate;)Z
    .registers 8

    .line 247
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificate;->commands:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p1, Lorg/eclipse/jgit/transport/PushCertificate;->commands:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_10

    return v2

    :cond_10
    move v0, v2

    .line 250
    :goto_11
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificate;->commands:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_1b

    const/4 p0, 0x1

    return p0

    .line 251
    :cond_1b
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificate;->commands:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 252
    iget-object v3, p1, Lorg/eclipse/jgit/transport/PushCertificate;->commands:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 253
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v4

    if-eqz v4, :cond_59

    .line 254
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v4

    if-eqz v4, :cond_59

    .line 255
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_56

    goto :goto_59

    :cond_56
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    :cond_59
    :goto_59
    return v2
.end method

.method private toStringBuilder()Ljava/lang/StringBuilder;
    .registers 8

    .line 208
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "certificate version "

    .line 209
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificate;->version:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\npusher "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 210
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PushCertificate;->getPusher()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    .line 211
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 212
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushCertificate;->pushee:Ljava/lang/String;

    if-eqz v2, :cond_38

    const-string v2, "pushee "

    .line 213
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lorg/eclipse/jgit/transport/PushCertificate;->pushee:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_38
    const-string v2, "nonce "

    .line 215
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lorg/eclipse/jgit/transport/PushCertificate;->nonce:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushCertificate;->commands:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_56

    return-object v0

    :cond_56
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 218
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x20

    .line 219
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 220
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_4f
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 234
    instance-of v0, p1, Lorg/eclipse/jgit/transport/PushCertificate;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 237
    :cond_6
    check-cast p1, Lorg/eclipse/jgit/transport/PushCertificate;

    .line 238
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificate;->version:Ljava/lang/String;

    iget-object v2, p1, Lorg/eclipse/jgit/transport/PushCertificate;->version:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 239
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificate;->pusher:Lorg/eclipse/jgit/transport/PushCertificateIdent;

    iget-object v2, p1, Lorg/eclipse/jgit/transport/PushCertificate;->pusher:Lorg/eclipse/jgit/transport/PushCertificateIdent;

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/transport/PushCertificateIdent;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 240
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificate;->pushee:Ljava/lang/String;

    iget-object v2, p1, Lorg/eclipse/jgit/transport/PushCertificate;->pushee:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 241
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificate;->nonceStatus:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    iget-object v2, p1, Lorg/eclipse/jgit/transport/PushCertificate;->nonceStatus:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    if-ne v0, v2, :cond_3e

    .line 242
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificate;->signature:Ljava/lang/String;

    iget-object v2, p1, Lorg/eclipse/jgit/transport/PushCertificate;->signature:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 243
    invoke-static {p0, p1}, Lorg/eclipse/jgit/transport/PushCertificate;->commandsEqual(Lorg/eclipse/jgit/transport/PushCertificate;Lorg/eclipse/jgit/transport/PushCertificate;)Z

    move-result p1

    if-eqz p1, :cond_3e

    const/4 p1, 0x1

    return p1

    :cond_3e
    return v1
.end method

.method public getCommands()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;"
        }
    .end annotation

    .line 170
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificate;->commands:Ljava/util/List;

    return-object v0
.end method

.method public getNonce()Ljava/lang/String;
    .registers 2

    .line 148
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificate;->nonce:Ljava/lang/String;

    return-object v0
.end method

.method public getNonceStatus()Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;
    .registers 2

    .line 158
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificate;->nonceStatus:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    return-object v0
.end method

.method public getPushee()Ljava/lang/String;
    .registers 2

    .line 138
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificate;->pushee:Ljava/lang/String;

    return-object v0
.end method

.method public getPusher()Ljava/lang/String;
    .registers 2

    .line 118
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificate;->pusher:Lorg/eclipse/jgit/transport/PushCertificateIdent;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PushCertificateIdent;->getRaw()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPusherIdent()Lorg/eclipse/jgit/transport/PushCertificateIdent;
    .registers 2

    .line 128
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificate;->pusher:Lorg/eclipse/jgit/transport/PushCertificateIdent;

    return-object v0
.end method

.method public getSignature()Ljava/lang/String;
    .registers 2

    .line 182
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificate;->signature:Ljava/lang/String;

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .registers 2

    .line 108
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificate;->version:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    .line 228
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificate;->signature:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 265
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x5b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 266
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PushCertificate;->toTextWithSignature()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 265
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toText()Ljava/lang/String;
    .registers 2

    .line 192
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PushCertificate;->toStringBuilder()Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toTextWithSignature()Ljava/lang/String;
    .registers 3

    .line 204
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PushCertificate;->toStringBuilder()Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificate;->signature:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.PushCertificate.NonceStatus (org.eclipse.jgit.transport.PushCertificate$NonceStatus)
.class public final enum Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;
.super Ljava/lang/Enum;
.source "PushCertificate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/PushCertificate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "NonceStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum BAD:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

.field public static final enum MISSING:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

.field public static final enum OK:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

.field public static final enum SLOP:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

.field public static final enum UNSOLICITED:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 35
    new-instance v0, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    const-string v1, "UNSOLICITED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;-><init>(Ljava/lang/String;I)V

    .line 36
    sput-object v0, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;->UNSOLICITED:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    .line 37
    new-instance v1, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    const-string v3, "BAD"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;-><init>(Ljava/lang/String;I)V

    .line 38
    sput-object v1, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;->BAD:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    .line 39
    new-instance v3, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    const-string v5, "MISSING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;-><init>(Ljava/lang/String;I)V

    .line 40
    sput-object v3, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;->MISSING:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    .line 41
    new-instance v5, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    const-string v7, "OK"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;-><init>(Ljava/lang/String;I)V

    .line 45
    sput-object v5, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;->OK:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    .line 46
    new-instance v7, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    const-string v9, "SLOP"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;-><init>(Ljava/lang/String;I)V

    .line 47
    sput-object v7, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;->SLOP:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    const/4 v9, 0x5

    new-array v9, v9, [Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    .line 34
    sput-object v9, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 34
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
