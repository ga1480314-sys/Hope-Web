###### Class cn.leancloud.ops.IncrementOperation (cn.leancloud.ops.IncrementOperation)
.class public Lcn/leancloud/ops/IncrementOperation;
.super Lcn/leancloud/ops/NumericOperation;
.source "IncrementOperation.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    const-string v0, "Increment"

    .line 5
    invoke-direct {p0, v0, p1, p2}, Lcn/leancloud/ops/NumericOperation;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
