###### Class cn.leancloud.ops.DecrementOperation (cn.leancloud.ops.DecrementOperation)
.class public Lcn/leancloud/ops/DecrementOperation;
.super Lcn/leancloud/ops/NumericOperation;
.source "DecrementOperation.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    const-string v0, "Decrement"

    .line 5
    invoke-direct {p0, v0, p1, p2}, Lcn/leancloud/ops/NumericOperation;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
