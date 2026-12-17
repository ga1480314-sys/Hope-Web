###### Class org.apache.commons.text.translate.AggregateTranslator (org.apache.commons.text.translate.AggregateTranslator)
.class public Lorg/apache/commons/text/translate/AggregateTranslator;
.super Lorg/apache/commons/text/translate/CharSequenceTranslator;
.source "AggregateTranslator.java"


# instance fields
.field private final translators:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/commons/text/translate/CharSequenceTranslator;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$IxZ14LARJqygKA0Vbv1wutZfYQ0(Ljava/lang/Object;)Z
    .registers 1

    invoke-static {p0}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public varargs constructor <init>([Lorg/apache/commons/text/translate/CharSequenceTranslator;)V
    .registers 4

    .line 44
    invoke-direct {p0}, Lorg/apache/commons/text/translate/CharSequenceTranslator;-><init>()V

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/commons/text/translate/AggregateTranslator;->translators:Ljava/util/List;

    if-eqz p1, :cond_21

    .line 46
    invoke-static {p1}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lorg/apache/commons/text/translate/AggregateTranslator$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/apache/commons/text/translate/AggregateTranslator$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lorg/apache/commons/text/translate/AggregateTranslator$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lorg/apache/commons/text/translate/AggregateTranslator$$ExternalSyntheticLambda1;-><init>(Ljava/util/List;)V

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    :cond_21
    return-void
.end method


# virtual methods
.method public translate(Ljava/lang/CharSequence;ILjava/io/Writer;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lorg/apache/commons/text/translate/AggregateTranslator;->translators:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/commons/text/translate/CharSequenceTranslator;

    .line 58
    invoke-virtual {v1, p1, p2, p3}, Lorg/apache/commons/text/translate/CharSequenceTranslator;->translate(Ljava/lang/CharSequence;ILjava/io/Writer;)I

    move-result v1

    if-eqz v1, :cond_6

    return v1

    :cond_19
    const/4 p1, 0x0

    return p1
.end method

###### Class org.apache.commons.text.translate.AggregateTranslator$$ExternalSyntheticLambda0 (org.apache.commons.text.translate.AggregateTranslator$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/commons/text/translate/AggregateTranslator$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Lorg/apache/commons/text/translate/CharSequenceTranslator;

    invoke-static {p1}, Lorg/apache/commons/text/translate/AggregateTranslator;->$r8$lambda$IxZ14LARJqygKA0Vbv1wutZfYQ0(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.commons.text.translate.AggregateTranslator$$ExternalSyntheticLambda1 (org.apache.commons.text.translate.AggregateTranslator$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/commons/text/translate/AggregateTranslator$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/text/translate/AggregateTranslator$$ExternalSyntheticLambda1;->f$0:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/commons/text/translate/AggregateTranslator$$ExternalSyntheticLambda1;->f$0:Ljava/util/List;

    check-cast p1, Lorg/apache/commons/text/translate/CharSequenceTranslator;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method
