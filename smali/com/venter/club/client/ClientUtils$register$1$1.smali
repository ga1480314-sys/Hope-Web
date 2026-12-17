###### Class com.venter.club.client.ClientUtils$register$1$1 (com.venter.club.client.ClientUtils$register$1$1)
.class public final Lcom/venter/club/client/ClientUtils$register$1$1;
.super Ljava/lang/Object;
.source "ClientUtils.kt"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/club/client/ClientUtils;->register(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/Observer<",
        "Ljava/util/List<",
        "+",
        "Lcn/leancloud/LCObject;",
        ">;>;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000)\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0003\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0012\u0012\u000e\u0012\u000c\u0012\u0006\u0012\u0004\u0018\u00010\u0003\u0018\u00010\u00020\u0001J\u0008\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u0008H\u0016J\u0018\u0010\t\u001a\u00020\u00052\u000e\u0010\n\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u0002H\u0016J\u0010\u0010\u000b\u001a\u00020\u00052\u0006\u0010\u000c\u001a\u00020\rH\u0016\u00a8\u0006\u000e"
    }
    d2 = {
        "com/venter/club/client/ClientUtils$register$1$1",
        "Lio/reactivex/Observer;",
        "",
        "Lcn/leancloud/LCObject;",
        "onComplete",
        "",
        "onError",
        "e",
        "",
        "onNext",
        "t",
        "onSubscribe",
        "d",
        "Lio/reactivex/disposables/Disposable;",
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
.method public static synthetic $r8$lambda$78OxwEHVkf2Q6qCfq-fPVJFG9GM(Lcom/venter/club/client/ClientUtils;Ljava/lang/Exception;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/club/client/ClientUtils$register$1$1;->onNext$lambda$2(Lcom/venter/club/client/ClientUtils;Ljava/lang/Exception;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9EupIQQFye2C5joJLhHZnJnIu10(Lcom/venter/club/client/ClientUtils;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/club/client/ClientUtils$register$1$1;->onNext$lambda$1(Lcom/venter/club/client/ClientUtils;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bOlz2hcu_Q2w6k0xfgvsOvvZM2g(Lcom/venter/club/client/ClientUtils;Ljava/lang/Throwable;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/club/client/ClientUtils$register$1$1;->onError$lambda$0(Lcom/venter/club/client/ClientUtils;Ljava/lang/Throwable;)V

    return-void
.end method

.method constructor <init>(Lcom/venter/club/client/ClientUtils;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/venter/club/client/ClientUtils$register$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    iput-object p2, p0, Lcom/venter/club/client/ClientUtils$register$1$1;->$email:Ljava/lang/String;

    iput-object p3, p0, Lcom/venter/club/client/ClientUtils$register$1$1;->$hashPwd:Ljava/lang/String;

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onError$lambda$0(Lcom/venter/club/client/ClientUtils;Ljava/lang/Throwable;)V
    .registers 4

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 140
    invoke-static {p0}, Lcom/venter/club/client/ClientUtils;->access$getWebView$p(Lcom/venter/club/client/ClientUtils;)Landroid/webkit/WebView;

    move-result-object p0

    .line 141
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "whenRegister(`QueryError: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "`)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 140
    invoke-virtual {p0, p1, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private static final onNext$lambda$1(Lcom/venter/club/client/ClientUtils;)V
    .registers 3

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 150
    invoke-static {p0}, Lcom/venter/club/client/ClientUtils;->access$getWebView$p(Lcom/venter/club/client/ClientUtils;)Landroid/webkit/WebView;

    move-result-object p0

    const-string/jumbo v0, "whenRegister(`This Email has been used by another Club ID.`)"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private static final onNext$lambda$2(Lcom/venter/club/client/ClientUtils;Ljava/lang/Exception;)V
    .registers 4

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 209
    invoke-static {p0}, Lcom/venter/club/client/ClientUtils;->access$getWebView$p(Lcom/venter/club/client/ClientUtils;)Landroid/webkit/WebView;

    move-result-object p0

    .line 210
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "whenRegister(`"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "`)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 209
    invoke-virtual {p0, p1, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method


# virtual methods
.method public onComplete()V
    .registers 1

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .registers 5

    const-string v0, "e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 139
    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$register$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    invoke-static {v0}, Lcom/venter/club/client/ClientUtils;->access$getWebView$p(Lcom/venter/club/client/ClientUtils;)Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, p0, Lcom/venter/club/client/ClientUtils$register$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    new-instance v2, Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p1}, Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda0;-><init>(Lcom/venter/club/client/ClientUtils;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public bridge synthetic onNext(Ljava/lang/Object;)V
    .registers 2

    .line 134
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/venter/club/client/ClientUtils$register$1$1;->onNext(Ljava/util/List;)V

    return-void
.end method

.method public onNext(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;)V"
        }
    .end annotation

    const-string/jumbo v0, "t"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 148
    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    if-eqz p1, :cond_21

    .line 149
    iget-object p1, p0, Lcom/venter/club/client/ClientUtils$register$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    invoke-static {p1}, Lcom/venter/club/client/ClientUtils;->access$getWebView$p(Lcom/venter/club/client/ClientUtils;)Landroid/webkit/WebView;

    move-result-object p1

    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$register$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    new-instance v1, Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda1;-><init>(Lcom/venter/club/client/ClientUtils;)V

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    goto :goto_45

    .line 157
    :cond_21
    :try_start_21
    iget-object p1, p0, Lcom/venter/club/client/ClientUtils$register$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    new-instance v0, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2;

    iget-object v1, p0, Lcom/venter/club/client/ClientUtils$register$1$1;->$email:Ljava/lang/String;

    iget-object v2, p0, Lcom/venter/club/client/ClientUtils$register$1$1;->$hashPwd:Ljava/lang/String;

    iget-object v3, p0, Lcom/venter/club/client/ClientUtils$register$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    invoke-direct {v0, v1, v2, v3}, Lcom/venter/club/client/ClientUtils$register$1$1$onNext$2;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/venter/club/client/ClientUtils;)V

    check-cast v0, Lcom/venter/club/client/ClientUtils$TimestampRequestCallback;

    invoke-virtual {p1, v0}, Lcom/venter/club/client/ClientUtils;->requestTimestamp(Lcom/venter/club/client/ClientUtils$TimestampRequestCallback;)V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_33} :catch_34

    goto :goto_45

    :catch_34
    move-exception p1

    .line 208
    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$register$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    invoke-static {v0}, Lcom/venter/club/client/ClientUtils;->access$getWebView$p(Lcom/venter/club/client/ClientUtils;)Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, p0, Lcom/venter/club/client/ClientUtils$register$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    new-instance v2, Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda2;

    invoke-direct {v2, v1, p1}, Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda2;-><init>(Lcom/venter/club/client/ClientUtils;Ljava/lang/Exception;)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    :goto_45
    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .registers 3

    const-string v0, "d"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

###### Class com.venter.club.client.ClientUtils$register$1$1$$ExternalSyntheticLambda0 (com.venter.club.client.ClientUtils$register$1$1$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/club/client/ClientUtils;

.field public final synthetic f$1:Ljava/lang/Throwable;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/club/client/ClientUtils;Ljava/lang/Throwable;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda0;->f$0:Lcom/venter/club/client/ClientUtils;

    iput-object p2, p0, Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda0;->f$0:Lcom/venter/club/client/ClientUtils;

    iget-object v1, p0, Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Throwable;

    invoke-static {v0, v1}, Lcom/venter/club/client/ClientUtils$register$1$1;->$r8$lambda$bOlz2hcu_Q2w6k0xfgvsOvvZM2g(Lcom/venter/club/client/ClientUtils;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.venter.club.client.ClientUtils$register$1$1$$ExternalSyntheticLambda1 (com.venter.club.client.ClientUtils$register$1$1$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda1;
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

    iput-object p1, p0, Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda1;->f$0:Lcom/venter/club/client/ClientUtils;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda1;->f$0:Lcom/venter/club/client/ClientUtils;

    invoke-static {v0}, Lcom/venter/club/client/ClientUtils$register$1$1;->$r8$lambda$9EupIQQFye2C5joJLhHZnJnIu10(Lcom/venter/club/client/ClientUtils;)V

    return-void
.end method

###### Class com.venter.club.client.ClientUtils$register$1$1$$ExternalSyntheticLambda2 (com.venter.club.client.ClientUtils$register$1$1$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/club/client/ClientUtils;

.field public final synthetic f$1:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/club/client/ClientUtils;Ljava/lang/Exception;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda2;->f$0:Lcom/venter/club/client/ClientUtils;

    iput-object p2, p0, Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda2;->f$0:Lcom/venter/club/client/ClientUtils;

    iget-object v1, p0, Lcom/venter/club/client/ClientUtils$register$1$1$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Exception;

    invoke-static {v0, v1}, Lcom/venter/club/client/ClientUtils$register$1$1;->$r8$lambda$78OxwEHVkf2Q6qCfq-fPVJFG9GM(Lcom/venter/club/client/ClientUtils;Ljava/lang/Exception;)V

    return-void
.end method
