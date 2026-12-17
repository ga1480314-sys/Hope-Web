###### Class org.eclipse.jgit.lib.RepositoryState (org.eclipse.jgit.lib.RepositoryState)
.class public abstract enum Lorg/eclipse/jgit/lib/RepositoryState;
.super Ljava/lang/Enum;
.source "RepositoryState.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/lib/RepositoryState;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum APPLY:Lorg/eclipse/jgit/lib/RepositoryState;

.field public static final enum BARE:Lorg/eclipse/jgit/lib/RepositoryState;

.field public static final enum BISECTING:Lorg/eclipse/jgit/lib/RepositoryState;

.field public static final enum CHERRY_PICKING:Lorg/eclipse/jgit/lib/RepositoryState;

.field public static final enum CHERRY_PICKING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/lib/RepositoryState;

.field public static final enum MERGING:Lorg/eclipse/jgit/lib/RepositoryState;

.field public static final enum MERGING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;

.field public static final enum REBASING:Lorg/eclipse/jgit/lib/RepositoryState;

.field public static final enum REBASING_INTERACTIVE:Lorg/eclipse/jgit/lib/RepositoryState;

.field public static final enum REBASING_MERGE:Lorg/eclipse/jgit/lib/RepositoryState;

.field public static final enum REBASING_REBASING:Lorg/eclipse/jgit/lib/RepositoryState;

.field public static final enum REVERTING:Lorg/eclipse/jgit/lib/RepositoryState;

.field public static final enum REVERTING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;

.field public static final enum SAFE:Lorg/eclipse/jgit/lib/RepositoryState;


