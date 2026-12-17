###### Class org.eclipse.jgit.api.VerifySignatureCommand (org.eclipse.jgit.api.VerifySignatureCommand)
.class public Lorg/eclipse/jgit/api/VerifySignatureCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "VerifySignatureCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/VerifySignatureCommand$Result;,
        Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Lorg/eclipse/jgit/api/VerificationResult;",
        ">;>;"
    }
.end annotation


# instance fields
.field private config:Lorg/eclipse/jgit/lib/GpgConfig;

.field private mode:Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

.field private final namesToCheck:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ownVerifier:Z

.field private verifier:Lorg/eclipse/jgit/lib/GpgSignatureVerifier;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 81
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 64
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->namesToCheck:Ljava/util/Set;

    .line 66
    sget-object p1, Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;->ANY:Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    iput-object p1, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->mode:Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    return-void
.end method

.method private verifyOne(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/api/VerificationResult;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/WrongObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 252
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result v0

    .line 253
    sget-object v1, Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;->TAGS:Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    iget-object v2, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->mode:Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x4

    if-eqz v1, :cond_18

    if-ne v0, v2, :cond_12

    goto :goto_18

    .line 254
    :cond_12
    new-instance v0, Lorg/eclipse/jgit/api/errors/WrongObjectTypeException;

    invoke-direct {v0, p1, v2}, Lorg/eclipse/jgit/api/errors/WrongObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;I)V

    throw v0

    .line 255
    :cond_18
    :goto_18
    sget-object v1, Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;->COMMITS:Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    iget-object v3, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->mode:Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_2c

    if-ne v0, v3, :cond_26

    goto :goto_2c

    .line 257
    :cond_26
    new-instance v0, Lorg/eclipse/jgit/api/errors/WrongObjectTypeException;

    invoke-direct {v0, p1, v3}, Lorg/eclipse/jgit/api/errors/WrongObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;I)V

    throw v0

    :cond_2c
    :goto_2c
    const/4 v1, 0x0

    if-eq v0, v3, :cond_33

    if-ne v0, v2, :cond_32

    goto :goto_33

    :cond_32
    return-object v1

    .line 261
    :cond_33
    :goto_33
    :try_start_33
    iget-object v0, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->verifier:Lorg/eclipse/jgit/lib/GpgSignatureVerifier;

    .line 262
    iget-object v2, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->config:Lorg/eclipse/jgit/lib/GpgConfig;

    invoke-interface {v0, p1, v2}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier;->verifySignature(Lorg/eclipse/jgit/revwalk/RevObject;Lorg/eclipse/jgit/lib/GpgConfig;)Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;

    move-result-object v0

    if-nez v0, :cond_3e

    return-object v1

    .line 268
    :cond_3e
    new-instance v2, Lorg/eclipse/jgit/api/VerifySignatureCommand$Result;

    invoke-direct {v2, p1, v0, v1}, Lorg/eclipse/jgit/api/VerifySignatureCommand$Result;-><init>(Lorg/eclipse/jgit/revwalk/RevObject;Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;Ljava/lang/Throwable;)V
    :try_end_43
    .catch Lorg/eclipse/jgit/api/errors/JGitInternalException; {:try_start_33 .. :try_end_43} :catch_44

    return-object v2

    :catch_44
    move-exception v0

    .line 270
    new-instance v2, Lorg/eclipse/jgit/api/VerifySignatureCommand$Result;

    invoke-direct {v2, p1, v1, v0}, Lorg/eclipse/jgit/api/VerifySignatureCommand$Result;-><init>(Lorg/eclipse/jgit/revwalk/RevObject;Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;Ljava/lang/Throwable;)V

    return-object v2
.end method


