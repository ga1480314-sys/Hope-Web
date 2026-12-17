###### Class org.eclipse.jgit.api.CheckoutResult (org.eclipse.jgit.api.CheckoutResult)
.class public Lorg/eclipse/jgit/api/CheckoutResult;
.super Ljava/lang/Object;
.source "CheckoutResult.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/api/CheckoutResult$Status;
    }
.end annotation


# static fields
.field public static final ERROR_RESULT:Lorg/eclipse/jgit/api/CheckoutResult;

.field public static final NOT_TRIED_RESULT:Lorg/eclipse/jgit/api/CheckoutResult;


# instance fields
.field private final conflictList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final modifiedList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final myStatus:Lorg/eclipse/jgit/api/CheckoutResult$Status;

.field private final removedList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final undeletedList:Ljava/util/List;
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
    .registers 3

    .line 23
    new-instance v0, Lorg/eclipse/jgit/api/CheckoutResult;

    .line 24
    sget-object v1, Lorg/eclipse/jgit/api/CheckoutResult$Status;->ERROR:Lorg/eclipse/jgit/api/CheckoutResult$Status;

    const/4 v2, 0x0

    .line 23
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/api/CheckoutResult;-><init>(Lorg/eclipse/jgit/api/CheckoutResult$Status;Ljava/util/List;)V

    sput-object v0, Lorg/eclipse/jgit/api/CheckoutResult;->ERROR_RESULT:Lorg/eclipse/jgit/api/CheckoutResult;

    .line 29
    new-instance v0, Lorg/eclipse/jgit/api/CheckoutResult;

    .line 30
    sget-object v1, Lorg/eclipse/jgit/api/CheckoutResult$Status;->NOT_TRIED:Lorg/eclipse/jgit/api/CheckoutResult$Status;

    .line 29
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/api/CheckoutResult;-><init>(Lorg/eclipse/jgit/api/CheckoutResult$Status;Ljava/util/List;)V

    sput-object v0, Lorg/eclipse/jgit/api/CheckoutResult;->NOT_TRIED_RESULT:Lorg/eclipse/jgit/api/CheckoutResult;

    return-void
.end method

