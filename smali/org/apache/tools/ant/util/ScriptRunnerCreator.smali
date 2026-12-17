###### Class org.apache.tools.ant.util.ScriptRunnerCreator (org.apache.tools.ant.util.ScriptRunnerCreator)
.class public Lorg/apache/tools/ant/util/ScriptRunnerCreator;
.super Ljava/lang/Object;
.source "ScriptRunnerCreator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;
    }
.end annotation


# static fields
.field private static final BSF_MANAGER:Ljava/lang/String; = "org.apache.bsf.BSFManager"

.field private static final BSF_PACK:Ljava/lang/String; = "org.apache.bsf"

.field private static final BSF_RUNNER:Ljava/lang/String; = "org.apache.tools.ant.util.optional.ScriptRunner"

.field private static final JAVAX_MANAGER:Ljava/lang/String; = "javax.script.ScriptEngineManager"

.field private static final JAVAX_RUNNER:Ljava/lang/String; = "org.apache.tools.ant.util.optional.JavaxScriptRunner"

.field private static final RUNNER_FACTORIES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/apache/tools/ant/util/ScriptManager;",
            "Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;",
            ">;"
        }
    .end annotation
.end field

.field private static final UTIL_OPT:Ljava/lang/String; = "org.apache.tools.ant.util.optional"


# instance fields
.field private project:Lorg/apache/tools/ant/Project;


# direct methods
.method public static synthetic $r8$lambda$pfC1xiGD6e701tTJG2wYcfBf7xU(Ljava/lang/Object;)Z
    .registers 1

    invoke-static {p0}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 86
    new-instance v0, Ljava/util/EnumMap;

    const-class v1, Lorg/apache/tools/ant/util/ScriptManager;

    invoke-direct {v0, v1}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 88
    sget-object v1, Lorg/apache/tools/ant/util/ScriptManager;->bsf:Lorg/apache/tools/ant/util/ScriptManager;

    new-instance v2, Lorg/apache/tools/ant/util/ScriptRunnerCreator$1;

    const-string v3, "org.apache.bsf.BSFManager"

    const-string v4, "org.apache.tools.ant.util.optional.ScriptRunner"

    invoke-direct {v2, v3, v4}, Lorg/apache/tools/ant/util/ScriptRunnerCreator$1;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    sget-object v1, Lorg/apache/tools/ant/util/ScriptManager;->javax:Lorg/apache/tools/ant/util/ScriptManager;

    new-instance v2, Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;

    const-string v3, "javax.script.ScriptEngineManager"

    const-string v4, "org.apache.tools.ant.util.optional.JavaxScriptRunner"

    invoke-direct {v2, v3, v4}, Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->RUNNER_FACTORIES:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Lorg/apache/tools/ant/Project;)V
    .registers 2

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 111
    iput-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->project:Lorg/apache/tools/ant/Project;

    return-void
.end method

