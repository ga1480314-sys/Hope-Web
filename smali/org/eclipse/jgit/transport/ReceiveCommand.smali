###### Class org.eclipse.jgit.transport.ReceiveCommand (org.eclipse.jgit.transport.ReceiveCommand)
.class public Lorg/eclipse/jgit/transport/ReceiveCommand;
.super Ljava/lang/Object;
.source "ReceiveCommand.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/ReceiveCommand$Result;,
        Lorg/eclipse/jgit/transport/ReceiveCommand$Type;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type:[I


# instance fields
.field private customRefLog:Z

.field private forceRefLog:Ljava/lang/Boolean;

.field private message:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final newId:Lorg/eclipse/jgit/lib/ObjectId;

.field private final newSymref:Ljava/lang/String;

.field private final oldId:Lorg/eclipse/jgit/lib/ObjectId;

.field private final oldSymref:Ljava/lang/String;

.field private ref:Lorg/eclipse/jgit/lib/Ref;

.field private refLogIncludeResult:Z

.field private refLogMessage:Ljava/lang/String;

.field private status:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

.field private type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

.field private typeIsCorrect:Z


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I
    .registers 3

    .line 40
    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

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
    sput-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

    return-object v0
.end method

.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type()[I
    .registers 3

    .line 40
    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->values()[Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->CREATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    sput-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type:[I

    return-object v0
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 458
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->status:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-eqz p3, :cond_45

    .line 459
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_45

    .line 463
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->oldId:Lorg/eclipse/jgit/lib/ObjectId;

    .line 464
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->oldSymref:Ljava/lang/String;

    .line 465
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->newId:Lorg/eclipse/jgit/lib/ObjectId;

    .line 466
    iput-object p2, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->newSymref:Ljava/lang/String;

    .line 467
    iput-object p3, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->name:Ljava/lang/String;

    if-nez p1, :cond_36

    if-eqz p2, :cond_2a

    .line 473
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->CREATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    goto :goto_41

    .line 470
    :cond_2a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 471
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->bothRefTargetsMustNotBeNull:Ljava/lang/String;

    .line 470
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_36
    if-eqz p2, :cond_3d

    .line 475
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    goto :goto_41

    .line 477
    :cond_3d
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    :goto_41
    const/4 p1, 0x1

    .line 479
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->typeIsCorrect:Z

    return-void

    .line 460
    :cond_45
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 461
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->nameMustNotBeNullOrEmpty:Ljava/lang/String;

    .line 460
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V
    .registers 5

    .line 422
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->status:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-eqz p2, :cond_4a

    if-eqz p3, :cond_3e

    .line 427
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3e

    .line 431
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->oldId:Lorg/eclipse/jgit/lib/ObjectId;

    .line 432
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->oldSymref:Ljava/lang/String;

    .line 433
    iput-object p2, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->newId:Lorg/eclipse/jgit/lib/ObjectId;

    const/4 v0, 0x0

    .line 434
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->newSymref:Ljava/lang/String;

    .line 435
    iput-object p3, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->name:Ljava/lang/String;

    if-nez p1, :cond_27

    .line 437
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->CREATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    goto :goto_3a

    .line 438
    :cond_27
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-static {p1, p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-nez p1, :cond_36

    .line 439
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    goto :goto_3a

    .line 441
    :cond_36
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    :goto_3a
    const/4 p1, 0x1

    .line 443
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->typeIsCorrect:Z

    return-void

    .line 428
    :cond_3e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 429
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->nameMustNotBeNullOrEmpty:Ljava/lang/String;

    .line 428
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 424
    :cond_4a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 425
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->newIdMustNotBeNull:Ljava/lang/String;

    .line 424
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private constructor <init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 385
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->status:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-eqz p1, :cond_4a

    if-eqz p3, :cond_3e

    .line 390
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3e

    .line 394
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->oldId:Lorg/eclipse/jgit/lib/ObjectId;

    const/4 v0, 0x0

    .line 395
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->oldSymref:Ljava/lang/String;

    .line 396
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->newId:Lorg/eclipse/jgit/lib/ObjectId;

    .line 397
    iput-object p2, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->newSymref:Ljava/lang/String;

    .line 398
    iput-object p3, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->name:Ljava/lang/String;

    .line 399
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p3

    invoke-static {p3, p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-eqz p1, :cond_2f

    .line 400
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->CREATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    goto :goto_3a

    :cond_2f
    if-eqz p2, :cond_36

    .line 402
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    goto :goto_3a

    .line 404
    :cond_36
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    :goto_3a
    const/4 p1, 0x1

    .line 406
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->typeIsCorrect:Z

    return-void

    .line 391
    :cond_3e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 392
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->nameMustNotBeNullOrEmpty:Ljava/lang/String;

    .line 391
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 387
    :cond_4a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 388
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->oldIdMustNotBeNull:Ljava/lang/String;

    .line 387
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V
    .registers 5

    .line 273
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->status:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-eqz p1, :cond_57

    if-eqz p2, :cond_4b

    if-eqz p3, :cond_3f

    .line 283
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3f

    .line 287
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->oldId:Lorg/eclipse/jgit/lib/ObjectId;

    const/4 v0, 0x0

    .line 288
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->oldSymref:Ljava/lang/String;

    .line 289
    iput-object p2, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->newId:Lorg/eclipse/jgit/lib/ObjectId;

    .line 290
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->newSymref:Ljava/lang/String;

    .line 291
    iput-object p3, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->name:Ljava/lang/String;

    .line 293
    sget-object p3, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    iput-object p3, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    .line 294
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p3

    invoke-virtual {p3, p1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-eqz p1, :cond_30

    .line 295
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->CREATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    .line 297
    :cond_30
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-eqz p1, :cond_3e

    .line 298
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    :cond_3e
    return-void

    .line 284
    :cond_3f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 285
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->nameMustNotBeNullOrEmpty:Ljava/lang/String;

    .line 284
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 280
    :cond_4b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 281
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->newIdMustNotBeNull:Ljava/lang/String;

    .line 280
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 276
    :cond_57
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 277
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->oldIdMustNotBeNull:Ljava/lang/String;

    .line 276
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;Lorg/eclipse/jgit/transport/ReceiveCommand$Type;)V
    .registers 6

    .line 325
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->status:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-eqz p1, :cond_a9

    if-eqz p2, :cond_9d

    if-eqz p3, :cond_91

    .line 335
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_91

    .line 339
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->oldId:Lorg/eclipse/jgit/lib/ObjectId;

    const/4 v0, 0x0

    .line 340
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->oldSymref:Ljava/lang/String;

    .line 341
    iput-object p2, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->newId:Lorg/eclipse/jgit/lib/ObjectId;

    .line 342
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->newSymref:Ljava/lang/String;

    .line 343
    iput-object p3, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->name:Ljava/lang/String;

    .line 344
    invoke-static {}, Lorg/eclipse/jgit/transport/ReceiveCommand;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type()[I

    move-result-object p3

    invoke-virtual {p4}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->ordinal()I

    move-result v0

    aget p3, p3, v0

    const/4 v0, 0x1

    if-eq p3, v0, :cond_78

    const/4 v0, 0x2

    if-eq p3, v0, :cond_57

    const/4 v0, 0x3

    if-eq p3, v0, :cond_57

    const/4 p1, 0x4

    if-ne p3, p1, :cond_4b

    .line 352
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-eqz p1, :cond_3f

    goto :goto_82

    .line 353
    :cond_3f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 354
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->deleteRequiresZeroNewId:Ljava/lang/String;

    .line 353
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 366
    :cond_4b
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 367
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->enumValueNotSupported0:Ljava/lang/String;

    .line 366
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 359
    :cond_57
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p3

    invoke-virtual {p3, p2}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p2

    if-nez p2, :cond_6c

    .line 360
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-nez p1, :cond_6c

    goto :goto_82

    .line 361
    :cond_6c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 362
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->updateRequiresOldIdAndNewId:Ljava/lang/String;

    .line 361
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 346
    :cond_78
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-eqz p1, :cond_85

    .line 369
    :goto_82
    iput-object p4, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    return-void

    .line 347
    :cond_85
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 348
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->createRequiresZeroOldId:Ljava/lang/String;

    .line 347
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 336
    :cond_91
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 337
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->nameMustNotBeNullOrEmpty:Ljava/lang/String;

    .line 336
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 332
    :cond_9d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 333
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->newIdMustNotBeNull:Ljava/lang/String;

    .line 332
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 328
    :cond_a9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 329
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->oldIdMustNotBeNull:Ljava/lang/String;

    .line 328
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static abort(Ljava/lang/Iterable;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)V"
        }
    .end annotation

    .line 157
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 158
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v1

    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-ne v1, v2, :cond_4

    .line 159
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 160
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->transactionAborted:Ljava/lang/String;

    .line 159
    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    goto :goto_4
.end method

.method public static filter(Ljava/lang/Iterable;Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;",
            "Lorg/eclipse/jgit/transport/ReceiveCommand$Result;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;"
        }
    .end annotation

    .line 117
    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_11

    .line 118
    new-instance v0, Ljava/util/ArrayList;

    move-object v1, p0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    goto :goto_16

    .line 120
    :cond_11
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 121
    :goto_16
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1a
    :goto_1a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_21

    return-object v0

    :cond_21
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 122
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v2

    if-ne v2, p1, :cond_1a

    .line 123
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1a
.end method

.method public static filter(Ljava/util/List;Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;",
            "Lorg/eclipse/jgit/transport/ReceiveCommand$Result;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;"
        }
    .end annotation

    .line 141
    invoke-static {p0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->filter(Ljava/lang/Iterable;Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static isTransactionAborted(Lorg/eclipse/jgit/transport/ReceiveCommand;)Z
    .registers 3

    .line 175
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-ne v0, v1, :cond_1a

    .line 176
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->transactionAborted:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method public static link(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/transport/ReceiveCommand;
    .registers 4
    .param p0    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 210
    new-instance v0, Lorg/eclipse/jgit/transport/ReceiveCommand;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/transport/ReceiveCommand;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static link(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/transport/ReceiveCommand;
    .registers 4

    .line 193
    new-instance v0, Lorg/eclipse/jgit/transport/ReceiveCommand;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/transport/ReceiveCommand;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static unlink(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)Lorg/eclipse/jgit/transport/ReceiveCommand;
    .registers 4

    .line 227
    new-instance v0, Lorg/eclipse/jgit/transport/ReceiveCommand;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/transport/ReceiveCommand;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public disableRefLog()V
    .registers 2

    const/4 v0, 0x1

    .line 602
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->customRefLog:Z

    const/4 v0, 0x0

    .line 603
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->refLogMessage:Ljava/lang/String;

    const/4 v0, 0x0

    .line 604
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->refLogIncludeResult:Z

    return-void
.end method

.method public execute(Lorg/eclipse/jgit/transport/ReceivePack;)V
    .registers 7

    .line 742
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldSymref()Ljava/lang/String;

    move-result-object v0

    .line 743
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewSymref()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    if-nez v1, :cond_15

    .line 744
    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    sget-object v3, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-ne v1, v3, :cond_13

    if-nez v0, :cond_15

    :cond_13
    const/4 v1, 0x0

    goto :goto_16

    :cond_15
    move v1, v2

    .line 745
    :goto_16
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceivePack;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v3

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v1

    if-eqz v0, :cond_46

    .line 747
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v3

    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v3

    if-eqz v3, :cond_40

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v3

    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v3

    .line 748
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_46

    .line 749
    :cond_40
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    return-void

    .line 754
    :cond_46
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceivePack;->getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogIdent(Lorg/eclipse/jgit/lib/PersonIdent;)V

    .line 755
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->refLogMessage:Ljava/lang/String;

    iget-boolean v3, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->refLogIncludeResult:Z

    invoke-virtual {v1, v0, v3}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    .line 756
    invoke-static {}, Lorg/eclipse/jgit/transport/ReceiveCommand;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type()[I

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->ordinal()I

    move-result v3

    aget v0, v0, v3

    if-eq v0, v2, :cond_92

    const/4 v3, 0x2

    if-eq v0, v3, :cond_92

    const/4 v3, 0x3

    if-eq v0, v3, :cond_92

    const/4 v3, 0x4

    if-eq v0, v3, :cond_6e

    goto :goto_ce

    .line 758
    :cond_6e
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-nez v0, :cond_83

    .line 763
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 765
    :cond_83
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/RefUpdate;->setForceUpdate(Z)V

    .line 766
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceivePack;->getRevWalk()Lorg/eclipse/jgit/revwalk/RevWalk;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->delete(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/lib/RefUpdate$Result;)V

    goto :goto_ce

    .line 772
    :cond_92
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceivePack;->isAllowNonFastForwards()Z

    move-result v0

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/RefUpdate;->setForceUpdate(Z)V

    .line 773
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    const-string v0, "push"

    .line 774
    invoke-virtual {v1, v0, v2}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    .line 775
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewSymref()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b7

    .line 776
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewSymref()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->link(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/lib/RefUpdate$Result;)V

    goto :goto_ce

    .line 778
    :cond_b7
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 779
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceivePack;->getRevWalk()Lorg/eclipse/jgit/revwalk/RevWalk;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/lib/RefUpdate$Result;)V
    :try_end_c9
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_c9} :catch_ca

    goto :goto_ce

    :catch_ca
    move-exception p1

    .line 784
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->reject(Ljava/io/IOException;)V

    :goto_ce
    return-void
.end method

.method public getMessage()Ljava/lang/String;
    .registers 2

    .line 564
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getNewId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 508
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->newId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getNewSymref()Ljava/lang/String;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 519
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->newSymref:Ljava/lang/String;

    return-object v0
.end method

.method public getOldId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 488
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->oldId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getOldSymref()Ljava/lang/String;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 499
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->oldSymref:Ljava/lang/String;

    return-object v0
.end method

.method public getRef()Lorg/eclipse/jgit/lib/Ref;
    .registers 2

    .line 546
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->ref:Lorg/eclipse/jgit/lib/Ref;

    return-object v0
.end method

.method public getRefLogMessage()Ljava/lang/String;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 651
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->refLogMessage:Ljava/lang/String;

    return-object v0
.end method

.method public getRefName()Ljava/lang/String;
    .registers 2

    .line 528
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;
    .registers 2

    .line 555
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->status:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    return-object v0
.end method

.method public getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;
    .registers 2

    .line 537
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    return-object v0
.end method

.method public hasCustomRefLog()Z
    .registers 2

    .line 629
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->customRefLog:Z

    return v0
.end method

.method public isForceRefLog()Ljava/lang/Boolean;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 674
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->forceRefLog:Ljava/lang/Boolean;

    return-object v0
.end method

.method public isRefLogDisabled()Z
    .registers 2

    .line 639
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->refLogMessage:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public isRefLogIncludingResult()Z
    .registers 2

    .line 662
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->refLogIncludeResult:Z

    return v0
.end method

.method reject(Ljava/io/IOException;)V
    .registers 6

    .line 848
    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 849
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->lockError:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v3

    .line 848
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    return-void
.end method

.method public setForceRefLog(Z)V
    .registers 2

    .line 614
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->forceRefLog:Ljava/lang/Boolean;

    return-void
.end method

.method setRef(Lorg/eclipse/jgit/lib/Ref;)V
    .registers 2

    .line 789
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->ref:Lorg/eclipse/jgit/lib/Ref;

    return-void
.end method

.method public setRefLogMessage(Ljava/lang/String;Z)V
    .registers 4

    const/4 v0, 0x1

    .line 582
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->customRefLog:Z

    if-nez p1, :cond_b

    if-nez p2, :cond_b

    .line 584
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->disableRefLog()V

    goto :goto_1a

    :cond_b
    if-nez p1, :cond_16

    if-eqz p2, :cond_16

    const-string p1, ""

    .line 586
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->refLogMessage:Ljava/lang/String;

    .line 587
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->refLogIncludeResult:Z

    goto :goto_1a

    .line 589
    :cond_16
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->refLogMessage:Ljava/lang/String;

    .line 590
    iput-boolean p2, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->refLogIncludeResult:Z

    :goto_1a
    return-void
.end method

.method public setResult(Lorg/eclipse/jgit/lib/RefUpdate$Result;)V
    .registers 4

    .line 808
    invoke-static {}, Lorg/eclipse/jgit/transport/ReceiveCommand;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_42

    .line 842
    :pswitch_d
    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    goto :goto_40

    .line 838
    :pswitch_17
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    goto :goto_40

    .line 834
    :pswitch_1d
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    goto :goto_40

    .line 830
    :pswitch_23
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_CURRENT_BRANCH:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    goto :goto_40

    .line 826
    :pswitch_29
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    goto :goto_40

    .line 822
    :pswitch_2f
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->OK:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    goto :goto_40

    .line 815
    :pswitch_35
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    goto :goto_40

    .line 810
    :pswitch_3b
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    :goto_40
    return-void

    nop

    :pswitch_data_42
    .packed-switch 0x1
        :pswitch_3b
        :pswitch_35
        :pswitch_2f
        :pswitch_2f
        :pswitch_2f
        :pswitch_2f
        :pswitch_29
        :pswitch_23
        :pswitch_35
        :pswitch_d
        :pswitch_1d
        :pswitch_17
    .end packed-switch
.end method

.method public setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V
    .registers 3

    const/4 v0, 0x0

    .line 684
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    return-void
.end method

.method public setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V
    .registers 3

    .line 696
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->status:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 697
    iput-object p2, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->message:Ljava/lang/String;

    return-void
.end method

.method setType(Lorg/eclipse/jgit/transport/ReceiveCommand$Type;)V
    .registers 2

    .line 793
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    return-void
.end method

.method setTypeFastForwardUpdate()V
    .registers 2

    .line 797
    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    const/4 v0, 0x1

    .line 798
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->typeIsCorrect:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 856
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->name()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 857
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 856
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public updateType(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 718
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->typeIsCorrect:Z

    if-eqz v0, :cond_5

    return-void

    .line 720
    :cond_5
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->type:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-ne v0, v1, :cond_38

    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->oldId:Lorg/eclipse/jgit/lib/ObjectId;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->newId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-nez v0, :cond_38

    .line 721
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->oldId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    .line 722
    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->newId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v1

    .line 723
    instance-of v2, v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v2, :cond_33

    .line 724
    instance-of v2, v1, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v2, :cond_33

    .line 725
    check-cast v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    check-cast v1, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->isMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result p1

    if-nez p1, :cond_38

    .line 726
    :cond_33
    sget-object p1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setType(Lorg/eclipse/jgit/transport/ReceiveCommand$Type;)V

    :cond_38
    const/4 p1, 0x1

    .line 728
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/ReceiveCommand;->typeIsCorrect:Z

    return-void
.end method

###### Class org.eclipse.jgit.transport.ReceiveCommand.Result (org.eclipse.jgit.transport.ReceiveCommand$Result)
.class public final enum Lorg/eclipse/jgit/transport/ReceiveCommand$Result;
.super Ljava/lang/Enum;
.source "ReceiveCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/ReceiveCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Result"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/ReceiveCommand$Result;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

.field public static final enum LOCK_FAILURE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

.field public static final enum NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

.field public static final enum OK:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

.field public static final enum REJECTED_CURRENT_BRANCH:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

.field public static final enum REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

.field public static final enum REJECTED_NOCREATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

.field public static final enum REJECTED_NODELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

.field public static final enum REJECTED_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

.field public static final enum REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;


# direct methods
.method static constructor <clinit>()V
    .registers 16

    .line 69
    new-instance v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    const-string v1, "NOT_ATTEMPTED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;-><init>(Ljava/lang/String;I)V

    .line 70
    sput-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 72
    new-instance v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    const-string v3, "REJECTED_NOCREATE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;-><init>(Ljava/lang/String;I)V

    .line 73
    sput-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NOCREATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 75
    new-instance v3, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    const-string v5, "REJECTED_NODELETE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;-><init>(Ljava/lang/String;I)V

    .line 76
    sput-object v3, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NODELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 78
    new-instance v5, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    const-string v7, "REJECTED_NONFASTFORWARD"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;-><init>(Ljava/lang/String;I)V

    .line 79
    sput-object v5, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 81
    new-instance v7, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    const-string v9, "REJECTED_CURRENT_BRANCH"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;-><init>(Ljava/lang/String;I)V

    .line 82
    sput-object v7, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_CURRENT_BRANCH:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 84
    new-instance v9, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    const-string v11, "REJECTED_MISSING_OBJECT"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;-><init>(Ljava/lang/String;I)V

    .line 91
    sput-object v9, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 93
    new-instance v11, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    const-string v13, "REJECTED_OTHER_REASON"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;-><init>(Ljava/lang/String;I)V

    .line 94
    sput-object v11, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 96
    new-instance v13, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    const-string v15, "LOCK_FAILURE"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;-><init>(Ljava/lang/String;I)V

    .line 97
    sput-object v13, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 99
    new-instance v15, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    const-string v14, "OK"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;-><init>(Ljava/lang/String;I)V

    .line 100
    sput-object v15, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->OK:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    const/16 v14, 0x9

    new-array v14, v14, [Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    aput-object v0, v14, v2

    aput-object v1, v14, v4

    aput-object v3, v14, v6

    aput-object v5, v14, v8

    aput-object v7, v14, v10

    const/4 v0, 0x5

    aput-object v9, v14, v0

    const/4 v0, 0x6

    aput-object v11, v14, v0

    const/4 v0, 0x7

    aput-object v13, v14, v0

    aput-object v15, v14, v12

    .line 68
    sput-object v14, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 68
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/ReceiveCommand$Result;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/ReceiveCommand$Result;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.transport.ReceiveCommand.Type (org.eclipse.jgit.transport.ReceiveCommand$Type)
.class public final enum Lorg/eclipse/jgit/transport/ReceiveCommand$Type;
.super Ljava/lang/Enum;
.source "ReceiveCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/ReceiveCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/ReceiveCommand$Type;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CREATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

.field public static final enum DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

.field public static final enum UPDATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

.field public static final enum UPDATE_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 43
    new-instance v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    const-string v1, "CREATE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;-><init>(Ljava/lang/String;I)V

    .line 44
    sput-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->CREATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    .line 46
    new-instance v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    const-string v3, "UPDATE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;-><init>(Ljava/lang/String;I)V

    .line 52
    sput-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    .line 54
    new-instance v3, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    const-string v5, "UPDATE_NONFASTFORWARD"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;-><init>(Ljava/lang/String;I)V

    .line 61
    sput-object v3, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    .line 63
    new-instance v5, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    const-string v7, "DELETE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;-><init>(Ljava/lang/String;I)V

    .line 64
    sput-object v5, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    const/4 v7, 0x4

    new-array v7, v7, [Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    .line 42
    sput-object v7, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 42
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/ReceiveCommand$Type;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/ReceiveCommand$Type;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
