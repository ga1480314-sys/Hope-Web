###### Class org.apache.commons.text.similarity.IntersectionSimilarity (org.apache.commons.text.similarity.IntersectionSimilarity)
.class public Lorg/apache/commons/text/similarity/IntersectionSimilarity;
.super Ljava/lang/Object;
.source "IntersectionSimilarity.java"

# interfaces
.implements Lorg/apache/commons/text/similarity/SimilarityScore;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;,
        Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/apache/commons/text/similarity/SimilarityScore<",
        "Lorg/apache/commons/text/similarity/IntersectionResult;",
        ">;"
    }
.end annotation


# instance fields
.field private final converter:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Ljava/lang/CharSequence;",
            "Ljava/util/Collection<",
            "TT;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/function/Function;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/lang/CharSequence;",
            "Ljava/util/Collection<",
            "TT;>;>;)V"
        }
    .end annotation

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_8

    .line 156
    iput-object p1, p0, Lorg/apache/commons/text/similarity/IntersectionSimilarity;->converter:Ljava/util/function/Function;

    return-void

    .line 154
    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Converter must not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static getIntersection(Ljava/util/Set;Ljava/util/Set;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Set<",
            "TT;>;",
            "Ljava/util/Set<",
            "TT;>;)I"
        }
    .end annotation

    .line 129
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_5
    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 130
    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_18
    return v0
.end method

