###### Class cn.leancloud.ops.NumericOperation (cn.leancloud.ops.NumericOperation)
.class public abstract Lcn/leancloud/ops/NumericOperation;
.super Lcn/leancloud/ops/BaseOperation;
.source "NumericOperation.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    const/4 v0, 0x0

    .line 8
    invoke-direct {p0, p1, p2, p3, v0}, Lcn/leancloud/ops/BaseOperation;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Z)V

    .line 9
    invoke-virtual {p0}, Lcn/leancloud/ops/NumericOperation;->getValue()Ljava/lang/Object;

    move-result-object p1

    instance-of p1, p1, Ljava/lang/Number;

    if-eqz p1, :cond_d

    return-void

    .line 12
    :cond_d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Value is not number!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected static addNumbers(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;
    .registers 4

    .line 93
    instance-of v0, p0, Ljava/lang/Double;

    if-nez v0, :cond_45

    instance-of v0, p1, Ljava/lang/Double;

    if-eqz v0, :cond_9

    goto :goto_45

    .line 95
    :cond_9
    instance-of v0, p0, Ljava/lang/Float;

    if-nez v0, :cond_37

    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_12

    goto :goto_37

    .line 97
    :cond_12
    instance-of v0, p0, Ljava/lang/Long;

    if-nez v0, :cond_29

    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_1b

    goto :goto_29

    .line 100
    :cond_1b
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    add-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 98
    :cond_29
    :goto_29
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    add-long/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    .line 96
    :cond_37
    :goto_37
    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    add-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 94
    :cond_45
    :goto_45
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    add-double/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method protected static calculateLongs(Ljava/lang/Number;Ljava/lang/Number;C)Ljava/lang/Long;
    .registers 5

    .line 73
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    .line 74
    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-wide/16 v0, 0x0

    .line 75
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v1, 0x41

    if-eq p2, v1, :cond_3f

    const/16 v1, 0x4f

    if-eq p2, v1, :cond_31

    const/16 v1, 0x58

    if-eq p2, v1, :cond_23

    goto :goto_4c

    .line 84
    :cond_23
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    xor-long/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_4c

    .line 81
    :cond_31
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    or-long/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_4c

    .line 78
    :cond_3f
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    and-long/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    :goto_4c
    return-object v0
.end method

.method protected static subNumbers(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;
    .registers 4

    .line 105
    instance-of v0, p0, Ljava/lang/Double;

    if-nez v0, :cond_45

    instance-of v0, p1, Ljava/lang/Double;

    if-eqz v0, :cond_9

    goto :goto_45

    .line 107
    :cond_9
    instance-of v0, p0, Ljava/lang/Float;

    if-nez v0, :cond_37

    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_12

    goto :goto_37

    .line 109
    :cond_12
    instance-of v0, p0, Ljava/lang/Long;

    if-nez v0, :cond_29

    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_1b

    goto :goto_29

    .line 112
    :cond_1b
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    sub-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 110
    :cond_29
    :goto_29
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    sub-long/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    .line 108
    :cond_37
    :goto_37
    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    sub-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 106
    :cond_45
    :goto_45
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    sub-double/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    const/4 v0, 0x0

    .line 19
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    if-nez p1, :cond_9

    move-object p1, v0

    goto :goto_f

    .line 20
    :cond_9
    instance-of v1, p1, Ljava/lang/Number;

    if-eqz v1, :cond_56

    .line 21
    check-cast p1, Ljava/lang/Number;

    .line 27
    :goto_f
    instance-of v1, p0, Lcn/leancloud/ops/DecrementOperation;

    if-eqz v1, :cond_1c

    .line 28
    iget-object v0, p0, Lcn/leancloud/ops/NumericOperation;->value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-static {p1, v0}, Lcn/leancloud/ops/NumericOperation;->subNumbers(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v0

    goto :goto_55

    .line 29
    :cond_1c
    instance-of v1, p0, Lcn/leancloud/ops/IncrementOperation;

    if-eqz v1, :cond_29

    .line 30
    iget-object v0, p0, Lcn/leancloud/ops/NumericOperation;->value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-static {p1, v0}, Lcn/leancloud/ops/NumericOperation;->addNumbers(Ljava/lang/Number;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v0

    goto :goto_55

    .line 31
    :cond_29
    instance-of v1, p0, Lcn/leancloud/ops/BitXOROperation;

    if-eqz v1, :cond_38

    .line 32
    iget-object v0, p0, Lcn/leancloud/ops/NumericOperation;->value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    const/16 v1, 0x58

    invoke-static {p1, v0, v1}, Lcn/leancloud/ops/NumericOperation;->calculateLongs(Ljava/lang/Number;Ljava/lang/Number;C)Ljava/lang/Long;

    move-result-object v0

    goto :goto_55

    .line 33
    :cond_38
    instance-of v1, p0, Lcn/leancloud/ops/BitAndOperation;

    if-eqz v1, :cond_47

    .line 34
    iget-object v0, p0, Lcn/leancloud/ops/NumericOperation;->value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    const/16 v1, 0x41

    invoke-static {p1, v0, v1}, Lcn/leancloud/ops/NumericOperation;->calculateLongs(Ljava/lang/Number;Ljava/lang/Number;C)Ljava/lang/Long;

    move-result-object v0

    goto :goto_55

    .line 35
    :cond_47
    instance-of v1, p0, Lcn/leancloud/ops/BitOrOperation;

    if-eqz v1, :cond_55

    .line 36
    iget-object v0, p0, Lcn/leancloud/ops/NumericOperation;->value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    const/16 v1, 0x4f

    invoke-static {p1, v0, v1}, Lcn/leancloud/ops/NumericOperation;->calculateLongs(Ljava/lang/Number;Ljava/lang/Number;C)Ljava/lang/Long;

    move-result-object v0

    :cond_55
    :goto_55
    return-object v0

    .line 23
    :cond_56
    sget-object v0, Lcn/leancloud/ops/NumericOperation;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cannot apply AddOperation on non number attribute. targetValueType="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    return-object p1
.end method

.method public encode()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 42
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "__op"

    .line 43
    invoke-virtual {p0}, Lcn/leancloud/ops/NumericOperation;->getOperation()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    instance-of v1, p0, Lcn/leancloud/ops/IncrementOperation;

    if-nez v1, :cond_22

    instance-of v1, p0, Lcn/leancloud/ops/DecrementOperation;

    if-eqz v1, :cond_17

    goto :goto_22

    :cond_17
    const-string/jumbo v1, "value"

    .line 50
    invoke-virtual {p0}, Lcn/leancloud/ops/NumericOperation;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2b

    :cond_22
    :goto_22
    const-string v1, "amount"

    .line 47
    invoke-virtual {p0}, Lcn/leancloud/ops/NumericOperation;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    :goto_2b
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 53
    invoke-virtual {p0}, Lcn/leancloud/ops/NumericOperation;->getField()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method

.method protected mergeWithPrevious(Lcn/leancloud/ops/ObjectFieldOperation;)Lcn/leancloud/ops/ObjectFieldOperation;
    .registers 6

    .line 59
    instance-of v0, p1, Lcn/leancloud/ops/SetOperation;

    if-nez v0, :cond_2e

    instance-of v0, p1, Lcn/leancloud/ops/DeleteOperation;

    if-eqz v0, :cond_9

    goto :goto_2e

    .line 61
    :cond_9
    instance-of v0, p1, Lcn/leancloud/ops/NumericOperation;

    if-eqz v0, :cond_1e

    .line 62
    new-instance v0, Lcn/leancloud/ops/CompoundOperation;

    iget-object v1, p0, Lcn/leancloud/ops/NumericOperation;->field:Ljava/lang/String;

    const/4 v2, 0x2

    new-array v2, v2, [Lcn/leancloud/ops/ObjectFieldOperation;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    aput-object p0, v2, p1

    invoke-direct {v0, v1, v2}, Lcn/leancloud/ops/CompoundOperation;-><init>(Ljava/lang/String;[Lcn/leancloud/ops/ObjectFieldOperation;)V

    return-object v0

    .line 63
    :cond_1e
    instance-of v0, p1, Lcn/leancloud/ops/CompoundOperation;

    if-eqz v0, :cond_29

    .line 64
    check-cast p1, Lcn/leancloud/ops/CompoundOperation;

    invoke-virtual {p1, p0}, Lcn/leancloud/ops/CompoundOperation;->mergeWithPrevious(Lcn/leancloud/ops/ObjectFieldOperation;)Lcn/leancloud/ops/ObjectFieldOperation;

    move-result-object p1

    return-object p1

    .line 66
    :cond_29
    invoke-virtual {p0, p0, p1}, Lcn/leancloud/ops/NumericOperation;->reportIllegalOperations(Lcn/leancloud/ops/ObjectFieldOperation;Lcn/leancloud/ops/ObjectFieldOperation;)V

    .line 69
    sget-object p1, Lcn/leancloud/ops/NullOperation;->gInstance:Lcn/leancloud/ops/NullOperation;

    :cond_2e
    :goto_2e
    return-object p1
.end method
