###### Class cn.leancloud.LCFriendship (cn.leancloud.LCFriendship)
.class public Lcn/leancloud/LCFriendship;
.super Lcn/leancloud/LCObject;
.source "LCFriendship.java"


# annotations
.annotation runtime Lcn/leancloud/annotation/LCClassName;
    value = "_Followee"
.end annotation


# static fields
.field public static final ATTR_FOLLOWEE:Ljava/lang/String; = "followee"

.field public static final ATTR_FOLLOWER:Ljava/lang/String; = "follower"

.field public static final ATTR_FRIEND_STATUS:Ljava/lang/String; = "friendStatus"

.field public static final ATTR_USER:Ljava/lang/String; = "user"

.field public static final CLASS_NAME:Ljava/lang/String; = "_Followee"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "_Followee"

    .line 17
    invoke-direct {p0, v0}, Lcn/leancloud/LCObject;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcn/leancloud/LCObject;)V
    .registers 2

    .line 21
    invoke-direct {p0, p1}, Lcn/leancloud/LCObject;-><init>(Lcn/leancloud/LCObject;)V

    const-string p1, "_Followee"

    .line 22
    invoke-virtual {p0, p1}, Lcn/leancloud/LCFriendship;->setClassName(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getFollowee()Lcn/leancloud/LCUser;
    .registers 2

    const-string v0, "followee"

    .line 26
    invoke-virtual {p0, v0}, Lcn/leancloud/LCFriendship;->getLCObject(Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCUser;

    return-object v0
.end method

.method public getFollower()Lcn/leancloud/LCUser;
    .registers 2

    const-string v0, "follower"

    .line 34
    invoke-virtual {p0, v0}, Lcn/leancloud/LCFriendship;->getLCObject(Ljava/lang/String;)Lcn/leancloud/LCObject;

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

    .line 48
    invoke-static {}, Lcn/leancloud/LCUser;->currentUser()Lcn/leancloud/LCUser;

    move-result-object p1

    if-nez p1, :cond_13

    const/16 p1, 0xce

    const-string v0, "No valid session token, make sure signUp or login has been called."

    .line 50
    invoke-static {p1, v0}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 53
    :cond_13
    invoke-virtual {p1, p0}, Lcn/leancloud/LCUser;->updateFriendship(Lcn/leancloud/LCFriendship;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public setFollowee(Lcn/leancloud/LCUser;)V
    .registers 3

    const-string v0, "followee"

    .line 30
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFriendship;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setFollower(Lcn/leancloud/LCUser;)V
    .registers 3

    const-string v0, "follower"

    .line 38
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCFriendship;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
