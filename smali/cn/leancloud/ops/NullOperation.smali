###### Class cn.leancloud.ops.NullOperation (cn.leancloud.ops.NullOperation)
.class public final Lcn/leancloud/ops/NullOperation;
.super Lcn/leancloud/ops/BaseOperation;
.source "NullOperation.java"


# static fields
.field public static final gInstance:Lcn/leancloud/ops/NullOperation;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 6
    new-instance v0, Lcn/leancloud/ops/NullOperation;

    const-string v1, "nothing"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/leancloud/ops/NullOperation;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    sput-object v0, Lcn/leancloud/ops/NullOperation;->gInstance:Lcn/leancloud/ops/NullOperation;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    const-string v0, "Null"

    const/4 v1, 0x0

    .line 9
    invoke-direct {p0, v0, p1, p2, v1}, Lcn/leancloud/ops/BaseOperation;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Z)V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    return-object p1
.end method

.method public encode()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method protected mergeWithPrevious(Lcn/leancloud/ops/ObjectFieldOperation;)Lcn/leancloud/ops/ObjectFieldOperation;
    .registers 2

    return-object p1
.end method
