###### Class cn.leancloud.query.LCCloudQueryResult (cn.leancloud.query.LCCloudQueryResult)
.class public Lcn/leancloud/query/LCCloudQueryResult;
.super Ljava/lang/Object;
.source "LCCloudQueryResult.java"


# instance fields
.field count:I

.field results:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcn/leancloud/query/LCCloudQueryResult;->results:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 28
    iget v0, p0, Lcn/leancloud/query/LCCloudQueryResult;->count:I

    return v0
.end method

.method public getResults()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 20
    iget-object v0, p0, Lcn/leancloud/query/LCCloudQueryResult;->results:Ljava/util/List;

    return-object v0
.end method

.method public setCount(I)V
    .registers 2

    .line 32
    iput p1, p0, Lcn/leancloud/query/LCCloudQueryResult;->count:I

    return-void
.end method

.method public setResults(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;)V"
        }
    .end annotation

    .line 24
    iput-object p1, p0, Lcn/leancloud/query/LCCloudQueryResult;->results:Ljava/util/List;

    return-void
.end method
