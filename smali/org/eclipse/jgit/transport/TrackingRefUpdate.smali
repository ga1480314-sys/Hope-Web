###### Class org.eclipse.jgit.transport.TrackingRefUpdate (org.eclipse.jgit.transport.TrackingRefUpdate)
.class public Lorg/eclipse/jgit/transport/TrackingRefUpdate;
.super Ljava/lang/Object;
.source "TrackingRefUpdate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;
    }
.end annotation


# instance fields
.field private cmd:Lorg/eclipse/jgit/transport/ReceiveCommand;

.field forceUpdate:Z

.field final localName:Ljava/lang/String;

.field newObjectId:Lorg/eclipse/jgit/lib/ObjectId;

.field oldObjectId:Lorg/eclipse/jgit/lib/ObjectId;

.field private final remoteName:Ljava/lang/String;

.field private result:Lorg/eclipse/jgit/lib/RefUpdate$Result;


# direct methods
.method constructor <init>(ZLjava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 6

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p2, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->remoteName:Ljava/lang/String;

    .line 39
    iput-object p3, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->localName:Ljava/lang/String;

    .line 40
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->forceUpdate:Z

    .line 41
    invoke-virtual {p4}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->oldObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    .line 42
    invoke-virtual {p5}, Lorg/eclipse/jgit/lib/AnyObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->newObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/transport/TrackingRefUpdate;Lorg/eclipse/jgit/lib/RefUpdate$Result;)V
    .registers 2

    .line 29
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->result:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-void
.end method


# virtual methods
.method public asReceiveCommand()Lorg/eclipse/jgit/transport/ReceiveCommand;
    .registers 2

    .line 110
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->cmd:Lorg/eclipse/jgit/transport/ReceiveCommand;

    if-nez v0, :cond_b

    .line 111
    new-instance v0, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;-><init>(Lorg/eclipse/jgit/transport/TrackingRefUpdate;)V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->cmd:Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 112
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->cmd:Lorg/eclipse/jgit/transport/ReceiveCommand;

    return-object v0
.end method

.method public getLocalName()Ljava/lang/String;
    .registers 2

    .line 64
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->localName:Ljava/lang/String;

    return-object v0
.end method

.method public getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 73
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->newObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getOldObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 87
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->oldObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getRemoteName()Ljava/lang/String;
    .registers 2

    .line 53
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->remoteName:Ljava/lang/String;

    return-object v0
.end method

.method public getResult()Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 2

    .line 96
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->result:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object v0
.end method

