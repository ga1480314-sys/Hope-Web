###### Class org.eclipse.jgit.treewalk.filter.PathSuffixFilter (org.eclipse.jgit.treewalk.filter.PathSuffixFilter)
.class public Lorg/eclipse/jgit/treewalk/filter/PathSuffixFilter;
.super Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
.source "PathSuffixFilter.java"


# instance fields
.field final pathRaw:[B

.field final pathStr:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 54
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;-><init>()V

    .line 55
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/filter/PathSuffixFilter;->pathStr:Ljava/lang/String;

    .line 56
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/filter/PathSuffixFilter;->pathRaw:[B

    return-void
.end method

.method public static create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathSuffixFilter;
    .registers 2

    .line 46
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_c

    .line 48
    new-instance v0, Lorg/eclipse/jgit/treewalk/filter/PathSuffixFilter;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/treewalk/filter/PathSuffixFilter;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 47
    :cond_c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->emptyPathNotPermitted:Ljava/lang/String;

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/filter/PathSuffixFilter;->clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 1

    return-object p0
.end method

.method public include(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->isSubtree()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x1

    return p1

    .line 72
    :cond_8
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/PathSuffixFilter;->pathRaw:[B

    array-length v1, v0

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->isPathSuffix([BI)Z

    move-result p1

    return p1
.end method

.method public matchFilter(Lorg/eclipse/jgit/treewalk/TreeWalk;)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->isSubtree()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, -0x1

    return p1

    .line 82
    :cond_8
    invoke-super {p0, p1}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->matchFilter(Lorg/eclipse/jgit/treewalk/TreeWalk;)I

    move-result p1

    return p1
.end method

.method public shouldBeRecursive()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
