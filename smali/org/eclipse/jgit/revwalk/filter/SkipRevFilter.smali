###### Class org.eclipse.jgit.revwalk.filter.SkipRevFilter (org.eclipse.jgit.revwalk.filter.SkipRevFilter)
.class public Lorg/eclipse/jgit/revwalk/filter/SkipRevFilter;
.super Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.source "SkipRevFilter.java"


# instance fields
.field private count:I

.field private final skip:I


# direct methods
.method private constructor <init>(I)V
    .registers 2

    .line 44
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;-><init>()V

    .line 45
    iput p1, p0, Lorg/eclipse/jgit/revwalk/filter/SkipRevFilter;->skip:I

    return-void
.end method

.method public static create(I)Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 2

    if-ltz p0, :cond_8

    .line 41
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/SkipRevFilter;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/revwalk/filter/SkipRevFilter;-><init>(I)V

    return-object v0

    .line 39
    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 40
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->skipMustBeNonNegative:Ljava/lang/String;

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/filter/SkipRevFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 3

    .line 61
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/SkipRevFilter;

    iget v1, p0, Lorg/eclipse/jgit/revwalk/filter/SkipRevFilter;->skip:I

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/filter/SkipRevFilter;-><init>(I)V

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

    .line 53
    iget p1, p0, Lorg/eclipse/jgit/revwalk/filter/SkipRevFilter;->skip:I

    iget p2, p0, Lorg/eclipse/jgit/revwalk/filter/SkipRevFilter;->count:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, Lorg/eclipse/jgit/revwalk/filter/SkipRevFilter;->count:I

    if-le p1, p2, :cond_c

    const/4 p1, 0x0

    return p1

    :cond_c
    const/4 p1, 0x1

    return p1
.end method
