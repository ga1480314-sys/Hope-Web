###### Class org.apache.tools.ant.taskdefs.Local (org.apache.tools.ant.taskdefs.Local)
.class public Lorg/apache/tools/ant/taskdefs/Local;
.super Lorg/apache/tools/ant/Task;
.source "Local.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Local$Name;
    }
.end annotation


# instance fields
.field private name:Ljava/lang/String;

.field private final nameElements:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/apache/tools/ant/taskdefs/Local$Name;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 31
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    .line 61
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Local;->nameElements:Ljava/util/Set;

    return-void
.end method

.method static synthetic lambda$execute$0(Lorg/apache/tools/ant/property/LocalProperties;Lorg/apache/tools/ant/taskdefs/Local$Name;)V
    .registers 2

    .line 94
    invoke-virtual {p1, p0}, Lorg/apache/tools/ant/taskdefs/Local$Name;->accept(Lorg/apache/tools/ant/property/LocalProperties;)V

    return-void
.end method


# virtual methods
.method public createName()Lorg/apache/tools/ant/taskdefs/Local$Name;
    .registers 3

    .line 77
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Local$Name;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/Local$Name;-><init>()V

    .line 78
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Local;->nameElements:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public execute()V
    .registers 4

    .line 86
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Local;->name:Ljava/lang/String;

    if-nez v0, :cond_15

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Local;->nameElements:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_15

    .line 87
    :cond_d
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Found no configured local property names"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 89
    :cond_15
    :goto_15
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Local;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/property/LocalProperties;->get(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/property/LocalProperties;

    move-result-object v0

    .line 91
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Local;->name:Ljava/lang/String;

    if-eqz v1, :cond_24

    .line 92
    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/property/LocalProperties;->addLocal(Ljava/lang/String;)V

    .line 94
    :cond_24
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Local;->nameElements:Ljava/util/Set;

    new-instance v2, Lorg/apache/tools/ant/taskdefs/Local$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lorg/apache/tools/ant/taskdefs/Local$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/ant/property/LocalProperties;)V

    invoke-interface {v1, v2}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .registers 2

    .line 68
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Local;->name:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Local.Name (org.apache.tools.ant.taskdefs.Local$Name)
.class public Lorg/apache/tools/ant/taskdefs/Local$Name;
.super Ljava/lang/Object;
.source "Local.java"

# interfaces
.implements Ljava/util/function/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Local;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Name"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Consumer<",
        "Lorg/apache/tools/ant/property/LocalProperties;",
        ">;"
    }
.end annotation


# instance fields
.field private text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic accept(Ljava/lang/Object;)V
    .registers 2

    .line 36
    check-cast p1, Lorg/apache/tools/ant/property/LocalProperties;

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/Local$Name;->accept(Lorg/apache/tools/ant/property/LocalProperties;)V

    return-void
.end method

.method public accept(Lorg/apache/tools/ant/property/LocalProperties;)V
    .registers 3

    .line 52
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Local$Name;->text:Ljava/lang/String;

    if-eqz v0, :cond_8

    .line 55
    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/property/LocalProperties;->addLocal(Ljava/lang/String;)V

    return-void

    .line 53
    :cond_8
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "nested name element is missing text"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addText(Ljava/lang/String;)V
    .registers 2

    .line 44
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Local$Name;->text:Ljava/lang/String;

    return-void
.end method

###### Class org.apache.tools.ant.taskdefs.Local$$ExternalSyntheticLambda0 (org.apache.tools.ant.taskdefs.Local$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/taskdefs/Local$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/property/LocalProperties;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/property/LocalProperties;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Local$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/property/LocalProperties;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Local$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/property/LocalProperties;

    check-cast p1, Lorg/apache/tools/ant/taskdefs/Local$Name;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/taskdefs/Local;->lambda$execute$0(Lorg/apache/tools/ant/property/LocalProperties;Lorg/apache/tools/ant/taskdefs/Local$Name;)V

    return-void
.end method
