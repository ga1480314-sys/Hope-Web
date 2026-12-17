###### Class cn.leancloud.sign.NativeSignHelper (cn.leancloud.sign.NativeSignHelper)
.class public Lcn/leancloud/sign/NativeSignHelper;
.super Ljava/lang/Object;
.source "NativeSignHelper.java"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "leancloud-core"

    .line 9
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native generateRequestAuth()Ljava/lang/String;
.end method

.method public static native initialize(Landroid/content/Context;)V
.end method

.method public static native version()Ljava/lang/String;
.end method
