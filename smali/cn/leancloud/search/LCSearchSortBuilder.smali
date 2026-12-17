###### Class cn.leancloud.search.LCSearchSortBuilder (cn.leancloud.search.LCSearchSortBuilder)
.class public Lcn/leancloud/search/LCSearchSortBuilder;
.super Ljava/lang/Object;
.source "LCSearchSortBuilder.java"


# instance fields
.field private final sortFields:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/leancloud/search/LCSearchSortBuilder;->sortFields:Ljava/util/List;

    return-void
.end method

.method private addField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/search/LCSearchSortBuilder;
    .registers 8

    .line 82
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 83
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "order"

    .line 84
    invoke-interface {v1, v2, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "mode"

    .line 85
    invoke-interface {v1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "_"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "missing"

    invoke-interface {v1, p3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    iget-object p1, p0, Lcn/leancloud/search/LCSearchSortBuilder;->sortFields:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public static newBuilder()Lcn/leancloud/search/LCSearchSortBuilder;
    .registers 1

    .line 14
    new-instance v0, Lcn/leancloud/search/LCSearchSortBuilder;

    invoke-direct {v0}, Lcn/leancloud/search/LCSearchSortBuilder;-><init>()V

    return-object v0
.end method


# virtual methods
.method public getSortFields()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 127
    iget-object v0, p0, Lcn/leancloud/search/LCSearchSortBuilder;->sortFields:Ljava/util/List;

    return-object v0
.end method

.method public orderByAscending(Ljava/lang/String;)Lcn/leancloud/search/LCSearchSortBuilder;
    .registers 3

    const-string v0, "avg"

    .line 46
    invoke-virtual {p0, p1, v0}, Lcn/leancloud/search/LCSearchSortBuilder;->orderByAscending(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/search/LCSearchSortBuilder;

    move-result-object p1

    return-object p1
.end method

.method public orderByAscending(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/search/LCSearchSortBuilder;
    .registers 4

    const-string v0, "last"

    .line 37
    invoke-virtual {p0, p1, p2, v0}, Lcn/leancloud/search/LCSearchSortBuilder;->orderByAscending(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/search/LCSearchSortBuilder;

    move-result-object p1

    return-object p1
.end method

.method public orderByAscending(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/search/LCSearchSortBuilder;
    .registers 5

    const-string v0, "asc"

    .line 27
    invoke-direct {p0, p1, v0, p2, p3}, Lcn/leancloud/search/LCSearchSortBuilder;->addField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/search/LCSearchSortBuilder;

    move-result-object p1

    return-object p1
.end method

.method public orderByDescending(Ljava/lang/String;)Lcn/leancloud/search/LCSearchSortBuilder;
    .registers 3

    const-string v0, "avg"

    .line 78
    invoke-virtual {p0, p1, v0}, Lcn/leancloud/search/LCSearchSortBuilder;->orderByDescending(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/search/LCSearchSortBuilder;

    move-result-object p1

    return-object p1
.end method

.method public orderByDescending(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/search/LCSearchSortBuilder;
    .registers 4

    const-string v0, "last"

    .line 69
    invoke-virtual {p0, p1, p2, v0}, Lcn/leancloud/search/LCSearchSortBuilder;->orderByDescending(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/search/LCSearchSortBuilder;

    move-result-object p1

    return-object p1
.end method

.method public orderByDescending(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/search/LCSearchSortBuilder;
    .registers 5

    const-string v0, "desc"

    .line 59
    invoke-direct {p0, p1, v0, p2, p3}, Lcn/leancloud/search/LCSearchSortBuilder;->addField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/search/LCSearchSortBuilder;

    move-result-object p1

    return-object p1
.end method

.method public whereNear(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;)Lcn/leancloud/search/LCSearchSortBuilder;
    .registers 4

    const-string v0, "asc"

    .line 93
    invoke-virtual {p0, p1, p2, v0}, Lcn/leancloud/search/LCSearchSortBuilder;->whereNear(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;Ljava/lang/String;)Lcn/leancloud/search/LCSearchSortBuilder;

    move-result-object p1

    return-object p1
.end method

.method public whereNear(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;Ljava/lang/String;)Lcn/leancloud/search/LCSearchSortBuilder;
    .registers 10

    const-string v4, "avg"

    const-string v5, "km"

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 97
    invoke-virtual/range {v0 .. v5}, Lcn/leancloud/search/LCSearchSortBuilder;->whereNear(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/search/LCSearchSortBuilder;

    move-result-object p1

    return-object p1
.end method

.method public whereNear(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/search/LCSearchSortBuilder;
    .registers 11

    .line 112
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 113
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 114
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 115
    invoke-virtual {p2}, Lcn/leancloud/types/LCGeoPoint;->getLatitude()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    const-string v4, "lat"

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    invoke-virtual {p2}, Lcn/leancloud/types/LCGeoPoint;->getLongitude()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    const-string v3, "lon"

    invoke-interface {v2, v3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo p1, "unit"

    .line 118
    invoke-interface {v1, p1, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "mode"

    .line 119
    invoke-interface {v1, p1, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "order"

    .line 120
    invoke-interface {v1, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "_geo_distance"

    .line 121
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    iget-object p1, p0, Lcn/leancloud/search/LCSearchSortBuilder;->sortFields:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method
