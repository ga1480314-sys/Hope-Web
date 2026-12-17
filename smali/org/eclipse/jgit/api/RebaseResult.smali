###### Class org.eclipse.jgit.api.RebaseResult (org.eclipse.jgit.api.RebaseResult)
.class public Lorg/eclipse/jgit/api/RebaseResult;
.super Ljava/lang/Object;
.source "RebaseResult.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/RebaseResult$Status;
    }
.end annotation


# static fields
.field static final ABORTED_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

.field static final FAST_FORWARD_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

.field static final INTERACTIVE_PREPARED_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

.field static final NOTHING_TO_COMMIT_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

.field static final OK_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

.field static final STASH_APPLY_CONFLICTS_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

.field static final UP_TO_DATE_RESULT:Lorg/eclipse/jgit/api/RebaseResult;


# instance fields
.field private conflicts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final currentCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

.field private failingPaths:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;",
            ">;"
        }
    .end annotation
.end field

.field private final status:Lorg/eclipse/jgit/api/RebaseResult$Status;

.field private uncommittedChanges:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 154
    new-instance v0, Lorg/eclipse/jgit/api/RebaseResult;

    sget-object v1, Lorg/eclipse/jgit/api/RebaseResult$Status;->OK:Lorg/eclipse/jgit/api/RebaseResult$Status;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RebaseResult;-><init>(Lorg/eclipse/jgit/api/RebaseResult$Status;)V

    sput-object v0, Lorg/eclipse/jgit/api/RebaseResult;->OK_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

    .line 156
    new-instance v0, Lorg/eclipse/jgit/api/RebaseResult;

    sget-object v1, Lorg/eclipse/jgit/api/RebaseResult$Status;->ABORTED:Lorg/eclipse/jgit/api/RebaseResult$Status;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RebaseResult;-><init>(Lorg/eclipse/jgit/api/RebaseResult$Status;)V

    sput-object v0, Lorg/eclipse/jgit/api/RebaseResult;->ABORTED_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

    .line 158
    new-instance v0, Lorg/eclipse/jgit/api/RebaseResult;

    .line 159
    sget-object v1, Lorg/eclipse/jgit/api/RebaseResult$Status;->UP_TO_DATE:Lorg/eclipse/jgit/api/RebaseResult$Status;

    .line 158
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RebaseResult;-><init>(Lorg/eclipse/jgit/api/RebaseResult$Status;)V

    sput-object v0, Lorg/eclipse/jgit/api/RebaseResult;->UP_TO_DATE_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

    .line 161
    new-instance v0, Lorg/eclipse/jgit/api/RebaseResult;

    .line 162
    sget-object v1, Lorg/eclipse/jgit/api/RebaseResult$Status;->FAST_FORWARD:Lorg/eclipse/jgit/api/RebaseResult$Status;

    .line 161
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RebaseResult;-><init>(Lorg/eclipse/jgit/api/RebaseResult$Status;)V

    sput-object v0, Lorg/eclipse/jgit/api/RebaseResult;->FAST_FORWARD_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

    .line 164
    new-instance v0, Lorg/eclipse/jgit/api/RebaseResult;

    .line 165
    sget-object v1, Lorg/eclipse/jgit/api/RebaseResult$Status;->NOTHING_TO_COMMIT:Lorg/eclipse/jgit/api/RebaseResult$Status;

    .line 164
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RebaseResult;-><init>(Lorg/eclipse/jgit/api/RebaseResult$Status;)V

    sput-object v0, Lorg/eclipse/jgit/api/RebaseResult;->NOTHING_TO_COMMIT_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

    .line 167
    new-instance v0, Lorg/eclipse/jgit/api/RebaseResult;

    .line 168
    sget-object v1, Lorg/eclipse/jgit/api/RebaseResult$Status;->INTERACTIVE_PREPARED:Lorg/eclipse/jgit/api/RebaseResult$Status;

    .line 167
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RebaseResult;-><init>(Lorg/eclipse/jgit/api/RebaseResult$Status;)V

    sput-object v0, Lorg/eclipse/jgit/api/RebaseResult;->INTERACTIVE_PREPARED_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

    .line 170
    new-instance v0, Lorg/eclipse/jgit/api/RebaseResult;

    .line 171
    sget-object v1, Lorg/eclipse/jgit/api/RebaseResult$Status;->STASH_APPLY_CONFLICTS:Lorg/eclipse/jgit/api/RebaseResult$Status;

    .line 170
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RebaseResult;-><init>(Lorg/eclipse/jgit/api/RebaseResult$Status;)V

    sput-object v0, Lorg/eclipse/jgit/api/RebaseResult;->STASH_APPLY_CONFLICTS_RESULT:Lorg/eclipse/jgit/api/RebaseResult;

    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/api/RebaseResult$Status;)V
    .registers 2

    .line 183
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 184
    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseResult;->status:Lorg/eclipse/jgit/api/RebaseResult$Status;

    const/4 p1, 0x0

    .line 185
    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseResult;->currentCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/api/RebaseResult$Status;Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 3

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 189
    iput-object p1, p0, Lorg/eclipse/jgit/api/RebaseResult;->status:Lorg/eclipse/jgit/api/RebaseResult$Status;

    .line 190
    iput-object p2, p0, Lorg/eclipse/jgit/api/RebaseResult;->currentCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    return-void
