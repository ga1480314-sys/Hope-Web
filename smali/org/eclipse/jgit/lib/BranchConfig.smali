###### Class org.eclipse.jgit.lib.BranchConfig (org.eclipse.jgit.lib.BranchConfig)
.class public Lorg/eclipse/jgit/lib/BranchConfig;
.super Ljava/lang/Object;
.source "BranchConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;
    }
.end annotation


# static fields
.field public static final LOCAL_REPOSITORY:Ljava/lang/String; = "."


# instance fields
.field private final branchName:Ljava/lang/String;

.field private final config:Lorg/eclipse/jgit/lib/Config;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V
    .registers 3

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput-object p1, p0, Lorg/eclipse/jgit/lib/BranchConfig;->config:Lorg/eclipse/jgit/lib/Config;

    .line 79
    iput-object p2, p0, Lorg/eclipse/jgit/lib/BranchConfig;->branchName:Ljava/lang/String;

    return-void
.end method

.method private findRemoteTrackingBranch(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x0

    .line 187
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/transport/RemoteConfig;

    iget-object v2, p0, Lorg/eclipse/jgit/lib/BranchConfig;->config:Lorg/eclipse/jgit/lib/Config;

    invoke-direct {v1, v2, p1}, Lorg/eclipse/jgit/transport/RemoteConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/net/URISyntaxException; {:try_start_1 .. :try_end_8} :catch_2c

    .line 191
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RemoteConfig;->getFetchRefSpecs()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_17

    return-object v0

    :cond_17
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/RefSpec;

    .line 192
    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/transport/RefSpec;->matchSource(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 193
    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/transport/RefSpec;->expandFromSource(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object p1

    .line 194
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catch_2c
    return-object v0
.end method

.method private getRemoteOrDefault()Ljava/lang/String;
    .registers 2

    .line 201
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BranchConfig;->getRemote()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_8

    const-string v0, "origin"

    :cond_8
    return-object v0
.end method


# virtual methods
.method public getMerge()Ljava/lang/String;
    .registers 5

    .line 148
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BranchConfig;->config:Lorg/eclipse/jgit/lib/Config;

    .line 149
    iget-object v1, p0, Lorg/eclipse/jgit/lib/BranchConfig;->branchName:Ljava/lang/String;

    const-string v2, "merge"

    const-string v3, "branch"

    .line 148
    invoke-virtual {v0, v3, v1, v2}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRebaseMode()Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;
    .registers 7

    .line 169
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BranchConfig;->config:Lorg/eclipse/jgit/lib/Config;

    invoke-static {}, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->values()[Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    move-result-object v1

    const-string v2, "branch"

    .line 170
    iget-object v3, p0, Lorg/eclipse/jgit/lib/BranchConfig;->branchName:Ljava/lang/String;

    const-string v4, "rebase"

    .line 171
    sget-object v5, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->NONE:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    .line 169
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/lib/Config;->getEnum([Ljava/lang/Enum;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    return-object v0
.end method

.method public getRemote()Ljava/lang/String;
    .registers 5

    .line 136
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BranchConfig;->config:Lorg/eclipse/jgit/lib/Config;

    .line 137
    iget-object v1, p0, Lorg/eclipse/jgit/lib/BranchConfig;->branchName:Ljava/lang/String;

    const-string v2, "remote"

    const-string v3, "branch"

    .line 136
    invoke-virtual {v0, v3, v1, v2}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRemoteTrackingBranch()Ljava/lang/String;
    .registers 3

    .line 108
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/BranchConfig;->getRemoteOrDefault()Ljava/lang/String;

    move-result-object v0

    .line 109
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BranchConfig;->getMerge()Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_12

    if-nez v1, :cond_d

    goto :goto_12

    .line 113
    :cond_d
    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/lib/BranchConfig;->findRemoteTrackingBranch(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_12
    :goto_12
    const/4 v0, 0x0

    return-object v0
.end method

.method public getTrackingBranch()Ljava/lang/String;
    .registers 4

    .line 89
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/BranchConfig;->getRemoteOrDefault()Ljava/lang/String;

    move-result-object v0

    .line 90
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BranchConfig;->getMerge()Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_19

    if-nez v1, :cond_d

    goto :goto_19

    .line 94
    :cond_d
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BranchConfig;->isRemoteLocal()Z

    move-result v2

    if-eqz v2, :cond_14

    return-object v1

    .line 97
    :cond_14
    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/lib/BranchConfig;->findRemoteTrackingBranch(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_19
    :goto_19
    const/4 v0, 0x0

    return-object v0
.end method

.method public isRebase()Z
    .registers 3

    .line 159
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BranchConfig;->getRebaseMode()Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->NONE:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    if-eq v0, v1, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public isRemoteLocal()Z
    .registers 3

    const-string v0, "."

    .line 125
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/BranchConfig;->getRemote()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

###### Class org.eclipse.jgit.lib.BranchConfig.BranchRebaseMode (org.eclipse.jgit.lib.BranchConfig$BranchRebaseMode)
.class public final enum Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;
.super Ljava/lang/Enum;
.source "BranchConfig.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/Config$ConfigEnum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/BranchConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BranchRebaseMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;",
        ">;",
        "Lorg/eclipse/jgit/lib/Config$ConfigEnum;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

.field public static final enum INTERACTIVE:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

.field public static final enum NONE:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

.field public static final enum PRESERVE:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

.field public static final enum REBASE:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;


# instance fields
.field private final configValue:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 31
    new-instance v0, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    const-string v1, "true"

    const-string v2, "REBASE"

    const/4 v3, 0x0

    .line 32
    invoke-direct {v0, v2, v3, v1}, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->REBASE:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    .line 34
    new-instance v1, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    const-string v2, "preserve"

    const-string v4, "PRESERVE"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->PRESERVE:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    .line 36
    new-instance v2, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    const-string v4, "interactive"

    const-string v6, "INTERACTIVE"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->INTERACTIVE:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    .line 38
    new-instance v4, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    const-string v6, "false"

    const-string v8, "NONE"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->NONE:Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    const/4 v6, 0x4

    new-array v6, v6, [Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    aput-object v0, v6, v3

    aput-object v1, v6, v5

    aput-object v2, v6, v7

    aput-object v4, v6, v9

    .line 29
    sput-object v6, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    .line 42
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 43
    iput-object p3, p0, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->configValue:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public matchConfigValue(Ljava/lang/String;)Z
    .registers 3

    .line 53
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->configValue:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public toConfigValue()Ljava/lang/String;
    .registers 2

    .line 48
    iget-object v0, p0, Lorg/eclipse/jgit/lib/BranchConfig$BranchRebaseMode;->configValue:Ljava/lang/String;

    return-object v0
.end method
