###### Class org.apache.commons.text.lookup.InterpolatorStringLookup (org.apache.commons.text.lookup.InterpolatorStringLookup)
.class Lorg/apache/commons/text/lookup/InterpolatorStringLookup;
.super Lorg/apache/commons/text/lookup/AbstractStringLookup;
.source "InterpolatorStringLookup.java"


# static fields
.field static final INSTANCE:Lorg/apache/commons/text/lookup/AbstractStringLookup;

.field private static final PREFIX_SEPARATOR:C = ':'


# instance fields
.field private final defaultStringLookup:Lorg/apache/commons/text/lookup/StringLookup;

.field private final stringLookupMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/commons/text/lookup/StringLookup;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 37
    new-instance v0, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;

    invoke-direct {v0}, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;-><init>()V

    sput-object v0, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/AbstractStringLookup;

    return-void
.end method

.method constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    .line 55
    move-object v1, v0

    check-cast v1, Ljava/util/Map;

    invoke-direct {p0, v0}, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;-><init>(Ljava/util/Map;)V

    return-void
.end method

.method constructor <init>(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "TV;>;)V"
        }
    .end annotation

    .line 84
    sget-object v0, Lorg/apache/commons/text/lookup/StringLookupFactory;->INSTANCE:Lorg/apache/commons/text/lookup/StringLookupFactory;

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/lookup/StringLookupFactory;->mapStringLookup(Ljava/util/Map;)Lorg/apache/commons/text/lookup/StringLookup;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;-><init>(Lorg/apache/commons/text/lookup/StringLookup;)V

    return-void
.end method

.method constructor <init>(Ljava/util/Map;Lorg/apache/commons/text/lookup/StringLookup;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/commons/text/lookup/StringLookup;",
            ">;",
            "Lorg/apache/commons/text/lookup/StringLookup;",
            "Z)V"
        }
    .end annotation

    .line 66
    invoke-direct {p0}, Lorg/apache/commons/text/lookup/AbstractStringLookup;-><init>()V

    .line 67
    iput-object p2, p0, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;->defaultStringLookup:Lorg/apache/commons/text/lookup/StringLookup;

    .line 68
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lorg/apache/commons/text/lookup/InterpolatorStringLookup$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lorg/apache/commons/text/lookup/InterpolatorStringLookup$$ExternalSyntheticLambda0;-><init>()V

    new-instance v0, Lorg/apache/commons/text/lookup/InterpolatorStringLookup$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/apache/commons/text/lookup/InterpolatorStringLookup$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p2, v0}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/util/stream/Collector;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    iput-object p1, p0, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;->stringLookupMap:Ljava/util/Map;

    if-eqz p3, :cond_2a

    .line 70
    sget-object p2, Lorg/apache/commons/text/lookup/StringLookupFactory;->INSTANCE:Lorg/apache/commons/text/lookup/StringLookupFactory;

    invoke-virtual {p2, p1}, Lorg/apache/commons/text/lookup/StringLookupFactory;->addDefaultStringLookups(Ljava/util/Map;)V

    :cond_2a
    return-void
.end method

.method constructor <init>(Lorg/apache/commons/text/lookup/StringLookup;)V
    .registers 4

    .line 93
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, v0, p1, v1}, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;-><init>(Ljava/util/Map;Lorg/apache/commons/text/lookup/StringLookup;Z)V

    return-void
.end method

.method static synthetic lambda$new$0(Ljava/util/Map$Entry;)Ljava/lang/String;
    .registers 1

    .line 68
    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lorg/apache/commons/text/lookup/StringLookupFactory;->toKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getStringLookupMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/commons/text/lookup/StringLookup;",
            ">;"
        }
    .end annotation

    .line 102
    iget-object v0, p0, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;->stringLookupMap:Ljava/util/Map;

    return-object v0
.end method

.method public lookup(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    :cond_4
    const/16 v1, 0x3a

    .line 120
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_32

    const/4 v2, 0x0

    .line 122
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/apache/commons/text/lookup/StringLookupFactory;->toKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    .line 123
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 124
    iget-object v4, p0, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;->stringLookupMap:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/commons/text/lookup/StringLookup;

    if-eqz v2, :cond_2a

    .line 127
    invoke-interface {v2, v3}, Lorg/apache/commons/text/lookup/StringLookup;->lookup(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2b

    :cond_2a
    move-object v2, v0

    :goto_2b
    if-eqz v2, :cond_2e

    return-object v2

    .line 133
    :cond_2e
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 135
    :cond_32
    iget-object v1, p0, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;->defaultStringLookup:Lorg/apache/commons/text/lookup/StringLookup;

    if-eqz v1, :cond_3b

    .line 136
    invoke-interface {v1, p1}, Lorg/apache/commons/text/lookup/StringLookup;->lookup(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3b
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " [stringLookupMap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;->stringLookupMap:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", defaultStringLookup="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;->defaultStringLookup:Lorg/apache/commons/text/lookup/StringLookup;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.apache.commons.text.lookup.InterpolatorStringLookup$$ExternalSyntheticLambda0 (org.apache.commons.text.lookup.InterpolatorStringLookup$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/commons/text/lookup/InterpolatorStringLookup$$ExternalSyntheticLambda0;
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

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {p1}, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;->lambda$new$0(Ljava/util/Map$Entry;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.commons.text.lookup.InterpolatorStringLookup$$ExternalSyntheticLambda1 (org.apache.commons.text.lookup.InterpolatorStringLookup$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/commons/text/lookup/InterpolatorStringLookup$$ExternalSyntheticLambda1;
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

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/text/lookup/StringLookup;

    return-object p1
.end method
