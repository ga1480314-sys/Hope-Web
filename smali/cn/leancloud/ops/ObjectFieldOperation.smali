###### Class cn.leancloud.ops.ObjectFieldOperation (cn.leancloud.ops.ObjectFieldOperation)
.class public interface abstract Lcn/leancloud/ops/ObjectFieldOperation;
.super Ljava/lang/Object;
.source "ObjectFieldOperation.java"


# virtual methods
.method public abstract apply(Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method public abstract checkCircleReference(Ljava/util/Map;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcn/leancloud/LCObject;",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation
.end method

.method public abstract encode()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getField()Ljava/lang/String;
.end method

.method public abstract getOperation()Ljava/lang/String;
.end method

.method public abstract getValue()Ljava/lang/Object;
.end method

.method public abstract merge(Lcn/leancloud/ops/ObjectFieldOperation;)Lcn/leancloud/ops/ObjectFieldOperation;
.end method
