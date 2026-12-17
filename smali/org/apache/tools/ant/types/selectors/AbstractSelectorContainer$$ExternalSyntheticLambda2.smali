###### Class org.apache.tools.ant.types.selectors.AbstractSelectorContainer$$ExternalSyntheticLambda2 (org.apache.tools.ant.types.selectors.AbstractSelectorContainer$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/types/selectors/AbstractSelectorContainer$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lorg/apache/tools/ant/types/selectors/BaseSelector;

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/selectors/BaseSelector;->validate()V

    return-void
.end method
