###### Class org.eclipse.jgit.transport.PushCertificateParser (org.eclipse.jgit.transport.PushCertificateParser)
.class public Lorg/eclipse/jgit/transport/PushCertificateParser;
.super Ljava/lang/Object;
.source "PushCertificateParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/PushCertificateParser$PacketLineReader;,
        Lorg/eclipse/jgit/transport/PushCertificateParser$StreamReader;,
        Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;
    }
.end annotation


# static fields
.field static final BEGIN_SIGNATURE:Ljava/lang/String; = "-----BEGIN PGP SIGNATURE-----"

.field static final END_CERT:Ljava/lang/String; = "push-cert-end"

.field static final END_SIGNATURE:Ljava/lang/String; = "-----END PGP SIGNATURE-----"

.field static final NONCE:Ljava/lang/String; = "nonce"

.field static final PUSHEE:Ljava/lang/String; = "pushee"

.field static final PUSHER:Ljava/lang/String; = "pusher"

.field static final VERSION:Ljava/lang/String; = "certificate version"

.field private static final VERSION_0_1:Ljava/lang/String; = "0.1"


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

.field private final db:Lorg/eclipse/jgit/lib/Repository;

.field private final enabled:Z

.field private final nonceGenerator:Lorg/eclipse/jgit/transport/NonceGenerator;

.field private final nonceSlopLimit:I

.field private nonceStatus:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

.field private pushee:Ljava/lang/String;

.field private pusher:Lorg/eclipse/jgit/transport/PushCertificateIdent;

.field private received:Z

.field private receivedNonce:Ljava/lang/String;

.field private sentNonce:Ljava/lang/String;

.field private signature:Ljava/lang/String;

.field private version:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 198
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 175
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->commands:Ljava/util/List;

    const/4 v0, 0x0

    .line 199
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->db:Lorg/eclipse/jgit/lib/Repository;

    const/4 v1, 0x0

    .line 200
    iput v1, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->nonceSlopLimit:I

    .line 201
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->nonceGenerator:Lorg/eclipse/jgit/transport/NonceGenerator;

    const/4 v0, 0x1

    .line 202
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->enabled:Z

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/SignedPushConfig;)V
    .registers 5

    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 175
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->commands:Ljava/util/List;

    const/4 v0, 0x0

    if-eqz p2, :cond_1a

    .line 188
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/SignedPushConfig;->getCertNonceSlopLimit()I

    move-result v1

    iput v1, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->nonceSlopLimit:I

    .line 189
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/SignedPushConfig;->getNonceGenerator()Lorg/eclipse/jgit/transport/NonceGenerator;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->nonceGenerator:Lorg/eclipse/jgit/transport/NonceGenerator;

    goto :goto_1f

    .line 191
    :cond_1a
    iput v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->nonceSlopLimit:I

    const/4 p2, 0x0

    .line 192
    iput-object p2, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->nonceGenerator:Lorg/eclipse/jgit/transport/NonceGenerator;

    .line 194
    :goto_1f
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->db:Lorg/eclipse/jgit/lib/Repository;

    .line 195
    iget-object p1, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->nonceGenerator:Lorg/eclipse/jgit/transport/NonceGenerator;

    if-eqz p1, :cond_26

    const/4 v0, 0x1

    :cond_26
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->enabled:Z

    return-void
.end method

.method public static fromReader(Ljava/io/Reader;)Lorg/eclipse/jgit/transport/PushCertificate;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 124
    new-instance v0, Lorg/eclipse/jgit/transport/PushCertificateParser;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/PushCertificateParser;-><init>()V

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/transport/PushCertificateParser;->parse(Ljava/io/Reader;)Lorg/eclipse/jgit/transport/PushCertificate;

    move-result-object p0

    return-object p0
.end method

