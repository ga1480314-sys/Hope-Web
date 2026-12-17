###### Class com.efs.sdk.base.core.e.b (com.efs.sdk.base.core.e.b)
.class public final Lcom/efs/sdk/base/core/e/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/efs/sdk/base/processor/action/ILogEncryptAction;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final decrypt(Ljava/lang/String;[B)[B
    .registers 4

    .line 38
    :try_start_0
    invoke-static {p2, p1}, Lcom/efs/sdk/base/core/util/b/a;->a([BLjava/lang/String;)[B

    move-result-object p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5

    return-object p1

    :catch_5
    move-exception p1

    const-string p2, "efs.base"

    const-string v0, "aes decrypt error"

    .line 40
    invoke-static {p2, v0, p1}, Lcom/efs/sdk/base/core/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public final encrypt(Ljava/lang/String;[B)[B
    .registers 4

    .line 23
    :try_start_0
    invoke-static {p2, p1}, Lcom/efs/sdk/base/core/util/b/a;->b([BLjava/lang/String;)[B

    move-result-object p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5

    return-object p1

    :catch_5
    move-exception p1

    const-string p2, "efs.base"

    const-string v0, "aes encrypt error"

    .line 25
    invoke-static {p2, v0, p1}, Lcom/efs/sdk/base/core/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public final getDeVal()I
    .registers 2

    const/4 v0, 0x2

    return v0
.end method
