###### Class org.eclipse.jgit.merge.MergeConfig (org.eclipse.jgit.merge.MergeConfig)
.class public Lorg/eclipse/jgit/merge/MergeConfig;
.super Ljava/lang/Object;
.source "MergeConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/merge/MergeConfig$MergeConfigSectionParser;
    }
.end annotation


# instance fields
.field private final commit:Z

.field private final fastForwardMode:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

.field private final squash:Z


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    sget-object v0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->FF:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    iput-object v0, p0, Lorg/eclipse/jgit/merge/MergeConfig;->fastForwardMode:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    const/4 v0, 0x0

    .line 76
    iput-boolean v0, p0, Lorg/eclipse/jgit/merge/MergeConfig;->squash:Z

    const/4 v0, 0x1

    .line 77
    iput-boolean v0, p0, Lorg/eclipse/jgit/merge/MergeConfig;->commit:Z

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Config;)V
    .registers 3

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    invoke-static {p1, p2}, Lorg/eclipse/jgit/merge/MergeConfig;->getMergeOptions(Ljava/lang/String;Lorg/eclipse/jgit/lib/Config;)[Ljava/lang/String;

    move-result-object p1

    .line 69
    invoke-static {p2, p1}, Lorg/eclipse/jgit/merge/MergeConfig;->getFastForwardMode(Lorg/eclipse/jgit/lib/Config;[Ljava/lang/String;)Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/merge/MergeConfig;->fastForwardMode:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    const-string p2, "--squash"

    .line 70
    invoke-static {p2, p1}, Lorg/eclipse/jgit/merge/MergeConfig;->isMergeConfigOptionSet(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p0, Lorg/eclipse/jgit/merge/MergeConfig;->squash:Z

    const-string p2, "--no-commit"

    .line 71
    invoke-static {p2, p1}, Lorg/eclipse/jgit/merge/MergeConfig;->isMergeConfigOptionSet(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lorg/eclipse/jgit/merge/MergeConfig;->commit:Z

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/merge/MergeConfig;)V
    .registers 4

    .line 67
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/merge/MergeConfig;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Config;)V

    return-void
.end method

.method public static getConfigForCurrentBranch(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/merge/MergeConfig;
    .registers 2

    .line 36
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getBranch()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 38
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object p0

    invoke-static {v0}, Lorg/eclipse/jgit/merge/MergeConfig;->getParser(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Config$SectionParser;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/StoredConfig;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/merge/MergeConfig;
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_14} :catch_15

    return-object p0

    .line 43
    :catch_15
    :cond_15
    new-instance p0, Lorg/eclipse/jgit/merge/MergeConfig;

    invoke-direct {p0}, Lorg/eclipse/jgit/merge/MergeConfig;-><init>()V

    return-object p0
.end method

.method private static getFastForwardMode(Lorg/eclipse/jgit/lib/Config;[Ljava/lang/String;)Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;
    .registers 11

    .line 112
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-lt v2, v0, :cond_17

    const-string p1, "ff"

    .line 119
    sget-object v0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;->TRUE:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    const-string v1, "merge"

    const/4 v2, 0x0

    .line 117
    invoke-virtual {p0, v1, v2, p1, v0}, Lorg/eclipse/jgit/lib/Config;->getEnum(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;

    invoke-static {p0}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->valueOf(Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode$Merge;)Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    move-result-object p0

    return-object p0

    .line 112
    :cond_17
    aget-object v3, p1, v2

    .line 113
    invoke-static {}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->values()[Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    move-result-object v4

    array-length v5, v4

    move v6, v1

    :goto_1f
    if-lt v6, v5, :cond_24

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_24
    aget-object v7, v4, v6

    .line 114
    invoke-virtual {v7, v3}, Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;->matchConfigValue(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2d

    return-object v7

    :cond_2d
    add-int/lit8 v6, v6, 0x1

    goto :goto_1f
.end method

.method private static getMergeOptions(Ljava/lang/String;Lorg/eclipse/jgit/lib/Config;)[Ljava/lang/String;
    .registers 4

    const-string v0, "branch"

    const-string v1, "mergeoptions"

    .line 133
    invoke-virtual {p1, v0, p0, v1}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_11

    const-string p1, "\\s"

    .line 137
    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_11
    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/String;

    return-object p0
.end method

.method public static final getParser(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Config$SectionParser;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/eclipse/jgit/lib/Config$SectionParser<",
            "Lorg/eclipse/jgit/merge/MergeConfig;",
            ">;"
        }
    .end annotation

    .line 58
    new-instance v0, Lorg/eclipse/jgit/merge/MergeConfig$MergeConfigSectionParser;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/merge/MergeConfig$MergeConfigSectionParser;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static isMergeConfigOptionSet(Ljava/lang/String;[Ljava/lang/String;)Z
    .registers 6

    .line 125
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-lt v2, v0, :cond_6

    return v1

    :cond_6
    aget-object v3, p1, v2

    .line 126
    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    add-int/lit8 v2, v2, 0x1

    goto :goto_3
.end method


# virtual methods
.method public getFastForwardMode()Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;
    .registers 2

    .line 86
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeConfig;->fastForwardMode:Lorg/eclipse/jgit/api/MergeCommand$FastForwardMode;

    return-object v0
.end method

.method public isCommit()Z
    .registers 2

    .line 107
    iget-boolean v0, p0, Lorg/eclipse/jgit/merge/MergeConfig;->commit:Z

    return v0
.end method

.method public isSquash()Z
    .registers 2

    .line 97
    iget-boolean v0, p0, Lorg/eclipse/jgit/merge/MergeConfig;->squash:Z

    return v0
.end method

###### Class org.eclipse.jgit.merge.MergeConfig.MergeConfigSectionParser (org.eclipse.jgit.merge.MergeConfig$MergeConfigSectionParser)
.class Lorg/eclipse/jgit/merge/MergeConfig$MergeConfigSectionParser;
.super Ljava/lang/Object;
.source "MergeConfig.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/Config$SectionParser;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/merge/MergeConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MergeConfigSectionParser"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/eclipse/jgit/lib/Config$SectionParser<",
        "Lorg/eclipse/jgit/merge/MergeConfig;",
        ">;"
    }
.end annotation


# instance fields
.field private final branch:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 148
    iput-object p1, p0, Lorg/eclipse/jgit/merge/MergeConfig$MergeConfigSectionParser;->branch:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 158
    instance-of v0, p1, Lorg/eclipse/jgit/merge/MergeConfig$MergeConfigSectionParser;

    if-eqz v0, :cond_f

    .line 159
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeConfig$MergeConfigSectionParser;->branch:Ljava/lang/String;

    check-cast p1, Lorg/eclipse/jgit/merge/MergeConfig$MergeConfigSectionParser;

    iget-object p1, p1, Lorg/eclipse/jgit/merge/MergeConfig$MergeConfigSectionParser;->branch:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_f
    const/4 p1, 0x0

    return p1
.end method

.method public hashCode()I
    .registers 2

    .line 166
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeConfig$MergeConfigSectionParser;->branch:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public bridge synthetic parse(Lorg/eclipse/jgit/lib/Config;)Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/merge/MergeConfig$MergeConfigSectionParser;->parse(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/merge/MergeConfig;

    move-result-object p1

    return-object p1
.end method

.method public parse(Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/merge/MergeConfig;
    .registers 5

    .line 153
    new-instance v0, Lorg/eclipse/jgit/merge/MergeConfig;

    iget-object v1, p0, Lorg/eclipse/jgit/merge/MergeConfig$MergeConfigSectionParser;->branch:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p1, v2}, Lorg/eclipse/jgit/merge/MergeConfig;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/merge/MergeConfig;)V

    return-object v0
.end method
