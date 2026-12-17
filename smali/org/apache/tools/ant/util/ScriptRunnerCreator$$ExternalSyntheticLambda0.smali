###### Class org.apache.tools.ant.util.ScriptRunnerCreator$$ExternalSyntheticLambda0 (org.apache.tools.ant.util.ScriptRunnerCreator$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Map;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda0;->f$0:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda0;->f$0:Ljava/util/Map;

    check-cast p1, Lorg/apache/tools/ant/util/ScriptManager;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;

    return-object p1
.end method