.end method

.method static conflicts(Ljava/util/List;)Lorg/eclipse/jgit/api/RebaseResult;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/eclipse/jgit/api/RebaseResult;"
        }
    .end annotation

    .line 228
    new-instance v0, Lorg/eclipse/jgit/api/RebaseResult;

    sget-object v1, Lorg/eclipse/jgit/api/RebaseResult$Status;->CONFLICTS:Lorg/eclipse/jgit/api/RebaseResult$Status;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RebaseResult;-><init>(Lorg/eclipse/jgit/api/RebaseResult$Status;)V

    .line 229
    iput-object p0, v0, Lorg/eclipse/jgit/api/RebaseResult;->conflicts:Ljava/util/List;

    return-object v0
.end method

.method static failed(Ljava/util/Map;)Lorg/eclipse/jgit/api/RebaseResult;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;",
            ">;)",
            "Lorg/eclipse/jgit/api/RebaseResult;"
        }
    .end annotation

    .line 215
    new-instance v0, Lorg/eclipse/jgit/api/RebaseResult;

    sget-object v1, Lorg/eclipse/jgit/api/RebaseResult$Status;->FAILED:Lorg/eclipse/jgit/api/RebaseResult$Status;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RebaseResult;-><init>(Lorg/eclipse/jgit/api/RebaseResult$Status;)V

    .line 216
    iput-object p0, v0, Lorg/eclipse/jgit/api/RebaseResult;->failingPaths:Ljava/util/Map;

    return-object v0
.end method

.method static result(Lorg/eclipse/jgit/api/RebaseResult$Status;Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/api/RebaseResult;
    .registers 3

    .line 203
    new-instance v0, Lorg/eclipse/jgit/api/RebaseResult;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/api/RebaseResult;-><init>(Lorg/eclipse/jgit/api/RebaseResult$Status;Lorg/eclipse/jgit/revwalk/RevCommit;)V

    return-object v0
.end method

.method static uncommittedChanges(Ljava/util/List;)Lorg/eclipse/jgit/api/RebaseResult;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/eclipse/jgit/api/RebaseResult;"
        }
    .end annotation

    .line 242
    new-instance v0, Lorg/eclipse/jgit/api/RebaseResult;

    sget-object v1, Lorg/eclipse/jgit/api/RebaseResult$Status;->UNCOMMITTED_CHANGES:Lorg/eclipse/jgit/api/RebaseResult$Status;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/RebaseResult;-><init>(Lorg/eclipse/jgit/api/RebaseResult$Status;)V

    .line 243
    iput-object p0, v0, Lorg/eclipse/jgit/api/RebaseResult;->uncommittedChanges:Ljava/util/List;

    return-object v0
.end method


# virtual methods
.method public getConflicts()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 289
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseResult;->conflicts:Ljava/util/List;

    return-object v0
.end method

.method public getCurrentCommit()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 2

    .line 266
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseResult;->currentCommit:Lorg/eclipse/jgit/revwalk/RevCommit;

    return-object v0
.end method

.method public getFailingPaths()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;",
            ">;"
        }
    .end annotation

    .line 279
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseResult;->failingPaths:Ljava/util/Map;

    return-object v0
.end method

.method public getStatus()Lorg/eclipse/jgit/api/RebaseResult$Status;
    .registers 2

    .line 253
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseResult;->status:Lorg/eclipse/jgit/api/RebaseResult$Status;

    return-object v0
.end method

.method public getUncommittedChanges()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 300
    iget-object v0, p0, Lorg/eclipse/jgit/api/RebaseResult;->uncommittedChanges:Ljava/util/List;

    return-object v0
.end method

###### Class org.eclipse.jgit.api.RebaseResult.Status (org.eclipse.jgit.api.RebaseResult$Status)
.class public abstract enum Lorg/eclipse/jgit/api/RebaseResult$Status;
.super Ljava/lang/Enum;
.source "RebaseResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/RebaseResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4409
    name = "Status"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/api/RebaseResult$Status;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ABORTED:Lorg/eclipse/jgit/api/RebaseResult$Status;

