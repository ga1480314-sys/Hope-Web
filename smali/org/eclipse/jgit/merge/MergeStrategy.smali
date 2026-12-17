###### Class org.eclipse.jgit.merge.MergeStrategy (org.eclipse.jgit.merge.MergeStrategy)
.class public abstract Lorg/eclipse/jgit/merge/MergeStrategy;
.super Ljava/lang/Object;
.source "MergeStrategy.java"


# static fields
.field public static final OURS:Lorg/eclipse/jgit/merge/MergeStrategy;

.field public static final RECURSIVE:Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;

.field public static final RESOLVE:Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;

.field public static final SIMPLE_TWO_WAY_IN_CORE:Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;

.field private static final STRATEGIES:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/merge/MergeStrategy;",
            ">;"
        }
    .end annotation
.end field

.field public static final THEIRS:Lorg/eclipse/jgit/merge/MergeStrategy;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 31
    new-instance v0, Lorg/eclipse/jgit/merge/StrategyOneSided;

    const-string v1, "ours"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/merge/StrategyOneSided;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/eclipse/jgit/merge/MergeStrategy;->OURS:Lorg/eclipse/jgit/merge/MergeStrategy;

    .line 34
    new-instance v1, Lorg/eclipse/jgit/merge/StrategyOneSided;

    const-string v2, "theirs"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lorg/eclipse/jgit/merge/StrategyOneSided;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/eclipse/jgit/merge/MergeStrategy;->THEIRS:Lorg/eclipse/jgit/merge/MergeStrategy;

    .line 37
    new-instance v2, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore;

    invoke-direct {v2}, Lorg/eclipse/jgit/merge/StrategySimpleTwoWayInCore;-><init>()V

    sput-object v2, Lorg/eclipse/jgit/merge/MergeStrategy;->SIMPLE_TWO_WAY_IN_CORE:Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;

    .line 43
    new-instance v3, Lorg/eclipse/jgit/merge/StrategyResolve;

    invoke-direct {v3}, Lorg/eclipse/jgit/merge/StrategyResolve;-><init>()V

    sput-object v3, Lorg/eclipse/jgit/merge/MergeStrategy;->RESOLVE:Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;

    .line 50
    new-instance v4, Lorg/eclipse/jgit/merge/StrategyRecursive;

    invoke-direct {v4}, Lorg/eclipse/jgit/merge/StrategyRecursive;-><init>()V

    sput-object v4, Lorg/eclipse/jgit/merge/MergeStrategy;->RECURSIVE:Lorg/eclipse/jgit/merge/ThreeWayMergeStrategy;

    .line 52
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    sput-object v5, Lorg/eclipse/jgit/merge/MergeStrategy;->STRATEGIES:Ljava/util/HashMap;

    .line 55
    invoke-static {v0}, Lorg/eclipse/jgit/merge/MergeStrategy;->register(Lorg/eclipse/jgit/merge/MergeStrategy;)V

    .line 56
    invoke-static {v1}, Lorg/eclipse/jgit/merge/MergeStrategy;->register(Lorg/eclipse/jgit/merge/MergeStrategy;)V

    .line 57
    invoke-static {v2}, Lorg/eclipse/jgit/merge/MergeStrategy;->register(Lorg/eclipse/jgit/merge/MergeStrategy;)V

    .line 58
    invoke-static {v3}, Lorg/eclipse/jgit/merge/MergeStrategy;->register(Lorg/eclipse/jgit/merge/MergeStrategy;)V

    .line 59
    invoke-static {v4}, Lorg/eclipse/jgit/merge/MergeStrategy;->register(Lorg/eclipse/jgit/merge/MergeStrategy;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized get(Ljava/lang/String;)Lorg/eclipse/jgit/merge/MergeStrategy;
    .registers 3

    const-class v0, Lorg/eclipse/jgit/merge/MergeStrategy;

    monitor-enter v0

    .line 100
    :try_start_3
    sget-object v1, Lorg/eclipse/jgit/merge/MergeStrategy;->STRATEGIES:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/merge/MergeStrategy;
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_d

    monitor-exit v0

    return-object p0

    :catchall_d
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized get()[Lorg/eclipse/jgit/merge/MergeStrategy;
    .registers 3

    const-class v0, Lorg/eclipse/jgit/merge/MergeStrategy;

    monitor-enter v0

    .line 111
    :try_start_3
    sget-object v1, Lorg/eclipse/jgit/merge/MergeStrategy;->STRATEGIES:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v2

    new-array v2, v2, [Lorg/eclipse/jgit/merge/MergeStrategy;

    .line 112
    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_14

    .line 113
    monitor-exit v0

    return-object v2

    :catchall_14
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized register(Ljava/lang/String;Lorg/eclipse/jgit/merge/MergeStrategy;)V
    .registers 6

    const-class v0, Lorg/eclipse/jgit/merge/MergeStrategy;

    monitor-enter v0

    .line 86
    :try_start_3
    sget-object v1, Lorg/eclipse/jgit/merge/MergeStrategy;->STRATEGIES:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    .line 89
    invoke-virtual {v1, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_26

    .line 90
    monitor-exit v0

    return-void

    .line 87
    :cond_10
    :try_start_10
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 88
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->mergeStrategyAlreadyExistsAsDefault:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    .line 87
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_26
    .catchall {:try_start_10 .. :try_end_26} :catchall_26

    :catchall_26
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static register(Lorg/eclipse/jgit/merge/MergeStrategy;)V
    .registers 2

    .line 71
    invoke-virtual {p0}, Lorg/eclipse/jgit/merge/MergeStrategy;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lorg/eclipse/jgit/merge/MergeStrategy;->register(Ljava/lang/String;Lorg/eclipse/jgit/merge/MergeStrategy;)V

    return-void
.end method


# virtual methods
.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract newMerger(Lorg/eclipse/jgit/lib/ObjectInserter;Lorg/eclipse/jgit/lib/Config;)Lorg/eclipse/jgit/merge/Merger;
.end method

.method public abstract newMerger(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/merge/Merger;
.end method

.method public abstract newMerger(Lorg/eclipse/jgit/lib/Repository;Z)Lorg/eclipse/jgit/merge/Merger;
.end method
