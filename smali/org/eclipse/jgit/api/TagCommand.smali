###### Class org.eclipse.jgit.api.TagCommand (org.eclipse.jgit.api.TagCommand)
.class public Lorg/eclipse/jgit/api/TagCommand;
.super Lorg/eclipse/jgit/api/GitCommand;
.source "TagCommand.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/api/GitCommand<",
        "Lorg/eclipse/jgit/lib/Ref;",
        ">;"
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I


# instance fields
.field private annotated:Ljava/lang/Boolean;

.field private credentialsProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

.field private forceUpdate:Z

.field private gpgConfig:Lorg/eclipse/jgit/lib/GpgConfig;

.field private gpgSigner:Lorg/eclipse/jgit/lib/GpgObjectSigner;

.field private id:Lorg/eclipse/jgit/revwalk/RevObject;

.field private message:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private signed:Ljava/lang/Boolean;

.field private signingKey:Ljava/lang/String;

.field private tagger:Lorg/eclipse/jgit/lib/PersonIdent;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I
    .registers 3

    .line 65
    sget-object v0, Lorg/eclipse/jgit/api/TagCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->values()[Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FAST_FORWARD:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FORCED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->IO_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_31
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_31} :catch_31

    :catch_31
    :try_start_31
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NEW:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_31 .. :try_end_3a} :catch_3a

    :catch_3a
    :try_start_3a
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_43
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3a .. :try_end_43} :catch_43

    :catch_43
    :try_start_43
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NO_CHANGE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_4c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_43 .. :try_end_4c} :catch_4c

    :catch_4c
    :try_start_4c
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_55
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4c .. :try_end_55} :catch_55

    :catch_55
    :try_start_55
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_CURRENT_BRANCH:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_5f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_55 .. :try_end_5f} :catch_5f

    :catch_5f
    :try_start_5f
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_69
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5f .. :try_end_69} :catch_69

    :catch_69
    :try_start_69
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0xc

    aput v2, v0, v1
    :try_end_73
    .catch Ljava/lang/NoSuchFieldError; {:try_start_69 .. :try_end_73} :catch_73

    :catch_73
    :try_start_73
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->RENAMED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_7d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_73 .. :try_end_7d} :catch_7d

    :catch_7d
    sput-object v0, Lorg/eclipse/jgit/api/TagCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

    return-object v0
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 95
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/api/GitCommand;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 96
    invoke-static {}, Lorg/eclipse/jgit/transport/CredentialsProvider;->getDefault()Lorg/eclipse/jgit/transport/CredentialsProvider;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->credentialsProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

    return-void
.end method