.field public static final enum CONFLICTS:Lorg/eclipse/jgit/api/RebaseResult$Status;

.field public static final enum EDIT:Lorg/eclipse/jgit/api/RebaseResult$Status;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/api/RebaseResult$Status;

.field public static final enum FAILED:Lorg/eclipse/jgit/api/RebaseResult$Status;

.field public static final enum FAST_FORWARD:Lorg/eclipse/jgit/api/RebaseResult$Status;

.field public static final enum INTERACTIVE_PREPARED:Lorg/eclipse/jgit/api/RebaseResult$Status;

.field public static final enum NOTHING_TO_COMMIT:Lorg/eclipse/jgit/api/RebaseResult$Status;

.field public static final enum OK:Lorg/eclipse/jgit/api/RebaseResult$Status;

.field public static final enum STASH_APPLY_CONFLICTS:Lorg/eclipse/jgit/api/RebaseResult$Status;

.field public static final enum STOPPED:Lorg/eclipse/jgit/api/RebaseResult$Status;

.field public static final enum UNCOMMITTED_CHANGES:Lorg/eclipse/jgit/api/RebaseResult$Status;

.field public static final enum UP_TO_DATE:Lorg/eclipse/jgit/api/RebaseResult$Status;


# direct methods
.method static constructor <clinit>()V
    .registers 16

    .line 26
    new-instance v0, Lorg/eclipse/jgit/api/RebaseResult$Status$1;

    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/api/RebaseResult$Status$1;-><init>(Ljava/lang/String;I)V

    .line 29
    sput-object v0, Lorg/eclipse/jgit/api/RebaseResult$Status;->OK:Lorg/eclipse/jgit/api/RebaseResult$Status;

    .line 35
    new-instance v1, Lorg/eclipse/jgit/api/RebaseResult$Status$2;

    const-string v3, "ABORTED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/api/RebaseResult$Status$2;-><init>(Ljava/lang/String;I)V

    .line 38
    sput-object v1, Lorg/eclipse/jgit/api/RebaseResult$Status;->ABORTED:Lorg/eclipse/jgit/api/RebaseResult$Status;

    .line 44
    new-instance v3, Lorg/eclipse/jgit/api/RebaseResult$Status$3;

    const-string v5, "STOPPED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/api/RebaseResult$Status$3;-><init>(Ljava/lang/String;I)V

    .line 47
    sput-object v3, Lorg/eclipse/jgit/api/RebaseResult$Status;->STOPPED:Lorg/eclipse/jgit/api/RebaseResult$Status;

    .line 53
    new-instance v5, Lorg/eclipse/jgit/api/RebaseResult$Status$4;

    const-string v7, "EDIT"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/api/RebaseResult$Status$4;-><init>(Ljava/lang/String;I)V

    .line 58
    sput-object v5, Lorg/eclipse/jgit/api/RebaseResult$Status;->EDIT:Lorg/eclipse/jgit/api/RebaseResult$Status;

    .line 64
    new-instance v7, Lorg/eclipse/jgit/api/RebaseResult$Status$5;

    const-string v9, "FAILED"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/api/RebaseResult$Status$5;-><init>(Ljava/lang/String;I)V

    .line 67
    sput-object v7, Lorg/eclipse/jgit/api/RebaseResult$Status;->FAILED:Lorg/eclipse/jgit/api/RebaseResult$Status;

    .line 73
    new-instance v9, Lorg/eclipse/jgit/api/RebaseResult$Status$6;

    const-string v11, "UNCOMMITTED_CHANGES"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lorg/eclipse/jgit/api/RebaseResult$Status$6;-><init>(Ljava/lang/String;I)V

    .line 79
    sput-object v9, Lorg/eclipse/jgit/api/RebaseResult$Status;->UNCOMMITTED_CHANGES:Lorg/eclipse/jgit/api/RebaseResult$Status;

    .line 85
    new-instance v11, Lorg/eclipse/jgit/api/RebaseResult$Status$7;

    const-string v13, "CONFLICTS"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lorg/eclipse/jgit/api/RebaseResult$Status$7;-><init>(Ljava/lang/String;I)V

    .line 88
    sput-object v11, Lorg/eclipse/jgit/api/RebaseResult$Status;->CONFLICTS:Lorg/eclipse/jgit/api/RebaseResult$Status;

    .line 94
    new-instance v13, Lorg/eclipse/jgit/api/RebaseResult$Status$8;

    const-string v15, "UP_TO_DATE"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lorg/eclipse/jgit/api/RebaseResult$Status$8;-><init>(Ljava/lang/String;I)V

    .line 97
    sput-object v13, Lorg/eclipse/jgit/api/RebaseResult$Status;->UP_TO_DATE:Lorg/eclipse/jgit/api/RebaseResult$Status;

    .line 103
    new-instance v15, Lorg/eclipse/jgit/api/RebaseResult$Status$9;

    const-string v14, "FAST_FORWARD"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lorg/eclipse/jgit/api/RebaseResult$Status$9;-><init>(Ljava/lang/String;I)V

    .line 106
    sput-object v15, Lorg/eclipse/jgit/api/RebaseResult$Status;->FAST_FORWARD:Lorg/eclipse/jgit/api/RebaseResult$Status;

    .line 113
    new-instance v14, Lorg/eclipse/jgit/api/RebaseResult$Status$10;

    const-string v12, "NOTHING_TO_COMMIT"

    const/16 v10, 0x9

    invoke-direct {v14, v12, v10}, Lorg/eclipse/jgit/api/RebaseResult$Status$10;-><init>(Ljava/lang/String;I)V

    .line 118
    sput-object v14, Lorg/eclipse/jgit/api/RebaseResult$Status;->NOTHING_TO_COMMIT:Lorg/eclipse/jgit/api/RebaseResult$Status;

    .line 125
    new-instance v12, Lorg/eclipse/jgit/api/RebaseResult$Status$11;

    const-string v10, "INTERACTIVE_PREPARED"

    const/16 v8, 0xa

    invoke-direct {v12, v10, v8}, Lorg/eclipse/jgit/api/RebaseResult$Status$11;-><init>(Ljava/lang/String;I)V

    .line 129
    sput-object v12, Lorg/eclipse/jgit/api/RebaseResult$Status;->INTERACTIVE_PREPARED:Lorg/eclipse/jgit/api/RebaseResult$Status;

    .line 136
    new-instance v10, Lorg/eclipse/jgit/api/RebaseResult$Status$12;

    const-string v8, "STASH_APPLY_CONFLICTS"

    const/16 v6, 0xb

    invoke-direct {v10, v8, v6}, Lorg/eclipse/jgit/api/RebaseResult$Status$12;-><init>(Ljava/lang/String;I)V

    .line 141
    sput-object v10, Lorg/eclipse/jgit/api/RebaseResult$Status;->STASH_APPLY_CONFLICTS:Lorg/eclipse/jgit/api/RebaseResult$Status;

    const/16 v8, 0xc

    new-array v8, v8, [Lorg/eclipse/jgit/api/RebaseResult$Status;

    aput-object v0, v8, v2

    aput-object v1, v8, v4

    const/4 v0, 0x2

    aput-object v3, v8, v0

    const/4 v0, 0x3

    aput-object v5, v8, v0

    const/4 v0, 0x4

    aput-object v7, v8, v0

    const/4 v0, 0x5

    aput-object v9, v8, v0

    const/4 v0, 0x6

    aput-object v11, v8, v0

    const/4 v0, 0x7

    aput-object v13, v8, v0

    const/16 v0, 0x8

    aput-object v15, v8, v0

    const/16 v0, 0x9

    aput-object v14, v8, v0

    const/16 v0, 0xa

    aput-object v12, v8, v0

    aput-object v10, v8, v6

    .line 25
    sput-object v8, Lorg/eclipse/jgit/api/RebaseResult$Status;->ENUM$VALUES:[Lorg/eclipse/jgit/api/RebaseResult$Status;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 25
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILorg/eclipse/jgit/api/RebaseResult$Status;)V
    .registers 4

    .line 25
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/api/RebaseResult$Status;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/api/RebaseResult$Status;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/api/RebaseResult$Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/api/RebaseResult$Status;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/api/RebaseResult$Status;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/api/RebaseResult$Status;->ENUM$VALUES:[Lorg/eclipse/jgit/api/RebaseResult$Status;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/api/RebaseResult$Status;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public abstract isSuccessful()Z
.end method

###### Class org.eclipse.jgit.api.RebaseResult.Status.AnonymousClass1 (org.eclipse.jgit.api.RebaseResult$Status$1)
.class enum Lorg/eclipse/jgit/api/RebaseResult$Status$1;
.super Lorg/eclipse/jgit/api/RebaseResult$Status;
.source "RebaseResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/RebaseResult$Status;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 29
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/RebaseResult$Status;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/RebaseResult$Status;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class org.eclipse.jgit.api.RebaseResult.Status.AnonymousClass10 (org.eclipse.jgit.api.RebaseResult$Status$10)
.class enum Lorg/eclipse/jgit/api/RebaseResult$Status$10;
.super Lorg/eclipse/jgit/api/RebaseResult$Status;
.source "RebaseResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/RebaseResult$Status;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 118
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/RebaseResult$Status;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/RebaseResult$Status;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.api.RebaseResult.Status.AnonymousClass11 (org.eclipse.jgit.api.RebaseResult$Status$11)
.class enum Lorg/eclipse/jgit/api/RebaseResult$Status$11;
.super Lorg/eclipse/jgit/api/RebaseResult$Status;
.source "RebaseResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/RebaseResult$Status;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 129
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/RebaseResult$Status;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/RebaseResult$Status;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.api.RebaseResult.Status.AnonymousClass12 (org.eclipse.jgit.api.RebaseResult$Status$12)
.class enum Lorg/eclipse/jgit/api/RebaseResult$Status$12;
.super Lorg/eclipse/jgit/api/RebaseResult$Status;
.source "RebaseResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/RebaseResult$Status;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 141
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/RebaseResult$Status;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/RebaseResult$Status;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class org.eclipse.jgit.api.RebaseResult.Status.AnonymousClass2 (org.eclipse.jgit.api.RebaseResult$Status$2)
.class enum Lorg/eclipse/jgit/api/RebaseResult$Status$2;
.super Lorg/eclipse/jgit/api/RebaseResult$Status;
.source "RebaseResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/RebaseResult$Status;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 38
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/RebaseResult$Status;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/RebaseResult$Status;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.api.RebaseResult.Status.AnonymousClass3 (org.eclipse.jgit.api.RebaseResult$Status$3)
.class enum Lorg/eclipse/jgit/api/RebaseResult$Status$3;
.super Lorg/eclipse/jgit/api/RebaseResult$Status;
.source "RebaseResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/RebaseResult$Status;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 47
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/RebaseResult$Status;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/RebaseResult$Status;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.api.RebaseResult.Status.AnonymousClass4 (org.eclipse.jgit.api.RebaseResult$Status$4)
.class enum Lorg/eclipse/jgit/api/RebaseResult$Status$4;
.super Lorg/eclipse/jgit/api/RebaseResult$Status;
.source "RebaseResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/RebaseResult$Status;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 58
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/RebaseResult$Status;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/RebaseResult$Status;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.api.RebaseResult.Status.AnonymousClass5 (org.eclipse.jgit.api.RebaseResult$Status$5)
.class enum Lorg/eclipse/jgit/api/RebaseResult$Status$5;
.super Lorg/eclipse/jgit/api/RebaseResult$Status;
.source "RebaseResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/RebaseResult$Status;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 67
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/RebaseResult$Status;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/RebaseResult$Status;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.api.RebaseResult.Status.AnonymousClass6 (org.eclipse.jgit.api.RebaseResult$Status$6)
.class enum Lorg/eclipse/jgit/api/RebaseResult$Status$6;
.super Lorg/eclipse/jgit/api/RebaseResult$Status;
.source "RebaseResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/RebaseResult$Status;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 79
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/RebaseResult$Status;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/RebaseResult$Status;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.api.RebaseResult.Status.AnonymousClass7 (org.eclipse.jgit.api.RebaseResult$Status$7)
.class enum Lorg/eclipse/jgit/api/RebaseResult$Status$7;
.super Lorg/eclipse/jgit/api/RebaseResult$Status;
.source "RebaseResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/RebaseResult$Status;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 88
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/RebaseResult$Status;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/RebaseResult$Status;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.api.RebaseResult.Status.AnonymousClass8 (org.eclipse.jgit.api.RebaseResult$Status$8)
.class enum Lorg/eclipse/jgit/api/RebaseResult$Status$8;
.super Lorg/eclipse/jgit/api/RebaseResult$Status;
.source "RebaseResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/RebaseResult$Status;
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
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/RebaseResult$Status;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/RebaseResult$Status;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class org.eclipse.jgit.api.RebaseResult.Status.AnonymousClass9 (org.eclipse.jgit.api.RebaseResult$Status$9)
.class enum Lorg/eclipse/jgit/api/RebaseResult$Status$9;
.super Lorg/eclipse/jgit/api/RebaseResult$Status;
.source "RebaseResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/RebaseResult$Status;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 106
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/RebaseResult$Status;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/RebaseResult$Status;)V

    return-void
.end method


# virtual methods
.method public isSuccessful()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
