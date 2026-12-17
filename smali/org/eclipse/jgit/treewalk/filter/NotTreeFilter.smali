###### Class org.eclipse.jgit.treewalk.filter.NotTreeFilter (org.eclipse.jgit.treewalk.filter.NotTreeFilter)
.class public Lorg/eclipse/jgit/treewalk/filter/NotTreeFilter;
.super Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
.source "NotTreeFilter.java"


# instance fields
.field private final a:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V
    .registers 2

    .line 37
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;-><init>()V

    .line 38
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/filter/NotTreeFilter;->a:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    return-void
.end method

.method public static create(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 2

    .line 32
    new-instance v0, Lorg/eclipse/jgit/treewalk/filter/NotTreeFilter;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/treewalk/filter/NotTreeFilter;-><init>(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    return-object v0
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/filter/NotTreeFilter;->clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 3

    .line 81
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/NotTreeFilter;->a:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    .line 82
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/NotTreeFilter;->a:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    if-ne v0, v1, :cond_c

    move-object v1, p0

    goto :goto_11

    :cond_c
    new-instance v1, Lorg/eclipse/jgit/treewalk/filter/NotTreeFilter;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/treewalk/filter/NotTreeFilter;-><init>(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    :goto_11
    return-object v1
.end method

.method public include(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/filter/NotTreeFilter;->matchFilter(Lorg/eclipse/jgit/treewalk/TreeWalk;)I

    move-result p1

    if-nez p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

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

    .line 60
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/NotTreeFilter;->a:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->matchFilter(Lorg/eclipse/jgit/treewalk/TreeWalk;)I

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_a

    return v0

    :cond_a
    if-ne p1, v0, :cond_e

    const/4 p1, 0x0

    return p1

    :cond_e
    const/4 p1, -0x1

    return p1
.end method

.method public negate()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 2

    .line 44
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/NotTreeFilter;->a:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    return-object v0
.end method

.method public shouldBeRecursive()Z
    .registers 2

    .line 75
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/NotTreeFilter;->a:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->shouldBeRecursive()Z

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NOT "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/NotTreeFilter;->a:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
