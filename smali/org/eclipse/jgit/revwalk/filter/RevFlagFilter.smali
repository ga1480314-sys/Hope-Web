###### Class org.eclipse.jgit.revwalk.filter.RevFlagFilter (org.eclipse.jgit.revwalk.filter.RevFlagFilter)
.class public abstract Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter;
.super Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.source "RevFlagFilter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter$HasAll;,
        Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter$HasAny;
    }
.end annotation


# instance fields
.field final flags:Lorg/eclipse/jgit/revwalk/RevFlagSet;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/RevFlagSet;)V
    .registers 2

    .line 90
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;-><init>()V

    .line 91
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter;->flags:Lorg/eclipse/jgit/revwalk/RevFlagSet;

    return-void
.end method

.method public static has(Lorg/eclipse/jgit/revwalk/RevFlag;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 2

    .line 35
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevFlagSet;

    invoke-direct {v0}, Lorg/eclipse/jgit/revwalk/RevFlagSet;-><init>()V

    .line 36
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/revwalk/RevFlagSet;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    .line 37
    new-instance p0, Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter$HasAll;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter$HasAll;-><init>(Lorg/eclipse/jgit/revwalk/RevFlagSet;)V

    return-object p0
.end method

.method public static hasAll(Lorg/eclipse/jgit/revwalk/RevFlagSet;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 3

    .line 61
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter$HasAll;

    new-instance v1, Lorg/eclipse/jgit/revwalk/RevFlagSet;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/revwalk/RevFlagSet;-><init>(Lorg/eclipse/jgit/revwalk/RevFlagSet;)V

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter$HasAll;-><init>(Lorg/eclipse/jgit/revwalk/RevFlagSet;)V

    return-object v0
.end method

.method public static varargs hasAll([Lorg/eclipse/jgit/revwalk/RevFlag;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 2

    .line 48
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevFlagSet;

    invoke-direct {v0}, Lorg/eclipse/jgit/revwalk/RevFlagSet;-><init>()V

    .line 49
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/revwalk/RevFlagSet;->addAll(Ljava/util/Collection;)Z

    .line 50
    new-instance p0, Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter$HasAll;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter$HasAll;-><init>(Lorg/eclipse/jgit/revwalk/RevFlagSet;)V

    return-object p0
.end method

.method public static hasAny(Lorg/eclipse/jgit/revwalk/RevFlagSet;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 3

    .line 85
    new-instance v0, Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter$HasAny;

    new-instance v1, Lorg/eclipse/jgit/revwalk/RevFlagSet;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/revwalk/RevFlagSet;-><init>(Lorg/eclipse/jgit/revwalk/RevFlagSet;)V

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter$HasAny;-><init>(Lorg/eclipse/jgit/revwalk/RevFlagSet;)V

    return-object v0
.end method

.method public static varargs hasAny([Lorg/eclipse/jgit/revwalk/RevFlag;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 2

    .line 72
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevFlagSet;

    invoke-direct {v0}, Lorg/eclipse/jgit/revwalk/RevFlagSet;-><init>()V

    .line 73
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/revwalk/RevFlagSet;->addAll(Ljava/util/Collection;)Z

    .line 74
    new-instance p0, Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter$HasAny;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter$HasAny;-><init>(Lorg/eclipse/jgit/revwalk/RevFlagSet;)V

    return-object p0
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
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 1

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-super {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter;->flags:Lorg/eclipse/jgit/revwalk/RevFlagSet;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.revwalk.filter.RevFlagFilter.HasAll (org.eclipse.jgit.revwalk.filter.RevFlagFilter$HasAll)
.class Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter$HasAll;
.super Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter;
.source "RevFlagFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HasAll"
.end annotation


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/RevFlagSet;)V
    .registers 2

    .line 108
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter;-><init>(Lorg/eclipse/jgit/revwalk/RevFlagSet;)V

    return-void
.end method


# virtual methods
.method public include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter$HasAll;->flags:Lorg/eclipse/jgit/revwalk/RevFlagSet;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->hasAll(Lorg/eclipse/jgit/revwalk/RevFlagSet;)Z

    move-result p1

    return p1
.end method

.method public requiresCommitBody()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.revwalk.filter.RevFlagFilter.HasAny (org.eclipse.jgit.revwalk.filter.RevFlagFilter$HasAny)
.class Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter$HasAny;
.super Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter;
.source "RevFlagFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HasAny"
.end annotation


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revwalk/RevFlagSet;)V
    .registers 2

    .line 126
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter;-><init>(Lorg/eclipse/jgit/revwalk/RevFlagSet;)V

    return-void
.end method


# virtual methods
.method public include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 133
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/filter/RevFlagFilter$HasAny;->flags:Lorg/eclipse/jgit/revwalk/RevFlagSet;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->hasAny(Lorg/eclipse/jgit/revwalk/RevFlagSet;)Z

    move-result p1

    return p1
.end method

.method public requiresCommitBody()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
