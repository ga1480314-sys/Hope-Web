###### Class cn.leancloud.internal.ThreadModel (cn.leancloud.internal.ThreadModel)
.class public Lcn/leancloud/internal/ThreadModel;
.super Ljava/lang/Object;
.source "ThreadModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/internal/ThreadModel$ThreadShuttle;,
        Lcn/leancloud/internal/ThreadModel$MainThreadChecker;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class cn.leancloud.internal.ThreadModel.MainThreadChecker (cn.leancloud.internal.ThreadModel$MainThreadChecker)
.class public interface abstract Lcn/leancloud/internal/ThreadModel$MainThreadChecker;
.super Ljava/lang/Object;
.source "ThreadModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/internal/ThreadModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "MainThreadChecker"
.end annotation


# virtual methods
.method public abstract isMainThread()Z
.end method

###### Class cn.leancloud.internal.ThreadModel.ThreadShuttle (cn.leancloud.internal.ThreadModel$ThreadShuttle)
.class public interface abstract Lcn/leancloud/internal/ThreadModel$ThreadShuttle;
.super Ljava/lang/Object;
.source "ThreadModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/internal/ThreadModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ThreadShuttle"
.end annotation


# virtual methods
.method public abstract launch(Ljava/lang/Runnable;)V
.end method