.method static synthetic lambda$createRunner$1(Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;)Ljava/lang/String;
    .registers 1

    .line 161
    iget-object p0, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;->managerClass:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic lambda$createRunner$2(Ljava/util/Set;)Lorg/apache/tools/ant/BuildException;
    .registers 5

    .line 160
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    .line 161
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    sget-object v1, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->RUNNER_FACTORIES:Ljava/util/Map;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda0;-><init>(Ljava/util/Map;)V

    invoke-interface {p0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    const-string v1, "Unable to load script engine manager ("

    const-string v2, ")"

    const-string/jumbo v3, "|"

    .line 162
    invoke-static {v3, v1, v2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v1

    .line 161
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public declared-synchronized createRunner(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)Lorg/apache/tools/ant/util/ScriptRunnerBase;
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    monitor-enter p0

    .line 126
    :try_start_1
    invoke-static {p1}, Lorg/apache/tools/ant/util/ScriptManager;->valueOf(Ljava/lang/String;)Lorg/apache/tools/ant/util/ScriptManager;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->createRunner(Lorg/apache/tools/ant/util/ScriptManager;Ljava/lang/String;Ljava/lang/ClassLoader;)Lorg/apache/tools/ant/util/ScriptRunnerBase;

    move-result-object p1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    monitor-exit p0

    return-object p1

    :catchall_b
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized createRunner(Lorg/apache/tools/ant/util/ScriptManager;Ljava/lang/String;Ljava/lang/ClassLoader;)Lorg/apache/tools/ant/util/ScriptRunnerBase;
    .registers 7

    const-string v0, "Unsupported language prefix "

    monitor-enter p0

    if-eqz p2, :cond_62

    if-eqz p1, :cond_4f

    .line 152
    :try_start_7
    sget-object v0, Lorg/apache/tools/ant/util/ScriptManager;->auto:Lorg/apache/tools/ant/util/ScriptManager;

    if-ne p1, v0, :cond_16

    .line 153
    sget-object p1, Lorg/apache/tools/ant/util/ScriptManager;->auto:Lorg/apache/tools/ant/util/ScriptManager;

    invoke-static {p1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p1

    invoke-static {p1}, Ljava/util/EnumSet;->complementOf(Ljava/util/EnumSet;)Ljava/util/EnumSet;

    move-result-object p1

    goto :goto_1a

    .line 155
    :cond_16
    invoke-static {p1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p1

    .line 157
    :goto_1a
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    sget-object v1, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->RUNNER_FACTORIES:Ljava/util/Map;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda0;-><init>(Ljava/util/Map;)V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p2, p3}, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda2;-><init>(Lorg/apache/tools/ant/util/ScriptRunnerCreator;Ljava/lang/String;Ljava/lang/ClassLoader;)V

    .line 158
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p2

    new-instance p3, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda3;

    invoke-direct {p3}, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {p2, p3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p2

    .line 159
    invoke-interface {p2}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p2

    new-instance p3, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda4;

    invoke-direct {p3, p1}, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda4;-><init>(Ljava/util/Set;)V

    .line 160
    invoke-virtual {p2, p3}, Ljava/util/Optional;->orElseThrow(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/apache/tools/ant/util/ScriptRunnerBase;
    :try_end_4d
    .catchall {:try_start_7 .. :try_end_4d} :catchall_6a

    .line 157
    monitor-exit p0

    return-object p1

    .line 144
    :cond_4f
    :try_start_4f
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 141
    :cond_62
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string p2, "script language must be specified"

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_6a
    .catchall {:try_start_4f .. :try_end_6a} :catchall_6a

    :catchall_6a
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method synthetic lambda$createRunner$0$org-apache-tools-ant-util-ScriptRunnerCreator(Ljava/lang/String;Ljava/lang/ClassLoader;Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;)Lorg/apache/tools/ant/util/ScriptRunnerBase;
    .registers 5

    .line 158
    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->project:Lorg/apache/tools/ant/Project;

    invoke-virtual {p3, v0, p1, p2}, Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;->getRunner(Lorg/apache/tools/ant/Project;Ljava/lang/String;Ljava/lang/ClassLoader;)Lorg/apache/tools/ant/util/ScriptRunnerBase;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.util.ScriptRunnerCreator.AnonymousClass1 (org.apache.tools.ant.util.ScriptRunnerCreator$1)
.class Lorg/apache/tools/ant/util/ScriptRunnerCreator$1;
.super Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;
.source "ScriptRunnerCreator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/util/ScriptRunnerCreator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 88
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method validateManager(Lorg/apache/tools/ant/Project;Ljava/lang/String;Ljava/lang/ClassLoader;)Z
    .registers 4

    const-string p1, "org.apache.bsf.BSFManager"

    .line 91
    invoke-static {p1}, Lorg/apache/tools/ant/util/LoaderUtils;->classNameToResource(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/ClassLoader;->getResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object p1

    if-nez p1, :cond_e

    const/4 p1, 0x0

    return p1

    .line 94
    :cond_e
    new-instance p1, Lorg/apache/tools/ant/util/ScriptFixBSFPath;

    invoke-direct {p1}, Lorg/apache/tools/ant/util/ScriptFixBSFPath;-><init>()V

    invoke-virtual {p1, p3, p2}, Lorg/apache/tools/ant/util/ScriptFixBSFPath;->fixClassLoader(Ljava/lang/ClassLoader;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

###### Class org.apache.tools.ant.util.ScriptRunnerCreator.ScriptRunnerFactory (org.apache.tools.ant.util.ScriptRunnerCreator$ScriptRunnerFactory)
.class Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;
.super Ljava/lang/Object;
.source "ScriptRunnerCreator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/util/ScriptRunnerCreator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ScriptRunnerFactory"
.end annotation


# instance fields
.field final managerClass:Ljava/lang/String;

.field final runnerClass:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;->managerClass:Ljava/lang/String;

    .line 43
    iput-object p2, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;->runnerClass:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method getRunner(Lorg/apache/tools/ant/Project;Ljava/lang/String;Ljava/lang/ClassLoader;)Lorg/apache/tools/ant/util/ScriptRunnerBase;
    .registers 7

    .line 56
    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;->validateManager(Lorg/apache/tools/ant/Project;Ljava/lang/String;Ljava/lang/ClassLoader;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p1, 0x0

    return-object p1

    .line 61
    :cond_8
    :try_start_8
    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;->runnerClass:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {v0, v1, p3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lorg/apache/tools/ant/util/ScriptRunnerBase;

    .line 62
    invoke-virtual {v0, v1}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/util/ScriptRunnerBase;

    .line 64
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->setProject(Lorg/apache/tools/ant/Project;)V
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_27} :catch_2e

    .line 68
    invoke-virtual {v0, p2}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->setLanguage(Ljava/lang/String;)V

    .line 69
    invoke-virtual {v0, p3}, Lorg/apache/tools/ant/util/ScriptRunnerBase;->setScriptClassLoader(Ljava/lang/ClassLoader;)V

    return-object v0

    :catch_2e
    move-exception p1

    .line 66
    invoke-static {p1}, Lorg/apache/tools/ant/util/ReflectUtil;->toBuildException(Ljava/lang/Exception;)Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method validateManager(Lorg/apache/tools/ant/Project;Ljava/lang/String;Ljava/lang/ClassLoader;)Z
    .registers 4

    .line 48
    :try_start_0
    iget-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;->managerClass:Ljava/lang/String;

    const/4 p2, 0x1

    invoke-static {p1, p2, p3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_7

    return p2

    :catch_7
    const/4 p1, 0x0

    return p1
.end method

###### Class org.apache.tools.ant.util.ScriptRunnerCreator$$ExternalSyntheticLambda1 (org.apache.tools.ant.util.ScriptRunnerCreator$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda1;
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

    check-cast p1, Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;

    invoke-static {p1}, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->lambda$createRunner$1(Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.util.ScriptRunnerCreator$$ExternalSyntheticLambda2 (org.apache.tools.ant.util.ScriptRunnerCreator$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/util/ScriptRunnerCreator;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/ClassLoader;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/util/ScriptRunnerCreator;Ljava/lang/String;Ljava/lang/ClassLoader;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda2;->f$0:Lorg/apache/tools/ant/util/ScriptRunnerCreator;

    iput-object p2, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda2;->f$2:Ljava/lang/ClassLoader;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda2;->f$0:Lorg/apache/tools/ant/util/ScriptRunnerCreator;

    iget-object v1, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda2;->f$2:Ljava/lang/ClassLoader;

    check-cast p1, Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;

    invoke-virtual {v0, v1, v2, p1}, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->lambda$createRunner$0$org-apache-tools-ant-util-ScriptRunnerCreator(Ljava/lang/String;Ljava/lang/ClassLoader;Lorg/apache/tools/ant/util/ScriptRunnerCreator$ScriptRunnerFactory;)Lorg/apache/tools/ant/util/ScriptRunnerBase;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.tools.ant.util.ScriptRunnerCreator$$ExternalSyntheticLambda3 (org.apache.tools.ant.util.ScriptRunnerCreator$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda3;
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

    check-cast p1, Lorg/apache/tools/ant/util/ScriptRunnerBase;

    invoke-static {p1}, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->$r8$lambda$pfC1xiGD6e701tTJG2wYcfBf7xU(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

###### Class org.apache.tools.ant.util.ScriptRunnerCreator$$ExternalSyntheticLambda4 (org.apache.tools.ant.util.ScriptRunnerCreator$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda4;->f$0:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lorg/apache/tools/ant/util/ScriptRunnerCreator$$ExternalSyntheticLambda4;->f$0:Ljava/util/Set;

    invoke-static {v0}, Lorg/apache/tools/ant/util/ScriptRunnerCreator;->lambda$createRunner$2(Ljava/util/Set;)Lorg/apache/tools/ant/BuildException;

    move-result-object v0

    return-object v0
.end method
