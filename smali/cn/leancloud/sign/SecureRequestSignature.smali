###### Class cn.leancloud.sign.SecureRequestSignature (cn.leancloud.sign.SecureRequestSignature)
.class public Lcn/leancloud/sign/SecureRequestSignature;
.super Ljava/lang/Object;
.source "SecureRequestSignature.java"

# interfaces
.implements Lcn/leancloud/core/RequestSignature;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public generateSign()Ljava/lang/String;
    .registers 2

    .line 8
    invoke-static {}, Lcn/leancloud/sign/NativeSignHelper;->generateRequestAuth()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
