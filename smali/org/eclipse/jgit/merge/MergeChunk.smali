###### Class org.eclipse.jgit.merge.MergeChunk (org.eclipse.jgit.merge.MergeChunk)
.class public Lorg/eclipse/jgit/merge/MergeChunk;
.super Ljava/lang/Object;
.source "MergeChunk.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;
    }
.end annotation


# instance fields
.field private final begin:I

.field private final conflictState:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

.field private final end:I

.field private final sequenceIndex:I


# direct methods
.method protected constructor <init>(IIILorg/eclipse/jgit/merge/MergeChunk$ConflictState;)V
    .registers 5

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput p1, p0, Lorg/eclipse/jgit/merge/MergeChunk;->sequenceIndex:I

    .line 73
    iput p2, p0, Lorg/eclipse/jgit/merge/MergeChunk;->begin:I

    .line 74
    iput p3, p0, Lorg/eclipse/jgit/merge/MergeChunk;->end:I

    .line 75
    iput-object p4, p0, Lorg/eclipse/jgit/merge/MergeChunk;->conflictState:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    return-void
.end method


# virtual methods
.method public getBegin()I
    .registers 2

    .line 96
    iget v0, p0, Lorg/eclipse/jgit/merge/MergeChunk;->begin:I

    return v0
.end method

.method public getConflictState()Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;
    .registers 2

    .line 118
    iget-object v0, p0, Lorg/eclipse/jgit/merge/MergeChunk;->conflictState:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    return-object v0
.end method

.method public getEnd()I
    .registers 2

    .line 108
    iget v0, p0, Lorg/eclipse/jgit/merge/MergeChunk;->end:I

    return v0
.end method

.method public getSequenceIndex()I
    .registers 2

    .line 85
    iget v0, p0, Lorg/eclipse/jgit/merge/MergeChunk;->sequenceIndex:I

    return v0
.end method

###### Class org.eclipse.jgit.merge.MergeChunk.ConflictState (org.eclipse.jgit.merge.MergeChunk$ConflictState)
.class public final enum Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;
.super Ljava/lang/Enum;
.source "MergeChunk.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/merge/MergeChunk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ConflictState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

.field public static final enum FIRST_CONFLICTING_RANGE:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

.field public static final enum NEXT_CONFLICTING_RANGE:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

.field public static final enum NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 26
    new-instance v0, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    const-string v1, "NO_CONFLICT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;-><init>(Ljava/lang/String;I)V

    .line 29
    sput-object v0, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NO_CONFLICT:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    .line 31
    new-instance v1, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    const-string v3, "FIRST_CONFLICTING_RANGE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;-><init>(Ljava/lang/String;I)V

    .line 35
    sput-object v1, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->FIRST_CONFLICTING_RANGE:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    .line 37
    new-instance v3, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    const-string v5, "NEXT_CONFLICTING_RANGE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;-><init>(Ljava/lang/String;I)V

    .line 41
    sput-object v3, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->NEXT_CONFLICTING_RANGE:Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 25
    sput-object v5, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->ENUM$VALUES:[Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 25
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;->ENUM$VALUES:[Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/merge/MergeChunk$ConflictState;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
