###### Class cn.leancloud.types.LCGeoPoint (cn.leancloud.types.LCGeoPoint)
.class public Lcn/leancloud/types/LCGeoPoint;
.super Ljava/lang/Object;
.source "LCGeoPoint.java"


# static fields
.field static ONE_KM_TO_MILES:D = 1.609344


# instance fields
.field private latitude:D

.field private longitude:D


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 11
    iput-wide v0, p0, Lcn/leancloud/types/LCGeoPoint;->latitude:D

    .line 12
    iput-wide v0, p0, Lcn/leancloud/types/LCGeoPoint;->longitude:D

    return-void
.end method

.method public constructor <init>(DD)V
    .registers 5

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-wide p1, p0, Lcn/leancloud/types/LCGeoPoint;->latitude:D

    .line 17
    iput-wide p3, p0, Lcn/leancloud/types/LCGeoPoint;->longitude:D

    return-void
.end method


# virtual methods
.method public distanceInKilometersTo(Lcn/leancloud/types/LCGeoPoint;)D
    .registers 16

    if-nez p1, :cond_5

    const-wide/16 v0, 0x0

    return-wide v0

    .line 45
    :cond_5
    iget-wide v2, p0, Lcn/leancloud/types/LCGeoPoint;->latitude:D

    iget-wide v4, p1, Lcn/leancloud/types/LCGeoPoint;->latitude:D

    iget-wide v6, p0, Lcn/leancloud/types/LCGeoPoint;->longitude:D

    iget-wide v8, p1, Lcn/leancloud/types/LCGeoPoint;->longitude:D

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    invoke-static/range {v2 .. v13}, Lcn/leancloud/utils/LCUtils;->distance(DDDDDD)D

    move-result-wide v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public distanceInMilesTo(Lcn/leancloud/types/LCGeoPoint;)D
    .registers 6

    .line 55
    invoke-virtual {p0, p1}, Lcn/leancloud/types/LCGeoPoint;->distanceInKilometersTo(Lcn/leancloud/types/LCGeoPoint;)D

    move-result-wide v0

    sget-wide v2, Lcn/leancloud/types/LCGeoPoint;->ONE_KM_TO_MILES:D

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public distanceInRadiansTo(Lcn/leancloud/types/LCGeoPoint;)D
    .registers 6

    .line 66
    invoke-virtual {p0, p1}, Lcn/leancloud/types/LCGeoPoint;->distanceInKilometersTo(Lcn/leancloud/types/LCGeoPoint;)D

    move-result-wide v0

    const-wide v2, 0x40b8ea23d70a3d71L    # 6378.14

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public getLatitude()D
    .registers 3

    .line 21
    iget-wide v0, p0, Lcn/leancloud/types/LCGeoPoint;->latitude:D

    return-wide v0
.end method

.method public getLongitude()D
    .registers 3

    .line 29
    iget-wide v0, p0, Lcn/leancloud/types/LCGeoPoint;->longitude:D

    return-wide v0
.end method

.method public setLatitude(D)V
    .registers 3

    .line 25
    iput-wide p1, p0, Lcn/leancloud/types/LCGeoPoint;->latitude:D

    return-void
.end method

.method public setLongitude(D)V
    .registers 3

    .line 33
    iput-wide p1, p0, Lcn/leancloud/types/LCGeoPoint;->longitude:D

    return-void
.end method