# direct methods
.method static constructor <clinit>()V
    .registers 17

    .line 25
    new-instance v0, Lorg/eclipse/jgit/lib/RepositoryState$1;

    const-string v1, "BARE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/RepositoryState$1;-><init>(Ljava/lang/String;I)V

    .line 26
    sput-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->BARE:Lorg/eclipse/jgit/lib/RepositoryState;

    .line 48
    new-instance v1, Lorg/eclipse/jgit/lib/RepositoryState$2;

    const-string v3, "SAFE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/lib/RepositoryState$2;-><init>(Ljava/lang/String;I)V

    .line 51
    sput-object v1, Lorg/eclipse/jgit/lib/RepositoryState;->SAFE:Lorg/eclipse/jgit/lib/RepositoryState;

    .line 71
    new-instance v3, Lorg/eclipse/jgit/lib/RepositoryState$3;

    const-string v5, "MERGING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/lib/RepositoryState$3;-><init>(Ljava/lang/String;I)V

    .line 73
    sput-object v3, Lorg/eclipse/jgit/lib/RepositoryState;->MERGING:Lorg/eclipse/jgit/lib/RepositoryState;

    .line 93
    new-instance v5, Lorg/eclipse/jgit/lib/RepositoryState$4;

    const-string v7, "MERGING_RESOLVED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/lib/RepositoryState$4;-><init>(Ljava/lang/String;I)V

    .line 97
    sput-object v5, Lorg/eclipse/jgit/lib/RepositoryState;->MERGING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;

    .line 117
    new-instance v7, Lorg/eclipse/jgit/lib/RepositoryState$5;

    const-string v9, "CHERRY_PICKING"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/lib/RepositoryState$5;-><init>(Ljava/lang/String;I)V

    .line 119
    sput-object v7, Lorg/eclipse/jgit/lib/RepositoryState;->CHERRY_PICKING:Lorg/eclipse/jgit/lib/RepositoryState;

    .line 139
    new-instance v9, Lorg/eclipse/jgit/lib/RepositoryState$6;

    const-string v11, "CHERRY_PICKING_RESOLVED"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lorg/eclipse/jgit/lib/RepositoryState$6;-><init>(Ljava/lang/String;I)V

    .line 143
    sput-object v9, Lorg/eclipse/jgit/lib/RepositoryState;->CHERRY_PICKING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;

    .line 163
    new-instance v11, Lorg/eclipse/jgit/lib/RepositoryState$7;

    const-string v13, "REVERTING"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lorg/eclipse/jgit/lib/RepositoryState$7;-><init>(Ljava/lang/String;I)V

    .line 165
    sput-object v11, Lorg/eclipse/jgit/lib/RepositoryState;->REVERTING:Lorg/eclipse/jgit/lib/RepositoryState;

    .line 185
    new-instance v13, Lorg/eclipse/jgit/lib/RepositoryState$8;

    const-string v15, "REVERTING_RESOLVED"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lorg/eclipse/jgit/lib/RepositoryState$8;-><init>(Ljava/lang/String;I)V

    .line 189
    sput-object v13, Lorg/eclipse/jgit/lib/RepositoryState;->REVERTING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;

    .line 209
    new-instance v15, Lorg/eclipse/jgit/lib/RepositoryState$9;

    const-string v14, "REBASING"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lorg/eclipse/jgit/lib/RepositoryState$9;-><init>(Ljava/lang/String;I)V

    .line 212
    sput-object v15, Lorg/eclipse/jgit/lib/RepositoryState;->REBASING:Lorg/eclipse/jgit/lib/RepositoryState;

    .line 232
    new-instance v14, Lorg/eclipse/jgit/lib/RepositoryState$10;

    const-string v12, "REBASING_REBASING"

    const/16 v10, 0x9

    invoke-direct {v14, v12, v10}, Lorg/eclipse/jgit/lib/RepositoryState$10;-><init>(Ljava/lang/String;I)V

    .line 235
    sput-object v14, Lorg/eclipse/jgit/lib/RepositoryState;->REBASING_REBASING:Lorg/eclipse/jgit/lib/RepositoryState;

    .line 255
    new-instance v12, Lorg/eclipse/jgit/lib/RepositoryState$11;

    const-string v10, "APPLY"

    const/16 v8, 0xa

    invoke-direct {v12, v10, v8}, Lorg/eclipse/jgit/lib/RepositoryState$11;-><init>(Ljava/lang/String;I)V

    .line 258
    sput-object v12, Lorg/eclipse/jgit/lib/RepositoryState;->APPLY:Lorg/eclipse/jgit/lib/RepositoryState;

    .line 278
    new-instance v10, Lorg/eclipse/jgit/lib/RepositoryState$12;

    const-string v8, "REBASING_MERGE"

    const/16 v6, 0xb

    invoke-direct {v10, v8, v6}, Lorg/eclipse/jgit/lib/RepositoryState$12;-><init>(Ljava/lang/String;I)V

    .line 281
    sput-object v10, Lorg/eclipse/jgit/lib/RepositoryState;->REBASING_MERGE:Lorg/eclipse/jgit/lib/RepositoryState;

    .line 301
    new-instance v8, Lorg/eclipse/jgit/lib/RepositoryState$13;

    const-string v6, "REBASING_INTERACTIVE"

    const/16 v4, 0xc

    invoke-direct {v8, v6, v4}, Lorg/eclipse/jgit/lib/RepositoryState$13;-><init>(Ljava/lang/String;I)V

    .line 304
    sput-object v8, Lorg/eclipse/jgit/lib/RepositoryState;->REBASING_INTERACTIVE:Lorg/eclipse/jgit/lib/RepositoryState;

    .line 324
    new-instance v6, Lorg/eclipse/jgit/lib/RepositoryState$14;

    const-string v4, "BISECTING"

    const/16 v2, 0xd

    invoke-direct {v6, v4, v2}, Lorg/eclipse/jgit/lib/RepositoryState$14;-><init>(Ljava/lang/String;I)V

    .line 327
    sput-object v6, Lorg/eclipse/jgit/lib/RepositoryState;->BISECTING:Lorg/eclipse/jgit/lib/RepositoryState;

    const/16 v4, 0xe

    new-array v4, v4, [Lorg/eclipse/jgit/lib/RepositoryState;

    const/16 v16, 0x0

    aput-object v0, v4, v16

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v3, v4, v0

    const/4 v0, 0x3

    aput-object v5, v4, v0

    const/4 v0, 0x4

    aput-object v7, v4, v0

    const/4 v0, 0x5

    aput-object v9, v4, v0

    const/4 v0, 0x6

    aput-object v11, v4, v0

    const/4 v0, 0x7

    aput-object v13, v4, v0

    const/16 v0, 0x8

    aput-object v15, v4, v0

    const/16 v0, 0x9

    aput-object v14, v4, v0

    const/16 v0, 0xa

    aput-object v12, v4, v0

    const/16 v0, 0xb

    aput-object v10, v4, v0

    const/16 v0, 0xc

    aput-object v8, v4, v0

    aput-object v6, v4, v2

    .line 24
    sput-object v4, Lorg/eclipse/jgit/lib/RepositoryState;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/RepositoryState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILorg/eclipse/jgit/lib/RepositoryState;)V
    .registers 4

    .line 24
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/lib/RepositoryState;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RepositoryState;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/lib/RepositoryState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/RepositoryState;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/lib/RepositoryState;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/RepositoryState;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/lib/RepositoryState;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public abstract canAmend()Z
.end method

