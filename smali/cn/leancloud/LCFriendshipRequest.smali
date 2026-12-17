###### Class cn.leancloud.LCFriendshipRequest (cn.leancloud.LCFriendshipRequest)
.class public Lcn/leancloud/LCFriendshipRequest;
.super Lcn/leancloud/LCObject;
.source "LCFriendshipRequest.java"


# annotations
.annotation runtime Lcn/leancloud/annotation/LCClassName;
    value = "_FriendshipRequest"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/LCFriendshipRequest$RequestStatus;
    }
.end annotation


# static fields
.field public static final ATTR_FRIEND:Ljava/lang/String; = "friend"

.field public static final ATTR_STATUS:Ljava/lang/String; = "status"

.field public static final ATTR_USER:Ljava/lang/String; = "user"

.field public static final CLASS_NAME:Ljava/lang/String; = "_FriendshipRequest"

.field public static final INTERNAL_STATUS_ACCEPTED:Ljava/lang/String; = "accepted"

.field public static final INTERNAL_STATUS_DECLINED:Ljava/lang/String; = "declined"

.field public static final STATUS_ACCEPTED:I = 0x2

.field public static final STATUS_ANY:I = 0x7

.field public static final STATUS_DECLINED:I = 0x4

.field public static final STATUS_PENDING:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "_FriendshipRequest"

    .line 28
    invoke-direct {p0, v0}, Lcn/leancloud/LCObject;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcn/leancloud/LCFriendshipRequest;)V
    .registers 2

    .line 32
    invoke-direct {p0, p1}, Lcn/leancloud/LCObject;-><init>(Lcn/leancloud/LCObject;)V

    return-void
.end method


# virtual methods
.method public accept(Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 60
    invoke-static {}, Lcn/leancloud/LCUser;->currentUser()Lcn/leancloud/LCUser;

    move-result-object v0

    if-nez v0, :cond_1a

    .line 62
    sget-object p1, Lcn/leancloud/LCFriendshipRequest;->logger:Lcn/leancloud/LCLogger;

    const-string v0, "current user is null."

    invoke-virtual {p1, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    const/16 p1, 0xce

    const-string v0, "No valid session token, make sure signUp or login has been called."

    .line 63
    invoke-static {p1, v0}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 66
    :cond_1a
    invoke-virtual {v0, p0, p1}, Lcn/leancloud/LCUser;->acceptFriendshipRequest(Lcn/leancloud/LCFriendshipRequest;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public decline()Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 75
    invoke-static {}, Lcn/leancloud/LCUser;->currentUser()Lcn/leancloud/LCUser;

    move-result-object v0

    if-nez v0, :cond_1a

    .line 77
    sget-object v0, Lcn/leancloud/LCFriendshipRequest;->logger:Lcn/leancloud/LCLogger;

    const-string v1, "current user is null."

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    const/16 v0, 0xce

    const-string v1, "No valid session token, make sure signUp or login has been called."

    .line 78
    invoke-static {v0, v1}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0

    .line 81
    :cond_1a
    invoke-virtual {v0, p0}, Lcn/leancloud/LCUser;->declineFriendshipRequest(Lcn/leancloud/LCFriendshipRequest;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public getFriend()Lcn/leancloud/LCUser;
    .registers 2

    const-string v0, "friend"

    .line 40
    invoke-virtual {p0, v0}, Lcn/leancloud/LCFriendshipRequest;->getLCObject(Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCUser;

    return-object v0
.end method

.method public getSourceUser()Lcn/leancloud/LCUser;
    .registers 2

    const-string/jumbo v0, "user"

    .line 44
    invoke-virtual {p0, v0}, Lcn/leancloud/LCFriendshipRequest;->getLCObject(Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCUser;

    return-object v0
.end method

.method public saveInBackground(Lcn/leancloud/LCSaveOption;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCSaveOption;",
            ")",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    const/16 p1, 0x77

    const-string v0, "save operation isn\'t allowed in AVFriendshipRequest class."

    .line 86
    invoke-static {p1, v0}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public setFriend(Lcn/leancloud/LCUser;)V
    .registers 3

    const-string v0, "friend"

    .line 36
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFriendshipRequest;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setSourceUser(Lcn/leancloud/LCUser;)V
    .registers 3

    const-string/jumbo v0, "user"

    .line 48
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFriendshipRequest;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

###### Class cn.leancloud.LCFriendshipRequest.RequestStatus (cn.leancloud.LCFriendshipRequest$RequestStatus)
.class final enum Lcn/leancloud/LCFriendshipRequest$RequestStatus;
.super Ljava/lang/Enum;
.source "LCFriendshipRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/LCFriendshipRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "RequestStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/leancloud/LCFriendshipRequest$RequestStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/leancloud/LCFriendshipRequest$RequestStatus;

.field public static final enum Accepted:Lcn/leancloud/LCFriendshipRequest$RequestStatus;

.field public static final enum Declined:Lcn/leancloud/LCFriendshipRequest$RequestStatus;

.field public static final enum Pending:Lcn/leancloud/LCFriendshipRequest$RequestStatus;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 24
    new-instance v0, Lcn/leancloud/LCFriendshipRequest$RequestStatus;

    const-string v1, "Pending"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/leancloud/LCFriendshipRequest$RequestStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/leancloud/LCFriendshipRequest$RequestStatus;->Pending:Lcn/leancloud/LCFriendshipRequest$RequestStatus;

    new-instance v1, Lcn/leancloud/LCFriendshipRequest$RequestStatus;

    const-string v3, "Accepted"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcn/leancloud/LCFriendshipRequest$RequestStatus;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcn/leancloud/LCFriendshipRequest$RequestStatus;->Accepted:Lcn/leancloud/LCFriendshipRequest$RequestStatus;

    new-instance v3, Lcn/leancloud/LCFriendshipRequest$RequestStatus;

    const-string v5, "Declined"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcn/leancloud/LCFriendshipRequest$RequestStatus;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcn/leancloud/LCFriendshipRequest$RequestStatus;->Declined:Lcn/leancloud/LCFriendshipRequest$RequestStatus;

    const/4 v5, 0x3

    new-array v5, v5, [Lcn/leancloud/LCFriendshipRequest$RequestStatus;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 23
    sput-object v5, Lcn/leancloud/LCFriendshipRequest$RequestStatus;->$VALUES:[Lcn/leancloud/LCFriendshipRequest$RequestStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/leancloud/LCFriendshipRequest$RequestStatus;
    .registers 2

    .line 23
    const-class v0, Lcn/leancloud/LCFriendshipRequest$RequestStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCFriendshipRequest$RequestStatus;

    return-object p0
.end method

.method public static values()[Lcn/leancloud/LCFriendshipRequest$RequestStatus;
    .registers 1

    .line 23
    sget-object v0, Lcn/leancloud/LCFriendshipRequest$RequestStatus;->$VALUES:[Lcn/leancloud/LCFriendshipRequest$RequestStatus;

    invoke-virtual {v0}, [Lcn/leancloud/LCFriendshipRequest$RequestStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/leancloud/LCFriendshipRequest$RequestStatus;

    return-object v0
.end method
