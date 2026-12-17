###### Class com.efs.sdk.base.core.d.c (com.efs.sdk.base.core.d.c)
.class public final Lcom/efs/sdk/base/core/d/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Z

.field public b:Z

.field public c:Lcom/efs/sdk/base/http/HttpResponse;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput-boolean v0, p0, Lcom/efs/sdk/base/core/d/c;->a:Z

    const/4 v0, 0x1

    .line 23
    iput-boolean v0, p0, Lcom/efs/sdk/base/core/d/c;->b:Z

    const/4 v0, 0x0

    .line 28
    iput-object v0, p0, Lcom/efs/sdk/base/core/d/c;->c:Lcom/efs/sdk/base/http/HttpResponse;

    return-void
.end method
