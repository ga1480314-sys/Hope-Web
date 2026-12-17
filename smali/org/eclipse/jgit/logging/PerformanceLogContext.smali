###### Class org.eclipse.jgit.logging.PerformanceLogContext (org.eclipse.jgit.logging.PerformanceLogContext)
.class public Lorg/eclipse/jgit/logging/PerformanceLogContext;
.super Ljava/lang/Object;
.source "PerformanceLogContext.java"


# static fields
.field private static final INSTANCE:Lorg/eclipse/jgit/logging/PerformanceLogContext;

.field private static final eventRecords:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/logging/PerformanceLogRecord;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$gDKEcGxnaIgU7sqXbIS8kj9NQtE()Ljava/util/ArrayList;
    .registers 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 24
    new-instance v0, Lorg/eclipse/jgit/logging/PerformanceLogContext;

    invoke-direct {v0}, Lorg/eclipse/jgit/logging/PerformanceLogContext;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/logging/PerformanceLogContext;->INSTANCE:Lorg/eclipse/jgit/logging/PerformanceLogContext;

    .line 28
    new-instance v0, Lorg/eclipse/jgit/logging/PerformanceLogContext$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/logging/PerformanceLogContext$$ExternalSyntheticLambda0;-><init>()V

    new-instance v1, Lorg/eclipse/jgit/logging/PerformanceLogContext$$ExternalSyntheticThreadLocal1;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/logging/PerformanceLogContext$$ExternalSyntheticThreadLocal1;-><init>(Ljava/util/function/Supplier;)V

    .line 27
    sput-object v1, Lorg/eclipse/jgit/logging/PerformanceLogContext;->eventRecords:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lorg/eclipse/jgit/logging/PerformanceLogContext;
    .registers 1

    .line 39
    sget-object v0, Lorg/eclipse/jgit/logging/PerformanceLogContext;->INSTANCE:Lorg/eclipse/jgit/logging/PerformanceLogContext;

    return-object v0
.end method


# virtual methods
.method public addEvent(Lorg/eclipse/jgit/logging/PerformanceLogRecord;)V
    .registers 3

    .line 58
    sget-object v0, Lorg/eclipse/jgit/logging/PerformanceLogContext;->eventRecords:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public cleanEvents()V
    .registers 2

    .line 65
    sget-object v0, Lorg/eclipse/jgit/logging/PerformanceLogContext;->eventRecords:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    return-void
.end method

.method public getEventRecords()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/logging/PerformanceLogRecord;",
            ">;"
        }
    .end annotation

    .line 48
    sget-object v0, Lorg/eclipse/jgit/logging/PerformanceLogContext;->eventRecords:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.logging.PerformanceLogContext$$ExternalSyntheticLambda0 (org.eclipse.jgit.logging.PerformanceLogContext$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/logging/PerformanceLogContext$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    invoke-static {}, Lorg/eclipse/jgit/logging/PerformanceLogContext;->$r8$lambda$gDKEcGxnaIgU7sqXbIS8kj9NQtE()Ljava/util/ArrayList;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

###### Class org.eclipse.jgit.logging.PerformanceLogContext$$ExternalSyntheticThreadLocal1 (org.eclipse.jgit.logging.PerformanceLogContext$$ExternalSyntheticThreadLocal1)
.class public final synthetic Lorg/eclipse/jgit/logging/PerformanceLogContext$$ExternalSyntheticThreadLocal1;
.super Ljava/lang/ThreadLocal;
.source "D8$$SyntheticClass"


# annotations
.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    kind = 0x15
    versionHash = "b9fe669522e76a1913eadf452da56796d42e756f2af239d12ad6b753581fecaa"
.end annotation


# instance fields
.field public final synthetic initialValueSupplier:Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Supplier;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/logging/PerformanceLogContext$$ExternalSyntheticThreadLocal1;->initialValueSupplier:Ljava/util/function/Supplier;

    return-void
.end method


# virtual methods
.method protected synthetic initialValue()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lorg/eclipse/jgit/logging/PerformanceLogContext$$ExternalSyntheticThreadLocal1;->initialValueSupplier:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
