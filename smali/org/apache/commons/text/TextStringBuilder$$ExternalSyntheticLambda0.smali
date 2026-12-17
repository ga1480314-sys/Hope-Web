###### Class org.apache.commons.text.TextStringBuilder$$ExternalSyntheticLambda0 (org.apache.commons.text.TextStringBuilder$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/commons/text/TextStringBuilder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/commons/text/TextStringBuilder;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/commons/text/TextStringBuilder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/text/TextStringBuilder$$ExternalSyntheticLambda0;->f$0:Lorg/apache/commons/text/TextStringBuilder;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder$$ExternalSyntheticLambda0;->f$0:Lorg/apache/commons/text/TextStringBuilder;

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/Object;)Lorg/apache/commons/text/TextStringBuilder;

    return-void
.end method
