###### Class org.eclipse.jgit.transport.TransferConfig (org.eclipse.jgit.transport.TransferConfig)
.class public Lorg/eclipse/jgit/transport/TransferConfig;
.super Ljava/lang/Object;
.source "TransferConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/TransferConfig$FsckKeyNameHolder;,
        Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;,
        Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$TransferConfig$FsckMode:[I = null

.field private static final FSCK:Ljava/lang/String; = "fsck"

.field public static final KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/Config$SectionParser<",
            "Lorg/eclipse/jgit/transport/TransferConfig;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final advertiseObjectInfo:Z

.field private final advertiseSidebandAll:Z

.field private final advertiseWaitForDone:Z

.field private final allowFilter:Z

.field private final allowInvalidPersonIdent:Z

.field private final allowReachableSha1InWant:Z

.field private final allowRefInWant:Z

.field private final allowSidebandAll:Z

.field private final allowTipSha1InWant:Z

.field private final fetchFsck:Z

.field private final fsckSkipList:Ljava/lang/String;

.field final hideRefs:[Ljava/lang/String;

.field private final ignore:Ljava/util/EnumSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumSet<",
            "Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;",
            ">;"
        }
    .end annotation
.end field

.field final protocolVersion:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation
.end field

.field private final receiveFsck:Z

.field private final safeForMacOS:Z

.field private final safeForWindows:Z


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$TransferConfig$FsckMode()[I
    .registers 3

    .line 36
    sget-object v0, Lorg/eclipse/jgit/transport/TransferConfig;->$SWITCH_TABLE$org$eclipse$jgit$transport$TransferConfig$FsckMode:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;->values()[Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;->ERROR:Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;->IGNORE:Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;->WARN:Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    sput-object v0, Lorg/eclipse/jgit/transport/TransferConfig;->$SWITCH_TABLE$org$eclipse$jgit$transport$TransferConfig$FsckMode:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 41
    new-instance v0, Lorg/eclipse/jgit/transport/TransferConfig$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/TransferConfig$$ExternalSyntheticLambda0;-><init>()V

    .line 40
    sput-object v0, Lorg/eclipse/jgit/transport/TransferConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Config;)V
    .registers 15

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "transfer"

    const-string v1, "fsckobjects"

    const/4 v2, 0x0

    .line 156
    invoke-virtual {p1, v0, v1, v2}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    const-string v3, "fetch"

    .line 157
    invoke-virtual {p1, v3, v1, v0}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, p0, Lorg/eclipse/jgit/transport/TransferConfig;->fetchFsck:Z

    const-string v3, "receive"

    .line 158
    invoke-virtual {p1, v3, v1, v0}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->receiveFsck:Z

    const-string v0, "fsck"

    const/4 v1, 0x0

    const-string v3, "skipList"

    .line 159
    invoke-virtual {p1, v0, v1, v3}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lorg/eclipse/jgit/transport/TransferConfig;->fsckSkipList:Ljava/lang/String;

    const-string v4, "allowInvalidPersonIdent"

    .line 160
    invoke-virtual {p1, v0, v4, v2}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    iput-boolean v5, p0, Lorg/eclipse/jgit/transport/TransferConfig;->allowInvalidPersonIdent:Z

    .line 163
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/util/SystemReader;->isWindows()Z

    move-result v5

    const-string v6, "safeForWindows"

    .line 162
    invoke-virtual {p1, v0, v6, v5}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    iput-boolean v5, p0, Lorg/eclipse/jgit/transport/TransferConfig;->safeForWindows:Z

    .line 165
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/util/SystemReader;->isMacOS()Z

    move-result v5

    const-string v7, "safeForMacOS"

    .line 164
    invoke-virtual {p1, v0, v7, v5}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    iput-boolean v5, p0, Lorg/eclipse/jgit/transport/TransferConfig;->safeForMacOS:Z

    .line 167
    const-class v5, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-static {v5}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v5

    iput-object v5, p0, Lorg/eclipse/jgit/transport/TransferConfig;->ignore:Ljava/util/EnumSet;

    .line 169
    const-class v5, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-static {v5}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v5

    .line 170
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/Config;->getNames(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_65
    :goto_65
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v10, "allowLeadingZeroFileMode"

    if-nez v9, :cond_db

    .line 193
    sget-object v3, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->ZERO_PADDED_FILEMODE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-virtual {v5, v3}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_82

    .line 194
    invoke-virtual {p1, v0, v10, v2}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_82

    .line 195
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->ignore:Ljava/util/EnumSet;

    sget-object v3, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->ZERO_PADDED_FILEMODE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-virtual {v0, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_82
    const-string v0, "allowrefinwant"

    const-string v3, "uploadpack"

    .line 198
    invoke-virtual {p1, v3, v0, v2}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->allowRefInWant:Z

    const-string v0, "allowtipsha1inwant"

    .line 199
    invoke-virtual {p1, v3, v0, v2}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->allowTipSha1InWant:Z

    const-string v0, "allowreachablesha1inwant"

    .line 201
    invoke-virtual {p1, v3, v0, v2}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->allowReachableSha1InWant:Z

    const-string v0, "allowfilter"

    .line 203
    invoke-virtual {p1, v3, v0, v2}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->allowFilter:Z

    const-string v0, "protocol"

    const-string v4, "version"

    .line 206
    invoke-virtual {p1, v0, v1, v4}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 205
    invoke-static {v0}, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->parse(Ljava/lang/String;)Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->protocolVersion:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    const-string v0, "hiderefs"

    .line 208
    invoke-virtual {p1, v3, v1, v0}, Lorg/eclipse/jgit/lib/Config;->getStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->hideRefs:[Ljava/lang/String;

    const-string v0, "allowsidebandall"

    .line 209
    invoke-virtual {p1, v3, v0, v2}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->allowSidebandAll:Z

    const-string v0, "advertisesidebandall"

    .line 211
    invoke-virtual {p1, v3, v0, v2}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->advertiseSidebandAll:Z

    const-string v0, "advertisewaitfordone"

    .line 213
    invoke-virtual {p1, v3, v0, v2}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->advertiseWaitForDone:Z

    const-string v0, "advertiseobjectinfo"

    .line 215
    invoke-virtual {p1, v3, v0, v2}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/TransferConfig;->advertiseObjectInfo:Z

    return-void

    .line 170
    :cond_db
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 171
    invoke-static {v9, v3}, Lorg/eclipse/jgit/util/StringUtils;->equalsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_65

    .line 172
    invoke-static {v9, v10}, Lorg/eclipse/jgit/util/StringUtils;->equalsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_65

    .line 173
    invoke-static {v9, v4}, Lorg/eclipse/jgit/util/StringUtils;->equalsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_65

    .line 174
    invoke-static {v9, v6}, Lorg/eclipse/jgit/util/StringUtils;->equalsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_65

    .line 175
    invoke-static {v9, v7}, Lorg/eclipse/jgit/util/StringUtils;->equalsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_101

    goto/16 :goto_65

    .line 179
    :cond_101
    invoke-static {v9}, Lorg/eclipse/jgit/transport/TransferConfig$FsckKeyNameHolder;->parse(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    move-result-object v10

    if-eqz v10, :cond_65

    .line 181
    invoke-static {}, Lorg/eclipse/jgit/transport/TransferConfig;->$SWITCH_TABLE$org$eclipse$jgit$transport$TransferConfig$FsckMode()[I

    move-result-object v11

    sget-object v12, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;->ERROR:Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

    invoke-virtual {p1, v0, v1, v9, v12}, Lorg/eclipse/jgit/lib/Config;->getEnum(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object v9

    check-cast v9, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

    invoke-virtual {v9}, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;->ordinal()I

    move-result v9

    aget v9, v11, v9

    const/4 v11, 0x1

    if-eq v9, v11, :cond_129

    const/4 v11, 0x2

    if-eq v9, v11, :cond_123

    const/4 v11, 0x3

    if-eq v9, v11, :cond_123

    goto :goto_12e

    .line 187
    :cond_123
    iget-object v9, p0, Lorg/eclipse/jgit/transport/TransferConfig;->ignore:Ljava/util/EnumSet;

    invoke-virtual {v9, v10}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    goto :goto_12e

    .line 183
    :cond_129
    iget-object v9, p0, Lorg/eclipse/jgit/transport/TransferConfig;->ignore:Ljava/util/EnumSet;

    invoke-virtual {v9, v10}, Ljava/util/EnumSet;->remove(Ljava/lang/Object;)Z

    .line 190
    :goto_12e
    invoke-virtual {v5, v10}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    goto/16 :goto_65
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 141
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/TransferConfig;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    return-void
.end method

.method private newObjectChecker(Z)Lorg/eclipse/jgit/lib/ObjectChecker;
    .registers 3

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 247
    :cond_4
    new-instance p1, Lorg/eclipse/jgit/lib/ObjectChecker;

    invoke-direct {p1}, Lorg/eclipse/jgit/lib/ObjectChecker;-><init>()V

    .line 248
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->ignore:Ljava/util/EnumSet;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->setIgnore(Ljava/util/Set;)Lorg/eclipse/jgit/lib/ObjectChecker;

    move-result-object p1

    .line 249
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->allowInvalidPersonIdent:Z

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->setAllowInvalidPersonIdent(Z)Lorg/eclipse/jgit/lib/ObjectChecker;

    move-result-object p1

    .line 250
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->safeForWindows:Z

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->setSafeForWindows(Z)Lorg/eclipse/jgit/lib/ObjectChecker;

    move-result-object p1

    .line 251
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->safeForMacOS:Z

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->setSafeForMacOS(Z)Lorg/eclipse/jgit/lib/ObjectChecker;

    move-result-object p1

    .line 252
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/TransferConfig;->skipList()Lorg/eclipse/jgit/lib/ObjectIdSet;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->setSkipList(Lorg/eclipse/jgit/lib/ObjectIdSet;)Lorg/eclipse/jgit/lib/ObjectChecker;

    move-result-object p1

    return-object p1
.end method

.method private skipList()Lorg/eclipse/jgit/lib/ObjectIdSet;
    .registers 4

    .line 256
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->fsckSkipList:Ljava/lang/String;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_17

    .line 257
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/LazyObjectIdSetFile;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransferConfig;->fsckSkipList:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/LazyObjectIdSetFile;-><init>(Ljava/io/File;)V

    return-object v0

    :cond_17
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public getRefFilter()Lorg/eclipse/jgit/transport/RefFilter;
    .registers 2

    .line 340
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->hideRefs:[Ljava/lang/String;

    array-length v0, v0

    if-nez v0, :cond_8

    .line 341
    sget-object v0, Lorg/eclipse/jgit/transport/RefFilter;->DEFAULT:Lorg/eclipse/jgit/transport/RefFilter;

    return-object v0

    .line 343
    :cond_8
    new-instance v0, Lorg/eclipse/jgit/transport/TransferConfig$1;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/TransferConfig$1;-><init>(Lorg/eclipse/jgit/transport/TransferConfig;)V

    return-object v0
.end method

.method hasDefaultRefFilter()Z
    .registers 2

    .line 374
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->hideRefs:[Ljava/lang/String;

    array-length v0, v0

    if-nez v0, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public isAdvertiseObjectInfo()Z
    .registers 2

    .line 328
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->advertiseObjectInfo:Z

    return v0
.end method

.method public isAdvertiseSidebandAll()Z
    .registers 2

    .line 312
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->advertiseSidebandAll:Z

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->allowSidebandAll:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public isAdvertiseWaitForDone()Z
    .registers 2

    .line 320
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->advertiseWaitForDone:Z

    return v0
.end method

.method public isAllowFilter()Z
    .registers 2

    .line 287
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->allowFilter:Z

    return v0
.end method

.method public isAllowReachableSha1InWant()Z
    .registers 2

    .line 279
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->allowReachableSha1InWant:Z

    return v0
.end method

.method public isAllowRefInWant()Z
    .registers 2

    .line 295
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->allowRefInWant:Z

    return v0
.end method

.method public isAllowSidebandAll()Z
    .registers 2

    .line 304
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->allowSidebandAll:Z

    return v0
.end method

.method public isAllowTipSha1InWant()Z
    .registers 2

    .line 269
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->allowTipSha1InWant:Z

    return v0
.end method

.method public newObjectChecker()Lorg/eclipse/jgit/lib/ObjectChecker;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 228
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->fetchFsck:Z

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/TransferConfig;->newObjectChecker(Z)Lorg/eclipse/jgit/lib/ObjectChecker;

    move-result-object v0

    return-object v0
.end method

.method public newReceiveObjectChecker()Lorg/eclipse/jgit/lib/ObjectChecker;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 240
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/TransferConfig;->receiveFsck:Z

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/TransferConfig;->newObjectChecker(Z)Lorg/eclipse/jgit/lib/ObjectChecker;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.TransferConfig.AnonymousClass1 (org.eclipse.jgit.transport.TransferConfig$1)
.class Lorg/eclipse/jgit/transport/TransferConfig$1;
.super Ljava/lang/Object;
.source "TransferConfig.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/RefFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/TransferConfig;->getRefFilter()Lorg/eclipse/jgit/transport/RefFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/TransferConfig;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/TransferConfig;)V
    .registers 2

    .line 343
    iput-object p1, p0, Lorg/eclipse/jgit/transport/TransferConfig$1;->this$0:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private prefixMatch(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 362
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2f

    if-ne v0, v2, :cond_15

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_15

    return v1

    :cond_15
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public filter(Ljava/util/Map;)Ljava/util/Map;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .line 346
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 347
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d
    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_14

    return-object v0

    :cond_14
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 349
    iget-object v2, p0, Lorg/eclipse/jgit/transport/TransferConfig$1;->this$0:Lorg/eclipse/jgit/transport/TransferConfig;

    iget-object v2, v2, Lorg/eclipse/jgit/transport/TransferConfig;->hideRefs:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_21
    if-lt v5, v3, :cond_25

    const/4 v4, 0x1

    goto :goto_43

    :cond_25
    aget-object v6, v2, v5

    .line 350
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_43

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-direct {p0, v6, v7}, Lorg/eclipse/jgit/transport/TransferConfig$1;->prefixMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_40

    goto :goto_43

    :cond_40
    add-int/lit8 v5, v5, 0x1

    goto :goto_21

    :cond_43
    :goto_43
    if-eqz v4, :cond_d

    .line 356
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d
.end method

###### Class org.eclipse.jgit.transport.TransferConfig.FsckKeyNameHolder (org.eclipse.jgit.transport.TransferConfig$FsckKeyNameHolder)
.class Lorg/eclipse/jgit/transport/TransferConfig$FsckKeyNameHolder;
.super Ljava/lang/Object;
.source "TransferConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransferConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "FsckKeyNameHolder"
.end annotation


# static fields
.field private static final errors:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 381
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/TransferConfig$FsckKeyNameHolder;->errors:Ljava/util/Map;

    .line 382
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->values()[Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_d
    if-lt v2, v1, :cond_10

    return-void

    :cond_10
    aget-object v3, v0, v2

    .line 383
    sget-object v4, Lorg/eclipse/jgit/transport/TransferConfig$FsckKeyNameHolder;->errors:Ljava/util/Map;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->name()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/eclipse/jgit/transport/TransferConfig$FsckKeyNameHolder;->keyNameFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_d
.end method

.method private constructor <init>()V
    .registers 1

    .line 403
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static keyNameFor(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 393
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    .line 394
    :goto_a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v1, v2, :cond_19

    .line 400
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/eclipse/jgit/util/StringUtils;->toLowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 395
    :cond_19
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x5f

    if-eq v2, v3, :cond_24

    .line 397
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_24
    add-int/lit8 v1, v1, 0x1

    goto :goto_a
.end method

.method static parse(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 389
    sget-object v0, Lorg/eclipse/jgit/transport/TransferConfig$FsckKeyNameHolder;->errors:Ljava/util/Map;

    invoke-static {p0}, Lorg/eclipse/jgit/util/StringUtils;->toLowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    return-object p0
.end method

###### Class org.eclipse.jgit.transport.TransferConfig.FsckMode (org.eclipse.jgit.transport.TransferConfig$FsckMode)
.class public final enum Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;
.super Ljava/lang/Enum;
.source "TransferConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransferConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FsckMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

.field public static final enum ERROR:Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

.field public static final enum IGNORE:Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

.field public static final enum WARN:Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 49
    new-instance v0, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

    const-string v1, "ERROR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;-><init>(Ljava/lang/String;I)V

    .line 52
    sput-object v0, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;->ERROR:Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

    .line 53
    new-instance v1, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

    const-string v3, "WARN"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;-><init>(Ljava/lang/String;I)V

    .line 56
    sput-object v1, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;->WARN:Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

    .line 57
    new-instance v3, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

    const-string v5, "IGNORE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;-><init>(Ljava/lang/String;I)V

    .line 60
    sput-object v3, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;->IGNORE:Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 48
    sput-object v5, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 48
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/TransferConfig$FsckMode;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.transport.TransferConfig.ProtocolVersion (org.eclipse.jgit.transport.TransferConfig$ProtocolVersion)
.class public final enum Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;
.super Ljava/lang/Enum;
.source "TransferConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/TransferConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ProtocolVersion"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

.field public static final enum V0:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

.field public static final enum V2:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;


# instance fields
.field final name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 70
    new-instance v0, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    const-string v1, "0"

    const-string v2, "V0"

    const/4 v3, 0x0

    .line 73
    invoke-direct {v0, v2, v3, v1}, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V0:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    .line 77
    new-instance v1, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    const-string v2, "2"

    const-string v4, "V2"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V2:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    const/4 v2, 0x2

    new-array v2, v2, [Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    aput-object v0, v2, v3

    aput-object v1, v2, v5

    .line 69
    sput-object v2, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    .line 81
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 82
    iput-object p3, p0, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->name:Ljava/lang/String;

    return-void
.end method

.method static parse(Ljava/lang/String;)Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;
    .registers 7
    .param p0    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 99
    :cond_4
    invoke-static {}, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->values()[Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_a
    if-lt v3, v2, :cond_18

    const-string v1, "1"

    .line 104
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_17

    .line 105
    sget-object p0, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V0:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    return-object p0

    :cond_17
    return-object v0

    .line 99
    :cond_18
    aget-object v4, v1, v3

    .line 100
    iget-object v5, v4, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->name:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_23

    return-object v4

    :cond_23
    add-int/lit8 v3, v3, 0x1

    goto :goto_a
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public version()Ljava/lang/String;
    .registers 2

    .line 91
    iget-object v0, p0, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->name:Ljava/lang/String;

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.TransferConfig$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.TransferConfig$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/TransferConfig$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/lib/Config$SectionParser;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final parse(Lorg/eclipse/jgit/lib/Config;)Ljava/lang/Object;
    .registers 3

    new-instance v0, Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/TransferConfig;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    return-object v0
.end method
