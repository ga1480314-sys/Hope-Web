###### Class org.eclipse.jgit.merge.ContentMergeStrategy (org.eclipse.jgit.merge.ContentMergeStrategy)
.class public final enum Lorg/eclipse/jgit/merge/ContentMergeStrategy;
.super Ljava/lang/Enum;
.source "ContentMergeStrategy.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/merge/ContentMergeStrategy;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CONFLICT:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/merge/ContentMergeStrategy;

.field public static final enum OURS:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

.field public static final enum THEIRS:Lorg/eclipse/jgit/merge/ContentMergeStrategy;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 19
    new-instance v0, Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    const-string v1, "CONFLICT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/merge/ContentMergeStrategy;-><init>(Ljava/lang/String;I)V

    .line 20
    sput-object v0, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->CONFLICT:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    .line 22
    new-instance v1, Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    const-string v3, "OURS"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/merge/ContentMergeStrategy;-><init>(Ljava/lang/String;I)V

    .line 23
    sput-object v1, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->OURS:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    .line 25
    new-instance v3, Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    const-string v5, "THEIRS"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/merge/ContentMergeStrategy;-><init>(Ljava/lang/String;I)V

    .line 26
    sput-object v3, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->THEIRS:Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 17
    sput-object v5, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->ENUM$VALUES:[Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 17
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/merge/ContentMergeStrategy;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/merge/ContentMergeStrategy;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/merge/ContentMergeStrategy;->ENUM$VALUES:[Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/merge/ContentMergeStrategy;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
