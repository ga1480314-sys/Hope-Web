###### Class cn.leancloud.LCLeaderboardResult (cn.leancloud.LCLeaderboardResult)
.class public Lcn/leancloud/LCLeaderboardResult;
.super Ljava/lang/Object;
.source "LCLeaderboardResult.java"


# instance fields
.field private count:I

.field private results:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/leancloud/LCRanking;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    .line 16
    iget v0, p0, Lcn/leancloud/LCLeaderboardResult;->count:I

    return v0
.end method

.method public getResults()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcn/leancloud/LCRanking;",
            ">;"
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lcn/leancloud/LCLeaderboardResult;->results:Ljava/util/List;

    return-object v0
.end method

.method public setCount(I)V
    .registers 2

    .line 24
    iput p1, p0, Lcn/leancloud/LCLeaderboardResult;->count:I

    return-void
.end method

.method public setResults(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/leancloud/LCRanking;",
            ">;)V"
        }
    .end annotation

    .line 40
    iput-object p1, p0, Lcn/leancloud/LCLeaderboardResult;->results:Ljava/util/List;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 45
    invoke-static {p0}, Lcn/leancloud/json/JSON;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
