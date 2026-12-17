###### Class org.apache.commons.lang3.exception.DefaultExceptionContext$$ExternalSyntheticLambda2 (org.apache.commons.lang3.exception.DefaultExceptionContext$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/commons/lang3/exception/DefaultExceptionContext$$ExternalSyntheticLambda2;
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

    check-cast p1, Lorg/apache/commons/lang3/tuple/Pair;

    invoke-virtual {p1}, Lorg/apache/commons/lang3/tuple/Pair;->getValue()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
