###### Class org.eclipse.jgit.treewalk.filter.PathFilter (org.eclipse.jgit.treewalk.filter.PathFilter)
.class public Lorg/eclipse/jgit/treewalk/filter/PathFilter;
.super Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
.source "PathFilter.java"


# instance fields
.field final pathRaw:[B

.field final pathStr:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 56
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;-><init>()V

    .line 57
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->pathStr:Ljava/lang/String;

    .line 58
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->pathRaw:[B

    return-void
.end method

.method public static create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;
    .registers 3

    :goto_0
    const-string v0, "/"

    .line 45
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_20

    .line 47
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_14

    .line 49
    new-instance v0, Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 48
    :cond_14
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->emptyPathNotPermitted:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 46
    :cond_20
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->clone()Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/treewalk/filter/PathFilter;
    .registers 1

    return-object p0
.end method

.method public bridge synthetic clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->clone()Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object v0

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .registers 2

    .line 67
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->pathStr:Ljava/lang/String;

    return-object v0
.end method

.method public include(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z
    .registers 2

    .line 73
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->matchFilter(Lorg/eclipse/jgit/treewalk/TreeWalk;)I

    move-result p1

    if-gtz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public isDone(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z
    .registers 3

    .line 114
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->pathRaw:[B

    array-length v0, v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathLength()I

    move-result p1

    if-ne v0, p1, :cond_b

    const/4 p1, 0x1

    return p1

    :cond_b
    const/4 p1, 0x0

    return p1
.end method

.method public matchFilter(Lorg/eclipse/jgit/treewalk/TreeWalk;)I
    .registers 4

    .line 79
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->pathRaw:[B

    array-length v1, v0

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->isPathMatch([BI)I

    move-result p1

    return p1
.end method

.method public shouldBeRecursive()Z
    .registers 7

    .line 85
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->pathRaw:[B

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-lt v3, v1, :cond_8

    return v2

    :cond_8
    aget-byte v4, v0, v3

    const/16 v5, 0x2f

    if-ne v4, v5, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    add-int/lit8 v3, v3, 0x1

    goto :goto_5
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PATH(\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->pathStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
