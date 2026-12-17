###### Class com.venter.club.client.ClientUtils$register$1$1$onNext$2 (com.venter.club.client.ClientUtils$register$1$1$onNext$2)
.class public final Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2;
.super Ljava/lang/Object;
.source "ClientUtils.kt"

# interfaces
.implements Lcom/venter/club/client/ClientUtils$TimestampRequestCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/club/client/ClientUtils$register$1$1;->onNext(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0003\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "com/venter/club/client/ClientUtils$register$1$1$onNext$2",
        "Lcom/venter/club/client/ClientUtils$TimestampRequestCallback;",
        "onError",
        "",
        "throwable",
        "",
        "onSuccess",
        "timestamp",
        "",
        "VenterClubClient_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $email:Ljava/lang/String;

.field final synthetic $hashPwd:Ljava/lang/String;

.field final synthetic this$0:Lcom/venter/club/client/ClientUtils;


# direct methods
.method public static synthetic $r8$lambda$PmNLCYdJdArzvfXK1GSy0jHb71E(Lcom/venter/club/client/ClientUtils;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2;->onError$lambda$0(Lcom/venter/club/client/ClientUtils;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/venter/club/client/ClientUtils;)V
    .registers 4

    iput-object p1, p0, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2;->$email:Ljava/lang/String;

    iput-object p2, p0, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2;->$hashPwd:Ljava/lang/String;

    iput-object p3, p0, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2;->this$0:Lcom/venter/club/client/ClientUtils;

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onError$lambda$0(Lcom/venter/club/client/ClientUtils;)V
    .registers 3

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 198
    invoke-static {p0}, Lcom/venter/club/client/ClientUtils;->access$getWebView$p(Lcom/venter/club/client/ClientUtils;)Landroid/webkit/WebView;

    move-result-object p0

    const-string/jumbo v0, "whenRegister(`ERROR_REQUEST_TIMESTAMP`)"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/Throwable;)V
    .registers 4

    const-string/jumbo v0, "throwable"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 197
    iget-object p1, p0, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2;->this$0:Lcom/venter/club/client/ClientUtils;

    invoke-static {p1}, Lcom/venter/club/client/ClientUtils;->access$getWebView$p(Lcom/venter/club/client/ClientUtils;)Landroid/webkit/WebView;

    move-result-object p1

    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2;->this$0:Lcom/venter/club/client/ClientUtils;

    new-instance v1, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2$$ExternalSyntheticLambda0;-><init>(Lcom/venter/club/client/ClientUtils;)V

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onSuccess(J)V
    .registers 6

    .line 160
    new-instance v0, Ljava/util/Date;

    const v1, 0x240c8400

    int-to-long v1, v1

    add-long/2addr p1, v1

    invoke-direct {v0, p1, p2}, Ljava/util/Date;-><init>(J)V

    .line 162
    new-instance p1, Lcn/leancloud/LCObject;

    const-string p2, "ClubUsers"

    invoke-direct {p1, p2}, Lcn/leancloud/LCObject;-><init>(Ljava/lang/String;)V

    const-string p2, "email"

    .line 163
    iget-object v1, p0, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2;->$email:Ljava/lang/String;

    invoke-virtual {p1, p2, v1}, Lcn/leancloud/LCObject;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p2, "expired_time"

    .line 164
    invoke-virtual {p1, p2, v0}, Lcn/leancloud/LCObject;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p2, "pwd_hash"

    .line 165
    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2;->$hashPwd:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Lcn/leancloud/LCObject;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p2, 0x0

    .line 166
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    const-string v0, "canRenew"

    invoke-virtual {p1, v0, p2}, Lcn/leancloud/LCObject;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 168
    invoke-virtual {p1}, Lcn/leancloud/LCObject;->saveInBackground()Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2$onSuccess$1;

    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2;->this$0:Lcom/venter/club/client/ClientUtils;

    iget-object v1, p0, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2;->$email:Ljava/lang/String;

    iget-object v2, p0, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2;->$hashPwd:Ljava/lang/String;

    invoke-direct {p2, v0, v1, v2}, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2$onSuccess$1;-><init>(Lcom/venter/club/client/ClientUtils;Ljava/lang/String;Ljava/lang/String;)V

    check-cast p2, Lio/reactivex/Observer;

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V

    return-void
.end method

###### Class com.venter.club.client.ClientUtils$register$1$1$onNext$2$$ExternalSyntheticLambda0 (com.venter.club.client.ClientUtils$register$1$1$onNext$2$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/club/client/ClientUtils;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/club/client/ClientUtils;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2$$ExternalSyntheticLambda0;->f$0:Lcom/venter/club/client/ClientUtils;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2$$ExternalSyntheticLambda0;->f$0:Lcom/venter/club/client/ClientUtils;

    invoke-static {v0}, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2;->$r8$lambda$PmNLCYdJdArzvfXK1GSy0jHb71E(Lcom/venter/club/client/ClientUtils;)V

    return-void
.end method