.method private getIntersection(Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/text/similarity/IntersectionSimilarity<",
            "TT;>.TinyBag;",
            "Lorg/apache/commons/text/similarity/IntersectionSimilarity<",
            "TT;>.TinyBag;)I"
        }
    .end annotation

    .line 216
    invoke-virtual {p1}, Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 217
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    .line 218
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;

    iget v1, v1, Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;->count:I

    .line 220
    invoke-virtual {p2, v2}, Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;->getCount(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_9

    :cond_2b
    return v0
.end method

.method private toBag(Ljava/util/Collection;)Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "TT;>;)",
            "Lorg/apache/commons/text/similarity/IntersectionSimilarity<",
            "TT;>.TinyBag;"
        }
    .end annotation

    .line 233
    new-instance v0, Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-direct {v0, p0, v1}, Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;-><init>(Lorg/apache/commons/text/similarity/IntersectionSimilarity;I)V

    .line 234
    new-instance v1, Lorg/apache/commons/text/similarity/IntersectionSimilarity$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lorg/apache/commons/text/similarity/IntersectionSimilarity$$ExternalSyntheticLambda0;-><init>(Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;)V

    invoke-interface {p1, v1}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    return-object v0
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/Object;
    .registers 3

    .line 38
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/similarity/IntersectionSimilarity;->apply(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lorg/apache/commons/text/similarity/IntersectionResult;

    move-result-object p1

    return-object p1
.end method

.method public apply(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lorg/apache/commons/text/similarity/IntersectionResult;
    .registers 7

    if-eqz p1, :cond_66

    if-eqz p2, :cond_66

    .line 174
    iget-object v0, p0, Lorg/apache/commons/text/similarity/IntersectionSimilarity;->converter:Ljava/util/function/Function;

    invoke-interface {v0, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    .line 175
    iget-object v0, p0, Lorg/apache/commons/text/similarity/IntersectionSimilarity;->converter:Ljava/util/function/Function;

    invoke-interface {v0, p2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Collection;

    .line 176
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    .line 177
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v1

    .line 180
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-nez v2, :cond_29

    .line 182
    new-instance p1, Lorg/apache/commons/text/similarity/IntersectionResult;

    const/4 p2, 0x0

    invoke-direct {p1, v0, v1, p2}, Lorg/apache/commons/text/similarity/IntersectionResult;-><init>(III)V

    return-object p1

    .line 187
    :cond_29
    instance-of v2, p1, Ljava/util/Set;

    if-eqz v2, :cond_45

    instance-of v2, p2, Ljava/util/Set;

    if-eqz v2, :cond_45

    if-ge v0, v1, :cond_3c

    .line 190
    check-cast p1, Ljava/util/Set;

    check-cast p2, Ljava/util/Set;

    .line 191
    invoke-static {p1, p2}, Lorg/apache/commons/text/similarity/IntersectionSimilarity;->getIntersection(Ljava/util/Set;Ljava/util/Set;)I

    move-result p1

    goto :goto_60

    :cond_3c
    check-cast p2, Ljava/util/Set;

    check-cast p1, Ljava/util/Set;

    .line 192
    invoke-static {p2, p1}, Lorg/apache/commons/text/similarity/IntersectionSimilarity;->getIntersection(Ljava/util/Set;Ljava/util/Set;)I

    move-result p1

    goto :goto_60

    .line 195
    :cond_45
    invoke-direct {p0, p1}, Lorg/apache/commons/text/similarity/IntersectionSimilarity;->toBag(Ljava/util/Collection;)Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;

    move-result-object p1

    .line 196
    invoke-direct {p0, p2}, Lorg/apache/commons/text/similarity/IntersectionSimilarity;->toBag(Ljava/util/Collection;)Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;

    move-result-object p2

    .line 198
    invoke-virtual {p1}, Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;->uniqueElementSize()I

    move-result v2

    invoke-virtual {p2}, Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;->uniqueElementSize()I

    move-result v3

    if-ge v2, v3, :cond_5c

    .line 199
    invoke-direct {p0, p1, p2}, Lorg/apache/commons/text/similarity/IntersectionSimilarity;->getIntersection(Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;)I

    move-result p1

    goto :goto_60

    .line 200
    :cond_5c
    invoke-direct {p0, p2, p1}, Lorg/apache/commons/text/similarity/IntersectionSimilarity;->getIntersection(Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;)I

    move-result p1

    .line 203
    :goto_60
    new-instance p2, Lorg/apache/commons/text/similarity/IntersectionResult;

    invoke-direct {p2, v0, v1, p1}, Lorg/apache/commons/text/similarity/IntersectionResult;-><init>(III)V

    return-object p2

    .line 170
    :cond_66
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Input cannot be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class org.apache.commons.text.similarity.IntersectionSimilarity.AnonymousClass1 (org.apache.commons.text.similarity.IntersectionSimilarity$1)
.class synthetic Lorg/apache/commons/text/similarity/IntersectionSimilarity$1;
.super Ljava/lang/Object;
.source "IntersectionSimilarity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/similarity/IntersectionSimilarity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class org.apache.commons.text.similarity.IntersectionSimilarity.BagCount (org.apache.commons.text.similarity.IntersectionSimilarity$BagCount)
.class final Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;
.super Ljava/lang/Object;
.source "IntersectionSimilarity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/similarity/IntersectionSimilarity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BagCount"
.end annotation


# static fields
.field private static final ZERO:Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;


# instance fields
.field count:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 46
    new-instance v0, Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;

    invoke-direct {v0}, Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;-><init>()V

    sput-object v0, Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;->ZERO:Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 52
    iput v0, p0, Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;->count:I

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/commons/text/similarity/IntersectionSimilarity$1;)V
    .registers 2

    .line 43
    invoke-direct {p0}, Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;
    .registers 1

    .line 43
    sget-object v0, Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;->ZERO:Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;

    return-object v0
.end method

###### Class org.apache.commons.text.similarity.IntersectionSimilarity.TinyBag (org.apache.commons.text.similarity.IntersectionSimilarity$TinyBag)
.class Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;
.super Ljava/lang/Object;
.source "IntersectionSimilarity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/similarity/IntersectionSimilarity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TinyBag"
.end annotation


# instance fields
.field private final map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "TT;",
            "Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/apache/commons/text/similarity/IntersectionSimilarity;


# direct methods
.method constructor <init>(Lorg/apache/commons/text/similarity/IntersectionSimilarity;I)V
    .registers 3

    .line 75
    iput-object p1, p0, Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;->this$0:Lorg/apache/commons/text/similarity/IntersectionSimilarity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1, p2}, Ljava/util/HashMap;-><init>(I)V

    iput-object p1, p0, Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;->map:Ljava/util/Map;

    return-void
.end method

.method static synthetic lambda$add$0(Ljava/lang/Object;)Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;
    .registers 2

    .line 85
    new-instance p0, Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;-><init>(Lorg/apache/commons/text/similarity/IntersectionSimilarity$1;)V

    return-object p0
.end method


# virtual methods
.method add(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 85
    iget-object v0, p0, Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;->map:Ljava/util/Map;

    new-instance v1, Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;

    iget v0, p1, Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;->count:I

    return-void
.end method

.method entrySet()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "TT;",
            "Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;",
            ">;>;"
        }
    .end annotation

    .line 94
    iget-object v0, p0, Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;->map:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method getCount(Ljava/lang/Object;)I
    .registers 4

    .line 105
    iget-object v0, p0, Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;->map:Ljava/util/Map;

    invoke-static {}, Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;->access$000()Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;

    iget p1, p1, Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;->count:I

    return p1
.end method

.method uniqueElementSize()I
    .registers 2

    .line 114
    iget-object v0, p0, Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;->map:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    return v0
.end method

###### Class org.apache.commons.text.similarity.IntersectionSimilarity$TinyBag$$ExternalSyntheticLambda0 (org.apache.commons.text.similarity.IntersectionSimilarity$TinyBag$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag$$ExternalSyntheticLambda0;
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

    invoke-static {p1}, Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;->lambda$add$0(Ljava/lang/Object;)Lorg/apache/commons/text/similarity/IntersectionSimilarity$BagCount;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.commons.text.similarity.IntersectionSimilarity$$ExternalSyntheticLambda0 (org.apache.commons.text.similarity.IntersectionSimilarity$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/commons/text/similarity/IntersectionSimilarity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/text/similarity/IntersectionSimilarity$$ExternalSyntheticLambda0;->f$0:Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/commons/text/similarity/IntersectionSimilarity$$ExternalSyntheticLambda0;->f$0:Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/similarity/IntersectionSimilarity$TinyBag;->add(Ljava/lang/Object;)V

    return-void
.end method
