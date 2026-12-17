###### Class com.efs.sdk.base.core.d.a (com.efs.sdk.base.core.d.a)
.class public final Lcom/efs/sdk/base/core/d/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Ljava/lang/String;

.field public b:B

.field public c:I

.field public d:Ljava/lang/String;

.field public e:I

.field f:J

.field g:I


# direct methods
.method constructor <init>(Ljava/lang/String;B)V
    .registers 6

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 23
    iput-byte v0, p0, Lcom/efs/sdk/base/core/d/a;->b:B

    const/4 v0, 0x0

    .line 28
    iput v0, p0, Lcom/efs/sdk/base/core/d/a;->c:I

    const-string v0, "none"

    .line 33
    iput-object v0, p0, Lcom/efs/sdk/base/core/d/a;->d:Ljava/lang/String;

    const/4 v0, 0x1

    .line 38
    iput v0, p0, Lcom/efs/sdk/base/core/d/a;->e:I

    const-wide/16 v1, 0x0

    .line 43
    iput-wide v1, p0, Lcom/efs/sdk/base/core/d/a;->f:J

    .line 48
    iput v0, p0, Lcom/efs/sdk/base/core/d/a;->g:I

    .line 51
    iput-object p1, p0, Lcom/efs/sdk/base/core/d/a;->a:Ljava/lang/String;

    if-lez p2, :cond_20

    const/4 p1, 0x3

    if-lt p1, p2, :cond_20

    .line 1065
    iput-byte p2, p0, Lcom/efs/sdk/base/core/d/a;->b:B

    return-void

    .line 1063
    :cond_20
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "log protocol flag invalid : "

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
