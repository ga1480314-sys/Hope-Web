###### Class org.eclipse.jgit.api.CherryPickResult (org.eclipse.jgit.api.CherryPickResult)
.class public Lorg/eclipse/jgit/api/CherryPickResult;
.super Ljava/lang/Object;
.source "CherryPickResult.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;
    }
.end annotation


# static fields
.field public static final CONFLICT:Lorg/eclipse/jgit/api/CherryPickResult;


# instance fields
.field private final cherryPickedRefs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field private final failingPaths:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;",
            ">;"
        }
    .end annotation
.end field

.field private final newHead:Lorg/eclipse/jgit/revwalk/RevCommit;

.field private final status:Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 100
    new-instance v0, Lorg/eclipse/jgit/api/CherryPickResult;

    .line 101
    sget-object v1, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;->CONFLICTING:Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    .line 100
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/api/CherryPickResult;-><init>(Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;)V

    sput-object v0, Lorg/eclipse/jgit/api/CherryPickResult;->CONFLICT:Lorg/eclipse/jgit/api/CherryPickResult;

    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/merge/ResolveMerger$MergeFailureReason;",
            ">;)V"
        }
    .end annotation

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    sget-object v0, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;->FAILED:Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    iput-object v0, p0, Lorg/eclipse/jgit/api/CherryPickResult;->status:Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    const/4 v0, 0x0

    .line 84
    iput-object v0, p0, Lorg/eclipse/jgit/api/CherryPickResult;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 85
    iput-object v0, p0, Lorg/eclipse/jgit/api/CherryPickResult;->cherryPickedRefs:Ljava/util/List;

    .line 86
    iput-object p1, p0, Lorg/eclipse/jgit/api/CherryPickResult;->failingPaths:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;)V
    .registers 2

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iput-object p1, p0, Lorg/eclipse/jgit/api/CherryPickResult;->status:Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    const/4 p1, 0x0

    .line 91
    iput-object p1, p0, Lorg/eclipse/jgit/api/CherryPickResult;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 92
    iput-object p1, p0, Lorg/eclipse/jgit/api/CherryPickResult;->cherryPickedRefs:Ljava/util/List;

    .line 93
    iput-object p1, p0, Lorg/eclipse/jgit/api/CherryPickResult;->failingPaths:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/revwalk/RevCommit;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    sget-object v0, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;->OK:Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    iput-object v0, p0, Lorg/eclipse/jgit/api/CherryPickResult;->status:Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    .line 69
    iput-object p1, p0, Lorg/eclipse/jgit/api/CherryPickResult;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 70
    iput-object p2, p0, Lorg/eclipse/jgit/api/CherryPickResult;->cherryPickedRefs:Ljava/util/List;

    const/4 p1, 0x0

    .line 71
    iput-object p1, p0, Lorg/eclipse/jgit/api/CherryPickResult;->failingPaths:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public getCherryPickedRefs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .line 131
    iget-object v0, p0, Lorg/eclipse/jgit/api/CherryPickResult;->cherryPickedRefs:Ljava/util/List;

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

    .line 143
    iget-object v0, p0, Lorg/eclipse/jgit/api/CherryPickResult;->failingPaths:Ljava/util/Map;

    return-object v0
.end method

.method public getNewHead()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 2

    .line 120
    iget-object v0, p0, Lorg/eclipse/jgit/api/CherryPickResult;->newHead:Lorg/eclipse/jgit/revwalk/RevCommit;

    return-object v0
.end method

.method public getStatus()Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;
    .registers 2

    .line 109
    iget-object v0, p0, Lorg/eclipse/jgit/api/CherryPickResult;->status:Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    return-object v0
.end method

###### Class org.eclipse.jgit.api.CherryPickResult.CherryPickStatus (org.eclipse.jgit.api.CherryPickResult$CherryPickStatus)
.class public enum Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;
.super Ljava/lang/Enum;
.source "CherryPickResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/CherryPickResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4009
    name = "CherryPickStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CONFLICTING:Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

.field public static final enum FAILED:Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

.field public static final enum OK:Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 28
    new-instance v0, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus$1;

    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus$1;-><init>(Ljava/lang/String;I)V

    .line 29
    sput-object v0, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;->OK:Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    .line 35
    new-instance v1, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus$2;

    const-string v3, "FAILED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus$2;-><init>(Ljava/lang/String;I)V

    .line 36
    sput-object v1, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;->FAILED:Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    .line 42
    new-instance v3, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus$3;

    const-string v5, "CONFLICTING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus$3;-><init>(Ljava/lang/String;I)V

    .line 43
    sput-object v3, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;->CONFLICTING:Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 27
    sput-object v5, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;->ENUM$VALUES:[Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;)V
    .registers 4

    .line 27
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;->ENUM$VALUES:[Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.api.CherryPickResult.CherryPickStatus.AnonymousClass1 (org.eclipse.jgit.api.CherryPickResult$CherryPickStatus$1)
.class enum Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus$1;
.super Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;
.source "CherryPickResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;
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
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;)V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Ok"

    return-object v0
.end method

###### Class org.eclipse.jgit.api.CherryPickResult.CherryPickStatus.AnonymousClass2 (org.eclipse.jgit.api.CherryPickResult$CherryPickStatus$2)
.class enum Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus$2;
.super Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;
.source "CherryPickResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 36
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;)V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Failed"

    return-object v0
.end method

###### Class org.eclipse.jgit.api.CherryPickResult.CherryPickStatus.AnonymousClass3 (org.eclipse.jgit.api.CherryPickResult$CherryPickStatus$3)
.class enum Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus$3;
.super Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;
.source "CherryPickResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 43
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/api/CherryPickResult$CherryPickStatus;)V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Conflicting"

    return-object v0
.end method
