###### Class org.apache.commons.lang3.reflect.MethodUtils$$ExternalSyntheticLambda11 (org.apache.commons.lang3.reflect.MethodUtils$$ExternalSyntheticLambda11)
.class public final synthetic Lorg/apache/commons/lang3/reflect/MethodUtils$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/reflect/Method;

    invoke-static {p1}, Lorg/apache/commons/lang3/reflect/MethodUtils;->$r8$lambda$f4V08ybZbKWgnlJBV31Le5OJCvE(Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
