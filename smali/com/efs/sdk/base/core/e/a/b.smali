###### Class com.efs.sdk.base.core.e.a.b (com.efs.sdk.base.core.e.a.b)
.class public final Lcom/efs/sdk/base/core/e/a/b;
.super Lcom/efs/sdk/base/core/e/a/a;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Lcom/efs/sdk/base/core/e/a/a;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/efs/sdk/base/core/d/b;)V
    .registers 6

    .line 1215
    iget-object v0, p1, Lcom/efs/sdk/base/core/d/b;->b:Lcom/efs/sdk/base/core/d/c;

    iget-boolean v0, v0, Lcom/efs/sdk/base/core/d/c;->a:Z

    if-eqz v0, :cond_a

    .line 20
    invoke-virtual {p0, p1}, Lcom/efs/sdk/base/core/e/a/b;->b(Lcom/efs/sdk/base/core/d/b;)V

    return-void

    .line 2075
    :cond_a
    invoke-static {}, Lcom/efs/sdk/base/core/b/a$b;->a()Lcom/efs/sdk/base/core/b/a;

    move-result-object v0

    .line 2164
    iget-object v1, p1, Lcom/efs/sdk/base/core/d/b;->a:Lcom/efs/sdk/base/core/d/a;

    iget-object v1, v1, Lcom/efs/sdk/base/core/d/a;->a:Ljava/lang/String;

    const-string/jumbo v2, "wa"

    .line 2084
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_50

    invoke-static {}, Lcom/efs/sdk/base/core/b/c;->a()Lcom/efs/sdk/base/core/b/c;

    move-result-object v1

    .line 3072
    iget-boolean v1, v1, Lcom/efs/sdk/base/core/b/c;->a:Z

    if-nez v1, :cond_50

    .line 2086
    iget-boolean p1, v0, Lcom/efs/sdk/base/core/b/a;->a:Z

    if-nez p1, :cond_4c

    .line 4053
    invoke-static {}, Lcom/efs/sdk/base/core/f/f$a;->a()Lcom/efs/sdk/base/core/f/f;

    move-result-object p1

    .line 2087
    invoke-static {}, Lcom/efs/sdk/base/core/config/a/c;->a()Lcom/efs/sdk/base/core/config/a/c;

    move-result-object v1

    .line 4154
    iget-object v1, v1, Lcom/efs/sdk/base/core/config/a/c;->d:Lcom/efs/sdk/base/core/config/a/b;

    .line 5124
    iget v1, v1, Lcom/efs/sdk/base/core/config/a/b;->a:I

    .line 5195
    iget-object v2, p1, Lcom/efs/sdk/base/core/f/f;->b:Lcom/efs/sdk/base/core/controller/ControllerCenter;

    if-nez v2, :cond_41

    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object v2

    invoke-virtual {v2}, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->isEnableWaStat()Z

    move-result v2

    if-eqz v2, :cond_4c

    .line 5196
    :cond_41
    iget-object v2, p1, Lcom/efs/sdk/base/core/f/f;->b:Lcom/efs/sdk/base/core/controller/ControllerCenter;

    const-string v3, "disk_limit"

    invoke-virtual {p1, v3, v1}, Lcom/efs/sdk/base/core/f/f;->a(Ljava/lang/String;I)Lcom/efs/sdk/base/core/f/b;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->send(Lcom/efs/sdk/base/protocol/ILogProtocol;)V

    :cond_4c
    const/4 p1, 0x1

    .line 2089
    iput-boolean p1, v0, Lcom/efs/sdk/base/core/b/a;->a:Z

    return-void

    .line 6148
    :cond_50
    iget-object v1, p1, Lcom/efs/sdk/base/core/d/b;->a:Lcom/efs/sdk/base/core/d/a;

    iget v1, v1, Lcom/efs/sdk/base/core/d/a;->c:I

    if-nez v1, :cond_60

    .line 6174
    iget-object v1, p1, Lcom/efs/sdk/base/core/d/b;->c:[B

    if-eqz v1, :cond_5f

    .line 7174
    iget-object v1, p1, Lcom/efs/sdk/base/core/d/b;->c:[B

    .line 2094
    array-length v1, v1

    if-nez v1, :cond_60

    :cond_5f
    return-void

    .line 2098
    :cond_60
    iget-object v0, v0, Lcom/efs/sdk/base/core/b/a;->c:Lcom/efs/sdk/base/core/b/b;

    .line 8140
    iget-object v1, p1, Lcom/efs/sdk/base/core/d/b;->a:Lcom/efs/sdk/base/core/d/a;

    iget-byte v1, v1, Lcom/efs/sdk/base/core/d/a;->b:B

    .line 2098
    invoke-virtual {v0, v1}, Lcom/efs/sdk/base/core/b/b;->a(B)Lcom/efs/sdk/base/core/b/e;

    move-result-object v0

    if-eqz v0, :cond_6f

    .line 2103
    invoke-interface {v0, p1}, Lcom/efs/sdk/base/core/b/e;->a(Lcom/efs/sdk/base/core/d/b;)V

    :cond_6f
    return-void
.end method
