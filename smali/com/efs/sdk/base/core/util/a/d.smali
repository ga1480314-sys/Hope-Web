###### Class com.efs.sdk.base.core.util.a.d (com.efs.sdk.base.core.util.a.d)
.class public final Lcom/efs/sdk/base/core/util/a/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Lcom/efs/sdk/base/core/util/a/b;

.field private b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/efs/sdk/base/core/util/concurrent/b<",
            "Lcom/efs/sdk/base/http/HttpResponse;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Lcom/efs/sdk/base/core/util/a/b;

    invoke-direct {v0}, Lcom/efs/sdk/base/core/util/a/b;-><init>()V

    iput-object v0, p0, Lcom/efs/sdk/base/core/util/a/d;->a:Lcom/efs/sdk/base/core/util/a/b;

    .line 32
    iput-object p1, v0, Lcom/efs/sdk/base/core/util/a/b;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Lcom/efs/sdk/base/core/util/a/c;
    .registers 4

    .line 86
    new-instance v0, Lcom/efs/sdk/base/core/util/a/c;

    iget-object v1, p0, Lcom/efs/sdk/base/core/util/a/d;->a:Lcom/efs/sdk/base/core/util/a/b;

    invoke-direct {v0, v1}, Lcom/efs/sdk/base/core/util/a/c;-><init>(Lcom/efs/sdk/base/core/util/a/b;)V

    .line 88
    iget-object v1, p0, Lcom/efs/sdk/base/core/util/a/d;->b:Ljava/util/List;

    if-eqz v1, :cond_16

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_16

    .line 89
    iget-object v1, p0, Lcom/efs/sdk/base/core/util/a/d;->b:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/efs/sdk/base/core/util/a/c;->a(Ljava/util/List;)V

    .line 92
    :cond_16
    invoke-static {}, Lcom/efs/sdk/base/http/HttpEnv;->getInstance()Lcom/efs/sdk/base/http/HttpEnv;

    move-result-object v1

    invoke-virtual {v1}, Lcom/efs/sdk/base/http/HttpEnv;->getHttpListenerList()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_29

    .line 93
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_29

    .line 94
    invoke-virtual {v0, v1}, Lcom/efs/sdk/base/core/util/a/c;->a(Ljava/util/List;)V

    :cond_29
    return-object v0
.end method

.method public final a(Lcom/efs/sdk/base/http/AbsHttpListener;)Lcom/efs/sdk/base/core/util/a/d;
    .registers 4

    .line 73
    iget-object v0, p0, Lcom/efs/sdk/base/core/util/a/d;->b:Ljava/util/List;

    if-nez v0, :cond_c

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/efs/sdk/base/core/util/a/d;->b:Ljava/util/List;

    .line 76
    :cond_c
    iget-object v0, p0, Lcom/efs/sdk/base/core/util/a/d;->b:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)Lcom/efs/sdk/base/core/util/a/d;
    .registers 6

    .line 49
    iget-object v0, p0, Lcom/efs/sdk/base/core/util/a/d;->a:Lcom/efs/sdk/base/core/util/a/b;

    iget-object v0, v0, Lcom/efs/sdk/base/core/util/a/b;->f:Ljava/util/Map;

    if-nez v0, :cond_10

    .line 50
    iget-object v0, p0, Lcom/efs/sdk/base/core/util/a/d;->a:Lcom/efs/sdk/base/core/util/a/b;

    new-instance v1, Ljava/util/HashMap;

    const/4 v2, 0x5

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    iput-object v1, v0, Lcom/efs/sdk/base/core/util/a/b;->f:Ljava/util/Map;

    .line 52
    :cond_10
    iget-object v0, p0, Lcom/efs/sdk/base/core/util/a/d;->a:Lcom/efs/sdk/base/core/util/a/b;

    iget-object v0, v0, Lcom/efs/sdk/base/core/util/a/b;->f:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public final a(Ljava/util/Map;)Lcom/efs/sdk/base/core/util/a/d;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/efs/sdk/base/core/util/a/d;"
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lcom/efs/sdk/base/core/util/a/d;->a:Lcom/efs/sdk/base/core/util/a/b;

    iput-object p1, v0, Lcom/efs/sdk/base/core/util/a/b;->b:Ljava/util/Map;

    return-object p0
.end method
