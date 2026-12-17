###### Class org.eclipse.jgit.lib.CoreConfig (org.eclipse.jgit.lib.CoreConfig)
.class public Lorg/eclipse/jgit/lib/CoreConfig;
.super Ljava/lang/Object;
.source "CoreConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;,
        Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;,
        Lorg/eclipse/jgit/lib/CoreConfig$EOL;,
        Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;,
        Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;,
        Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;,
        Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;
    }
.end annotation


# static fields
.field public static final KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/Config$SectionParser<",
            "Lorg/eclipse/jgit/lib/CoreConfig;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final attributesfile:Ljava/lang/String;

.field private final compression:I

.field private final excludesfile:Ljava/lang/String;

.field private final logAllRefUpdates:Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

.field private final packIndexVersion:I


# direct methods
.method public static synthetic $r8$lambda$TzXuVMCHUGR_v9GL1iXxu6U0JzQ(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/lib/CoreConfig;
    .registers 2

    new-instance v0, Lorg/eclipse/jgit/lib/CoreConfig;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/lib/CoreConfig;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 27
    new-instance v0, Lorg/eclipse/jgit/lib/CoreConfig$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/CoreConfig$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/lib/CoreConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/lib/Config;)V
    .registers 6

    .line 158
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "compression"

    const/4 v1, -0x1

    const-string v2, "core"

    .line 159
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/lib/CoreConfig;->compression:I

    const-string v0, "indexversion"

    const/4 v1, 0x2

    const-string v3, "pack"

    .line 161
    invoke-virtual {p1, v3, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/lib/CoreConfig;->packIndexVersion:I

    const-string v0, "logallrefupdates"

    .line 165
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;->TRUE:Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    const/4 v3, 0x0

    .line 163
    invoke-virtual {p1, v2, v3, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getEnum(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    iput-object v0, p0, Lorg/eclipse/jgit/lib/CoreConfig;->logAllRefUpdates:Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    const-string v0, "excludesfile"

    .line 166
    invoke-virtual {p1, v2, v3, v0}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/CoreConfig;->excludesfile:Ljava/lang/String;

    const-string v0, "attributesfile"

    .line 168
    invoke-virtual {p1, v2, v3, v0}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/CoreConfig;->attributesfile:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAttributesFile()Ljava/lang/String;
    .registers 2

    .line 220
    iget-object v0, p0, Lorg/eclipse/jgit/lib/CoreConfig;->attributesfile:Ljava/lang/String;

    return-object v0
.end method

.method public getCompression()I
    .registers 2

    .line 178
    iget v0, p0, Lorg/eclipse/jgit/lib/CoreConfig;->compression:I

    return v0
.end method

.method public getExcludesFile()Ljava/lang/String;
    .registers 2

    .line 210
    iget-object v0, p0, Lorg/eclipse/jgit/lib/CoreConfig;->excludesfile:Ljava/lang/String;

    return-object v0
.end method

.method public getPackIndexVersion()I
    .registers 2

    .line 187
    iget v0, p0, Lorg/eclipse/jgit/lib/CoreConfig;->packIndexVersion:I

    return v0
.end method

.method public isLogAllRefUpdates()Z
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 201
    sget-object v0, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;->FALSE:Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    iget-object v1, p0, Lorg/eclipse/jgit/lib/CoreConfig;->logAllRefUpdates:Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

###### Class org.eclipse.jgit.lib.CoreConfig.AutoCRLF (org.eclipse.jgit.lib.CoreConfig$AutoCRLF)
.class public final enum Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;
.super Ljava/lang/Enum;
.source "CoreConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/CoreConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AutoCRLF"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

.field public static final enum FALSE:Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

.field public static final enum INPUT:Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

.field public static final enum TRUE:Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 31
    new-instance v0, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    const-string v1, "FALSE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;-><init>(Ljava/lang/String;I)V

    .line 32
    sput-object v0, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->FALSE:Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    .line 34
    new-instance v1, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    const-string v3, "TRUE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;-><init>(Ljava/lang/String;I)V

    .line 35
    sput-object v1, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->TRUE:Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    .line 37
    new-instance v3, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    const-string v5, "INPUT"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;-><init>(Ljava/lang/String;I)V

    .line 38
    sput-object v3, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->INPUT:Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 30
    sput-object v5, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 30
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.lib.CoreConfig.CheckStat (org.eclipse.jgit.lib.CoreConfig$CheckStat)
.class public final enum Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;
.super Ljava/lang/Enum;
.source "CoreConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/CoreConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CheckStat"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DEFAULT:Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

.field public static final enum MINIMAL:Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 87
    new-instance v0, Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

    const-string v1, "MINIMAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;-><init>(Ljava/lang/String;I)V

    .line 91
    sput-object v0, Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;->MINIMAL:Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

    .line 93
    new-instance v1, Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

    const-string v3, "DEFAULT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;-><init>(Ljava/lang/String;I)V

    .line 97
    sput-object v1, Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;->DEFAULT:Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 86
    sput-object v3, Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 86
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.lib.CoreConfig.EOL (org.eclipse.jgit.lib.CoreConfig$EOL)
.class public final enum Lorg/eclipse/jgit/lib/CoreConfig$EOL;
.super Ljava/lang/Enum;
.source "CoreConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/CoreConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "EOL"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/lib/CoreConfig$EOL;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EOL;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$EOL;

.field public static final enum LF:Lorg/eclipse/jgit/lib/CoreConfig$EOL;

.field public static final enum NATIVE:Lorg/eclipse/jgit/lib/CoreConfig$EOL;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 49
    new-instance v0, Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    const-string v1, "CRLF"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/CoreConfig$EOL;-><init>(Ljava/lang/String;I)V

    .line 50
    sput-object v0, Lorg/eclipse/jgit/lib/CoreConfig$EOL;->CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    .line 52
    new-instance v1, Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    const-string v3, "LF"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/lib/CoreConfig$EOL;-><init>(Ljava/lang/String;I)V

    .line 53
    sput-object v1, Lorg/eclipse/jgit/lib/CoreConfig$EOL;->LF:Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    .line 55
    new-instance v3, Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    const-string v5, "NATIVE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/lib/CoreConfig$EOL;-><init>(Ljava/lang/String;I)V

    .line 56
    sput-object v3, Lorg/eclipse/jgit/lib/CoreConfig$EOL;->NATIVE:Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 48
    sput-object v5, Lorg/eclipse/jgit/lib/CoreConfig$EOL;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 48
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/lib/CoreConfig$EOL;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/lib/CoreConfig$EOL;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/lib/CoreConfig$EOL;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/lib/CoreConfig$EOL;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.lib.CoreConfig.EolStreamType (org.eclipse.jgit.lib.CoreConfig$EolStreamType)
.class public final enum Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;
.super Ljava/lang/Enum;
.source "CoreConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/CoreConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "EolStreamType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AUTO_CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

.field public static final enum AUTO_LF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

.field public static final enum DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

.field public static final enum TEXT_CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

.field public static final enum TEXT_LF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 65
    new-instance v0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    const-string v1, "TEXT_CRLF"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;-><init>(Ljava/lang/String;I)V

    .line 66
    sput-object v0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->TEXT_CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    .line 68
    new-instance v1, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    const-string v3, "TEXT_LF"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;-><init>(Ljava/lang/String;I)V

    .line 69
    sput-object v1, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->TEXT_LF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    .line 71
    new-instance v3, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    const-string v5, "AUTO_CRLF"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;-><init>(Ljava/lang/String;I)V

    .line 72
    sput-object v3, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->AUTO_CRLF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    .line 74
    new-instance v5, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    const-string v7, "AUTO_LF"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;-><init>(Ljava/lang/String;I)V

    .line 75
    sput-object v5, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->AUTO_LF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    .line 77
    new-instance v7, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    const-string v9, "DIRECT"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;-><init>(Ljava/lang/String;I)V

    .line 78
    sput-object v7, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    const/4 v9, 0x5

    new-array v9, v9, [Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    .line 64
    sput-object v9, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 64
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.lib.CoreConfig.HideDotFiles (org.eclipse.jgit.lib.CoreConfig$HideDotFiles)
.class public final enum Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;
.super Ljava/lang/Enum;
.source "CoreConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/CoreConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "HideDotFiles"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DOTGITONLY:Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

.field public static final enum FALSE:Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

.field public static final enum TRUE:Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 148
    new-instance v0, Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    const-string v1, "FALSE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;-><init>(Ljava/lang/String;I)V

    .line 149
    sput-object v0, Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;->FALSE:Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    .line 151
    new-instance v1, Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    const-string v3, "TRUE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;-><init>(Ljava/lang/String;I)V

    .line 152
    sput-object v1, Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;->TRUE:Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    .line 154
    new-instance v3, Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    const-string v5, "DOTGITONLY"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;-><init>(Ljava/lang/String;I)V

    .line 155
    sput-object v3, Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;->DOTGITONLY:Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 147
    sput-object v5, Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 147
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/lib/CoreConfig$HideDotFiles;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.lib.CoreConfig.LogRefUpdates (org.eclipse.jgit.lib.CoreConfig$LogRefUpdates)
.class public final enum Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;
.super Ljava/lang/Enum;
.source "CoreConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/CoreConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LogRefUpdates"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ALWAYS:Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

.field public static final enum FALSE:Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

.field public static final enum TRUE:Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 106
    new-instance v0, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    const-string v1, "FALSE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;-><init>(Ljava/lang/String;I)V

    .line 107
    sput-object v0, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;->FALSE:Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    .line 109
    new-instance v1, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    const-string v3, "TRUE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;-><init>(Ljava/lang/String;I)V

    .line 113
    sput-object v1, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;->TRUE:Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    .line 115
    new-instance v3, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    const-string v5, "ALWAYS"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;-><init>(Ljava/lang/String;I)V

    .line 116
    sput-object v3, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;->ALWAYS:Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 105
    sput-object v5, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 105
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/lib/CoreConfig$LogRefUpdates;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.lib.CoreConfig.SymLinks (org.eclipse.jgit.lib.CoreConfig$SymLinks)
.class public final enum Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;
.super Ljava/lang/Enum;
.source "CoreConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/CoreConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SymLinks"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

.field public static final enum FALSE:Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

.field public static final enum TRUE:Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 135
    new-instance v0, Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    const-string v1, "FALSE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;-><init>(Ljava/lang/String;I)V

    .line 136
    sput-object v0, Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;->FALSE:Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    .line 138
    new-instance v1, Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    const-string v3, "TRUE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;-><init>(Ljava/lang/String;I)V

    .line 139
    sput-object v1, Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;->TRUE:Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 134
    sput-object v3, Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 134
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.lib.CoreConfig$$ExternalSyntheticLambda0 (org.eclipse.jgit.lib.CoreConfig$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/lib/CoreConfig$$ExternalSyntheticLambda0;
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
    .registers 2

    invoke-static {p1}, Lorg/eclipse/jgit/lib/CoreConfig;->$r8$lambda$TzXuVMCHUGR_v9GL1iXxu6U0JzQ(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/lib/CoreConfig;

    move-result-object p1

    return-object p1
.end method
