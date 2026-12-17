###### Class org.eclipse.jgit.transport.PostUploadHookChain (org.eclipse.jgit.transport.PostUploadHookChain)
.class public Lorg/eclipse/jgit/transport/PostUploadHookChain;
.super Ljava/lang/Object;
.source "PostUploadHookChain.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/PostUploadHook;


# instance fields
.field private final hooks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/PostUploadHook;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/PostUploadHook;",
            ">;)V"
        }
    .end annotation

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/PostUploadHookChain;->hooks:Ljava/util/List;

    return-void
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/transport/PostUploadHook;)Z
    .registers 2

    .line 71
    sget-object v0, Lorg/eclipse/jgit/transport/PostUploadHook;->NULL:Lorg/eclipse/jgit/transport/PostUploadHook;

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static newChain(Ljava/util/List;)Lorg/eclipse/jgit/transport/PostUploadHook;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/PostUploadHook;",
            ">;)",
            "Lorg/eclipse/jgit/transport/PostUploadHook;"
        }
    .end annotation

    .line 70
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    .line 71
    new-instance v0, Lorg/eclipse/jgit/transport/PostUploadHookChain$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/PostUploadHookChain$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 72
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 74
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 75
    sget-object p0, Lorg/eclipse/jgit/transport/PostUploadHook;->NULL:Lorg/eclipse/jgit/transport/PostUploadHook;

    return-object p0

    .line 76
    :cond_20
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2f

    const/4 v0, 0x0

    .line 77
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/PostUploadHook;

    return-object p0

    .line 79
    :cond_2f
    new-instance v0, Lorg/eclipse/jgit/transport/PostUploadHookChain;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/PostUploadHookChain;-><init>(Ljava/util/List;)V

    return-object v0
.end method


# virtual methods
.method public onPostUpload(Lorg/eclipse/jgit/storage/pack/PackStatistics;)V
    .registers 4

    .line 86
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PostUploadHookChain;->hooks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/PostUploadHook;

    .line 87
    invoke-interface {v1, p1}, Lorg/eclipse/jgit/transport/PostUploadHook;->onPostUpload(Lorg/eclipse/jgit/storage/pack/PackStatistics;)V

    goto :goto_6
.end method

###### Class org.eclipse.jgit.transport.PostUploadHookChain$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.PostUploadHookChain$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/PostUploadHookChain$$ExternalSyntheticLambda0;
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

    check-cast p1, Lorg/eclipse/jgit/transport/PostUploadHook;

    invoke-static {p1}, Lorg/eclipse/jgit/transport/PostUploadHookChain;->lambda$0(Lorg/eclipse/jgit/transport/PostUploadHook;)Z

    move-result p1

    return p1
.end method
