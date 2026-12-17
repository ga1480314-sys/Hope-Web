###### Class cn.leancloud.LCRanking (cn.leancloud.LCRanking)
.class public Lcn/leancloud/LCRanking;
.super Ljava/lang/Object;
.source "LCRanking.java"


# instance fields
.field private entityId:Ljava/lang/String;

.field private object:Lcn/leancloud/LCObject;

.field private rank:I

.field private statisticValue:D

.field private statistics:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatistic;",
            ">;"
        }
    .end annotation
.end field

.field private user:Lcn/leancloud/LCUser;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getEntityId()Ljava/lang/String;
    .registers 2

    .line 46
    iget-object v0, p0, Lcn/leancloud/LCRanking;->entityId:Ljava/lang/String;

    return-object v0
.end method

.method public getObject()Lcn/leancloud/LCObject;
    .registers 2

    .line 38
    iget-object v0, p0, Lcn/leancloud/LCRanking;->object:Lcn/leancloud/LCObject;

    return-object v0
.end method

.method public getRank()I
    .registers 2

    .line 14
    iget v0, p0, Lcn/leancloud/LCRanking;->rank:I

    return v0
.end method

.method public getStatisticValue()D
    .registers 3

    .line 30
    iget-wide v0, p0, Lcn/leancloud/LCRanking;->statisticValue:D

    return-wide v0
.end method

.method public getStatistics()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatistic;",
            ">;"
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lcn/leancloud/LCRanking;->statistics:Ljava/util/List;

    return-object v0
.end method

.method public getUser()Lcn/leancloud/LCUser;
    .registers 2

    .line 22
    iget-object v0, p0, Lcn/leancloud/LCRanking;->user:Lcn/leancloud/LCUser;

    return-object v0
.end method

.method public setEntityId(Ljava/lang/String;)V
    .registers 2

    .line 50
    iput-object p1, p0, Lcn/leancloud/LCRanking;->entityId:Ljava/lang/String;

    return-void
.end method

.method public setObject(Lcn/leancloud/LCObject;)V
    .registers 2

    .line 42
    iput-object p1, p0, Lcn/leancloud/LCRanking;->object:Lcn/leancloud/LCObject;

    return-void
.end method

.method public setRank(I)V
    .registers 2

    .line 18
    iput p1, p0, Lcn/leancloud/LCRanking;->rank:I

    return-void
.end method

.method public setStatisticValue(D)V
    .registers 3

    .line 34
    iput-wide p1, p0, Lcn/leancloud/LCRanking;->statisticValue:D

    return-void
.end method

.method public setStatistics(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatistic;",
            ">;)V"
        }
    .end annotation

    .line 58
    iput-object p1, p0, Lcn/leancloud/LCRanking;->statistics:Ljava/util/List;

    return-void
.end method

.method public setUser(Lcn/leancloud/LCUser;)V
    .registers 2

    .line 26
    iput-object p1, p0, Lcn/leancloud/LCRanking;->user:Lcn/leancloud/LCUser;

    return-void
.end method
