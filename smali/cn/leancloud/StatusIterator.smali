###### Class cn.leancloud.StatusIterator (cn.leancloud.StatusIterator)
.class Lcn/leancloud/StatusIterator;
.super Ljava/lang/Object;
.source "StatusIterator.java"


# instance fields
.field private direction:Lcn/leancloud/LCStatusQuery$PaginationDirection;

.field lastStatus:Lcn/leancloud/LCStatus;

.field private maxId:J

.field private pageSize:I

.field private sinceId:J

.field sourceType:Lcn/leancloud/LCStatusQuery$SourceType;


# direct methods
.method public constructor <init>(Lcn/leancloud/LCStatusQuery$SourceType;)V
    .registers 4

    .line 20
    sget-object v0, Lcn/leancloud/LCStatusQuery$PaginationDirection;->NEW_TO_OLD:Lcn/leancloud/LCStatusQuery$PaginationDirection;

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcn/leancloud/StatusIterator;-><init>(Lcn/leancloud/LCStatusQuery$SourceType;Lcn/leancloud/LCStatusQuery$PaginationDirection;I)V

    return-void
.end method

.method public constructor <init>(Lcn/leancloud/LCStatusQuery$SourceType;Lcn/leancloud/LCStatusQuery$PaginationDirection;I)V
    .registers 6

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 11
    iput-object v0, p0, Lcn/leancloud/StatusIterator;->lastStatus:Lcn/leancloud/LCStatus;

    const-wide/16 v0, 0x0

    .line 15
    iput-wide v0, p0, Lcn/leancloud/StatusIterator;->sinceId:J

    .line 16
    iput-wide v0, p0, Lcn/leancloud/StatusIterator;->maxId:J

    .line 24
    iput-object p1, p0, Lcn/leancloud/StatusIterator;->sourceType:Lcn/leancloud/LCStatusQuery$SourceType;

    .line 25
    iput-object p2, p0, Lcn/leancloud/StatusIterator;->direction:Lcn/leancloud/LCStatusQuery$PaginationDirection;

    .line 26
    iput p3, p0, Lcn/leancloud/StatusIterator;->pageSize:I

    return-void
.end method


# virtual methods
.method public encounter(Lcn/leancloud/LCStatus;)V
    .registers 6

    .line 85
    iput-object p1, p0, Lcn/leancloud/StatusIterator;->lastStatus:Lcn/leancloud/LCStatus;

    .line 86
    sget-object v0, Lcn/leancloud/LCStatusQuery$SourceType;->INBOX:Lcn/leancloud/LCStatusQuery$SourceType;

    iget-object v1, p0, Lcn/leancloud/StatusIterator;->sourceType:Lcn/leancloud/LCStatusQuery$SourceType;

    if-ne v0, v1, :cond_40

    if-eqz p1, :cond_40

    .line 87
    iget-object v0, p0, Lcn/leancloud/StatusIterator;->direction:Lcn/leancloud/LCStatusQuery$PaginationDirection;

    sget-object v1, Lcn/leancloud/LCStatusQuery$PaginationDirection;->OLD_TO_NEW:Lcn/leancloud/LCStatusQuery$PaginationDirection;

    if-ne v0, v1, :cond_21

    .line 88
    invoke-virtual {p1}, Lcn/leancloud/LCStatus;->getMessageId()J

    move-result-wide v0

    iget-wide v2, p0, Lcn/leancloud/StatusIterator;->sinceId:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_40

    .line 89
    invoke-virtual {p1}, Lcn/leancloud/LCStatus;->getMessageId()J

    move-result-wide v0

    iput-wide v0, p0, Lcn/leancloud/StatusIterator;->sinceId:J

    goto :goto_40

    :cond_21
    const-wide/16 v0, 0x0

    .line 92
    iget-wide v2, p0, Lcn/leancloud/StatusIterator;->maxId:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_30

    .line 93
    invoke-virtual {p1}, Lcn/leancloud/LCStatus;->getMessageId()J

    move-result-wide v0

    iput-wide v0, p0, Lcn/leancloud/StatusIterator;->maxId:J

    goto :goto_40

    .line 94
    :cond_30
    invoke-virtual {p1}, Lcn/leancloud/LCStatus;->getMessageId()J

    move-result-wide v0

    iget-wide v2, p0, Lcn/leancloud/StatusIterator;->maxId:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_40

    .line 95
    invoke-virtual {p1}, Lcn/leancloud/LCStatus;->getMessageId()J

    move-result-wide v0

    iput-wide v0, p0, Lcn/leancloud/StatusIterator;->maxId:J

    :cond_40
    :goto_40
    return-void
.end method

