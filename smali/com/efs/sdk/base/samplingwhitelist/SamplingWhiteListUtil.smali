###### Class com.efs.sdk.base.samplingwhitelist.SamplingWhiteListUtil (com.efs.sdk.base.samplingwhitelist.SamplingWhiteListUtil)
.class public Lcom/efs/sdk/base/samplingwhitelist/SamplingWhiteListUtil;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static sHitWL:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isHitWL()Z
    .registers 1

    .line 17
    sget-boolean v0, Lcom/efs/sdk/base/samplingwhitelist/SamplingWhiteListUtil;->sHitWL:Z

    return v0
.end method

.method public static setHitWL(Z)V
    .registers 1

    .line 13
    sput-boolean p0, Lcom/efs/sdk/base/samplingwhitelist/SamplingWhiteListUtil;->sHitWL:Z

    return-void
.end method
