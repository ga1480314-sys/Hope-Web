###### Class org.eclipse.jgit.revwalk.filter.MaxCountRevFilter (org.eclipse.jgit.revwalk.filter.MaxCountRevFilter)
.class public Lorg/eclipse/jgit/revwalk/filter/MaxCountRevFilter;
.super Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.source "MaxCountRevFilter.java"


# instance fields
.field private count:I

.field private maxCount:I


# direct methods
.method private constructor <init>(I)V
    .registers 3

    .line 44
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput v0, p0, Lorg/eclipse/jgit/revwalk/filter/MaxCountRevFilter;->count:I

    .line 46
    iput p1, p0, Lorg/eclipse/jgit/revwalk/filter/MaxCountRevFilter;->maxCount:I

    return-void
.end method

.method public static create(I)Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 2

    if-ltz p0, :cond_8

    .line 41
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/MaxCountRevFilter;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/revwalk/filter/MaxCountRevFilter;-><init>(I)V

    return-object v0

    .line 39
    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 40
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->maxCountMustBeNonNegative:Ljava/lang/String;

    .line 39
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/filter/MaxCountRevFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 3

    .line 63
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/MaxCountRevFilter;

    iget v1, p0, Lorg/eclipse/jgit/revwalk/filter/MaxCountRevFilter;->maxCount:I

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/filter/MaxCountRevFilter;-><init>(I)V

    return-object v0
.end method

.method public include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/StopWalkException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    iget p1, p0, Lorg/eclipse/jgit/revwalk/filter/MaxCountRevFilter;->count:I

    const/4 p2, 0x1

    add-int/2addr p1, p2

    iput p1, p0, Lorg/eclipse/jgit/revwalk/filter/MaxCountRevFilter;->count:I

    .line 55
    iget v0, p0, Lorg/eclipse/jgit/revwalk/filter/MaxCountRevFilter;->maxCount:I

    if-gt p1, v0, :cond_b

    return p2

    .line 56
    :cond_b
    sget-object p1, Lorg/eclipse/jgit/errors/StopWalkException;->INSTANCE:Lorg/eclipse/jgit/errors/StopWalkException;

    throw p1
.end method
