###### Class org.apache.commons.lang3.function.TriFunction (org.apache.commons.lang3.function.TriFunction)
.class public interface abstract Lorg/apache/commons/lang3/function/TriFunction;
.super Ljava/lang/Object;
.source "TriFunction.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "U:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        "R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation

.annotation runtime Ljava/lang/FunctionalInterface;
.end annotation


# direct methods
.method public static synthetic lambda$andThen$0(Lorg/apache/commons/lang3/function/TriFunction;Ljava/util/function/Function;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .param p0, "_this"    # Lorg/apache/commons/lang3/function/TriFunction;

    .line 64
    invoke-interface {p0, p2, p3, p4}, Lorg/apache/commons/lang3/function/TriFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public andThen(Ljava/util/function/Function;)Lorg/apache/commons/lang3/function/TriFunction;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<W:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Function<",
            "-TR;+TW;>;)",
            "Lorg/apache/commons/lang3/function/TriFunction<",
            "TT;TU;TV;TW;>;"
        }
    .end annotation

    .line 63
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    new-instance v0, Lorg/apache/commons/lang3/function/TriFunction$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lorg/apache/commons/lang3/function/TriFunction$$ExternalSyntheticLambda0;-><init>(Lorg/apache/commons/lang3/function/TriFunction;Ljava/util/function/Function;)V

    return-object v0
.end method

.method public abstract apply(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TU;TV;)TR;"
        }
    .end annotation
.end method

###### Class org.apache.commons.lang3.function.TriFunction$$ExternalSyntheticLambda0 (org.apache.commons.lang3.function.TriFunction$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/commons/lang3/function/TriFunction$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/apache/commons/lang3/function/TriFunction;


# instance fields
.field public final synthetic f$0:Lorg/apache/commons/lang3/function/TriFunction;

.field public final synthetic f$1:Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/commons/lang3/function/TriFunction;Ljava/util/function/Function;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/lang3/function/TriFunction$$ExternalSyntheticLambda0;->f$0:Lorg/apache/commons/lang3/function/TriFunction;

    iput-object p2, p0, Lorg/apache/commons/lang3/function/TriFunction$$ExternalSyntheticLambda0;->f$1:Ljava/util/function/Function;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Lorg/apache/commons/lang3/function/TriFunction$$ExternalSyntheticLambda0;->f$0:Lorg/apache/commons/lang3/function/TriFunction;

    iget-object v1, p0, Lorg/apache/commons/lang3/function/TriFunction$$ExternalSyntheticLambda0;->f$1:Ljava/util/function/Function;

    invoke-static {v0, v1, p1, p2, p3}, Lorg/apache/commons/lang3/function/TriFunction;->lambda$andThen$0(Lorg/apache/commons/lang3/function/TriFunction;Ljava/util/function/Function;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
