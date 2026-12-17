###### Class cn.leancloud.LCStatisticResult (cn.leancloud.LCStatisticResult)
.class public Lcn/leancloud/LCStatisticResult;
.super Ljava/lang/Object;
.source "LCStatisticResult.java"


# instance fields
.field private results:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatistic;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/leancloud/LCStatisticResult;->results:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getResults()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatistic;",
            ">;"
        }
    .end annotation

    .line 14
    iget-object v0, p0, Lcn/leancloud/LCStatisticResult;->results:Ljava/util/List;

    return-object v0
.end method

.method public setResults(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatistic;",
            ">;)V"
        }
    .end annotation

    .line 22
    iput-object p1, p0, Lcn/leancloud/LCStatisticResult;->results:Ljava/util/List;

    return-void
.end method
