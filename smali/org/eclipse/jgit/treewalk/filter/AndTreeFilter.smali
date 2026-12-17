###### Class org.eclipse.jgit.treewalk.filter.AndTreeFilter (org.eclipse.jgit.treewalk.filter.AndTreeFilter)
.class public abstract Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;
.super Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
.source "AndTreeFilter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$Binary;,
        Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$List;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;-><init>()V

    return-void
.end method

.method public static create(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/treewalk/filter/TreeFilter;",
            ">;)",
            "Lorg/eclipse/jgit/treewalk/filter/TreeFilter;"
        }
    .end annotation

    .line 76
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_23

    .line 78
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v2, v0, [Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 79
    invoke-interface {p0, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    if-ne v0, v1, :cond_1d

    const/4 p0, 0x0

    .line 81
    aget-object p0, v2, p0

    const/4 v0, 0x1

    aget-object v0, v2, v0

    invoke-static {p0, v0}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;->create(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object p0

    return-object p0

    .line 82
    :cond_1d
    new-instance p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$List;

    invoke-direct {p0, v2}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$List;-><init>([Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    return-object p0

    .line 77
    :cond_23
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->atLeastTwoFiltersNeeded:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static create(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 3

    .line 42
    sget-object v0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;->ALL:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    if-ne p0, v0, :cond_5

    return-object p1

    .line 44
    :cond_5
    sget-object v0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;->ALL:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    if-ne p1, v0, :cond_a

    return-object p0

    .line 46
    :cond_a
    new-instance v0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$Binary;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$Binary;-><init>(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    return-object v0
.end method

.method public static create([Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 4

    .line 58
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_f

    .line 59
    aget-object v0, p0, v1

    const/4 v1, 0x1

    aget-object p0, p0, v1

    invoke-static {v0, p0}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;->create(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object p0

    return-object p0

    .line 60
    :cond_f
    array-length v0, p0

    if-lt v0, v2, :cond_1f

    .line 62
    array-length v0, p0

    new-array v0, v0, [Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 63
    array-length v2, p0

    invoke-static {p0, v1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 64
    new-instance p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$List;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$List;-><init>([Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    return-object p0

    .line 61
    :cond_1f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->atLeastTwoFiltersNeeded:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

###### Class org.eclipse.jgit.treewalk.filter.AndTreeFilter.Binary (org.eclipse.jgit.treewalk.filter.AndTreeFilter$Binary)
.class Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$Binary;
.super Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;
.source "AndTreeFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Binary"
.end annotation


# instance fields
.field private final a:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

.field private final b:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V
    .registers 3

    .line 90
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;-><init>()V

    .line 91
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$Binary;->a:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 92
    iput-object p2, p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$Binary;->b:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    return-void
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$Binary;->clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 4

    .line 127
    new-instance v0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$Binary;

    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$Binary;->a:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$Binary;->b:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$Binary;-><init>(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    return-object v0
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

    .line 99
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$Binary;->matchFilter(Lorg/eclipse/jgit/treewalk/TreeWalk;)I

    move-result p1

    if-gtz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public matchFilter(Lorg/eclipse/jgit/treewalk/TreeWalk;)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$Binary;->a:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->matchFilter(Lorg/eclipse/jgit/treewalk/TreeWalk;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    return v1

    .line 110
    :cond_a
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$Binary;->b:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->matchFilter(Lorg/eclipse/jgit/treewalk/TreeWalk;)I

    move-result p1

    if-ne p1, v1, :cond_13

    return v1

    :cond_13
    const/4 v1, -0x1

    if-eq v0, v1, :cond_1b

    if-ne p1, v1, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p1, 0x0

    return p1

    :cond_1b
    :goto_1b
    return v1
.end method

.method public shouldBeRecursive()Z
    .registers 2

    .line 122
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$Binary;->a:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->shouldBeRecursive()Z

    move-result v0

    if-nez v0, :cond_12

    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$Binary;->b:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->shouldBeRecursive()Z

    move-result v0

    if-nez v0, :cond_12

    const/4 v0, 0x0

    return v0

    :cond_12
    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$Binary;->a:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " AND "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$Binary;->b:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.treewalk.filter.AndTreeFilter.List (org.eclipse.jgit.treewalk.filter.AndTreeFilter$List)
.class Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$List;
.super Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;
.source "AndTreeFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "List"
.end annotation


# instance fields
.field private final subfilters:[Lorg/eclipse/jgit/treewalk/filter/TreeFilter;


# direct methods
.method constructor <init>([Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V
    .registers 2

    .line 140
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;-><init>()V

    .line 141
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$List;->subfilters:[Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    return-void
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$List;->clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 5

    .line 178
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$List;->subfilters:[Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    array-length v0, v0

    new-array v1, v0, [Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    const/4 v2, 0x0

    :goto_6
    if-lt v2, v0, :cond_e

    .line 181
    new-instance v0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$List;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$List;-><init>([Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    return-object v0

    .line 180
    :cond_e
    iget-object v3, p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$List;->subfilters:[Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->clone()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_6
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

    .line 148
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$List;->matchFilter(Lorg/eclipse/jgit/treewalk/TreeWalk;)I

    move-result p1

    if-gtz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public matchFilter(Lorg/eclipse/jgit/treewalk/TreeWalk;)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$List;->subfilters:[Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-lt v2, v1, :cond_8

    return v3

    :cond_8
    aget-object v4, v0, v2

    .line 157
    invoke-virtual {v4, p1}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->matchFilter(Lorg/eclipse/jgit/treewalk/TreeWalk;)I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_12

    return v5

    :cond_12
    const/4 v5, -0x1

    if-ne v4, v5, :cond_16

    move v3, v5

    :cond_16
    add-int/lit8 v2, v2, 0x1

    goto :goto_5
.end method

.method public shouldBeRecursive()Z
    .registers 6

    .line 170
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$List;->subfilters:[Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-lt v3, v1, :cond_8

    return v2

    :cond_8
    aget-object v4, v0, v3

    .line 171
    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->shouldBeRecursive()Z

    move-result v4

    if-eqz v4, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    add-int/lit8 v3, v3, 0x1

    goto :goto_5
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 189
    :goto_8
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$List;->subfilters:[Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    array-length v2, v2

    if-lt v1, v2, :cond_17

    const-string v1, ")"

    .line 194
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 195
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_17
    if-lez v1, :cond_1e

    const-string v2, " AND "

    .line 191
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 192
    :cond_1e
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter$List;->subfilters:[Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_8
.end method