.method public fillConditions(Lcn/leancloud/LCQuery;)V
    .registers 5

    if-eqz p1, :cond_22

    .line 64
    iget-object v0, p0, Lcn/leancloud/StatusIterator;->lastStatus:Lcn/leancloud/LCStatus;

    if-nez v0, :cond_7

    goto :goto_22

    .line 67
    :cond_7
    sget-object v0, Lcn/leancloud/LCStatusQuery$PaginationDirection;->NEW_TO_OLD:Lcn/leancloud/LCStatusQuery$PaginationDirection;

    iget-object v1, p0, Lcn/leancloud/StatusIterator;->direction:Lcn/leancloud/LCStatusQuery$PaginationDirection;

    const-string v2, "createdAt"

    if-ne v0, v1, :cond_19

    .line 68
    iget-object v0, p0, Lcn/leancloud/StatusIterator;->lastStatus:Lcn/leancloud/LCStatus;

    invoke-virtual {v0}, Lcn/leancloud/LCStatus;->getCreatedAt()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {p1, v2, v0}, Lcn/leancloud/LCQuery;->whereLessThan(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    goto :goto_22

    .line 70
    :cond_19
    iget-object v0, p0, Lcn/leancloud/StatusIterator;->lastStatus:Lcn/leancloud/LCStatus;

    invoke-virtual {v0}, Lcn/leancloud/LCStatus;->getCreatedAt()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {p1, v2, v0}, Lcn/leancloud/LCQuery;->whereGreaterThan(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    :cond_22
    :goto_22
    return-void
.end method

.method public fillConditions(Ljava/util/Map;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lcn/leancloud/StatusIterator;->direction:Lcn/leancloud/LCStatusQuery$PaginationDirection;

    sget-object v1, Lcn/leancloud/LCStatusQuery$PaginationDirection;->OLD_TO_NEW:Lcn/leancloud/LCStatusQuery$PaginationDirection;

    const-wide/16 v2, 0x0

    if-ne v0, v1, :cond_17

    iget-wide v0, p0, Lcn/leancloud/StatusIterator;->sinceId:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_17

    const-string v4, "sinceId"

    .line 76
    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    :cond_17
    iget-object v0, p0, Lcn/leancloud/StatusIterator;->direction:Lcn/leancloud/LCStatusQuery$PaginationDirection;

    sget-object v1, Lcn/leancloud/LCStatusQuery$PaginationDirection;->NEW_TO_OLD:Lcn/leancloud/LCStatusQuery$PaginationDirection;

    if-ne v0, v1, :cond_2f

    iget-wide v0, p0, Lcn/leancloud/StatusIterator;->maxId:J

    cmp-long v2, v0, v2

    if-lez v2, :cond_2f

    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    .line 80
    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "maxId"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2f
    return-void
.end method

.method public getDirection()Lcn/leancloud/LCStatusQuery$PaginationDirection;
    .registers 2

    .line 56
    iget-object v0, p0, Lcn/leancloud/StatusIterator;->direction:Lcn/leancloud/LCStatusQuery$PaginationDirection;

    return-object v0
.end method

.method public getMaxId()J
    .registers 3

    .line 48
    iget-wide v0, p0, Lcn/leancloud/StatusIterator;->maxId:J

    return-wide v0
.end method

.method public getPageSize()I
    .registers 2

    .line 30
    iget v0, p0, Lcn/leancloud/StatusIterator;->pageSize:I

    return v0
.end method

.method public getSinceId()J
    .registers 3

    .line 40
    iget-wide v0, p0, Lcn/leancloud/StatusIterator;->sinceId:J

    return-wide v0
.end method

.method public setDirection(Lcn/leancloud/LCStatusQuery$PaginationDirection;)V
    .registers 2

    .line 60
    iput-object p1, p0, Lcn/leancloud/StatusIterator;->direction:Lcn/leancloud/LCStatusQuery$PaginationDirection;

    return-void
.end method

.method public setMaxId(J)V
    .registers 3

    .line 52
    iput-wide p1, p0, Lcn/leancloud/StatusIterator;->maxId:J

    return-void
.end method

.method public setPageSize(I)V
    .registers 3

    if-lez p1, :cond_8

    const/16 v0, 0xc8

    if-ge p1, v0, :cond_8

    .line 35
    iput p1, p0, Lcn/leancloud/StatusIterator;->pageSize:I

    :cond_8
    return-void
.end method

.method public setSinceId(J)V
    .registers 3

    .line 44
    iput-wide p1, p0, Lcn/leancloud/StatusIterator;->sinceId:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 102
    invoke-static {p0}, Lcn/leancloud/json/JSON;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
