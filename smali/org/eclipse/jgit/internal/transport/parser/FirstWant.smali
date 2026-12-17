###### Class org.eclipse.jgit.internal.transport.parser.FirstWant (org.eclipse.jgit.internal.transport.parser.FirstWant)
.class public Lorg/eclipse/jgit/internal/transport/parser/FirstWant;
.super Ljava/lang/Object;
.source "FirstWant.java"


# static fields
.field private static final AGENT_PREFIX:Ljava/lang/String; = "agent="


# instance fields
.field private final agent:Ljava/lang/String;
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation
.end field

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
.method private constructor <init>(Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;)V
    .registers 4
    .param p3    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    iput-object p1, p0, Lorg/eclipse/jgit/internal/transport/parser/FirstWant;->line:Ljava/lang/String;

    .line 90
    iput-object p2, p0, Lorg/eclipse/jgit/internal/transport/parser/FirstWant;->capabilities:Ljava/util/Set;

    .line 91
    iput-object p3, p0, Lorg/eclipse/jgit/internal/transport/parser/FirstWant;->agent:Ljava/lang/String;

    return-void
.end method

.method public static fromLine(Ljava/lang/String;)Lorg/eclipse/jgit/internal/transport/parser/FirstWant;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;
        }
    .end annotation

    .line 62
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x2d

    if-le v0, v2, :cond_53

    .line 63
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v3, " "

    .line 64
    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_47

    const/4 v4, 0x1

    .line 67
    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 69
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 70
    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v3, v0

    const/4 v5, 0x0

    move v6, v5

    :goto_26
    if-lt v6, v3, :cond_31

    .line 77
    invoke-virtual {p0, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 78
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    goto :goto_57

    .line 70
    :cond_31
    aget-object v7, v0, v6

    const-string v8, "agent="

    .line 71
    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_41

    const/4 v1, 0x6

    .line 72
    invoke-virtual {v7, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_44

    .line 74
    :cond_41
    invoke-virtual {v4, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :goto_44
    add-int/lit8 v6, v6, 0x1

    goto :goto_26

    .line 65
    :cond_47
    new-instance p0, Lorg/eclipse/jgit/errors/PackProtocolException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->wantNoSpaceWithCapabilities:Ljava/lang/String;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 81
    :cond_53
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    .line 84
    :goto_57
    new-instance v2, Lorg/eclipse/jgit/internal/transport/parser/FirstWant;

    invoke-direct {v2, p0, v0, v1}, Lorg/eclipse/jgit/internal/transport/parser/FirstWant;-><init>(Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;)V

    return-object v2
.end method


# virtual methods
.method public getAgent()Ljava/lang/String;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 110
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/parser/FirstWant;->agent:Ljava/lang/String;

    return-object v0
.end method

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

    .line 104
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/parser/FirstWant;->capabilities:Ljava/util/Set;

    return-object v0
.end method

.method public getLine()Ljava/lang/String;
    .registers 2

    .line 96
    iget-object v0, p0, Lorg/eclipse/jgit/internal/transport/parser/FirstWant;->line:Ljava/lang/String;

    return-object v0
.end method
