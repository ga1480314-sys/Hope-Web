###### Class org.apache.tools.ant.types.selectors.FileSelector (org.apache.tools.ant.types.selectors.FileSelector)
.class public interface abstract Lorg/apache/tools/ant/types/selectors/FileSelector;
.super Ljava/lang/Object;
.source "FileSelector.java"

# interfaces
.implements Lorg/apache/tools/ant/types/resources/selectors/ResourceSelector;


# direct methods
.method public static synthetic lambda$isSelected$0(Lorg/apache/tools/ant/types/selectors/FileSelector;Ljava/io/File;)Ljava/lang/Boolean;
    .registers 3
    .param p0, "_this"    # Lorg/apache/tools/ant/types/selectors/FileSelector;

    const/4 v0, 0x0

    .line 58
    invoke-interface {p0, v0, v0, p1}, Lorg/apache/tools/ant/types/selectors/FileSelector;->isSelected(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public abstract isSelected(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation
.end method

.method public isSelected(Lorg/apache/tools/ant/types/Resource;)Z
    .registers 3

    .line 57
    const-class v0, Lorg/apache/tools/ant/types/resources/FileProvider;

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/Resource;->asOptional(Ljava/lang/Class;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/taskdefs/ImportTask$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/apache/tools/ant/taskdefs/ImportTask$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/apache/tools/ant/types/selectors/FileSelector$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/types/selectors/FileSelector$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/ant/types/selectors/FileSelector;)V

    .line 58
    invoke-virtual {p1, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.types.selectors.FileSelector$$ExternalSyntheticLambda0 (org.apache.tools.ant.types.selectors.FileSelector$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/types/selectors/FileSelector$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/types/selectors/FileSelector;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/types/selectors/FileSelector;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/selectors/FileSelector$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/types/selectors/FileSelector;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/FileSelector$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/types/selectors/FileSelector;

    check-cast p1, Ljava/io/File;

    invoke-static {v0, p1}, Lorg/apache/tools/ant/types/selectors/FileSelector;->lambda$isSelected$0(Lorg/apache/tools/ant/types/selectors/FileSelector;Ljava/io/File;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
