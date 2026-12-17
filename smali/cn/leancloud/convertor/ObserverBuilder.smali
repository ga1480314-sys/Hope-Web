###### Class cn.leancloud.convertor.ObserverBuilder (cn.leancloud.convertor.ObserverBuilder)
.class public Lcn/leancloud/convertor/ObserverBuilder;
.super Ljava/lang/Object;
.source "ObserverBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/convertor/ObserverBuilder$CollectionObserver;,
        Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static buildCollectionObserver(Lcn/leancloud/callback/FindCallback;)Lcn/leancloud/convertor/ObserverBuilder$CollectionObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Lcn/leancloud/callback/FindCallback<",
            "TT;>;)",
            "Lcn/leancloud/convertor/ObserverBuilder$CollectionObserver<",
            "TT;>;"
        }
    .end annotation

    .line 270
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$CollectionObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$CollectionObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildCollectionObserver(Lcn/leancloud/callback/StatusListCallback;)Lcn/leancloud/convertor/ObserverBuilder$CollectionObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/callback/StatusListCallback;",
            ")",
            "Lcn/leancloud/convertor/ObserverBuilder$CollectionObserver<",
            "Lcn/leancloud/LCStatus;",
            ">;"
        }
    .end annotation

    .line 279
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$CollectionObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$CollectionObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/CloudQueryCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/callback/CloudQueryCallback;",
            ")",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "Lcn/leancloud/query/LCCloudQueryResult;",
            ">;"
        }
    .end annotation

    .line 220
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/CountCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/callback/CountCallback;",
            ")",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 173
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/DeleteCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/callback/DeleteCallback;",
            ")",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 99
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/FollowCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Lcn/leancloud/callback/FollowCallback<",
            "TT;>;)",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "TT;>;"
        }
    .end annotation

    .line 201
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/FollowersAndFolloweesCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/callback/FollowersAndFolloweesCallback;",
            ")",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 155
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/FunctionCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/leancloud/callback/FunctionCallback<",
            "TT;>;)",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "TT;>;"
        }
    .end annotation

    .line 211
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/GetCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Lcn/leancloud/callback/GetCallback<",
            "TT;>;)",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "TT;>;"
        }
    .end annotation

    .line 80
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/GetDataCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/callback/GetDataCallback;",
            ")",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "[B>;"
        }
    .end annotation

    .line 247
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/GetDataStreamCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/callback/GetDataStreamCallback;",
            ")",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 256
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/LogInCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Lcn/leancloud/callback/LogInCallback<",
            "TT;>;)",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "TT;>;"
        }
    .end annotation

    .line 119
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/MobilePhoneVerifyCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/callback/MobilePhoneVerifyCallback;",
            ")",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 191
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/RefreshCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Lcn/leancloud/callback/RefreshCallback<",
            "TT;>;)",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "TT;>;"
        }
    .end annotation

    .line 109
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/RequestEmailVerifyCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/callback/RequestEmailVerifyCallback;",
            ")",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 137
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/RequestMobileCodeCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/callback/RequestMobileCodeCallback;",
            ")",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 146
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/RequestPasswordResetCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/callback/RequestPasswordResetCallback;",
            ")",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 164
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/SaveCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Lcn/leancloud/callback/SaveCallback<",
            "TT;>;)",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "TT;>;"
        }
    .end annotation

    .line 90
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/SendCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/callback/SendCallback;",
            ")",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 238
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/SignUpCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/callback/SignUpCallback;",
            ")",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    .line 128
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/StatusCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/callback/StatusCallback;",
            ")",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "Lcn/leancloud/LCStatus;",
            ">;"
        }
    .end annotation

    .line 229
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

.method public static buildSingleObserver(Lcn/leancloud/callback/UpdatePasswordCallback;)Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/callback/UpdatePasswordCallback;",
            ")",
            "Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 182
    new-instance v0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;

    invoke-direct {v0, p0}, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;-><init>(Lcn/leancloud/callback/LCCallback;)V

    return-object v0
.end method