.method public static fromString(Ljava/lang/String;)Lorg/eclipse/jgit/transport/PushCertificate;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 142
    new-instance v0, Ljava/io/StringReader;

    invoke-direct {v0, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/eclipse/jgit/transport/PushCertificateParser;->fromReader(Ljava/io/Reader;)Lorg/eclipse/jgit/transport/PushCertificate;

    move-result-object p0

    return-object p0
.end method

.method private static parseHeader(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 303
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_42

    .line 306
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-le v0, v1, :cond_2d

    .line 307
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 308
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_2d

    .line 312
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr p1, v2

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 309
    :cond_2d
    new-instance p0, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 310
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->pushCertificateInvalidField:Ljava/lang/String;

    new-array v1, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 309
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 304
    :cond_42
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method private static parseHeader(Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 298
    invoke-interface {p0}, Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;->read()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lorg/eclipse/jgit/transport/PushCertificateParser;->parseHeader(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private receiveHeader(Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;Z)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "pushee"

    const-string v1, "pusher"

    const-string v2, "certificate version"

    .line 344
    :try_start_6
    invoke-static {p1, v2}, Lorg/eclipse/jgit/transport/PushCertificateParser;->parseHeader(Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->version:Ljava/lang/String;
    :try_end_c
    .catch Ljava/io/EOFException; {:try_start_6 .. :try_end_c} :catch_ae

    const/4 v4, 0x1

    .line 348
    :try_start_d
    iput-boolean v4, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->received:Z

    const-string v5, "0.1"

    .line 349
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v5, 0x0

    const/4 v6, 0x2

    if-eqz v3, :cond_89

    .line 353
    invoke-static {p1, v1}, Lorg/eclipse/jgit/transport/PushCertificateParser;->parseHeader(Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 354
    invoke-static {v2}, Lorg/eclipse/jgit/transport/PushCertificateIdent;->parse(Ljava/lang/String;)Lorg/eclipse/jgit/transport/PushCertificateIdent;

    move-result-object v3

    iput-object v3, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->pusher:Lorg/eclipse/jgit/transport/PushCertificateIdent;

    if-eqz v3, :cond_73

    .line 360
    invoke-interface {p1}, Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;->read()Ljava/lang/String;

    move-result-object v1

    .line 361
    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_2d
    .catch Ljava/io/EOFException; {:try_start_d .. :try_end_2d} :catch_a1

    const-string v3, "nonce"

    if-eqz v2, :cond_3e

    .line 362
    :try_start_31
    invoke-static {v1, v0}, Lorg/eclipse/jgit/transport/PushCertificateParser;->parseHeader(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->pushee:Ljava/lang/String;

    .line 363
    invoke-static {p1, v3}, Lorg/eclipse/jgit/transport/PushCertificateParser;->parseHeader(Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->receivedNonce:Ljava/lang/String;

    goto :goto_44

    .line 365
    :cond_3e
    invoke-static {v1, v3}, Lorg/eclipse/jgit/transport/PushCertificateParser;->parseHeader(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->receivedNonce:Ljava/lang/String;

    .line 367
    :goto_44
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->nonceGenerator:Lorg/eclipse/jgit/transport/NonceGenerator;

    if-eqz v1, :cond_58

    .line 369
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->receivedNonce:Ljava/lang/String;

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PushCertificateParser;->sentNonce()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->db:Lorg/eclipse/jgit/lib/Repository;

    iget v6, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->nonceSlopLimit:I

    move v5, p2

    .line 368
    invoke-interface/range {v1 .. v6}, Lorg/eclipse/jgit/transport/NonceGenerator;->verify(Ljava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/lib/Repository;ZI)Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    move-result-object p2

    goto :goto_5a

    .line 370
    :cond_58
    sget-object p2, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;->UNSOLICITED:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    .line 367
    :goto_5a
    iput-object p2, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->nonceStatus:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    .line 372
    invoke-interface {p1}, Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;->read()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_67

    return-void

    .line 373
    :cond_67
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 374
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->pushCertificateInvalidHeader:Ljava/lang/String;

    .line 373
    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 356
    :cond_73
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 357
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->pushCertificateInvalidFieldValue:Ljava/lang/String;

    new-array v0, v6, [Ljava/lang/Object;

    aput-object v1, v0, v5

    aput-object v2, v0, v4

    .line 356
    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 350
    :cond_89
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 351
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->pushCertificateInvalidFieldValue:Ljava/lang/String;

    new-array v0, v6, [Ljava/lang/Object;

    aput-object v2, v0, v5

    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->version:Ljava/lang/String;

    aput-object v1, v0, v4

    .line 350
    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_a1
    .catch Ljava/io/EOFException; {:try_start_31 .. :try_end_a1} :catch_a1

    :catch_a1
    move-exception p1

    .line 377
    new-instance p2, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 378
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->pushCertificateInvalidHeader:Ljava/lang/String;

    .line 377
    invoke-direct {p2, v0, p1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_ae
    return-void
.end method

.method private receiveSignature(Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "-----END PGP SIGNATURE-----"

    const/4 v1, 0x1

    .line 406
    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->received:Z

    .line 408
    :try_start_5
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "-----BEGIN PGP SIGNATURE-----"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 410
    :goto_12
    invoke-interface {p1}, Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;->read()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b

    .line 413
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->signature:Ljava/lang/String;

    return-void

    .line 411
    :cond_2b
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_32
    .catch Ljava/io/EOFException; {:try_start_5 .. :try_end_32} :catch_33

    goto :goto_12

    :catch_33
    move-exception p1

    .line 415
    new-instance v0, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 416
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->pushCertificateInvalidSignature:Ljava/lang/String;

    .line 415
    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private sentNonce()Ljava/lang/String;
    .registers 6

    .line 289
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->sentNonce:Ljava/lang/String;

    if-nez v0, :cond_1a

    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->nonceGenerator:Lorg/eclipse/jgit/transport/NonceGenerator;

    if-eqz v0, :cond_1a

    .line 290
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->db:Lorg/eclipse/jgit/lib/Repository;

    .line 291
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide v2

    .line 290
    invoke-interface {v0, v1, v2, v3}, Lorg/eclipse/jgit/transport/NonceGenerator;->createNonce(Lorg/eclipse/jgit/lib/Repository;J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->sentNonce:Ljava/lang/String;

    .line 293
    :cond_1a
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->sentNonce:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public addCommand(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;
        }
    .end annotation

    .line 442
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->commands:Ljava/util/List;

    invoke-static {p1}, Lorg/eclipse/jgit/transport/ReceivePack;->parseCommand(Ljava/lang/String;)Lorg/eclipse/jgit/transport/ReceiveCommand;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addCommand(Lorg/eclipse/jgit/transport/ReceiveCommand;)V
    .registers 3

    .line 428
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->commands:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public build()Lorg/eclipse/jgit/transport/PushCertificate;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 249
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->received:Z

    if-eqz v0, :cond_2d

    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->enabled:Z

    if-nez v0, :cond_9

    goto :goto_2d

    .line 253
    :cond_9
    :try_start_9
    new-instance v0, Lorg/eclipse/jgit/transport/PushCertificate;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->version:Ljava/lang/String;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->pusher:Lorg/eclipse/jgit/transport/PushCertificateIdent;

    iget-object v4, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->pushee:Ljava/lang/String;

    iget-object v5, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->receivedNonce:Ljava/lang/String;

    .line 254
    iget-object v6, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->nonceStatus:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->commands:Ljava/util/List;

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v7

    iget-object v8, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->signature:Ljava/lang/String;

    move-object v1, v0

    .line 253
    invoke-direct/range {v1 .. v8}, Lorg/eclipse/jgit/transport/PushCertificate;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/transport/PushCertificateIdent;Ljava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;Ljava/util/List;Ljava/lang/String;)V
    :try_end_21
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9 .. :try_end_21} :catch_22

    return-object v0

    :catch_22
    move-exception v0

    .line 256
    new-instance v1, Ljava/io/IOException;

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_2d
    :goto_2d
    const/4 v0, 0x0

    return-object v0
.end method

.method public enabled()Z
    .registers 2

    .line 269
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser;->enabled:Z

    return v0
.end method

.method public getAdvertiseNonce()Ljava/lang/String;
    .registers 4

    .line 281
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PushCertificateParser;->sentNonce()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return-object v0

    .line 285
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "push-cert="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public parse(Ljava/io/Reader;)Lorg/eclipse/jgit/transport/PushCertificate;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 221
    new-instance v0, Lorg/eclipse/jgit/transport/PushCertificateParser$StreamReader;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/transport/PushCertificateParser$StreamReader;-><init>(Ljava/io/Reader;Lorg/eclipse/jgit/transport/PushCertificateParser$StreamReader;)V

    const/4 p1, 0x1

    .line 222
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/transport/PushCertificateParser;->receiveHeader(Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;Z)V

    .line 225
    :goto_a
    :try_start_a
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PushCertificateParser$StreamReader;->read()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_25

    :cond_15
    const-string v1, "-----BEGIN PGP SIGNATURE-----"

    .line 226
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 227
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/PushCertificateParser;->receiveSignature(Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;)V

    goto :goto_25

    .line 230
    :cond_21
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/PushCertificateParser;->addCommand(Ljava/lang/String;)V
    :try_end_24
    .catch Ljava/io/EOFException; {:try_start_a .. :try_end_24} :catch_25

    goto :goto_a

    .line 236
    :catch_25
    :goto_25
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PushCertificateParser;->build()Lorg/eclipse/jgit/transport/PushCertificate;

    move-result-object p1

    return-object p1
.end method

.method public receiveHeader(Lorg/eclipse/jgit/transport/PacketLineIn;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 337
    new-instance v0, Lorg/eclipse/jgit/transport/PushCertificateParser$PacketLineReader;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/transport/PushCertificateParser$PacketLineReader;-><init>(Lorg/eclipse/jgit/transport/PacketLineIn;Lorg/eclipse/jgit/transport/PushCertificateParser$PacketLineReader;)V

    invoke-direct {p0, v0, p2}, Lorg/eclipse/jgit/transport/PushCertificateParser;->receiveHeader(Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;Z)V

    return-void
.end method

.method public receiveSignature(Lorg/eclipse/jgit/transport/PacketLineIn;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 397
    new-instance v0, Lorg/eclipse/jgit/transport/PushCertificateParser$PacketLineReader;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/transport/PushCertificateParser$PacketLineReader;-><init>(Lorg/eclipse/jgit/transport/PacketLineIn;Lorg/eclipse/jgit/transport/PushCertificateParser$PacketLineReader;)V

    .line 398
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/PushCertificateParser;->receiveSignature(Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;)V

    .line 399
    invoke-interface {v0}, Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;->read()Ljava/lang/String;

    move-result-object p1

    const-string v0, "push-cert-end"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_16

    return-void

    .line 400
    :cond_16
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 401
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->pushCertificateInvalidSignature:Ljava/lang/String;

    .line 400
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class org.eclipse.jgit.transport.PushCertificateParser.PacketLineReader (org.eclipse.jgit.transport.PushCertificateParser$PacketLineReader)
.class Lorg/eclipse/jgit/transport/PushCertificateParser$PacketLineReader;
.super Ljava/lang/Object;
.source "PushCertificateParser.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/PushCertificateParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PacketLineReader"
.end annotation


# instance fields
.field private final pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/transport/PacketLineIn;)V
    .registers 2

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PushCertificateParser$PacketLineReader;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/transport/PacketLineIn;Lorg/eclipse/jgit/transport/PushCertificateParser$PacketLineReader;)V
    .registers 3

    .line 70
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/PushCertificateParser$PacketLineReader;-><init>(Lorg/eclipse/jgit/transport/PacketLineIn;)V

    return-void
.end method


# virtual methods
.method public read()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser$PacketLineReader;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.PushCertificateParser.StreamReader (org.eclipse.jgit.transport.PushCertificateParser$StreamReader)
.class Lorg/eclipse/jgit/transport/PushCertificateParser$StreamReader;
.super Ljava/lang/Object;
.source "PushCertificateParser.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/PushCertificateParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StreamReader"
.end annotation


# instance fields
.field private final reader:Ljava/io/Reader;


# direct methods
.method private constructor <init>(Ljava/io/Reader;)V
    .registers 2

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PushCertificateParser$StreamReader;->reader:Ljava/io/Reader;

    return-void
.end method

.method synthetic constructor <init>(Ljava/io/Reader;Lorg/eclipse/jgit/transport/PushCertificateParser$StreamReader;)V
    .registers 3

    .line 83
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/PushCertificateParser$StreamReader;-><init>(Ljava/io/Reader;)V

    return-void
.end method


# virtual methods
.method public read()Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateParser$StreamReader;->reader:Ljava/io/Reader;

    const/16 v1, 0x92

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/IO;->readLine(Ljava/io/Reader;I)Ljava/lang/String;

    move-result-object v0

    .line 91
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_28

    .line 93
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_27

    .line 94
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_27
    return-object v0

    .line 92
    :cond_28
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

###### Class org.eclipse.jgit.transport.PushCertificateParser.StringReader (org.eclipse.jgit.transport.PushCertificateParser$StringReader)
.class interface abstract Lorg/eclipse/jgit/transport/PushCertificateParser$StringReader;
.super Ljava/lang/Object;
.source "PushCertificateParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/PushCertificateParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "StringReader"
.end annotation


# virtual methods
.method public abstract read()Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;,
            Ljava/io/IOException;
        }
    .end annotation
.end method
