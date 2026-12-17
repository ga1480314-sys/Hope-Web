###### Class org.eclipse.jgit.revwalk.RevSort (org.eclipse.jgit.revwalk.RevSort)
.class public final enum Lorg/eclipse/jgit/revwalk/RevSort;
.super Ljava/lang/Enum;
.source "RevSort.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/revwalk/RevSort;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum BOUNDARY:Lorg/eclipse/jgit/revwalk/RevSort;

.field public static final enum COMMIT_TIME_DESC:Lorg/eclipse/jgit/revwalk/RevSort;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/revwalk/RevSort;

.field public static final enum NONE:Lorg/eclipse/jgit/revwalk/RevSort;

.field public static final enum REVERSE:Lorg/eclipse/jgit/revwalk/RevSort;

.field public static final enum TOPO:Lorg/eclipse/jgit/revwalk/RevSort;

.field public static final enum TOPO_KEEP_BRANCH_TOGETHER:Lorg/eclipse/jgit/revwalk/RevSort;


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 19
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevSort;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/revwalk/RevSort;-><init>(Ljava/lang/String;I)V

    .line 26
    sput-object v0, Lorg/eclipse/jgit/revwalk/RevSort;->NONE:Lorg/eclipse/jgit/revwalk/RevSort;

    .line 28
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevSort;

    const-string v3, "COMMIT_TIME_DESC"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/revwalk/RevSort;-><init>(Ljava/lang/String;I)V

    .line 33
    sput-object v1, Lorg/eclipse/jgit/revwalk/RevSort;->COMMIT_TIME_DESC:Lorg/eclipse/jgit/revwalk/RevSort;

    .line 35
    new-instance v3, Lorg/eclipse/jgit/revwalk/RevSort;

    const-string v5, "TOPO"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/revwalk/RevSort;-><init>(Ljava/lang/String;I)V

    .line 40
    sput-object v3, Lorg/eclipse/jgit/revwalk/RevSort;->TOPO:Lorg/eclipse/jgit/revwalk/RevSort;

    .line 42
    new-instance v5, Lorg/eclipse/jgit/revwalk/RevSort;

    const-string v7, "TOPO_KEEP_BRANCH_TOGETHER"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/revwalk/RevSort;-><init>(Ljava/lang/String;I)V

    .line 52
    sput-object v5, Lorg/eclipse/jgit/revwalk/RevSort;->TOPO_KEEP_BRANCH_TOGETHER:Lorg/eclipse/jgit/revwalk/RevSort;

    .line 54
    new-instance v7, Lorg/eclipse/jgit/revwalk/RevSort;

    const-string v9, "REVERSE"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/revwalk/RevSort;-><init>(Ljava/lang/String;I)V

    .line 60
    sput-object v7, Lorg/eclipse/jgit/revwalk/RevSort;->REVERSE:Lorg/eclipse/jgit/revwalk/RevSort;

    .line 62
    new-instance v9, Lorg/eclipse/jgit/revwalk/RevSort;

    const-string v11, "BOUNDARY"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lorg/eclipse/jgit/revwalk/RevSort;-><init>(Ljava/lang/String;I)V

    .line 71
    sput-object v9, Lorg/eclipse/jgit/revwalk/RevSort;->BOUNDARY:Lorg/eclipse/jgit/revwalk/RevSort;

    const/4 v11, 0x6

    new-array v11, v11, [Lorg/eclipse/jgit/revwalk/RevSort;

    aput-object v0, v11, v2

    aput-object v1, v11, v4

    aput-object v3, v11, v6

    aput-object v5, v11, v8

    aput-object v7, v11, v10

    aput-object v9, v11, v12

    .line 18
    sput-object v11, Lorg/eclipse/jgit/revwalk/RevSort;->ENUM$VALUES:[Lorg/eclipse/jgit/revwalk/RevSort;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 18
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevSort;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/revwalk/RevSort;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/revwalk/RevSort;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/revwalk/RevSort;->ENUM$VALUES:[Lorg/eclipse/jgit/revwalk/RevSort;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/revwalk/RevSort;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
