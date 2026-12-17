###### Class com.efs.sdk.base.core.e.c (com.efs.sdk.base.core.e.c)
.class public final Lcom/efs/sdk/base/core/e/c;
.super Lcom/efs/sdk/base/core/e/a;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Lcom/efs/sdk/base/core/e/a;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Lcom/efs/sdk/base/core/e/a/a;
    .registers 5

    .line 23
    new-instance v0, Lcom/efs/sdk/base/core/e/a/f;

    invoke-direct {v0}, Lcom/efs/sdk/base/core/e/a/f;-><init>()V

    .line 26
    new-instance v1, Lcom/efs/sdk/base/core/e/a/c;

    invoke-direct {v1}, Lcom/efs/sdk/base/core/e/a/c;-><init>()V

    .line 29
    new-instance v2, Lcom/efs/sdk/base/core/e/a/d;

    invoke-direct {v2}, Lcom/efs/sdk/base/core/e/a/d;-><init>()V

    .line 32
    new-instance v2, Lcom/efs/sdk/base/core/e/a/b;

    invoke-direct {v2}, Lcom/efs/sdk/base/core/e/a/b;-><init>()V

    .line 35
    new-instance v3, Lcom/efs/sdk/base/core/e/a/e;

    invoke-direct {v3}, Lcom/efs/sdk/base/core/e/a/e;-><init>()V

    .line 1043
    iput-object v1, v0, Lcom/efs/sdk/base/core/e/a/a;->a:Lcom/efs/sdk/base/core/e/a/a;

    .line 2043
    iput-object v2, v1, Lcom/efs/sdk/base/core/e/a/a;->a:Lcom/efs/sdk/base/core/e/a/a;

    .line 3043
    iput-object v3, v2, Lcom/efs/sdk/base/core/e/a/a;->a:Lcom/efs/sdk/base/core/e/a/a;

    return-object v0
.end method