.method setResult(Lorg/eclipse/jgit/lib/RefUpdate$Result;)V
    .registers 2

    .line 100
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->result:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 179
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TrackingRefUpdate["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 181
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->remoteName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    .line 182
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->localName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->forceUpdate:Z

    if-eqz v1, :cond_1f

    const-string v1, " (forced)"

    .line 185
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1f
    const-string v1, " "

    .line 186
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 187
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->oldObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    const-string v2, ""

    const/4 v3, 0x7

    if-nez v1, :cond_2d

    move-object v1, v2

    goto :goto_35

    :cond_2d
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/lib/ObjectId;->abbreviate(I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object v1

    :goto_35
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".."

    .line 188
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    iget-object v1, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->newObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    if-nez v1, :cond_42

    goto :goto_4a

    :cond_42
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/lib/ObjectId;->abbreviate(I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object v2

    :goto_4a
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    .line 190
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 191
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.TrackingRefUpdate.Command (org.eclipse.jgit.transport.TrackingRefUpdate$Command)
.class final Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;
.super Lorg/eclipse/jgit/transport/ReceiveCommand;
.source "TrackingRefUpdate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TrackingRefUpdate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Command"
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Result:[I

.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type:[I


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/TrackingRefUpdate;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Result()[I
    .registers 3

    .line 115
    sget-object v0, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Result:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->values()[Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_16
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_16} :catch_16

    :catch_16
    :try_start_16
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_1f} :catch_1f

    :catch_1f
    :try_start_1f
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->OK:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_29
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_29} :catch_29

    :catch_29
    :try_start_29
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_CURRENT_BRANCH:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_32
    .catch Ljava/lang/NoSuchFieldError; {:try_start_29 .. :try_end_32} :catch_32

    :catch_32
    :try_start_32
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_3b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_32 .. :try_end_3b} :catch_3b

    :catch_3b
    :try_start_3b
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NOCREATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_44
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3b .. :try_end_44} :catch_44

    :catch_44
    :try_start_44
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NODELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_4d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_44 .. :try_end_4d} :catch_4d

    :catch_4d
    :try_start_4d
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_56
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4d .. :try_end_56} :catch_56

    :catch_56
    :try_start_56
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_5f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_56 .. :try_end_5f} :catch_5f

    :catch_5f
    sput-object v0, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Result:[I

    return-object v0
.end method

.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type()[I
    .registers 3

    .line 115
    sget-object v0, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type:[I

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
    sput-object v0, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type:[I

    return-object v0
.end method

.method constructor <init>(Lorg/eclipse/jgit/transport/TrackingRefUpdate;)V
    .registers 4

    .line 116
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;->this$0:Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    .line 117
    iget-object v0, p1, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->oldObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    iget-object v1, p1, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->newObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    iget-object p1, p1, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->localName:Ljava/lang/String;

    invoke-direct {p0, v0, v1, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    return-void
.end method

.method private decode(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 4

    .line 143
    invoke-static {}, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Result()[I

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_53

    const/4 v1, 0x3

    if-eq p1, v1, :cond_53

    const/4 v1, 0x4

    if-eq p1, v1, :cond_53

    const/4 v1, 0x5

    if-eq p1, v1, :cond_50

    const/4 v1, 0x6

    if-eq p1, v1, :cond_4d

    const/16 v1, 0x9

    if-eq p1, v1, :cond_20

    .line 170
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1

    .line 145
    :cond_20
    iget-object p1, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;->this$0:Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    iget-object p1, p1, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->oldObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;->this$0:Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    iget-object v1, v1, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->newObjectId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-static {p1, v1}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-eqz p1, :cond_31

    .line 146
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NO_CHANGE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1

    .line 147
    :cond_31
    invoke-static {}, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Type()[I

    move-result-object p1

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->ordinal()I

    move-result v1

    aget p1, p1, v1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_4a

    if-eq p1, v0, :cond_47

    .line 155
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FORCED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1

    .line 151
    :cond_47
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FAST_FORWARD:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1

    .line 149
    :cond_4a
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NEW:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1

    .line 165
    :cond_4d
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->IO_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1

    .line 163
    :cond_50
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_CURRENT_BRANCH:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1

    .line 161
    :cond_53
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1
.end method


# virtual methods
.method canForceUpdate()Z
    .registers 2

    .line 121
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;->this$0:Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    iget-boolean v0, v0, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->forceUpdate:Z

    return v0
.end method

.method public setResult(Lorg/eclipse/jgit/lib/RefUpdate$Result;)V
    .registers 3

    .line 126
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;->this$0:Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->access$0(Lorg/eclipse/jgit/transport/TrackingRefUpdate;Lorg/eclipse/jgit/lib/RefUpdate$Result;)V

    .line 127
    invoke-super {p0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/lib/RefUpdate$Result;)V

    return-void
.end method

.method public setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V
    .registers 4

    .line 132
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;->this$0:Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;->decode(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->access$0(Lorg/eclipse/jgit/transport/TrackingRefUpdate;Lorg/eclipse/jgit/lib/RefUpdate$Result;)V

    .line 133
    invoke-super {p0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    return-void
.end method

.method public setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V
    .registers 5

    .line 138
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;->this$0:Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TrackingRefUpdate$Command;->decode(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->access$0(Lorg/eclipse/jgit/transport/TrackingRefUpdate;Lorg/eclipse/jgit/lib/RefUpdate$Result;)V

    .line 139
    invoke-super {p0, p1, p2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    return-void
.end method