.method constructor <init>(Ljava/util/List;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 127
    sget-object v0, Lorg/eclipse/jgit/api/CheckoutResult$Status;->OK:Lorg/eclipse/jgit/api/CheckoutResult$Status;

    iput-object v0, p0, Lorg/eclipse/jgit/api/CheckoutResult;->myStatus:Lorg/eclipse/jgit/api/CheckoutResult$Status;

    .line 129
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/CheckoutResult;->conflictList:Ljava/util/List;

    .line 130
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/CheckoutResult;->undeletedList:Ljava/util/List;

    .line 132
    iput-object p1, p0, Lorg/eclipse/jgit/api/CheckoutResult;->modifiedList:Ljava/util/List;

    .line 133
    iput-object p2, p0, Lorg/eclipse/jgit/api/CheckoutResult;->removedList:Ljava/util/List;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/api/CheckoutResult$Status;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/api/CheckoutResult$Status;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 82
    invoke-direct {p0, p1, p2, v0, v0}, Lorg/eclipse/jgit/api/CheckoutResult;-><init>(Lorg/eclipse/jgit/api/CheckoutResult$Status;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/api/CheckoutResult$Status;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/api/CheckoutResult$Status;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 104
    iput-object p1, p0, Lorg/eclipse/jgit/api/CheckoutResult;->myStatus:Lorg/eclipse/jgit/api/CheckoutResult$Status;

    .line 105
    sget-object v0, Lorg/eclipse/jgit/api/CheckoutResult$Status;->CONFLICTS:Lorg/eclipse/jgit/api/CheckoutResult$Status;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_d

    .line 106
    iput-object p2, p0, Lorg/eclipse/jgit/api/CheckoutResult;->conflictList:Ljava/util/List;

    goto :goto_14

    .line 108
    :cond_d
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/api/CheckoutResult;->conflictList:Ljava/util/List;

    .line 109
    :goto_14
    sget-object v0, Lorg/eclipse/jgit/api/CheckoutResult$Status;->NONDELETED:Lorg/eclipse/jgit/api/CheckoutResult$Status;

    if-ne p1, v0, :cond_1b

    .line 110
    iput-object p2, p0, Lorg/eclipse/jgit/api/CheckoutResult;->undeletedList:Ljava/util/List;

    goto :goto_22

    .line 112
    :cond_1b
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lorg/eclipse/jgit/api/CheckoutResult;->undeletedList:Ljava/util/List;

    .line 114
    :goto_22
    iput-object p3, p0, Lorg/eclipse/jgit/api/CheckoutResult;->modifiedList:Ljava/util/List;

    .line 115
    iput-object p4, p0, Lorg/eclipse/jgit/api/CheckoutResult;->removedList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getConflictList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 153
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutResult;->conflictList:Ljava/util/List;

    return-object v0
.end method

.method public getModifiedList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 175
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutResult;->modifiedList:Ljava/util/List;

    return-object v0
.end method

.method public getRemovedList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 186
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutResult;->removedList:Ljava/util/List;

    return-object v0
.end method

.method public getStatus()Lorg/eclipse/jgit/api/CheckoutResult$Status;
    .registers 2

    .line 142
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutResult;->myStatus:Lorg/eclipse/jgit/api/CheckoutResult$Status;

    return-object v0
.end method

.method public getUndeletedList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 164
    iget-object v0, p0, Lorg/eclipse/jgit/api/CheckoutResult;->undeletedList:Ljava/util/List;

    return-object v0
.end method

###### Class org.eclipse.jgit.api.CheckoutResult.Status (org.eclipse.jgit.api.CheckoutResult$Status)
.class public final enum Lorg/eclipse/jgit/api/CheckoutResult$Status;
.super Ljava/lang/Enum;
.source "CheckoutResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/api/CheckoutResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Status"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/api/CheckoutResult$Status;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CONFLICTS:Lorg/eclipse/jgit/api/CheckoutResult$Status;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/api/CheckoutResult$Status;

.field public static final enum ERROR:Lorg/eclipse/jgit/api/CheckoutResult$Status;

.field public static final enum NONDELETED:Lorg/eclipse/jgit/api/CheckoutResult$Status;

.field public static final enum NOT_TRIED:Lorg/eclipse/jgit/api/CheckoutResult$Status;

.field public static final enum OK:Lorg/eclipse/jgit/api/CheckoutResult$Status;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 36
    new-instance v0, Lorg/eclipse/jgit/api/CheckoutResult$Status;

    const-string v1, "NOT_TRIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/api/CheckoutResult$Status;-><init>(Ljava/lang/String;I)V

    .line 39
    sput-object v0, Lorg/eclipse/jgit/api/CheckoutResult$Status;->NOT_TRIED:Lorg/eclipse/jgit/api/CheckoutResult$Status;

    .line 40
    new-instance v1, Lorg/eclipse/jgit/api/CheckoutResult$Status;

    const-string v3, "OK"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/api/CheckoutResult$Status;-><init>(Ljava/lang/String;I)V

    .line 43
    sput-object v1, Lorg/eclipse/jgit/api/CheckoutResult$Status;->OK:Lorg/eclipse/jgit/api/CheckoutResult$Status;

    .line 44
    new-instance v3, Lorg/eclipse/jgit/api/CheckoutResult$Status;

    const-string v5, "CONFLICTS"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/api/CheckoutResult$Status;-><init>(Ljava/lang/String;I)V

    .line 47
    sput-object v3, Lorg/eclipse/jgit/api/CheckoutResult$Status;->CONFLICTS:Lorg/eclipse/jgit/api/CheckoutResult$Status;

    .line 48
    new-instance v5, Lorg/eclipse/jgit/api/CheckoutResult$Status;

    const-string v7, "NONDELETED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/api/CheckoutResult$Status;-><init>(Ljava/lang/String;I)V

    .line 51
    sput-object v5, Lorg/eclipse/jgit/api/CheckoutResult$Status;->NONDELETED:Lorg/eclipse/jgit/api/CheckoutResult$Status;

    .line 52
    new-instance v7, Lorg/eclipse/jgit/api/CheckoutResult$Status;

    const-string v9, "ERROR"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/api/CheckoutResult$Status;-><init>(Ljava/lang/String;I)V

    .line 55
    sput-object v7, Lorg/eclipse/jgit/api/CheckoutResult$Status;->ERROR:Lorg/eclipse/jgit/api/CheckoutResult$Status;

    const/4 v9, 0x5

    new-array v9, v9, [Lorg/eclipse/jgit/api/CheckoutResult$Status;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    .line 35
    sput-object v9, Lorg/eclipse/jgit/api/CheckoutResult$Status;->ENUM$VALUES:[Lorg/eclipse/jgit/api/CheckoutResult$Status;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 35
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/api/CheckoutResult$Status;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/api/CheckoutResult$Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/api/CheckoutResult$Status;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/api/CheckoutResult$Status;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/api/CheckoutResult$Status;->ENUM$VALUES:[Lorg/eclipse/jgit/api/CheckoutResult$Status;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/api/CheckoutResult$Status;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
