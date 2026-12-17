###### Class org.eclipse.jgit.revwalk.filter.OrRevFilter (org.eclipse.jgit.revwalk.filter.OrRevFilter)
.class public abstract Lorg/eclipse/jgit/revwalk/filter/OrRevFilter;
.super Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.source "OrRevFilter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$Binary;,
        Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$List;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;-><init>()V

    return-void
.end method

.method public static create(Ljava/util/Collection;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/revwalk/filter/RevFilter;",
            ">;)",
            "Lorg/eclipse/jgit/revwalk/filter/RevFilter;"
        }
    .end annotation

    .line 75
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_23

    .line 77
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v2, v0, [Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 78
    invoke-interface {p0, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    if-ne v0, v1, :cond_1d

    const/4 p0, 0x0

    .line 80
    aget-object p0, v2, p0

    const/4 v0, 0x1

    aget-object v0, v2, v0

    invoke-static {p0, v0}, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter;->create(Lorg/eclipse/jgit/revwalk/filter/RevFilter;Lorg/eclipse/jgit/revwalk/filter/RevFilter;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object p0

    return-object p0

    .line 81
    :cond_1d
    new-instance p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$List;

    invoke-direct {p0, v2}, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$List;-><init>([Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    return-object p0

    .line 76
    :cond_23
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->atLeastTwoFiltersNeeded:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static create(Lorg/eclipse/jgit/revwalk/filter/RevFilter;Lorg/eclipse/jgit/revwalk/filter/RevFilter;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 3

    .line 43
    sget-object v0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter;->ALL:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    if-eq p0, v0, :cond_f

    sget-object v0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter;->ALL:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    if-ne p1, v0, :cond_9

    goto :goto_f

    .line 45
    :cond_9
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$Binary;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$Binary;-><init>(Lorg/eclipse/jgit/revwalk/filter/RevFilter;Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    return-object v0

    .line 44
    :cond_f
    :goto_f
    sget-object p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter;->ALL:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    return-object p0
.end method

.method public static create([Lorg/eclipse/jgit/revwalk/filter/RevFilter;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 4

    .line 57
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_f

    .line 58
    aget-object v0, p0, v1

    const/4 v1, 0x1

    aget-object p0, p0, v1

    invoke-static {v0, p0}, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter;->create(Lorg/eclipse/jgit/revwalk/filter/RevFilter;Lorg/eclipse/jgit/revwalk/filter/RevFilter;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object p0

    return-object p0

    .line 59
    :cond_f
    array-length v0, p0

    if-lt v0, v2, :cond_1f

    .line 61
    array-length v0, p0

    new-array v0, v0, [Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 62
    array-length v2, p0

    invoke-static {p0, v1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 63
    new-instance p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$List;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$List;-><init>([Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    return-object p0

    .line 60
    :cond_1f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->atLeastTwoFiltersNeeded:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

###### Class org.eclipse.jgit.revwalk.filter.OrRevFilter.Binary (org.eclipse.jgit.revwalk.filter.OrRevFilter$Binary)
.class Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$Binary;
.super Lorg/eclipse/jgit/revwalk/filter/OrRevFilter;
.source "OrRevFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/filter/OrRevFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Binary"
.end annotation


# instance fields
.field private final a:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

.field private final b:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

.field private final requiresCommitBody:Z


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/filter/RevFilter;Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V
    .registers 3

    .line 91
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter;-><init>()V

    .line 92
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$Binary;->a:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 93
    iput-object p2, p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$Binary;->b:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 94
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->requiresCommitBody()Z

    move-result p1

    if-nez p1, :cond_15

    .line 95
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->requiresCommitBody()Z

    move-result p1

    if-nez p1, :cond_15

    const/4 p1, 0x0

    goto :goto_16

    :cond_15
    const/4 p1, 0x1

    .line 94
    :goto_16
    iput-boolean p1, p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$Binary;->requiresCommitBody:Z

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$Binary;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 4

    .line 112
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$Binary;

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$Binary;->a:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$Binary;->b:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$Binary;-><init>(Lorg/eclipse/jgit/revwalk/filter/RevFilter;Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    return-object v0
.end method

.method public include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$Binary;->a:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result v0

    if-nez v0, :cond_12

    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$Binary;->b:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result p1

    if-nez p1, :cond_12

    const/4 p1, 0x0

    return p1

    :cond_12
    const/4 p1, 0x1

    return p1
.end method

.method public requiresCommitBody()Z
    .registers 2

    .line 107
    iget-boolean v0, p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$Binary;->requiresCommitBody:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$Binary;->a:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " OR "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$Binary;->b:Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->toString()Ljava/lang/String;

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

###### Class org.eclipse.jgit.revwalk.filter.OrRevFilter.List (org.eclipse.jgit.revwalk.filter.OrRevFilter$List)
.class Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$List;
.super Lorg/eclipse/jgit/revwalk/filter/OrRevFilter;
.source "OrRevFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/filter/OrRevFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "List"
.end annotation


# instance fields
.field private final requiresCommitBody:Z

.field private final subfilters:[Lorg/eclipse/jgit/revwalk/filter/RevFilter;


# direct methods
.method constructor <init>([Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V
    .registers 6

    .line 127
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter;-><init>()V

    .line 128
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$List;->subfilters:[Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    .line 131
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_8
    if-lt v1, v0, :cond_d

    .line 133
    iput-boolean v2, p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$List;->requiresCommitBody:Z

    return-void

    .line 131
    :cond_d
    aget-object v3, p1, v1

    .line 132
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->requiresCommitBody()Z

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_8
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$List;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 5

    .line 154
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$List;->subfilters:[Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    array-length v0, v0

    new-array v1, v0, [Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    const/4 v2, 0x0

    :goto_6
    if-lt v2, v0, :cond_e

    .line 157
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$List;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$List;-><init>([Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    return-object v0

    .line 156
    :cond_e
    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$List;->subfilters:[Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_6
.end method

.method public include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$List;->subfilters:[Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-lt v3, v1, :cond_8

    return v2

    :cond_8
    aget-object v4, v0, v3

    .line 141
    invoke-virtual {v4, p1, p2}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result v4

    if-eqz v4, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    add-int/lit8 v3, v3, 0x1

    goto :goto_5
.end method

.method public requiresCommitBody()Z
    .registers 2

    .line 149
    iget-boolean v0, p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$List;->requiresCommitBody:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 164
    :goto_8
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$List;->subfilters:[Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    array-length v2, v2

    if-lt v1, v2, :cond_17

    const-string v1, ")"

    .line 169
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_17
    if-lez v1, :cond_1e

    const-string v2, " OR "

    .line 166
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    :cond_1e
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/filter/OrRevFilter$List;->subfilters:[Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_8
.end method
