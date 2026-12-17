###### Class cn.leancloud.query.LCQueryResult (cn.leancloud.query.LCQueryResult)
.class public Lcn/leancloud/query/LCQueryResult;
.super Ljava/lang/Object;
.source "LCQueryResult.java"


# instance fields
.field private className:Ljava/lang/String;

.field private count:I

.field private results:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lcn/leancloud/query/LCQueryResult;->results:Ljava/util/List;

    const/4 v0, 0x0

    .line 11
    iput v0, p0, Lcn/leancloud/query/LCQueryResult;->count:I

    const-string v0, ""

    .line 13
    iput-object v0, p0, Lcn/leancloud/query/LCQueryResult;->className:Ljava/lang/String;

    return-void
.end method

.method public static fromJSONString(Ljava/lang/String;)Lcn/leancloud/query/LCQueryResult;
    .registers 2

    .line 48
    const-class v0, Lcn/leancloud/query/LCQueryResult;

    invoke-static {p0, v0}, Lcn/leancloud/json/JSON;->parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcn/leancloud/query/LCQueryResult;

    return-object p0
.end method


# virtual methods
.method public getClassName()Ljava/lang/String;
    .registers 2

    .line 32
    iget-object v0, p0, Lcn/leancloud/query/LCQueryResult;->className:Ljava/lang/String;

    return-object v0
.end method

.method public getCount()I
    .registers 2

    .line 24
    iget v0, p0, Lcn/leancloud/query/LCQueryResult;->count:I

    return v0
.end method

.method public getResults()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 16
    iget-object v0, p0, Lcn/leancloud/query/LCQueryResult;->results:Ljava/util/List;

    return-object v0
.end method

.method public setClassName(Ljava/lang/String;)V
    .registers 2

    .line 36
    iput-object p1, p0, Lcn/leancloud/query/LCQueryResult;->className:Ljava/lang/String;

    return-void
.end method

.method public setCount(I)V
    .registers 2

    .line 28
    iput p1, p0, Lcn/leancloud/query/LCQueryResult;->count:I

    return-void
.end method

.method public setResults(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/leancloud/LCObject;",
            ">;)V"
        }
    .end annotation

    .line 20
    iput-object p1, p0, Lcn/leancloud/query/LCQueryResult;->results:Ljava/util/List;

    return-void
.end method

.method public toJSONString()Ljava/lang/String;
    .registers 2

    .line 44
    invoke-static {p0}, Lcn/leancloud/json/JSON;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "{\"count\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcn/leancloud/query/LCQueryResult;->count:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", \"results\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/query/LCQueryResult;->results:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