###### Class cn.leancloud.convertor.ObserverBuilder.CollectionObserver (cn.leancloud.convertor.ObserverBuilder$CollectionObserver)
.class Lcn/leancloud/convertor/ObserverBuilder$CollectionObserver;
.super Ljava/lang/Object;
.source "ObserverBuilder.java"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/convertor/ObserverBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CollectionObserver"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcn/leancloud/LCObject;",
        ">",
        "Ljava/lang/Object;",
        "Lio/reactivex/Observer<",
        "Ljava/util/List<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field private callback:Lcn/leancloud/callback/LCCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcn/leancloud/callback/LCCallback<",
            "Ljava/util/List<",
            "TT;>;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcn/leancloud/callback/LCCallback;)V
    .registers 2

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcn/leancloud/convertor/ObserverBuilder$CollectionObserver;->callback:Lcn/leancloud/callback/LCCallback;

    return-void
.end method


# virtual methods
.method public onComplete()V
    .registers 1

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .registers 3

    .line 60
    new-instance v0, Lcn/leancloud/LCException;

    invoke-direct {v0, p1}, Lcn/leancloud/LCException;-><init>(Ljava/lang/Throwable;)V

    .line 61
    iget-object p1, p0, Lcn/leancloud/convertor/ObserverBuilder$CollectionObserver;->callback:Lcn/leancloud/callback/LCCallback;

    invoke-virtual {p1, v0}, Lcn/leancloud/callback/LCCallback;->internalDone(Lcn/leancloud/LCException;)V

    return-void
.end method

.method public bridge synthetic onNext(Ljava/lang/Object;)V
    .registers 2

    .line 46
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcn/leancloud/convertor/ObserverBuilder$CollectionObserver;->onNext(Ljava/util/List;)V

    return-void
.end method

.method public onNext(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lcn/leancloud/convertor/ObserverBuilder$CollectionObserver;->callback:Lcn/leancloud/callback/LCCallback;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcn/leancloud/callback/LCCallback;->internalDone(Ljava/lang/Object;Lcn/leancloud/LCException;)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .registers 2

    return-void
.end method

###### Class cn.leancloud.convertor.ObserverBuilder.SingleObjectObserver (cn.leancloud.convertor.ObserverBuilder$SingleObjectObserver)
.class Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;
.super Ljava/lang/Object;
.source "ObserverBuilder.java"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/convertor/ObserverBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SingleObjectObserver"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/reactivex/Observer<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private callback:Lcn/leancloud/callback/LCCallback;

.field private nextCalled:Z


# direct methods
.method constructor <init>(Lcn/leancloud/callback/LCCallback;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/callback/LCCallback<",
            "TT;>;)V"
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 21
    iput-boolean v0, p0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;->nextCalled:Z

    .line 23
    iput-object p1, p0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;->callback:Lcn/leancloud/callback/LCCallback;

    return-void
.end method


# virtual methods
.method public onComplete()V
    .registers 3

    .line 32
    iget-boolean v0, p0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;->nextCalled:Z

    if-nez v0, :cond_a

    .line 33
    iget-object v0, p0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;->callback:Lcn/leancloud/callback/LCCallback;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcn/leancloud/callback/LCCallback;->internalDone(Ljava/lang/Object;Lcn/leancloud/LCException;)V

    :cond_a
    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .registers 3

    .line 38
    new-instance v0, Lcn/leancloud/LCException;

    invoke-direct {v0, p1}, Lcn/leancloud/LCException;-><init>(Ljava/lang/Throwable;)V

    .line 39
    iget-object p1, p0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;->callback:Lcn/leancloud/callback/LCCallback;

    invoke-virtual {p1, v0}, Lcn/leancloud/callback/LCCallback;->internalDone(Lcn/leancloud/LCException;)V

    return-void
.end method

.method public onNext(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 27
    iput-boolean v0, p0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;->nextCalled:Z

    .line 28
    iget-object v0, p0, Lcn/leancloud/convertor/ObserverBuilder$SingleObjectObserver;->callback:Lcn/leancloud/callback/LCCallback;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcn/leancloud/callback/LCCallback;->internalDone(Ljava/lang/Object;Lcn/leancloud/LCException;)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .registers 2

    return-void
.end method
