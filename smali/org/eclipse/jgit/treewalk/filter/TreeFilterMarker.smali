###### Class org.eclipse.jgit.treewalk.filter.TreeFilterMarker (org.eclipse.jgit.treewalk.filter.TreeFilterMarker)
.class public Lorg/eclipse/jgit/treewalk/filter/TreeFilterMarker;
.super Ljava/lang/Object;
.source "TreeFilterMarker.java"


# instance fields
.field private final filters:[Lorg/eclipse/jgit/treewalk/filter/TreeFilter;


# direct methods
.method public constructor <init>([Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V
    .registers 7

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    array-length v0, p1

    const/4 v1, 0x0

    const/16 v2, 0x20

    if-gt v0, v2, :cond_13

    .line 50
    array-length v0, p1

    new-array v0, v0, [Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/TreeFilterMarker;->filters:[Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 51
    array-length v2, p1

    invoke-static {p1, v1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    .line 45
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 46
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->treeFilterMarkerTooManyFilters:Ljava/lang/String;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    .line 47
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v4, v1

    .line 48
    array-length p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x1

    aput-object p1, v4, v1

    .line 45
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getMarks(Lorg/eclipse/jgit/treewalk/TreeWalk;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 77
    :goto_2
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/filter/TreeFilterMarker;->filters:[Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    array-length v3, v2

    if-lt v0, v3, :cond_8

    return v1

    .line 78
    :cond_8
    aget-object v2, v2, v0

    if-eqz v2, :cond_1b

    .line 81
    :try_start_c
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->include(Lorg/eclipse/jgit/treewalk/TreeWalk;)Z

    move-result v2
    :try_end_10
    .catch Lorg/eclipse/jgit/errors/StopWalkException; {:try_start_c .. :try_end_10} :catch_16

    if-eqz v2, :cond_1b

    const/4 v2, 0x1

    shl-int/2addr v2, v0

    or-int/2addr v1, v2

    goto :goto_1b

    .line 87
    :catch_16
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/filter/TreeFilterMarker;->filters:[Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    const/4 v3, 0x0

    aput-object v3, v2, v0

    :cond_1b
    :goto_1b
    add-int/lit8 v0, v0, 0x1

    goto :goto_2
.end method
