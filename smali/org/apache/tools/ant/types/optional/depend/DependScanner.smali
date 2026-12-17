###### Class org.apache.tools.ant.types.optional.depend.DependScanner (org.apache.tools.ant.types.optional.depend.DependScanner)
.class public Lorg/apache/tools/ant/types/optional/depend/DependScanner;
.super Lorg/apache/tools/ant/DirectoryScanner;
.source "DependScanner.java"


# static fields
.field public static final DEFAULT_ANALYZER_CLASS:Ljava/lang/String; = "org.apache.tools.ant.util.depend.bcel.FullAnalyzer"


# instance fields
.field private additionalBaseDirs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private included:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private parentScanner:Lorg/apache/tools/ant/DirectoryScanner;

.field private rootClasses:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$tu2VaFWXfacdzdIVCJR4k5PN9jE(Ljava/io/File;)Ljava/lang/String;
    .registers 1

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lorg/apache/tools/ant/DirectoryScanner;)V
    .registers 3

    .line 68
    invoke-direct {p0}, Lorg/apache/tools/ant/DirectoryScanner;-><init>()V

    .line 52
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->additionalBaseDirs:Ljava/util/Vector;

    .line 69
    iput-object p1, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->parentScanner:Lorg/apache/tools/ant/DirectoryScanner;

    return-void
.end method

