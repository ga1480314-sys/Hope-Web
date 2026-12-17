###### Class com.venter.club.client.ClientUtils$login$1$1 (com.venter.club.client.ClientUtils$login$1$1)
.class public final Lcom/venter/club/client/ClientUtils$login$1$1;
.super Ljava/lang/Object;
.source "ClientUtils.kt"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/club/client/ClientUtils;->login(Ljava/lang/String;Ljava/lang/String;)V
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
        "com/venter/club/client/ClientUtils$login$1$1",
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
.method public static synthetic $r8$lambda$-wyVYbpXpuUAEettCwH696br8Q0(Lcom/venter/club/client/ClientUtils;Ljava/lang/Throwable;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/club/client/ClientUtils$login$1$1;->onError$lambda$0(Lcom/venter/club/client/ClientUtils;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Fj23fhP7vxQCxi133hmvQ8JnNrs(Lcom/venter/club/client/ClientUtils;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/club/client/ClientUtils$login$1$1;->onNext$lambda$2(Lcom/venter/club/client/ClientUtils;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NrMB0GWtqOOkZ9pIuS8Ww51UWSs(Lcom/venter/club/client/ClientUtils;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/club/client/ClientUtils$login$1$1;->onNext$lambda$3(Lcom/venter/club/client/ClientUtils;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZwUcFCry-uUdGNkxSEGuTVRTgho(Lcom/venter/club/client/ClientUtils;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/club/client/ClientUtils$login$1$1;->onNext$lambda$1(Lcom/venter/club/client/ClientUtils;)V

    return-void
.end method

.method constructor <init>(Lcom/venter/club/client/ClientUtils;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/venter/club/client/ClientUtils$login$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    iput-object p2, p0, Lcom/venter/club/client/ClientUtils$login$1$1;->$hashPwd:Ljava/lang/String;

    iput-object p3, p0, Lcom/venter/club/client/ClientUtils$login$1$1;->$email:Ljava/lang/String;

    .line 239
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onError$lambda$0(Lcom/venter/club/client/ClientUtils;Ljava/lang/Throwable;)V
    .registers 4

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 245
    invoke-static {p0}, Lcom/venter/club/client/ClientUtils;->access$getWebView$p(Lcom/venter/club/client/ClientUtils;)Landroid/webkit/WebView;

    move-result-object p0

    .line 246
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "whenVerify(`QueryError: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "`)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 245
    invoke-virtual {p0, p1, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private static final onNext$lambda$1(Lcom/venter/club/client/ClientUtils;)V
    .registers 3

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 258
    invoke-static {p0}, Lcom/venter/club/client/ClientUtils;->access$getWebView$p(Lcom/venter/club/client/ClientUtils;)Landroid/webkit/WebView;

    move-result-object p0

    const-string/jumbo v0, "whenVerify(``)"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private static final onNext$lambda$2(Lcom/venter/club/client/ClientUtils;)V
    .registers 3

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 267
    invoke-static {p0}, Lcom/venter/club/client/ClientUtils;->access$getWebView$p(Lcom/venter/club/client/ClientUtils;)Landroid/webkit/WebView;

    move-result-object p0

    const-string/jumbo v0, "whenVerify(`ERR_PWD`)"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private static final onNext$lambda$3(Lcom/venter/club/client/ClientUtils;)V
    .registers 3

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 276
    invoke-static {p0}, Lcom/venter/club/client/ClientUtils;->access$getWebView$p(Lcom/venter/club/client/ClientUtils;)Landroid/webkit/WebView;

    move-result-object p0

    const-string/jumbo v0, "whenVerify(`NO_MEMBER`)"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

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

    .line 244
    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$login$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    invoke-static {v0}, Lcom/venter/club/client/ClientUtils;->access$getWebView$p(Lcom/venter/club/client/ClientUtils;)Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, p0, Lcom/venter/club/client/ClientUtils$login$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    new-instance v2, Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p1}, Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda0;-><init>(Lcom/venter/club/client/ClientUtils;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public bridge synthetic onNext(Ljava/lang/Object;)V
    .registers 2

    .line 239
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/venter/club/client/ClientUtils$login$1$1;->onNext(Ljava/util/List;)V

    return-void
.end method

.method public onNext(Ljava/util/List;)V
    .registers 4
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

    .line 253
    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_5b

    .line 254
    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$login$1$1;->$hashPwd:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Lcn/leancloud/LCObject;

    const-string v1, "pwd_hash"

    invoke-virtual {p1, v1}, Lcn/leancloud/LCObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v1, "null cannot be cast to non-null type kotlin.String"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4a

    .line 256
    iget-object p1, p0, Lcom/venter/club/client/ClientUtils$login$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$login$1$1;->$email:Ljava/lang/String;

    iget-object v1, p0, Lcom/venter/club/client/ClientUtils$login$1$1;->$hashPwd:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/venter/club/client/ClientUtils;->saveLoginConf(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    iget-object p1, p0, Lcom/venter/club/client/ClientUtils$login$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    invoke-static {p1}, Lcom/venter/club/client/ClientUtils;->access$getWebView$p(Lcom/venter/club/client/ClientUtils;)Landroid/webkit/WebView;

    move-result-object p1

    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$login$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    new-instance v1, Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda1;-><init>(Lcom/venter/club/client/ClientUtils;)V

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    goto :goto_6b

    .line 266
    :cond_4a
    iget-object p1, p0, Lcom/venter/club/client/ClientUtils$login$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    invoke-static {p1}, Lcom/venter/club/client/ClientUtils;->access$getWebView$p(Lcom/venter/club/client/ClientUtils;)Landroid/webkit/WebView;

    move-result-object p1

    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$login$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    new-instance v1, Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0}, Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda2;-><init>(Lcom/venter/club/client/ClientUtils;)V

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    goto :goto_6b

    .line 275
    :cond_5b
    iget-object p1, p0, Lcom/venter/club/client/ClientUtils$login$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    invoke-static {p1}, Lcom/venter/club/client/ClientUtils;->access$getWebView$p(Lcom/venter/club/client/ClientUtils;)Landroid/webkit/WebView;

    move-result-object p1

    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$login$1$1;->this$0:Lcom/venter/club/client/ClientUtils;

    new-instance v1, Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda3;

    invoke-direct {v1, v0}, Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda3;-><init>(Lcom/venter/club/client/ClientUtils;)V

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    :goto_6b
    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .registers 3

    const-string v0, "d"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

###### Class com.venter.club.client.ClientUtils$login$1$1$$ExternalSyntheticLambda0 (com.venter.club.client.ClientUtils$login$1$1$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda0;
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

    iput-object p1, p0, Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda0;->f$0:Lcom/venter/club/client/ClientUtils;

    iput-object p2, p0, Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda0;->f$0:Lcom/venter/club/client/ClientUtils;

    iget-object v1, p0, Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Throwable;

    invoke-static {v0, v1}, Lcom/venter/club/client/ClientUtils$login$1$1;->$r8$lambda$-wyVYbpXpuUAEettCwH696br8Q0(Lcom/venter/club/client/ClientUtils;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.venter.club.client.ClientUtils$login$1$1$$ExternalSyntheticLambda1 (com.venter.club.client.ClientUtils$login$1$1$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda1;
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

    iput-object p1, p0, Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda1;->f$0:Lcom/venter/club/client/ClientUtils;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda1;->f$0:Lcom/venter/club/client/ClientUtils;

    invoke-static {v0}, Lcom/venter/club/client/ClientUtils$login$1$1;->$r8$lambda$ZwUcFCry-uUdGNkxSEGuTVRTgho(Lcom/venter/club/client/ClientUtils;)V

    return-void
.end method

###### Class com.venter.club.client.ClientUtils$login$1$1$$ExternalSyntheticLambda2 (com.venter.club.client.ClientUtils$login$1$1$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda2;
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

    iput-object p1, p0, Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda2;->f$0:Lcom/venter/club/client/ClientUtils;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda2;->f$0:Lcom/venter/club/client/ClientUtils;

    invoke-static {v0}, Lcom/venter/club/client/ClientUtils$login$1$1;->$r8$lambda$Fj23fhP7vxQCxi133hmvQ8JnNrs(Lcom/venter/club/client/ClientUtils;)V

    return-void
.end method

###### Class com.venter.club.client.ClientUtils$login$1$1$$ExternalSyntheticLambda3 (com.venter.club.client.ClientUtils$login$1$1$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda3;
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

    iput-object p1, p0, Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda3;->f$0:Lcom/venter/club/client/ClientUtils;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/club/client/ClientUtils$login$1$1$$ExternalSyntheticLambda3;->f$0:Lcom/venter/club/client/ClientUtils;

    invoke-static {v0}, Lcom/venter/club/client/ClientUtils$login$1$1;->$r8$lambda$NrMB0GWtqOOkZ9pIuS8Ww51UWSs(Lcom/venter/club/client/ClientUtils;)V

    return-void
.end method
