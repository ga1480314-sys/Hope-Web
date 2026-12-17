###### Class org.eclipse.jgit.internal.transport.parser.FirstCommand (org.eclipse.jgit.internal.transport.parser.FirstCommand)
.class public final Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;
.super Ljava/lang/Object;
.source "FirstCommand.java"


# instance fields
.field private final capabilities:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final line:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/util/Set;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;->line:Ljava/lang/String;

    .line 61
    iput-object p2, p0, Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;->capabilities:Ljava/util/Set;

    return-void
.end method

.method public static fromLine(Ljava/lang/String;)Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;
    .registers 5

    const/4 v0, 0x0

    .line 48
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_11

    .line 50
    new-instance v0, Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;-><init>(Ljava/lang/String;Ljava/util/Set;)V

    return-object v0

    :cond_11
    add-int/lit8 v2, v1, 0x1

    .line 53
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 54
    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    .line 55
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    .line 56
    new-instance v3, Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {v2}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    invoke-direct {v3, p0, v0}, Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;-><init>(Ljava/lang/String;Ljava/util/Set;)V

    return-object v3
.end method


# virtual methods
.method public getCapabilities()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;->capabilities:Ljava/util/Set;

    return-object v0
.end method

.method public getLine()Ljava/lang/String;
    .registers 2

    .line 67
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;->line:Ljava/lang/String;

    return-object v0
.end method
