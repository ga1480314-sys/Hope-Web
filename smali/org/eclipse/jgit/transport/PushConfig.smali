###### Class org.eclipse.jgit.transport.PushConfig (org.eclipse.jgit.transport.PushConfig)
.class public Lorg/eclipse/jgit/transport/PushConfig;
.super Ljava/lang/Object;
.source "PushConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class org.eclipse.jgit.transport.PushConfig.PushRecurseSubmodulesMode (org.eclipse.jgit.transport.PushConfig$PushRecurseSubmodulesMode)
.class public final enum Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;
.super Ljava/lang/Enum;
.source "PushConfig.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/Config$ConfigEnum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/PushConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PushRecurseSubmodulesMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;",
        ">;",
        "Lorg/eclipse/jgit/lib/Config$ConfigEnum;"
    }
.end annotation


# static fields
.field public static final enum CHECK:Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;

.field public static final enum NO:Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;

.field public static final enum ON_DEMAND:Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;


# instance fields
.field private final configValue:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 26
    new-instance v0, Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;

    const-string v1, "check"

    const-string v2, "CHECK"

    const/4 v3, 0x0

    .line 30
    invoke-direct {v0, v2, v3, v1}, Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;->CHECK:Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;

    .line 36
    new-instance v1, Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;

    const-string v2, "on-demand"

    const-string v4, "ON_DEMAND"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;->ON_DEMAND:Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;

    .line 39
    new-instance v2, Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;

    const-string v4, "false"

    const-string v6, "NO"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;->NO:Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;

    const/4 v4, 0x3

    new-array v4, v4, [Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;

    aput-object v0, v4, v3

    aput-object v1, v4, v5

    aput-object v2, v4, v7

    .line 25
    sput-object v4, Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    .line 43
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 44
    iput-object p3, p0, Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;->configValue:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public matchConfigValue(Ljava/lang/String;)Z
    .registers 5

    .line 54
    invoke-static {p1}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    const/16 v0, 0x2d

    const/16 v2, 0x5f

    .line 57
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    .line 58
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 59
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;->configValue:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_23

    return v1

    :cond_23
    const/4 p1, 0x1

    return p1
.end method

.method public toConfigValue()Ljava/lang/String;
    .registers 2

    .line 49
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushConfig$PushRecurseSubmodulesMode;->configValue:Ljava/lang/String;

    return-object v0
.end method
