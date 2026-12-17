###### Class org.eclipse.jgit.util.io.EolStreamTypeUtil (org.eclipse.jgit.util.io.EolStreamTypeUtil)
.class public final Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;
.super Ljava/lang/Object;
.source "EolStreamTypeUtil.java"


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$AutoCRLF:[I

.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$EOL:[I

.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$EolStreamType:[I

.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$treewalk$TreeWalk$OperationType:[I


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$AutoCRLF()[I
    .registers 3

    .line 30
    sget-object v0, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$AutoCRLF:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->values()[Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->FALSE:Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->INPUT:Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->TRUE:Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    sput-object v0, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$AutoCRLF:[I

    return-object v0
.end method

.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$EOL()[I
    .registers 3

    .line 30
    sget-object v0, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$EOL:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/lib/CoreConfig$EOL;->values()[Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$EOL;->CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/CoreConfig$EOL;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$EOL;->LF:Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/CoreConfig$EOL;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$EOL;->NATIVE:Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/CoreConfig$EOL;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    sput-object v0, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$EOL:[I

    return-object v0
.end method

.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$EolStreamType()[I
    .registers 3

    .line 30
    sget-object v0, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$EolStreamType:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->values()[Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->AUTO_CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->AUTO_LF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->TEXT_CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    :try_start_30
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->TEXT_LF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_39} :catch_39

    :catch_39
    sput-object v0, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$EolStreamType:[I

    return-object v0
.end method

.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$treewalk$TreeWalk$OperationType()[I
    .registers 3

    .line 30
    sget-object v0, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->$SWITCH_TABLE$org$eclipse$jgit$treewalk$TreeWalk$OperationType:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->values()[Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKIN_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKOUT_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    sput-object v0, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->$SWITCH_TABLE$org$eclipse$jgit$treewalk$TreeWalk$OperationType:[I

    return-object v0
.end method

.method private constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static checkInStreamType(Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;Lorg/eclipse/jgit/attributes/Attributes;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;
    .registers 5

    const-string v0, "text"

    .line 153
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/attributes/Attributes;->isUnset(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 155
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    :cond_b
    const-string v1, "crlf"

    .line 159
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/attributes/Attributes;->isSet(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 160
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->TEXT_LF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    .line 161
    :cond_16
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/attributes/Attributes;->isUnset(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 162
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    :cond_1f
    const-string v2, "input"

    .line 163
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/attributes/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 164
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->TEXT_LF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    :cond_2e
    const-string v1, "auto"

    .line 168
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/attributes/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 169
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->AUTO_LF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    :cond_3d
    const-string v1, "eol"

    .line 172
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/attributes/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_48

    .line 175
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->TEXT_LF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    .line 177
    :cond_48
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/attributes/Attributes;->isSet(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_51

    .line 178
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->TEXT_LF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    .line 181
    :cond_51
    invoke-static {}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$AutoCRLF()[I

    move-result-object p1

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->getAutoCRLF()Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    move-result-object p0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->ordinal()I

    move-result p0

    aget p0, p1, p0

    const/4 p1, 0x1

    if-eq p0, p1, :cond_6e

    const/4 p1, 0x2

    if-eq p0, p1, :cond_6b

    const/4 p1, 0x3

    if-eq p0, p1, :cond_6b

    .line 189
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    .line 184
    :cond_6b
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->AUTO_LF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    .line 186
    :cond_6e
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0
.end method

.method private static checkOutStreamType(Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;Lorg/eclipse/jgit/attributes/Attributes;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;
    .registers 6

    const-string v0, "text"

    .line 218
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/attributes/Attributes;->isUnset(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 220
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    :cond_b
    const-string v1, "crlf"

    .line 224
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/attributes/Attributes;->isSet(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_18

    .line 225
    invoke-static {p0}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->getOutputFormat(Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object p0

    return-object p0

    .line 226
    :cond_18
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/attributes/Attributes;->isUnset(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 227
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    :cond_21
    const-string v2, "input"

    .line 228
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/attributes/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_30

    .line 229
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    :cond_30
    const-string v2, "eol"

    .line 233
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/attributes/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "auto"

    if-eqz v2, :cond_5b

    .line 235
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_50

    .line 236
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/attributes/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4d

    .line 237
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->AUTO_CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    .line 239
    :cond_4d
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->TEXT_CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    :cond_50
    const-string v1, "lf"

    .line 240
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5b

    .line 241
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    .line 244
    :cond_5b
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/attributes/Attributes;->isSet(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_66

    .line 245
    invoke-static {p0}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->getOutputFormat(Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object p0

    return-object p0

    .line 248
    :cond_66
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/attributes/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x2

    if-eqz p1, :cond_8b

    .line 249
    invoke-static {p0}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->getOutputFormat(Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object p0

    .line 250
    invoke-static {}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$EolStreamType()[I

    move-result-object p1

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->ordinal()I

    move-result v1

    aget p1, p1, v1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_88

    if-eq p1, v0, :cond_85

    return-object p0

    .line 254
    :cond_85
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->AUTO_LF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    .line 252
    :cond_88
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->AUTO_CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    .line 260
    :cond_8b
    invoke-static {}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$AutoCRLF()[I

    move-result-object p1

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->getAutoCRLF()Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    move-result-object p0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->ordinal()I

    move-result p0

    aget p0, p1, p0

    if-eq p0, v0, :cond_9e

    .line 267
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    .line 262
    :cond_9e
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->AUTO_CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0
.end method

.method public static detectStreamType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;Lorg/eclipse/jgit/attributes/Attributes;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;
    .registers 5

    .line 64
    invoke-static {}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->$SWITCH_TABLE$org$eclipse$jgit$treewalk$TreeWalk$OperationType()[I

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2a

    const/4 v1, 0x2

    if-ne v0, v1, :cond_15

    .line 66
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->checkInStreamType(Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;Lorg/eclipse/jgit/attributes/Attributes;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object p0

    return-object p0

    .line 70
    :cond_15
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "unknown OperationType "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 68
    :cond_2a
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->checkOutStreamType(Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;Lorg/eclipse/jgit/attributes/Attributes;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object p0

    return-object p0
.end method

.method private static getOutputFormat(Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;
    .registers 3

    .line 193
    invoke-static {}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$AutoCRLF()[I

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->getAutoCRLF()Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_40

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3d

    .line 201
    invoke-static {}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$EOL()[I

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->getEOL()Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    move-result-object p0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/CoreConfig$EOL;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_3a

    if-eq p0, v1, :cond_2a

    .line 213
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    .line 205
    :cond_2a
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object p0

    invoke-virtual {p0}, Lorg/eclipse/jgit/util/SystemReader;->isWindows()Z

    move-result p0

    if-eqz p0, :cond_37

    .line 206
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->TEXT_CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    .line 208
    :cond_37
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->TEXT_LF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    .line 203
    :cond_3a
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->TEXT_CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    .line 197
    :cond_3d
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0

    .line 195
    :cond_40
    sget-object p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->TEXT_CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0
.end method

.method public static wrapInputStream(Ljava/io/InputStream;Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;)Ljava/io/InputStream;
    .registers 3

    const/4 v0, 0x0

    .line 87
    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->wrapInputStream(Ljava/io/InputStream;Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Z)Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method public static wrapInputStream(Ljava/io/InputStream;Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;Z)Ljava/io/InputStream;
    .registers 6

    .line 106
    invoke-static {}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$EolStreamType()[I

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_3c

    const/4 v2, 0x2

    if-eq p1, v2, :cond_35

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2f

    const/4 v0, 0x4

    if-eq p1, v0, :cond_18

    return-object p0

    :cond_18
    if-eqz p2, :cond_23

    .line 115
    sget-object p1, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;->DETECT_BINARY:Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    .line 116
    sget-object p2, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;->FOR_CHECKOUT:Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    .line 115
    invoke-static {p1, p2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p1

    goto :goto_29

    .line 117
    :cond_23
    sget-object p1, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;->DETECT_BINARY:Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    invoke-static {p1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p1

    .line 118
    :goto_29
    new-instance p2, Lorg/eclipse/jgit/util/io/AutoLFInputStream;

    invoke-direct {p2, p0, p1}, Lorg/eclipse/jgit/util/io/AutoLFInputStream;-><init>(Ljava/io/InputStream;Ljava/util/Set;)V

    return-object p2

    .line 112
    :cond_2f
    new-instance p1, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;

    invoke-direct {p1, p0, v1}, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;-><init>(Ljava/io/InputStream;Z)V

    return-object p1

    :cond_35
    new-array p1, v0, [Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    .line 110
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->create(Ljava/io/InputStream;[Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;)Lorg/eclipse/jgit/util/io/AutoLFInputStream;

    move-result-object p0

    return-object p0

    .line 108
    :cond_3c
    new-instance p1, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;

    invoke-direct {p1, p0, v0}, Lorg/eclipse/jgit/util/io/AutoCRLFInputStream;-><init>(Ljava/io/InputStream;Z)V

    return-object p1
.end method

.method public static wrapOutputStream(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;)Ljava/io/OutputStream;
    .registers 5

    .line 137
    invoke-static {}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$EolStreamType()[I

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_2a

    const/4 v2, 0x2

    if-eq p1, v2, :cond_24

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1e

    const/4 v0, 0x4

    if-eq p1, v0, :cond_18

    return-object p0

    .line 145
    :cond_18
    new-instance p1, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;

    invoke-direct {p1, p0, v1}, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;-><init>(Ljava/io/OutputStream;Z)V

    return-object p1

    .line 141
    :cond_1e
    new-instance p1, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;

    invoke-direct {p1, p0, v1}, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;-><init>(Ljava/io/OutputStream;Z)V

    return-object p1

    .line 143
    :cond_24
    new-instance p1, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;

    invoke-direct {p1, p0, v0}, Lorg/eclipse/jgit/util/io/AutoLFOutputStream;-><init>(Ljava/io/OutputStream;Z)V

    return-object p1

    .line 139
    :cond_2a
    new-instance p1, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;

    invoke-direct {p1, p0, v0}, Lorg/eclipse/jgit/util/io/AutoCRLFOutputStream;-><init>(Ljava/io/OutputStream;Z)V

    return-object p1
.end method
