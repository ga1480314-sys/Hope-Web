###### Class org.eclipse.jgit.submodule.SubmoduleStatusType (org.eclipse.jgit.submodule.SubmoduleStatusType)
.class public final enum Lorg/eclipse/jgit/submodule/SubmoduleStatusType;
.super Ljava/lang/Enum;
.source "SubmoduleStatusType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/submodule/SubmoduleStatusType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

.field public static final enum INITIALIZED:Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

.field public static final enum MISSING:Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

.field public static final enum REV_CHECKED_OUT:Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

.field public static final enum UNINITIALIZED:Lorg/eclipse/jgit/submodule/SubmoduleStatusType;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 17
    new-instance v0, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    const-string v1, "MISSING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;-><init>(Ljava/lang/String;I)V

    .line 18
    sput-object v0, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;->MISSING:Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    .line 20
    new-instance v1, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    const-string v3, "UNINITIALIZED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;-><init>(Ljava/lang/String;I)V

    .line 21
    sput-object v1, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;->UNINITIALIZED:Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    .line 23
    new-instance v3, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    const-string v5, "INITIALIZED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;-><init>(Ljava/lang/String;I)V

    .line 24
    sput-object v3, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;->INITIALIZED:Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    .line 26
    new-instance v5, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    const-string v7, "REV_CHECKED_OUT"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;-><init>(Ljava/lang/String;I)V

    .line 30
    sput-object v5, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;->REV_CHECKED_OUT:Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    const/4 v7, 0x4

    new-array v7, v7, [Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    .line 15
    sput-object v7, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;->ENUM$VALUES:[Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 15
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/submodule/SubmoduleStatusType;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/submodule/SubmoduleStatusType;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/submodule/SubmoduleStatusType;->ENUM$VALUES:[Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/submodule/SubmoduleStatusType;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
