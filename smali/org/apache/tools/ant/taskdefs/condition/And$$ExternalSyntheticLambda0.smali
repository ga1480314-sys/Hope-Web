###### Class org.apache.tools.ant.taskdefs.condition.And$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.condition.And$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/condition/And$$ExternalSyntheticLambda0;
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

    check-cast p1, Lorg/apache/tools/ant/taskdefs/condition/Condition;

    invoke-interface {p1}, Lorg/apache/tools/ant/taskdefs/condition/Condition;->eval()Z

    move-result p1

    return p1
.end method
