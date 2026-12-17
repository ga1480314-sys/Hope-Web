###### Class cn.leancloud.callback.LCCallback (cn.leancloud.callback.LCCallback)
.class public abstract Lcn/leancloud/callback/LCCallback;
.super Ljava/lang/Object;
.source "LCCallback.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static volatile mainThreadChecker:Lcn/leancloud/internal/ThreadModel$MainThreadChecker; = null

.field private static volatile needCheckMainThread:Z = false

.field private static volatile threadShuttle:Lcn/leancloud/internal/ThreadModel$ThreadShuttle;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setMainThreadChecker(Lcn/leancloud/internal/ThreadModel$MainThreadChecker;Lcn/leancloud/internal/ThreadModel$ThreadShuttle;)V
    .registers 3

    if-nez p0, :cond_b

    const/4 p0, 0x0

    .line 13
    sput-boolean p0, Lcn/leancloud/callback/LCCallback;->needCheckMainThread:Z

    const/4 p0, 0x0

    .line 14
    sput-object p0, Lcn/leancloud/callback/LCCallback;->mainThreadChecker:Lcn/leancloud/internal/ThreadModel$MainThreadChecker;

    .line 15
    sput-object p0, Lcn/leancloud/callback/LCCallback;->threadShuttle:Lcn/leancloud/internal/ThreadModel$ThreadShuttle;

    goto :goto_12

    :cond_b
    const/4 v0, 0x1

    .line 17
    sput-boolean v0, Lcn/leancloud/callback/LCCallback;->needCheckMainThread:Z

    .line 18
    sput-object p0, Lcn/leancloud/callback/LCCallback;->mainThreadChecker:Lcn/leancloud/internal/ThreadModel$MainThreadChecker;

    .line 19
    sput-object p1, Lcn/leancloud/callback/LCCallback;->threadShuttle:Lcn/leancloud/internal/ThreadModel$ThreadShuttle;

    :goto_12
    return-void
.end method


# virtual methods
.method public internalDone(Lcn/leancloud/LCException;)V
    .registers 3

    const/4 v0, 0x0

    .line 37
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/callback/LCCallback;->internalDone(Ljava/lang/Object;Lcn/leancloud/LCException;)V

    return-void
.end method

.method public internalDone(Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcn/leancloud/LCException;",
            ")V"
        }
    .end annotation

    .line 24
    sget-boolean v0, Lcn/leancloud/callback/LCCallback;->needCheckMainThread:Z

    if-eqz v0, :cond_17

    sget-object v0, Lcn/leancloud/callback/LCCallback;->mainThreadChecker:Lcn/leancloud/internal/ThreadModel$MainThreadChecker;

    invoke-interface {v0}, Lcn/leancloud/internal/ThreadModel$MainThreadChecker;->isMainThread()Z

    move-result v0

    if-nez v0, :cond_17

    .line 25
    sget-object v0, Lcn/leancloud/callback/LCCallback;->threadShuttle:Lcn/leancloud/internal/ThreadModel$ThreadShuttle;

    new-instance v1, Lcn/leancloud/callback/LCCallback$1;

    invoke-direct {v1, p0, p1, p2}, Lcn/leancloud/callback/LCCallback$1;-><init>(Lcn/leancloud/callback/LCCallback;Ljava/lang/Object;Lcn/leancloud/LCException;)V

    invoke-interface {v0, v1}, Lcn/leancloud/internal/ThreadModel$ThreadShuttle;->launch(Ljava/lang/Runnable;)V

    goto :goto_1a

    .line 32
    :cond_17
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/callback/LCCallback;->internalDone0(Ljava/lang/Object;Lcn/leancloud/LCException;)V

    :goto_1a
    return-void
.end method

.method protected abstract internalDone0(Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcn/leancloud/LCException;",
            ")V"
        }
    .end annotation
.end method

###### Class cn.leancloud.callback.LCCallback.AnonymousClass1 (cn.leancloud.callback.LCCallback$1)
.class Lcn/leancloud/callback/LCCallback$1;
.super Ljava/lang/Object;
.source "LCCallback.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/callback/LCCallback;->internalDone(Ljava/lang/Object;Lcn/leancloud/LCException;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/callback/LCCallback;

.field final synthetic val$LCException:Lcn/leancloud/LCException;

.field final synthetic val$t:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcn/leancloud/callback/LCCallback;Ljava/lang/Object;Lcn/leancloud/LCException;)V
    .registers 4

    .line 25
    iput-object p1, p0, Lcn/leancloud/callback/LCCallback$1;->this$0:Lcn/leancloud/callback/LCCallback;

    iput-object p2, p0, Lcn/leancloud/callback/LCCallback$1;->val$t:Ljava/lang/Object;

    iput-object p3, p0, Lcn/leancloud/callback/LCCallback$1;->val$LCException:Lcn/leancloud/LCException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 28
    iget-object v0, p0, Lcn/leancloud/callback/LCCallback$1;->this$0:Lcn/leancloud/callback/LCCallback;

    iget-object v1, p0, Lcn/leancloud/callback/LCCallback$1;->val$t:Ljava/lang/Object;

    iget-object v2, p0, Lcn/leancloud/callback/LCCallback$1;->val$LCException:Lcn/leancloud/LCException;

    invoke-virtual {v0, v1, v2}, Lcn/leancloud/callback/LCCallback;->internalDone0(Ljava/lang/Object;Lcn/leancloud/LCException;)V

    return-void
.end method