# virtual methods
.method public addName(Ljava/lang/String;)Lorg/eclipse/jgit/api/VerifySignatureCommand;
    .registers 3

    .line 94
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/VerifySignatureCommand;->checkCallable()V

    .line 95
    iget-object v0, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->namesToCheck:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addNames(Ljava/util/Collection;)Lorg/eclipse/jgit/api/VerifySignatureCommand;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/eclipse/jgit/api/VerifySignatureCommand;"
        }
    .end annotation

    .line 124
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/VerifySignatureCommand;->checkCallable()V

    .line 125
    iget-object v0, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->namesToCheck:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public varargs addNames([Ljava/lang/String;)Lorg/eclipse/jgit/api/VerifySignatureCommand;
    .registers 3

    .line 109
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/VerifySignatureCommand;->checkCallable()V

    .line 110
    iget-object v0, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->namesToCheck:Ljava/util/Set;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/VerifySignatureCommand;->call()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/Map;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/api/VerificationResult;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/ServiceUnavailableException;,
            Lorg/eclipse/jgit/api/errors/WrongObjectTypeException;
        }
    .end annotation

    .line 207
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/VerifySignatureCommand;->checkCallable()V

    const/4 v0, 0x0

    .line 208
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/api/VerifySignatureCommand;->setCallable(Z)V

    .line 209
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 210
    iget-object v1, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->verifier:Lorg/eclipse/jgit/lib/GpgSignatureVerifier;

    if-nez v1, :cond_2c

    .line 212
    invoke-static {}, Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;->getDefault()Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;

    move-result-object v1

    if-eqz v1, :cond_20

    .line 217
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/GpgSignatureVerifierFactory;->getVerifier()Lorg/eclipse/jgit/lib/GpgSignatureVerifier;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->verifier:Lorg/eclipse/jgit/lib/GpgSignatureVerifier;

    const/4 v1, 0x1

    .line 218
    iput-boolean v1, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->ownVerifier:Z

    goto :goto_2c

    .line 214
    :cond_20
    new-instance v0, Lorg/eclipse/jgit/api/errors/ServiceUnavailableException;

    .line 215
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->signatureVerificationUnavailable:Ljava/lang/String;

    .line 214
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/errors/ServiceUnavailableException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 220
    :cond_2c
    :goto_2c
    iget-object v1, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->config:Lorg/eclipse/jgit/lib/GpgConfig;

    if-nez v1, :cond_3d

    .line 221
    new-instance v1, Lorg/eclipse/jgit/lib/GpgConfig;

    iget-object v2, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/lib/GpgConfig;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    iput-object v1, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->config:Lorg/eclipse/jgit/lib/GpgConfig;

    :cond_3d
    const/4 v1, 0x0

    .line 223
    :try_start_3e
    new-instance v2, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_45
    .catchall {:try_start_3e .. :try_end_45} :catchall_8a

    .line 224
    :try_start_45
    iget-object v3, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->namesToCheck:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :catch_4b
    :cond_4b
    :goto_4b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4
    :try_end_4f
    .catchall {:try_start_45 .. :try_end_4f} :catchall_84

    if-nez v4, :cond_5e

    .line 239
    :try_start_51
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_54
    .catchall {:try_start_51 .. :try_end_54} :catchall_8a

    .line 243
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->ownVerifier:Z

    if-eqz v1, :cond_5d

    .line 244
    iget-object v1, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->verifier:Lorg/eclipse/jgit/lib/GpgSignatureVerifier;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier;->clear()V

    :cond_5d
    return-object v0

    .line 224
    :cond_5e
    :try_start_5e
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 225
    iget-object v5, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v5, v4}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    if-eqz v5, :cond_4b

    .line 226
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    invoke-virtual {v6, v5}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v6
    :try_end_74
    .catchall {:try_start_5e .. :try_end_74} :catchall_84

    if-nez v6, :cond_4b

    .line 229
    :try_start_76
    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v5
    :try_end_7a
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_76 .. :try_end_7a} :catch_4b
    .catchall {:try_start_76 .. :try_end_7a} :catchall_84

    .line 233
    :try_start_7a
    invoke-direct {p0, v5}, Lorg/eclipse/jgit/api/VerifySignatureCommand;->verifyOne(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/api/VerificationResult;

    move-result-object v5

    if-eqz v5, :cond_4b

    .line 235
    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_83
    .catchall {:try_start_7a .. :try_end_83} :catchall_84

    goto :goto_4b

    :catchall_84
    move-exception v0

    move-object v1, v0

    .line 239
    :try_start_86
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v1
    :try_end_8a
    .catchall {:try_start_86 .. :try_end_8a} :catchall_8a

    :catchall_8a
    move-exception v0

    if-eqz v1, :cond_93

    if-eq v1, v0, :cond_92

    :try_start_8f
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_92
    move-object v0, v1

    :cond_93
    throw v0
    :try_end_94
    .catch Ljava/io/IOException; {:try_start_8f .. :try_end_94} :catch_96
    .catchall {:try_start_8f .. :try_end_94} :catchall_94

    :catchall_94
    move-exception v0

    goto :goto_a3

    :catch_96
    move-exception v0

    .line 240
    :try_start_97
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 241
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->signatureVerificationError:Ljava/lang/String;

    .line 240
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_a3
    .catchall {:try_start_97 .. :try_end_a3} :catchall_94

    .line 243
    :goto_a3
    iget-boolean v1, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->ownVerifier:Z

    if-eqz v1, :cond_ac

    .line 244
    iget-object v1, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->verifier:Lorg/eclipse/jgit/lib/GpgSignatureVerifier;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/GpgSignatureVerifier;->clear()V

    .line 246
    :cond_ac
    throw v0
.end method

.method public getVerifier()Lorg/eclipse/jgit/lib/GpgSignatureVerifier;
    .registers 2

    .line 179
    iget-object v0, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->verifier:Lorg/eclipse/jgit/lib/GpgSignatureVerifier;

    return-object v0
.end method

.method public setGpgConfig(Lorg/eclipse/jgit/lib/GpgConfig;)Lorg/eclipse/jgit/api/VerifySignatureCommand;
    .registers 2

    .line 167
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/VerifySignatureCommand;->checkCallable()V

    .line 168
    iput-object p1, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->config:Lorg/eclipse/jgit/lib/GpgConfig;

    return-object p0
.end method

.method public setMode(Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;)Lorg/eclipse/jgit/api/VerifySignatureCommand;
    .registers 2

    .line 137
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/VerifySignatureCommand;->checkCallable()V

    .line 138
    iput-object p1, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->mode:Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    return-object p0
.end method

.method public setVerifier(Lorg/eclipse/jgit/lib/GpgSignatureVerifier;)Lorg/eclipse/jgit/api/VerifySignatureCommand;
    .registers 2

    .line 151
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/VerifySignatureCommand;->checkCallable()V

    .line 152
    iput-object p1, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand;->verifier:Lorg/eclipse/jgit/lib/GpgSignatureVerifier;

    return-object p0
.end method

###### Class org.eclipse.jgit.api.VerifySignatureCommand.Result (org.eclipse.jgit.api.VerifySignatureCommand$Result)
.class Lorg/eclipse/jgit/api/VerifySignatureCommand$Result;
.super Ljava/lang/Object;
.source "VerifySignatureCommand.java"

# interfaces
.implements Lorg/eclipse/jgit/api/VerificationResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/VerifySignatureCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Result"
.end annotation


# instance fields
.field private final object:Lorg/eclipse/jgit/revwalk/RevObject;

.field private final throwable:Ljava/lang/Throwable;

.field private final verification:Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/revwalk/RevObject;Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;Ljava/lang/Throwable;)V
    .registers 4

    .line 284
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 286
    iput-object p1, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand$Result;->object:Lorg/eclipse/jgit/revwalk/RevObject;

    .line 287
    iput-object p2, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand$Result;->verification:Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;

    .line 288
    iput-object p3, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand$Result;->throwable:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public getException()Ljava/lang/Throwable;
    .registers 2

    .line 293
    iget-object v0, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand$Result;->throwable:Ljava/lang/Throwable;

    return-object v0
