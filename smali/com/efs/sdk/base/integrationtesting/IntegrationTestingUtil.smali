###### Class com.efs.sdk.base.integrationtesting.IntegrationTestingUtil (com.efs.sdk.base.integrationtesting.IntegrationTestingUtil)
.class public Lcom/efs/sdk/base/integrationtesting/IntegrationTestingUtil;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static sIsInPeriod:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isIntegrationTestingInPeriod()Z
    .registers 1

    .line 11
    sget-boolean v0, Lcom/efs/sdk/base/integrationtesting/IntegrationTestingUtil;->sIsInPeriod:Z

    return v0
.end method

.method public static setIntegrationTestingInPeriod(Z)V
    .registers 1

    .line 7
    sput-boolean p0, Lcom/efs/sdk/base/integrationtesting/IntegrationTestingUtil;->sIsInPeriod:Z

    return-void
.end method
