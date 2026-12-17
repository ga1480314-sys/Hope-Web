###### Class org.eclipse.jgit.util.ProcessResult (org.eclipse.jgit.util.ProcessResult)
.class public Lorg/eclipse/jgit/util/ProcessResult;
.super Ljava/lang/Object;
.source "ProcessResult.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/ProcessResult$Status;
    }
.end annotation


# instance fields
.field private final exitCode:I

.field private final status:Lorg/eclipse/jgit/util/ProcessResult$Status;


# direct methods
.method public constructor <init>(ILorg/eclipse/jgit/util/ProcessResult$Status;)V
    .registers 3

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput p1, p0, Lorg/eclipse/jgit/util/ProcessResult;->exitCode:I

    .line 65
    iput-object p2, p0, Lorg/eclipse/jgit/util/ProcessResult;->status:Lorg/eclipse/jgit/util/ProcessResult$Status;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/util/ProcessResult$Status;)V
    .registers 3

    const/4 v0, -0x1

    .line 52
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/util/ProcessResult;-><init>(ILorg/eclipse/jgit/util/ProcessResult$Status;)V

    return-void
.end method


# virtual methods
.method public getExitCode()I
    .registers 2

    .line 74
    iget v0, p0, Lorg/eclipse/jgit/util/ProcessResult;->exitCode:I

    return v0
.end method

.method public getStatus()Lorg/eclipse/jgit/util/ProcessResult$Status;
    .registers 2

    .line 83
    iget-object v0, p0, Lorg/eclipse/jgit/util/ProcessResult;->status:Lorg/eclipse/jgit/util/ProcessResult$Status;

    return-object v0
.end method

.method public isExecutedWithError()Z
    .registers 3

    .line 94
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/ProcessResult;->getStatus()Lorg/eclipse/jgit/util/ProcessResult$Status;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/util/ProcessResult$Status;->OK:Lorg/eclipse/jgit/util/ProcessResult$Status;

    if-ne v0, v1, :cond_10

    invoke-virtual {p0}, Lorg/eclipse/jgit/util/ProcessResult;->getExitCode()I

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.util.ProcessResult.Status (org.eclipse.jgit.util.ProcessResult$Status)
.class public final enum Lorg/eclipse/jgit/util/ProcessResult$Status;
.super Ljava/lang/Enum;
.source "ProcessResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/ProcessResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Status"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/util/ProcessResult$Status;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/util/ProcessResult$Status;

.field public static final enum NOT_PRESENT:Lorg/eclipse/jgit/util/ProcessResult$Status;

.field public static final enum NOT_SUPPORTED:Lorg/eclipse/jgit/util/ProcessResult$Status;

.field public static final enum OK:Lorg/eclipse/jgit/util/ProcessResult$Status;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 22
    new-instance v0, Lorg/eclipse/jgit/util/ProcessResult$Status;

    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/util/ProcessResult$Status;-><init>(Ljava/lang/String;I)V

    .line 26
    sput-object v0, Lorg/eclipse/jgit/util/ProcessResult$Status;->OK:Lorg/eclipse/jgit/util/ProcessResult$Status;

    .line 28
    new-instance v1, Lorg/eclipse/jgit/util/ProcessResult$Status;

    const-string v3, "NOT_PRESENT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/util/ProcessResult$Status;-><init>(Ljava/lang/String;I)V

    .line 29
    sput-object v1, Lorg/eclipse/jgit/util/ProcessResult$Status;->NOT_PRESENT:Lorg/eclipse/jgit/util/ProcessResult$Status;

    .line 31
    new-instance v3, Lorg/eclipse/jgit/util/ProcessResult$Status;

    const-string v5, "NOT_SUPPORTED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/util/ProcessResult$Status;-><init>(Ljava/lang/String;I)V

    .line 35
    sput-object v3, Lorg/eclipse/jgit/util/ProcessResult$Status;->NOT_SUPPORTED:Lorg/eclipse/jgit/util/ProcessResult$Status;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/util/ProcessResult$Status;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 21
    sput-object v5, Lorg/eclipse/jgit/util/ProcessResult$Status;->ENUM$VALUES:[Lorg/eclipse/jgit/util/ProcessResult$Status;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 21
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/util/ProcessResult$Status;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/util/ProcessResult$Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/util/ProcessResult$Status;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/util/ProcessResult$Status;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/util/ProcessResult$Status;->ENUM$VALUES:[Lorg/eclipse/jgit/util/ProcessResult$Status;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/util/ProcessResult$Status;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
