###### Class org.eclipse.jgit.revplot.PlotWalk (org.eclipse.jgit.revplot.PlotWalk)
.class public Lorg/eclipse/jgit/revplot/PlotWalk;
.super Lorg/eclipse/jgit/revwalk/RevWalk;
.source "PlotWalk.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/revplot/PlotWalk$PlotRefComparator;
    }
.end annotation


# instance fields
.field private additionalRefMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;>;"
        }
    .end annotation
.end field

.field private repository:Lorg/eclipse/jgit/lib/Repository;

.field private reverseRefMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 4

    .line 74
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 75
    sget-object v0, Lorg/eclipse/jgit/revwalk/RevSort;->TOPO:Lorg/eclipse/jgit/revwalk/RevSort;

    const/4 v1, 0x1

    invoke-super {p0, v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->sort(Lorg/eclipse/jgit/revwalk/RevSort;Z)V

    .line 76
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/revplot/PlotWalk;->additionalRefMap:Ljava/util/Map;

    .line 77
    iput-object p1, p0, Lorg/eclipse/jgit/revplot/PlotWalk;->repository:Lorg/eclipse/jgit/lib/Repository;

    return-void
.end method

.method private getRefs(Lorg/eclipse/jgit/lib/AnyObjectId;)[Lorg/eclipse/jgit/lib/Ref;
    .registers 8

    .line 125
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotWalk;->reverseRefMap:Ljava/util/Map;

    if-nez v0, :cond_5b

    .line 126
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotWalk;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getAllRefsByPeeledObjectId()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/revplot/PlotWalk;->reverseRefMap:Ljava/util/Map;

    .line 127
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotWalk;->additionalRefMap:Ljava/util/Map;

    .line 128
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 127
    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_25

    .line 140
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotWalk;->additionalRefMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x0

    .line 141
    iput-object v0, p0, Lorg/eclipse/jgit/revplot/PlotWalk;->additionalRefMap:Ljava/util/Map;

    goto :goto_5b

    .line 128
    :cond_25
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 129
    iget-object v2, p0, Lorg/eclipse/jgit/revplot/PlotWalk;->reverseRefMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    .line 130
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    if-eqz v2, :cond_4f

    .line 132
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_4c

    .line 134
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    move-object v3, v4

    .line 136
    :cond_4c
    invoke-interface {v3, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 138
    :cond_4f
    iget-object v2, p0, Lorg/eclipse/jgit/revplot/PlotWalk;->reverseRefMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/AnyObjectId;

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_16

    .line 143
    :cond_5b
    :goto_5b
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotWalk;->reverseRefMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    if-nez p1, :cond_68

    .line 145
    sget-object p1, Lorg/eclipse/jgit/revplot/PlotCommit;->NO_REFS:[Lorg/eclipse/jgit/lib/Ref;

    return-object p1

    :cond_68
    const/4 v0, 0x0

    new-array v0, v0, [Lorg/eclipse/jgit/lib/Ref;

    .line 147
    invoke-interface {p1, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/eclipse/jgit/lib/Ref;

    .line 148
    new-instance v0, Lorg/eclipse/jgit/revplot/PlotWalk$PlotRefComparator;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/revplot/PlotWalk$PlotRefComparator;-><init>(Lorg/eclipse/jgit/revplot/PlotWalk;)V

    invoke-static {p1, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    return-object p1
.end method


# virtual methods
.method public addAdditionalRefs(Ljava/lang/Iterable;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/Ref;

    .line 89
    iget-object v1, p0, Lorg/eclipse/jgit/revplot/PlotWalk;->additionalRefMap:Ljava/util/Map;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    if-nez v1, :cond_24

    .line 91
    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    goto :goto_2d

    .line 93
    :cond_24
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 94
    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object v1, v2

    .line 96
    :goto_2d
    iget-object v2, p0, Lorg/eclipse/jgit/revplot/PlotWalk;->additionalRefMap:Ljava/util/Map;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4
.end method

.method protected createCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 3

    .line 111
    new-instance v0, Lorg/eclipse/jgit/revplot/PlotCommit;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/revplot/PlotCommit;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-object v0
.end method

.method public dispose()V
    .registers 3

    .line 55
    invoke-super {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->dispose()V

    .line 56
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotWalk;->reverseRefMap:Ljava/util/Map;

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    .line 57
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 58
    iput-object v1, p0, Lorg/eclipse/jgit/revplot/PlotWalk;->reverseRefMap:Ljava/util/Map;

    .line 60
    :cond_d
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotWalk;->additionalRefMap:Ljava/util/Map;

    if-eqz v0, :cond_16

    .line 61
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 62
    iput-object v1, p0, Lorg/eclipse/jgit/revplot/PlotWalk;->additionalRefMap:Ljava/util/Map;

    .line 64
    :cond_16
    iput-object v1, p0, Lorg/eclipse/jgit/revplot/PlotWalk;->repository:Lorg/eclipse/jgit/lib/Repository;

    return-void
.end method

.method public next()Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    invoke-super {p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/revplot/PlotCommit;

    if-eqz v0, :cond_e

    .line 120
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/revplot/PlotWalk;->getRefs(Lorg/eclipse/jgit/lib/AnyObjectId;)[Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    iput-object v1, v0, Lorg/eclipse/jgit/revplot/PlotCommit;->refs:[Lorg/eclipse/jgit/lib/Ref;

    :cond_e
    return-object v0
.end method

.method public sort(Lorg/eclipse/jgit/revwalk/RevSort;Z)V
    .registers 4

    .line 103
    sget-object v0, Lorg/eclipse/jgit/revwalk/RevSort;->TOPO:Lorg/eclipse/jgit/revwalk/RevSort;

    if-ne p1, v0, :cond_13

    if-eqz p2, :cond_7

    goto :goto_13

    .line 104
    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->topologicalSortRequired:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 105
    :cond_13
    :goto_13
    invoke-super {p0, p1, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->sort(Lorg/eclipse/jgit/revwalk/RevSort;Z)V

    return-void
.end method

###### Class org.eclipse.jgit.revplot.PlotWalk.PlotRefComparator (org.eclipse.jgit.revplot.PlotWalk$PlotRefComparator)
.class Lorg/eclipse/jgit/revplot/PlotWalk$PlotRefComparator;
.super Ljava/lang/Object;
.source "PlotWalk.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/revplot/PlotWalk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "PlotRefComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lorg/eclipse/jgit/lib/Ref;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/revplot/PlotWalk;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/revplot/PlotWalk;)V
    .registers 2

    .line 152
    iput-object p1, p0, Lorg/eclipse/jgit/revplot/PlotWalk$PlotRefComparator;->this$0:Lorg/eclipse/jgit/revplot/PlotWalk;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 1
    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    check-cast p2, Lorg/eclipse/jgit/lib/Ref;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/revplot/PlotWalk$PlotRefComparator;->compare(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)I
    .registers 7

    .line 156
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotWalk$PlotRefComparator;->this$0:Lorg/eclipse/jgit/revplot/PlotWalk;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revplot/PlotWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    .line 157
    iget-object v1, p0, Lorg/eclipse/jgit/revplot/PlotWalk$PlotRefComparator;->this$0:Lorg/eclipse/jgit/revplot/PlotWalk;

    invoke-interface {p2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revplot/PlotWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v1

    .line 158
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revplot/PlotWalk$PlotRefComparator;->timeof(Lorg/eclipse/jgit/revwalk/RevObject;)J

    move-result-wide v2

    .line 159
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/revplot/PlotWalk$PlotRefComparator;->timeof(Lorg/eclipse/jgit/revwalk/RevObject;)J

    move-result-wide v0
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1c} :catch_26

    cmp-long v0, v2, v0

    if-lez v0, :cond_22

    const/4 p1, -0x1

    return p1

    :cond_22
    if-gez v0, :cond_26

    const/4 p1, 0x1

    return p1

    .line 168
    :catch_26
    :cond_26
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revplot/PlotWalk$PlotRefComparator;->kind(Lorg/eclipse/jgit/lib/Ref;)I

    move-result v0

    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/revplot/PlotWalk$PlotRefComparator;->kind(Lorg/eclipse/jgit/lib/Ref;)I

    move-result v1

    sub-int/2addr v0, v1

    if-nez v0, :cond_3d

    .line 170
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    :cond_3d
    return v0
.end method

.method kind(Lorg/eclipse/jgit/lib/Ref;)I
    .registers 4

    .line 191
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "refs/tags/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 p1, 0x0

    return p1

    .line 193
    :cond_e
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "refs/heads/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 p1, 0x1

    return p1

    .line 195
    :cond_1c
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "refs/remotes/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2a

    const/4 p1, 0x2

    return p1

    :cond_2a
    const/4 p1, 0x3

    return p1
.end method

.method timeof(Lorg/eclipse/jgit/revwalk/RevObject;)J
    .registers 5

    .line 175
    instance-of v0, p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v0, :cond_c

    .line 176
    check-cast p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result p1

    int-to-long v0, p1

    return-wide v0

    .line 177
    :cond_c
    instance-of v0, p1, Lorg/eclipse/jgit/revwalk/RevTag;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_27

    .line 178
    check-cast p1, Lorg/eclipse/jgit/revwalk/RevTag;

    .line 180
    :try_start_14
    iget-object v0, p0, Lorg/eclipse/jgit/revplot/PlotWalk$PlotRefComparator;->this$0:Lorg/eclipse/jgit/revplot/PlotWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revplot/PlotWalk;->parseBody(Lorg/eclipse/jgit/revwalk/RevObject;)V
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_19} :catch_27

    .line 184
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevTag;->getTaggerIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object p1

    if-eqz p1, :cond_27

    .line 185
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getWhen()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    :catch_27
    :cond_27
    return-wide v1
.end method
