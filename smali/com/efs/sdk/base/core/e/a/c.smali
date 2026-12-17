###### Class com.efs.sdk.base.core.e.a.c (com.efs.sdk.base.core.e.a.c)
.class public final Lcom/efs/sdk/base/core/e/a/c;
.super Lcom/efs/sdk/base/core/e/a/a;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Lcom/efs/sdk/base/core/e/a/a;-><init>()V

    return-void
.end method

.method private static c(Lcom/efs/sdk/base/core/d/b;)Z
    .registers 3

    .line 53
    invoke-virtual {p0}, Lcom/efs/sdk/base/core/d/b;->b()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1c

    .line 2140
    iget-object v0, p0, Lcom/efs/sdk/base/core/d/b;->a:Lcom/efs/sdk/base/core/d/a;

    iget-byte v0, v0, Lcom/efs/sdk/base/core/d/a;->b:B

    if-ne v1, v0, :cond_13

    .line 2215
    iget-object v0, p0, Lcom/efs/sdk/base/core/d/b;->b:Lcom/efs/sdk/base/core/d/c;

    iget-boolean v0, v0, Lcom/efs/sdk/base/core/d/c;->a:Z

    if-eqz v0, :cond_1c

    .line 3148
    :cond_13
    iget-object p0, p0, Lcom/efs/sdk/base/core/d/b;->a:Lcom/efs/sdk/base/core/d/a;

    iget p0, p0, Lcom/efs/sdk/base/core/d/a;->c:I

    if-ne v1, p0, :cond_1a

    goto :goto_1c

    :cond_1a
    const/4 p0, 0x0

    return p0

    :cond_1c
    :goto_1c
    return v1
.end method


# virtual methods
.method public final a(Lcom/efs/sdk/base/core/d/b;)V
    .registers 4

    .line 25
    invoke-static {p1}, Lcom/efs/sdk/base/core/e/a/c;->c(Lcom/efs/sdk/base/core/d/b;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 26
    invoke-virtual {p0, p1}, Lcom/efs/sdk/base/core/e/a/c;->b(Lcom/efs/sdk/base/core/d/b;)V

    return-void

    .line 1174
    :cond_a
    iget-object v0, p1, Lcom/efs/sdk/base/core/d/b;->c:[B

    .line 31
    invoke-static {v0}, Lcom/efs/sdk/base/core/util/c;->a([B)[B

    move-result-object v0

    if-nez v0, :cond_1d

    const-string v0, "efs.base"

    const-string v1, "gzip error"

    .line 35
    invoke-static {v0, v1}, Lcom/efs/sdk/base/core/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    invoke-virtual {p0, p1}, Lcom/efs/sdk/base/core/e/a/c;->b(Lcom/efs/sdk/base/core/d/b;)V

    return-void

    .line 41
    :cond_1d
    invoke-virtual {p1, v0}, Lcom/efs/sdk/base/core/d/b;->a([B)V

    const-string v0, "gzip"

    .line 43
    invoke-virtual {p1, v0}, Lcom/efs/sdk/base/core/d/b;->a(Ljava/lang/String;)V

    .line 44
    invoke-virtual {p0, p1}, Lcom/efs/sdk/base/core/e/a/c;->b(Lcom/efs/sdk/base/core/d/b;)V

    return-void
.end method