.end method

.method public getObject()Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 2

    .line 303
    iget-object v0, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand$Result;->object:Lorg/eclipse/jgit/revwalk/RevObject;

    return-object v0
.end method

.method public getVerification()Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;
    .registers 2

    .line 298
    iget-object v0, p0, Lorg/eclipse/jgit/api/VerifySignatureCommand$Result;->verification:Lorg/eclipse/jgit/lib/GpgSignatureVerifier$SignatureVerification;

    return-object v0
.end method

###### Class org.eclipse.jgit.api.VerifySignatureCommand.VerifyMode (org.eclipse.jgit.api.VerifySignatureCommand$VerifyMode)
.class public final enum Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;
.super Ljava/lang/Enum;
.source "VerifySignatureCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/VerifySignatureCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "VerifyMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ANY:Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

.field public static final enum COMMITS:Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

.field public static final enum TAGS:Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 48
    new-instance v0, Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    const-string v1, "ANY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;-><init>(Ljava/lang/String;I)V

    .line 51
    sput-object v0, Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;->ANY:Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    .line 52
    new-instance v1, Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    const-string v3, "COMMITS"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;-><init>(Ljava/lang/String;I)V

    .line 56
    sput-object v1, Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;->COMMITS:Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    .line 57
    new-instance v3, Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    const-string v5, "TAGS"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;-><init>(Ljava/lang/String;I)V

    .line 61
    sput-object v3, Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;->TAGS:Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 47
    sput-object v5, Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;->ENUM$VALUES:[Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 47
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;->ENUM$VALUES:[Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/api/VerifySignatureCommand$VerifyMode;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