.method public abstract canCheckout()Z
.end method

.method public abstract canCommit()Z
.end method

.method public abstract canResetHead()Z
.end method

.method public abstract getDescription()Ljava/lang/String;
.end method

.method public abstract isRebasing()Z
.end method

###### Class org.eclipse.jgit.lib.RepositoryState.AnonymousClass1 (org.eclipse.jgit.lib.RepositoryState$1)
.class enum Lorg/eclipse/jgit/lib/RepositoryState$1;
.super Lorg/eclipse/jgit/lib/RepositoryState;
.source "RepositoryState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RepositoryState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 26
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/RepositoryState;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/lib/RepositoryState;)V

    return-void
.end method


# virtual methods
.method public canAmend()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canCheckout()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canCommit()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canResetHead()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    .line 44
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->repositoryState_bare:Ljava/lang/String;

    return-object v0
.end method

.method public isRebasing()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.lib.RepositoryState.AnonymousClass10 (org.eclipse.jgit.lib.RepositoryState$10)
.class enum Lorg/eclipse/jgit/lib/RepositoryState$10;
.super Lorg/eclipse/jgit/lib/RepositoryState;
.source "RepositoryState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RepositoryState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 235
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/RepositoryState;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/lib/RepositoryState;)V

    return-void
.end method


# virtual methods
.method public canAmend()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canCheckout()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canCommit()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canResetHead()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    .line 252
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->repositoryState_rebase:Ljava/lang/String;

    return-object v0
.end method

.method public isRebasing()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class org.eclipse.jgit.lib.RepositoryState.AnonymousClass11 (org.eclipse.jgit.lib.RepositoryState$11)
.class enum Lorg/eclipse/jgit/lib/RepositoryState$11;
.super Lorg/eclipse/jgit/lib/RepositoryState;
.source "RepositoryState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RepositoryState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 258
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/RepositoryState;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/lib/RepositoryState;)V

    return-void
.end method


# virtual methods
.method public canAmend()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canCheckout()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canCommit()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canResetHead()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    .line 275
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->repositoryState_applyMailbox:Ljava/lang/String;

    return-object v0
.end method

.method public isRebasing()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.lib.RepositoryState.AnonymousClass12 (org.eclipse.jgit.lib.RepositoryState$12)
.class enum Lorg/eclipse/jgit/lib/RepositoryState$12;
.super Lorg/eclipse/jgit/lib/RepositoryState;
.source "RepositoryState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RepositoryState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 281
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/RepositoryState;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/lib/RepositoryState;)V

    return-void
.end method


# virtual methods
.method public canAmend()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canCheckout()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canCommit()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canResetHead()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    .line 298
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->repositoryState_rebaseWithMerge:Ljava/lang/String;

    return-object v0
.end method

.method public isRebasing()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class org.eclipse.jgit.lib.RepositoryState.AnonymousClass13 (org.eclipse.jgit.lib.RepositoryState$13)
.class enum Lorg/eclipse/jgit/lib/RepositoryState$13;
.super Lorg/eclipse/jgit/lib/RepositoryState;
.source "RepositoryState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RepositoryState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 304
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/RepositoryState;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/lib/RepositoryState;)V

    return-void
.end method


# virtual methods
.method public canAmend()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canCheckout()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canCommit()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canResetHead()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    .line 321
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->repositoryState_rebaseInteractive:Ljava/lang/String;

    return-object v0
.end method

.method public isRebasing()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class org.eclipse.jgit.lib.RepositoryState.AnonymousClass14 (org.eclipse.jgit.lib.RepositoryState$14)
.class enum Lorg/eclipse/jgit/lib/RepositoryState$14;
.super Lorg/eclipse/jgit/lib/RepositoryState;
.source "RepositoryState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RepositoryState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 327
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/RepositoryState;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/lib/RepositoryState;)V

    return-void
.end method


# virtual methods
.method public canAmend()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canCheckout()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canCommit()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canResetHead()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    .line 347
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->repositoryState_bisecting:Ljava/lang/String;

    return-object v0
.end method

.method public isRebasing()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.lib.RepositoryState.AnonymousClass2 (org.eclipse.jgit.lib.RepositoryState$2)
.class enum Lorg/eclipse/jgit/lib/RepositoryState$2;
.super Lorg/eclipse/jgit/lib/RepositoryState;
.source "RepositoryState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RepositoryState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 51
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/RepositoryState;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/lib/RepositoryState;)V

    return-void
