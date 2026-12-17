###### Class com.efs.sdk.base.core.e.a.a (com.efs.sdk.base.core.e.a.a)
.class public abstract Lcom/efs/sdk/base/core/e/a/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Lcom/efs/sdk/base/core/e/a/a;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a(Lcom/efs/sdk/base/core/d/b;)V
.end method

.method final b(Lcom/efs/sdk/base/core/d/b;)V
    .registers 3

    .line 33
    iget-object v0, p0, Lcom/efs/sdk/base/core/e/a/a;->a:Lcom/efs/sdk/base/core/e/a/a;

    if-eqz v0, :cond_7

    .line 34
    invoke-virtual {v0, p1}, Lcom/efs/sdk/base/core/e/a/a;->a(Lcom/efs/sdk/base/core/d/b;)V

    :cond_7
    return-void
.end method