.method static synthetic lambda$scan$0(Ljava/lang/String;)Lorg/apache/tools/ant/types/Path;
    .registers 3

    .line 121
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic lambda$scan$1(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0x2e

    sget-char v2, Ljava/io/File;->separatorChar:C

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".class"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public addBasedir(Ljava/io/File;)V
    .registers 3

    .line 221
    iget-object v0, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->additionalBaseDirs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addDefaultExcludes()V
    .registers 1

    return-void
.end method

.method public getExcludedDirectories()[Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getExcludedFiles()[Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getIncludedDirectories()[Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method

.method public getIncludedDirsCount()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getIncludedFiles()[Ljava/lang/String;
    .registers 3

    .line 88
    iget-object v0, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->included:Ljava/util/Vector;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->getIncludedFilesCount()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public declared-synchronized getIncludedFilesCount()I
    .registers 2

    monitor-enter p0

    .line 94
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->included:Ljava/util/Vector;

    if-eqz v0, :cond_b

    .line 97
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_11

    monitor-exit p0

    return v0

    .line 95
    :cond_b
    :try_start_b
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
    :try_end_11
    .catchall {:try_start_b .. :try_end_11} :catchall_11

    :catchall_11
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getNotIncludedDirectories()[Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getNotIncludedFiles()[Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method synthetic lambda$scan$2$org-apache-tools-ant-types-optional-depend-DependScanner(Ljava/util/Set;Ljava/lang/String;)Z
    .registers 5

    .line 131
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->basedir:Ljava/io/File;

    invoke-direct {v0, v1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    const/4 p1, 0x1

    goto :goto_16

    :cond_15
    const/4 p1, 0x0

    :goto_16
    return p1
.end method

.method synthetic lambda$scan$3$org-apache-tools-ant-types-optional-depend-DependScanner(Ljava/lang/String;)V
    .registers 3

    .line 132
    iget-object v0, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->included:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public declared-synchronized scan()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    monitor-enter p0

    .line 107
    :try_start_1
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->included:Ljava/util/Vector;

    const-string v0, "org.apache.tools.ant.util.depend.bcel.FullAnalyzer"
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_9a

    .line 112
    :try_start_a
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;

    .line 113
    invoke-virtual {v0, v1}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v0

    .line 114
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_1a} :catch_91
    .catchall {:try_start_a .. :try_end_1a} :catchall_9a

    .line 119
    :try_start_1a
    new-instance v1, Lorg/apache/tools/ant/types/Path;

    iget-object v2, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->basedir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v3, v2}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;->addClassPath(Lorg/apache/tools/ant/types/Path;)V

    .line 120
    iget-object v1, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->additionalBaseDirs:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda1;-><init>()V

    .line 121
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda2;-><init>(Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;)V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 123
    iget-object v1, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->rootClasses:Ljava/util/Vector;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0}, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda3;-><init>(Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;)V

    invoke-virtual {v1, v2}, Ljava/util/Vector;->forEach(Ljava/util/function/Consumer;)V

    .line 125
    iget-object v1, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->parentScanner:Lorg/apache/tools/ant/DirectoryScanner;

    invoke-virtual {v1}, Lorg/apache/tools/ant/DirectoryScanner;->getIncludedFiles()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 126
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    .line 129
    invoke-interface {v0}, Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;->getClassDependencies()Ljava/util/Enumeration;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/util/StreamUtils;->enumerationAsStream(Ljava/util/Enumeration;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda4;

    invoke-direct {v2}, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda4;-><init>()V

    .line 130
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v1}, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda5;-><init>(Lorg/apache/tools/ant/types/optional/depend/DependScanner;Ljava/util/Set;)V

    .line 131
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda6;-><init>(Lorg/apache/tools/ant/types/optional/depend/DependScanner;)V

    .line 132
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V
    :try_end_8f
    .catchall {:try_start_1a .. :try_end_8f} :catchall_9a

    .line 133
    monitor-exit p0

    return-void

    :catch_91
    move-exception v0

    .line 116
    :try_start_92
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    const-string v2, "Unable to load dependency analyzer: org.apache.tools.ant.util.depend.bcel.FullAnalyzer"

    invoke-direct {v1, v2, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_9a
    .catchall {:try_start_92 .. :try_end_9a} :catchall_9a

    :catchall_9a
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public setCaseSensitive(Z)V
    .registers 2

    return-void
.end method

.method public setExcludes([Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public setIncludes([Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public declared-synchronized setRootClasses(Ljava/util/Vector;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    .line 78
    :try_start_1
    iput-object p1, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->rootClasses:Ljava/util/Vector;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    .line 79
    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    monitor-exit p0

    throw p1
.end method

###### Class org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda0 (org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda0;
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

    check-cast p1, Ljava/io/File;

    invoke-static {p1}, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->$r8$lambda$tu2VaFWXfacdzdIVCJR4k5PN9jE(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda1 (org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda1;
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

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->lambda$scan$0(Ljava/lang/String;)Lorg/apache/tools/ant/types/Path;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda2 (org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda2;->f$0:Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda2;->f$0:Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;

    check-cast p1, Lorg/apache/tools/ant/types/Path;

    invoke-interface {v0, p1}, Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;->addClassPath(Lorg/apache/tools/ant/types/Path;)V

    return-void
.end method

###### Class org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda3 (org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda3;->f$0:Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda3;->f$0:Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;

    check-cast p1, Ljava/lang/String;

    invoke-interface {v0, p1}, Lorg/apache/tools/ant/util/depend/DependencyAnalyzer;->addRootClass(Ljava/lang/String;)V

    return-void
.end method

###### Class org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda4 (org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda4;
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

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->lambda$scan$1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda5 (org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda5)
.class public final synthetic Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/types/optional/depend/DependScanner;

.field public final synthetic f$1:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/types/optional/depend/DependScanner;Ljava/util/Set;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda5;->f$0:Lorg/apache/tools/ant/types/optional/depend/DependScanner;

    iput-object p2, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda5;->f$1:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda5;->f$0:Lorg/apache/tools/ant/types/optional/depend/DependScanner;

    iget-object v1, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda5;->f$1:Ljava/util/Set;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->lambda$scan$2$org-apache-tools-ant-types-optional-depend-DependScanner(Ljava/util/Set;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda6 (org.apache.tools.ant.types.optional.depend.DependScanner$$ExternalSyntheticLambda6)
.class public final synthetic Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/types/optional/depend/DependScanner;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/types/optional/depend/DependScanner;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda6;->f$0:Lorg/apache/tools/ant/types/optional/depend/DependScanner;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/apache/tools/ant/types/optional/depend/DependScanner$$ExternalSyntheticLambda6;->f$0:Lorg/apache/tools/ant/types/optional/depend/DependScanner;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/optional/depend/DependScanner;->lambda$scan$3$org-apache-tools-ant-types-optional-depend-DependScanner(Ljava/lang/String;)V

    return-void
.end method