.end method


# virtual methods
.method public canAmend()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canCheckout()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canCommit()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canResetHead()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    .line 68
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->repositoryState_normal:Ljava/lang/String;

    return-object v0
.end method

.method public isRebasing()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.lib.RepositoryState.AnonymousClass3 (org.eclipse.jgit.lib.RepositoryState$3)
.class enum Lorg/eclipse/jgit/lib/RepositoryState$3;
.super Lorg/eclipse/jgit/lib/RepositoryState;
.source "RepositoryState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RepositoryState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 73
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/RepositoryState;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/lib/RepositoryState;)V

    return-void
.end method


# virtual methods
.method public canAmend()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canCheckout()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canCommit()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canResetHead()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    .line 90
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->repositoryState_conflicts:Ljava/lang/String;

    return-object v0
.end method

.method public isRebasing()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.lib.RepositoryState.AnonymousClass4 (org.eclipse.jgit.lib.RepositoryState$4)
.class enum Lorg/eclipse/jgit/lib/RepositoryState$4;
.super Lorg/eclipse/jgit/lib/RepositoryState;
.source "RepositoryState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RepositoryState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 97
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/RepositoryState;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/lib/RepositoryState;)V

    return-void
.end method


# virtual methods
.method public canAmend()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canCheckout()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canCommit()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canResetHead()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    .line 114
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->repositoryState_merged:Ljava/lang/String;

    return-object v0
.end method

.method public isRebasing()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.lib.RepositoryState.AnonymousClass5 (org.eclipse.jgit.lib.RepositoryState$5)
.class enum Lorg/eclipse/jgit/lib/RepositoryState$5;
.super Lorg/eclipse/jgit/lib/RepositoryState;
.source "RepositoryState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RepositoryState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 119
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/RepositoryState;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/lib/RepositoryState;)V

    return-void
.end method


# virtual methods
.method public canAmend()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canCheckout()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canCommit()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canResetHead()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    .line 136
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->repositoryState_conflicts:Ljava/lang/String;

    return-object v0
.end method

.method public isRebasing()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.lib.RepositoryState.AnonymousClass6 (org.eclipse.jgit.lib.RepositoryState$6)
.class enum Lorg/eclipse/jgit/lib/RepositoryState$6;
.super Lorg/eclipse/jgit/lib/RepositoryState;
.source "RepositoryState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RepositoryState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 143
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/RepositoryState;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/lib/RepositoryState;)V

    return-void
.end method


# virtual methods
.method public canAmend()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canCheckout()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canCommit()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canResetHead()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    .line 160
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->repositoryState_merged:Ljava/lang/String;

    return-object v0
.end method

.method public isRebasing()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.lib.RepositoryState.AnonymousClass7 (org.eclipse.jgit.lib.RepositoryState$7)
.class enum Lorg/eclipse/jgit/lib/RepositoryState$7;
.super Lorg/eclipse/jgit/lib/RepositoryState;
.source "RepositoryState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RepositoryState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 165
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/RepositoryState;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/lib/RepositoryState;)V

    return-void
.end method


# virtual methods
.method public canAmend()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canCheckout()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canCommit()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canResetHead()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    .line 182
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->repositoryState_conflicts:Ljava/lang/String;

    return-object v0
.end method

.method public isRebasing()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.lib.RepositoryState.AnonymousClass8 (org.eclipse.jgit.lib.RepositoryState$8)
.class enum Lorg/eclipse/jgit/lib/RepositoryState$8;
.super Lorg/eclipse/jgit/lib/RepositoryState;
.source "RepositoryState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RepositoryState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 189
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/RepositoryState;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/lib/RepositoryState;)V

    return-void
.end method


# virtual methods
.method public canAmend()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canCheckout()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canCommit()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canResetHead()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    .line 206
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->repositoryState_merged:Ljava/lang/String;

    return-object v0
.end method

.method public isRebasing()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.lib.RepositoryState.AnonymousClass9 (org.eclipse.jgit.lib.RepositoryState$9)
.class enum Lorg/eclipse/jgit/lib/RepositoryState$9;
.super Lorg/eclipse/jgit/lib/RepositoryState;
.source "RepositoryState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/RepositoryState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 212
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/RepositoryState;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/lib/RepositoryState;)V

    return-void
.end method


# virtual methods
.method public canAmend()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canCheckout()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public canCommit()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public canResetHead()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .registers 2

    .line 229
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->repositoryState_rebaseOrApplyMailbox:Ljava/lang/String;

    return-object v0
.end method

.method public isRebasing()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