.method private processOptions(Lorg/eclipse/jgit/lib/RepositoryState;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/InvalidTagNameException;,
            Lorg/eclipse/jgit/api/errors/ServiceUnavailableException;,
            Lorg/eclipse/jgit/api/errors/UnsupportedSigningFormatException;
        }
    .end annotation

    .line 216
    iget-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->name:Ljava/lang/String;

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_e6

    .line 217
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "refs/tags/"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/eclipse/jgit/api/TagCommand;->name:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/lib/Repository;->isValidRefName(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1f

    goto/16 :goto_e6

    .line 222
    :cond_1f
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TagCommand;->isAnnotated()Z

    move-result p1

    if-nez p1, :cond_41

    .line 223
    iget-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->message:Ljava/lang/String;

    if-eqz p1, :cond_2f

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_35

    :cond_2f
    iget-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->tagger:Lorg/eclipse/jgit/lib/PersonIdent;

    if-nez p1, :cond_35

    goto/16 :goto_e5

    .line 224
    :cond_35
    new-instance p1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 225
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->messageAndTaggerNotAllowedInUnannotatedTags:Ljava/lang/String;

    .line 224
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 228
    :cond_41
    iget-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->tagger:Lorg/eclipse/jgit/lib/PersonIdent;

    if-nez p1, :cond_4e

    .line 229
    new-instance p1, Lorg/eclipse/jgit/lib/PersonIdent;

    iget-object v2, p0, Lorg/eclipse/jgit/api/TagCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {p1, v2}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->tagger:Lorg/eclipse/jgit/lib/PersonIdent;

    .line 232
    :cond_4e
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v2, p0, Lorg/eclipse/jgit/api/TagCommand;->signed:Ljava/lang/Boolean;

    invoke-virtual {p1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5c

    iget-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->signingKey:Ljava/lang/String;

    if-eqz p1, :cond_e5

    .line 233
    :cond_5c
    iget-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->gpgConfig:Lorg/eclipse/jgit/lib/GpgConfig;

    if-nez p1, :cond_6d

    .line 234
    new-instance p1, Lorg/eclipse/jgit/lib/GpgConfig;

    iget-object v2, p0, Lorg/eclipse/jgit/api/TagCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v2

    invoke-direct {p1, v2}, Lorg/eclipse/jgit/lib/GpgConfig;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    iput-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->gpgConfig:Lorg/eclipse/jgit/lib/GpgConfig;

    .line 236
    :cond_6d
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TagCommand;->isSigned()Z

    move-result p1

    if-nez p1, :cond_7c

    iget-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->gpgConfig:Lorg/eclipse/jgit/lib/GpgConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/GpgConfig;->isSignAllTags()Z

    move-result p1

    if-nez p1, :cond_7c

    goto :goto_7d

    :cond_7c
    move v0, v1

    .line 237
    :goto_7d
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lorg/eclipse/jgit/api/TagCommand;->annotated:Ljava/lang/Boolean;

    invoke-virtual {p1, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8f

    if-nez v0, :cond_8f

    .line 238
    iget-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->gpgConfig:Lorg/eclipse/jgit/lib/GpgConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/GpgConfig;->isSignAnnotated()Z

    move-result v0

    :cond_8f
    if-eqz v0, :cond_e5

    .line 241
    iget-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->signingKey:Ljava/lang/String;

    if-nez p1, :cond_9d

    .line 242
    iget-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->gpgConfig:Lorg/eclipse/jgit/lib/GpgConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/GpgConfig;->getSigningKey()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->signingKey:Ljava/lang/String;

    .line 244
    :cond_9d
    iget-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->gpgSigner:Lorg/eclipse/jgit/lib/GpgObjectSigner;

    if-nez p1, :cond_ba

    .line 245
    invoke-static {}, Lorg/eclipse/jgit/lib/GpgSigner;->getDefault()Lorg/eclipse/jgit/lib/GpgSigner;

    move-result-object p1

    .line 246
    instance-of v0, p1, Lorg/eclipse/jgit/lib/GpgObjectSigner;

    if-eqz v0, :cond_ae

    .line 250
    check-cast p1, Lorg/eclipse/jgit/lib/GpgObjectSigner;

    iput-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->gpgSigner:Lorg/eclipse/jgit/lib/GpgObjectSigner;

    goto :goto_ba

    .line 247
    :cond_ae
    new-instance p1, Lorg/eclipse/jgit/api/errors/ServiceUnavailableException;

    .line 248
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->signingServiceUnavailable:Ljava/lang/String;

    .line 247
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/api/errors/ServiceUnavailableException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 254
    :cond_ba
    :goto_ba
    iget-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->message:Ljava/lang/String;

    if-eqz p1, :cond_e5

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_e5

    .line 255
    iget-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->message:Ljava/lang/String;

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_e5

    .line 256
    iget-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->message:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 p1, 0xa

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->message:Ljava/lang/String;

    :cond_e5
    :goto_e5
    return-void

    .line 218
    :cond_e6
    :goto_e6
    new-instance p1, Lorg/eclipse/jgit/api/errors/InvalidTagNameException;

    .line 219
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->tagNameInvalid:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    .line 220
    iget-object v3, p0, Lorg/eclipse/jgit/api/TagCommand;->name:Ljava/lang/String;

    if-nez v3, :cond_f6

    const-string v3, "<null>"

    :cond_f6
    aput-object v3, v1, v0

    .line 219
    invoke-static {v2, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 218
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/api/errors/InvalidTagNameException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private updateTagRef(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;,
            Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;
        }
    .end annotation

    .line 166
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "refs/tags/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 167
    iget-object v0, p0, Lorg/eclipse/jgit/api/TagCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, p3}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v0

    .line 168
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 169
    iget-boolean p1, p0, Lorg/eclipse/jgit/api/TagCommand;->forceUpdate:Z

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setForceUpdate(Z)V

    .line 170
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "tagged "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/api/TagCommand;->name:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    .line 171
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/lib/RefUpdate;->update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    .line 172
    invoke-static {}, Lorg/eclipse/jgit/api/TagCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I

    move-result-object p2

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v2

    aget p2, p2, v2

    const/4 v2, 0x2

    if-eq p2, v2, :cond_a2

    const/4 v0, 0x3

    const/4 v3, 0x1

    if-eq p2, v0, :cond_83

    const/4 v4, 0x4

    if-eq p2, v4, :cond_7c

    const/4 v4, 0x5

    if-eq p2, v4, :cond_7c

    const/4 v4, 0x7

    if-eq p2, v4, :cond_68

    .line 192
    new-instance p2, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 193
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->updatingRefFailed:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p3, v0, v1

    aput-object p4, v0, v3

    aput-object p1, v0, v2

    .line 192
    invoke-static {v4, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 188
    :cond_68
    new-instance p2, Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;

    .line 189
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->tagAlreadyExists:Ljava/lang/String;

    new-array v0, v3, [Ljava/lang/Object;

    aput-object p4, v0, v1

    .line 188
    invoke-static {p3, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/RefUpdate$Result;)V

    throw p2

    .line 175
    :cond_7c
    iget-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1

    .line 181
    :cond_83
    iget-boolean p2, p0, Lorg/eclipse/jgit/api/TagCommand;->forceUpdate:Z

    if-eqz p2, :cond_8e

    .line 182
    iget-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1, p3}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1

    .line 184
    :cond_8e
    new-instance p2, Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;

    .line 185
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->tagAlreadyExists:Ljava/lang/String;

    new-array v0, v3, [Ljava/lang/Object;

    aput-object p4, v0, v1

    invoke-static {p3, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    .line 184
    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/api/errors/RefAlreadyExistsException;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/RefUpdate$Result;)V

    throw p2

    .line 177
    :cond_a2
    new-instance p2, Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;

    .line 178
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->couldNotLockHEAD:Ljava/lang/String;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p4

    .line 177
    invoke-direct {p2, p3, p4, p1}, Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/RefUpdate$Result;)V

    throw p2
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TagCommand;->call()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/eclipse/jgit/lib/Ref;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/api/errors/GitAPIException;,
            Lorg/eclipse/jgit/api/errors/ConcurrentRefUpdateException;,
            Lorg/eclipse/jgit/api/errors/InvalidTagNameException;,
            Lorg/eclipse/jgit/api/errors/NoHeadException;
        }
    .end annotation

    .line 112
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TagCommand;->checkCallable()V

    .line 114
    iget-object v0, p0, Lorg/eclipse/jgit/api/TagCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRepositoryState()Lorg/eclipse/jgit/lib/RepositoryState;

    move-result-object v0

    .line 115
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/api/TagCommand;->processOptions(Lorg/eclipse/jgit/lib/RepositoryState;)V

    const/4 v0, 0x0

    .line 117
    :try_start_d
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/api/TagCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_14
    .catchall {:try_start_d .. :try_end_14} :catchall_cc

    .line 119
    :try_start_14
    iget-object v2, p0, Lorg/eclipse/jgit/api/TagCommand;->id:Lorg/eclipse/jgit/revwalk/RevObject;

    if-nez v2, :cond_35

    .line 120
    iget-object v2, p0, Lorg/eclipse/jgit/api/TagCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    const-string v3, "HEAD^{commit}"

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-eqz v2, :cond_29

    .line 125
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/api/TagCommand;->id:Lorg/eclipse/jgit/revwalk/RevObject;

    goto :goto_35

    .line 122
    :cond_29
    new-instance v0, Lorg/eclipse/jgit/api/errors/NoHeadException;

    .line 123
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->tagOnRepoWithoutHEADCurrentlyNotSupported:Ljava/lang/String;

    .line 122
    invoke-direct {v0, v2}, Lorg/eclipse/jgit/api/errors/NoHeadException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 128
    :cond_35
    :goto_35
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TagCommand;->isAnnotated()Z

    move-result v2

    if-nez v2, :cond_6a

    .line 129
    iget-object v2, p0, Lorg/eclipse/jgit/api/TagCommand;->id:Lorg/eclipse/jgit/revwalk/RevObject;

    iget-object v3, p0, Lorg/eclipse/jgit/api/TagCommand;->name:Ljava/lang/String;

    .line 130
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "SimpleTag["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lorg/eclipse/jgit/api/TagCommand;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lorg/eclipse/jgit/api/TagCommand;->id:Lorg/eclipse/jgit/revwalk/RevObject;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "]"

    .line 131
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 130
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 129
    invoke-direct {p0, v2, v1, v3, v4}, Lorg/eclipse/jgit/api/TagCommand;->updateTagRef(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2
    :try_end_66
    .catchall {:try_start_14 .. :try_end_66} :catchall_c7

    .line 156
    :try_start_66
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_cc

    return-object v2

    .line 135
    :cond_6a
    :try_start_6a
    new-instance v8, Lorg/eclipse/jgit/lib/TagBuilder;

    invoke-direct {v8}, Lorg/eclipse/jgit/lib/TagBuilder;-><init>()V

    .line 136
    iget-object v2, p0, Lorg/eclipse/jgit/api/TagCommand;->name:Ljava/lang/String;

    invoke-virtual {v8, v2}, Lorg/eclipse/jgit/lib/TagBuilder;->setTag(Ljava/lang/String;)V

    .line 137
    iget-object v2, p0, Lorg/eclipse/jgit/api/TagCommand;->message:Ljava/lang/String;

    invoke-virtual {v8, v2}, Lorg/eclipse/jgit/lib/TagBuilder;->setMessage(Ljava/lang/String;)V

    .line 138
    iget-object v2, p0, Lorg/eclipse/jgit/api/TagCommand;->tagger:Lorg/eclipse/jgit/lib/PersonIdent;

    invoke-virtual {v8, v2}, Lorg/eclipse/jgit/lib/TagBuilder;->setTagger(Lorg/eclipse/jgit/lib/PersonIdent;)V

    .line 139
    iget-object v2, p0, Lorg/eclipse/jgit/api/TagCommand;->id:Lorg/eclipse/jgit/revwalk/RevObject;

    invoke-virtual {v8, v2}, Lorg/eclipse/jgit/lib/TagBuilder;->setObjectId(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 141
    iget-object v2, p0, Lorg/eclipse/jgit/api/TagCommand;->gpgSigner:Lorg/eclipse/jgit/lib/GpgObjectSigner;

    if-eqz v2, :cond_93

    .line 142
    iget-object v4, p0, Lorg/eclipse/jgit/api/TagCommand;->signingKey:Ljava/lang/String;

    iget-object v5, p0, Lorg/eclipse/jgit/api/TagCommand;->tagger:Lorg/eclipse/jgit/lib/PersonIdent;

    .line 143
    iget-object v6, p0, Lorg/eclipse/jgit/api/TagCommand;->credentialsProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

    iget-object v7, p0, Lorg/eclipse/jgit/api/TagCommand;->gpgConfig:Lorg/eclipse/jgit/lib/GpgConfig;

    move-object v3, v8

    .line 142
    invoke-interface/range {v2 .. v7}, Lorg/eclipse/jgit/lib/GpgObjectSigner;->signObject(Lorg/eclipse/jgit/lib/ObjectBuilder;Ljava/lang/String;Lorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/transport/CredentialsProvider;Lorg/eclipse/jgit/lib/GpgConfig;)V
    :try_end_93
    .catchall {:try_start_6a .. :try_end_93} :catchall_c7

    .line 147
    :cond_93
    :try_start_93
    iget-object v2, p0, Lorg/eclipse/jgit/api/TagCommand;->repo:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->newObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v2
    :try_end_99
    .catchall {:try_start_93 .. :try_end_99} :catchall_bc

    .line 148
    :try_start_99
    invoke-virtual {v2, v8}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(Lorg/eclipse/jgit/lib/TagBuilder;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 149
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectInserter;->flush()V

    .line 151
    invoke-virtual {v8}, Lorg/eclipse/jgit/lib/TagBuilder;->getTag()Ljava/lang/String;

    move-result-object v4

    .line 152
    invoke-virtual {v8}, Lorg/eclipse/jgit/lib/TagBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v3, v1, v4, v5}, Lorg/eclipse/jgit/api/TagCommand;->updateTagRef(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v3
    :try_end_ac
    .catchall {:try_start_99 .. :try_end_ac} :catchall_b5

    if-eqz v2, :cond_b1

    .line 154
    :try_start_ae
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V
    :try_end_b1
    .catchall {:try_start_ae .. :try_end_b1} :catchall_bc

    .line 156
    :cond_b1
    :try_start_b1
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_b4
    .catchall {:try_start_b1 .. :try_end_b4} :catchall_cc

    return-object v3

    :catchall_b5
    move-exception v0

    if-eqz v2, :cond_bb

    .line 154
    :try_start_b8
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    :cond_bb
    throw v0
    :try_end_bc
    .catchall {:try_start_b8 .. :try_end_bc} :catchall_bc

    :catchall_bc
    move-exception v2

    if-eqz v0, :cond_c5

    if-eq v0, v2, :cond_c6

    :try_start_c1
    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_c6

    :cond_c5
    move-object v0, v2

    :cond_c6
    :goto_c6
    throw v0
    :try_end_c7
    .catchall {:try_start_c1 .. :try_end_c7} :catchall_c7

    :catchall_c7
    move-exception v0

    .line 156
    :try_start_c8
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_cc
    .catchall {:try_start_c8 .. :try_end_cc} :catchall_cc

    :catchall_cc
    move-exception v1

    if-eqz v0, :cond_d5

    if-eq v0, v1, :cond_d6

    :try_start_d1
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_d6

    :cond_d5
    move-object v0, v1

    :cond_d6
    :goto_d6
    throw v0
    :try_end_d7
    .catch Ljava/io/IOException; {:try_start_d1 .. :try_end_d7} :catch_d7

    :catch_d7
    move-exception v0

    .line 157
    new-instance v1, Lorg/eclipse/jgit/api/errors/JGitInternalException;

    .line 158
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->exceptionCaughtDuringExecutionOfTagCommand:Ljava/lang/String;

    .line 157
    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/api/errors/JGitInternalException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getMessage()Ljava/lang/String;
    .registers 2

    .line 291
    iget-object v0, p0, Lorg/eclipse/jgit/api/TagCommand;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 282
    iget-object v0, p0, Lorg/eclipse/jgit/api/TagCommand;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getObjectId()Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 2

    .line 395
    iget-object v0, p0, Lorg/eclipse/jgit/api/TagCommand;->id:Lorg/eclipse/jgit/revwalk/RevObject;

    return-object v0
.end method

.method public getSigningKey()Ljava/lang/String;
    .registers 2

    .line 498
    iget-object v0, p0, Lorg/eclipse/jgit/api/TagCommand;->signingKey:Ljava/lang/String;

    return-object v0
.end method

.method public getTagger()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 2

    .line 386
    iget-object v0, p0, Lorg/eclipse/jgit/api/TagCommand;->tagger:Lorg/eclipse/jgit/lib/PersonIdent;

    return-object v0
.end method

.method public isAnnotated()Z
    .registers 4

    .line 457
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lorg/eclipse/jgit/api/TagCommand;->annotated:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_14

    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TagCommand;->isSigned()Z

    move-result v0

    if-nez v0, :cond_14

    move v0, v1

    goto :goto_15

    :cond_14
    move v0, v2

    :goto_15
    if-eqz v0, :cond_18

    return v2

    .line 462
    :cond_18
    iget-object v0, p0, Lorg/eclipse/jgit/api/TagCommand;->annotated:Ljava/lang/Boolean;

    if-nez v0, :cond_1d

    return v2

    :cond_1d
    return v1
.end method

.method public isForceUpdate()Z
    .registers 2

    .line 418
    iget-boolean v0, p0, Lorg/eclipse/jgit/api/TagCommand;->forceUpdate:Z

    return v0
.end method

.method public isSigned()Z
    .registers 3

    .line 315
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lorg/eclipse/jgit/api/TagCommand;->signed:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    iget-object v0, p0, Lorg/eclipse/jgit/api/TagCommand;->signingKey:Ljava/lang/String;

    if-nez v0, :cond_10

    const/4 v0, 0x0

    return v0

    :cond_10
    const/4 v0, 0x1

    return v0
.end method

.method public setAnnotated(Z)Lorg/eclipse/jgit/api/TagCommand;
    .registers 2

    .line 444
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TagCommand;->checkCallable()V

    .line 445
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->annotated:Ljava/lang/Boolean;

    return-object p0
.end method

.method public setCredentialsProvider(Lorg/eclipse/jgit/transport/CredentialsProvider;)Lorg/eclipse/jgit/api/TagCommand;
    .registers 2

    .line 512
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TagCommand;->checkCallable()V

    .line 513
    iput-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->credentialsProvider:Lorg/eclipse/jgit/transport/CredentialsProvider;

    return-object p0
.end method

.method public setForceUpdate(Z)Lorg/eclipse/jgit/api/TagCommand;
    .registers 2

    .line 430
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TagCommand;->checkCallable()V

    .line 431
    iput-boolean p1, p0, Lorg/eclipse/jgit/api/TagCommand;->forceUpdate:Z

    return-object p0
.end method

.method public setGpgConfig(Lorg/eclipse/jgit/lib/GpgConfig;)Lorg/eclipse/jgit/api/TagCommand;
    .registers 2

    .line 361
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TagCommand;->checkCallable()V

    .line 362
    iput-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->gpgConfig:Lorg/eclipse/jgit/lib/GpgConfig;

    return-object p0
.end method

.method public setGpgSigner(Lorg/eclipse/jgit/lib/GpgObjectSigner;)Lorg/eclipse/jgit/api/TagCommand;
    .registers 2

    .line 345
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TagCommand;->checkCallable()V

    .line 346
    iput-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->gpgSigner:Lorg/eclipse/jgit/lib/GpgObjectSigner;

    return-object p0
.end method

.method public setMessage(Ljava/lang/String;)Lorg/eclipse/jgit/api/TagCommand;
    .registers 2

    .line 302
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TagCommand;->checkCallable()V

    .line 303
    iput-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->message:Ljava/lang/String;

    return-object p0
.end method

.method public setName(Ljava/lang/String;)Lorg/eclipse/jgit/api/TagCommand;
    .registers 2

    .line 271
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TagCommand;->checkCallable()V

    .line 272
    iput-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->name:Ljava/lang/String;

    return-object p0
.end method

.method public setObjectId(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/api/TagCommand;
    .registers 2

    .line 407
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TagCommand;->checkCallable()V

    .line 408
    iput-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->id:Lorg/eclipse/jgit/revwalk/RevObject;

    return-object p0
.end method

.method public setSigned(Z)Lorg/eclipse/jgit/api/TagCommand;
    .registers 2

    .line 331
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TagCommand;->checkCallable()V

    .line 332
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->signed:Ljava/lang/Boolean;

    return-object p0
.end method

.method public setSigningKey(Ljava/lang/String;)Lorg/eclipse/jgit/api/TagCommand;
    .registers 2

    .line 486
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TagCommand;->checkCallable()V

    .line 487
    iput-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->signingKey:Ljava/lang/String;

    return-object p0
.end method

.method public setTagger(Lorg/eclipse/jgit/lib/PersonIdent;)Lorg/eclipse/jgit/api/TagCommand;
    .registers 2

    .line 375
    invoke-virtual {p0}, Lorg/eclipse/jgit/api/TagCommand;->checkCallable()V

    .line 376
    iput-object p1, p0, Lorg/eclipse/jgit/api/TagCommand;->tagger:Lorg/eclipse/jgit/lib/PersonIdent;

    return-object p0
.end method
