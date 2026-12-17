###### Class org.apache.commons.text.lookup.BiFunctionStringLookup (org.apache.commons.text.lookup.BiFunctionStringLookup)
.class final Lorg/apache/commons/text/lookup/BiFunctionStringLookup;
.super Ljava/lang/Object;
.source "BiFunctionStringLookup.java"

# interfaces
.implements Lorg/apache/commons/text/lookup/BiStringLookup;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<P:",
        "Ljava/lang/Object;",
        "R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/apache/commons/text/lookup/BiStringLookup<",
        "TP;>;"
    }
.end annotation


# instance fields
.field private final biFunction:Ljava/util/function/BiFunction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiFunction<",
            "Ljava/lang/String;",
            "TP;TR;>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/util/function/BiFunction;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiFunction<",
            "Ljava/lang/String;",
            "TP;TR;>;)V"
        }
    .end annotation

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    iput-object p1, p0, Lorg/apache/commons/text/lookup/BiFunctionStringLookup;->biFunction:Ljava/util/function/BiFunction;

    return-void
.end method

.method static synthetic lambda$on$0(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 52
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static on(Ljava/util/Map;)Lorg/apache/commons/text/lookup/BiFunctionStringLookup;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            "T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "TT;>;)",
            "Lorg/apache/commons/text/lookup/BiFunctionStringLookup<",
            "TU;TT;>;"
        }
    .end annotation

    .line 52
    new-instance v0, Lorg/apache/commons/text/lookup/BiFunctionStringLookup$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/apache/commons/text/lookup/BiFunctionStringLookup$$ExternalSyntheticLambda0;-><init>(Ljava/util/Map;)V

    invoke-static {v0}, Lorg/apache/commons/text/lookup/BiFunctionStringLookup;->on(Ljava/util/function/BiFunction;)Lorg/apache/commons/text/lookup/BiFunctionStringLookup;

    move-result-object p0

    return-object p0
.end method

.method static on(Ljava/util/function/BiFunction;)Lorg/apache/commons/text/lookup/BiFunctionStringLookup;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            "T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/BiFunction<",
            "Ljava/lang/String;",
            "TU;TT;>;)",
            "Lorg/apache/commons/text/lookup/BiFunctionStringLookup<",
            "TU;TT;>;"
        }
    .end annotation

    .line 41
    new-instance v0, Lorg/apache/commons/text/lookup/BiFunctionStringLookup;

    invoke-direct {v0, p0}, Lorg/apache/commons/text/lookup/BiFunctionStringLookup;-><init>(Ljava/util/function/BiFunction;)V

    return-object v0
.end method


# virtual methods
.method public lookup(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    .line 71
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/text/lookup/BiFunctionStringLookup;->lookup(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public lookup(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "TP;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lorg/apache/commons/text/lookup/BiFunctionStringLookup;->biFunction:Ljava/util/function/BiFunction;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 91
    :cond_6
    :try_start_6
    invoke-interface {v0, p1, p2}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_a
    .catch Ljava/lang/SecurityException; {:try_start_6 .. :try_end_a} :catch_f
    .catch Ljava/lang/NullPointerException; {:try_start_6 .. :try_end_a} :catch_f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_a} :catch_f

    .line 97
    invoke-static {p1, v1}, Ljava/util/Objects;->toString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catch_f
    return-object v1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " [function="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/commons/text/lookup/BiFunctionStringLookup;->biFunction:Ljava/util/function/BiFunction;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.commons.text.lookup.BiFunctionStringLookup$$ExternalSyntheticLambda0 (org.apache.commons.text.lookup.BiFunctionStringLookup$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/commons/text/lookup/BiFunctionStringLookup$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiFunction;


# instance fields
.field public final synthetic f$0:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Map;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/text/lookup/BiFunctionStringLookup$$ExternalSyntheticLambda0;->f$0:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lorg/apache/commons/text/lookup/BiFunctionStringLookup$$ExternalSyntheticLambda0;->f$0:Ljava/util/Map;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1, p2}, Lorg/apache/commons/text/lookup/BiFunctionStringLookup;->lambda$on$0(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
