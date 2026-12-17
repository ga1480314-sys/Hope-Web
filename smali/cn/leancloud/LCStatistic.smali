###### Class cn.leancloud.LCStatistic (cn.leancloud.LCStatistic)
.class public Lcn/leancloud/LCStatistic;
.super Ljava/lang/Object;
.source "LCStatistic.java"


# instance fields
.field private entity:Ljava/lang/String;

.field private object:Lcn/leancloud/LCObject;

.field private statisticName:Ljava/lang/String;

.field private statisticValue:D

.field private user:Lcn/leancloud/LCUser;

.field private version:I


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 4
    iput-object v0, p0, Lcn/leancloud/LCStatistic;->statisticName:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 5
    iput-wide v1, p0, Lcn/leancloud/LCStatistic;->statisticValue:D

    const/4 v1, 0x0

    .line 6
    iput v1, p0, Lcn/leancloud/LCStatistic;->version:I

    .line 7
    iput-object v0, p0, Lcn/leancloud/LCStatistic;->user:Lcn/leancloud/LCUser;

    .line 8
    iput-object v0, p0, Lcn/leancloud/LCStatistic;->object:Lcn/leancloud/LCObject;

    .line 9
    iput-object v0, p0, Lcn/leancloud/LCStatistic;->entity:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getEntity()Ljava/lang/String;
    .registers 2

    .line 103
    iget-object v0, p0, Lcn/leancloud/LCStatistic;->entity:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 24
    invoke-virtual {p0}, Lcn/leancloud/LCStatistic;->getStatisticName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getObject()Lcn/leancloud/LCObject;
    .registers 2

    .line 91
    iget-object v0, p0, Lcn/leancloud/LCStatistic;->object:Lcn/leancloud/LCObject;

    return-object v0
.end method

.method public getStatisticName()Ljava/lang/String;
    .registers 2

    .line 16
    iget-object v0, p0, Lcn/leancloud/LCStatistic;->statisticName:Ljava/lang/String;

    return-object v0
.end method

.method public getStatisticValue()D
    .registers 3

    .line 40
    iget-wide v0, p0, Lcn/leancloud/LCStatistic;->statisticValue:D

    return-wide v0
.end method

.method public getUser()Lcn/leancloud/LCUser;
    .registers 2

    .line 79
    iget-object v0, p0, Lcn/leancloud/LCStatistic;->user:Lcn/leancloud/LCUser;

    return-object v0
.end method

.method public getValue()D
    .registers 3

    .line 47
    invoke-virtual {p0}, Lcn/leancloud/LCStatistic;->getStatisticValue()D

    move-result-wide v0

    return-wide v0
.end method

.method public getVersion()I
    .registers 2

    .line 63
    iget v0, p0, Lcn/leancloud/LCStatistic;->version:I

    return v0
.end method

.method public setEntity(Ljava/lang/String;)V
    .registers 2

    .line 107
    iput-object p1, p0, Lcn/leancloud/LCStatistic;->entity:Ljava/lang/String;

    return-void
.end method

.method public setObject(Lcn/leancloud/LCObject;)V
    .registers 2

    .line 95
    iput-object p1, p0, Lcn/leancloud/LCStatistic;->object:Lcn/leancloud/LCObject;

    return-void
.end method

.method public setStatisticName(Ljava/lang/String;)V
    .registers 2

    .line 32
    iput-object p1, p0, Lcn/leancloud/LCStatistic;->statisticName:Ljava/lang/String;

    return-void
.end method

.method public setStatisticValue(D)V
    .registers 3

    .line 55
    iput-wide p1, p0, Lcn/leancloud/LCStatistic;->statisticValue:D

    return-void
.end method

.method public setUser(Lcn/leancloud/LCUser;)V
    .registers 2

    .line 83
    iput-object p1, p0, Lcn/leancloud/LCStatistic;->user:Lcn/leancloud/LCUser;

    return-void
.end method

.method public setVersion(I)V
    .registers 2

    .line 71
    iput p1, p0, Lcn/leancloud/LCStatistic;->version:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LCStatistic{statisticName=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/leancloud/LCStatistic;->statisticName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', statisticValue="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcn/leancloud/LCStatistic;->statisticValue:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", version="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcn/leancloud/LCStatistic;->version:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", user="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/LCStatistic;->user:Lcn/leancloud/LCUser;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", object="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/LCStatistic;->object:Lcn/leancloud/LCObject;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", entity=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/LCStatistic;->entity:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
