###### Class org.eclipse.jgit.lib.ConfigSnapshot (org.eclipse.jgit.lib.ConfigSnapshot)
.class Lorg/eclipse/jgit/lib/ConfigSnapshot;
.super Ljava/lang/Object;
.source "ConfigSnapshot.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;,
        Lorg/eclipse/jgit/lib/ConfigSnapshot$LineComparator;,
        Lorg/eclipse/jgit/lib/ConfigSnapshot$SectionNames;
    }
.end annotation


# instance fields
.field final baseState:Lorg/eclipse/jgit/lib/ConfigSnapshot;

.field final cache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final entryList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ConfigLine;",
            ">;"
        }
    .end annotation
.end field

.field volatile names:Lorg/eclipse/jgit/lib/ConfigSnapshot$SectionNames;

.field volatile sorted:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ConfigLine;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;Lorg/eclipse/jgit/lib/ConfigSnapshot;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ConfigLine;",
            ">;",
            "Lorg/eclipse/jgit/lib/ConfigSnapshot;",
            ")V"
        }
    .end annotation

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot;->entryList:Ljava/util/List;

    .line 48
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    const/high16 v0, 0x3f400000    # 0.75f

    const/4 v1, 0x1

    const/16 v2, 0x10

    invoke-direct {p1, v2, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(IFI)V

    iput-object p1, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot;->cache:Ljava/util/Map;

    .line 49
    iput-object p2, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot;->baseState:Lorg/eclipse/jgit/lib/ConfigSnapshot;

    return-void
.end method

.method static synthetic access$0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .registers 6

    .line 166
    invoke-static/range {p0 .. p5}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->compare2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static compare2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .registers 6

    .line 169
    invoke-static {p0, p3}, Lorg/eclipse/jgit/util/StringUtils;->compareIgnoreCase(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_7

    return p0

    :cond_7
    if-nez p1, :cond_d

    if-eqz p4, :cond_d

    const/4 p0, -0x1

    return p0

    :cond_d
    if-eqz p1, :cond_13

    if-nez p4, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    if-eqz p1, :cond_1c

    .line 178
    invoke-static {p1, p4}, Lorg/eclipse/jgit/util/StringUtils;->compareWithCase(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_1c

    return p0

    .line 183
    :cond_1c
    invoke-static {p2, p5}, Lorg/eclipse/jgit/util/StringUtils;->compareIgnoreCase(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private end(Ljava/util/List;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ConfigLine;",
            ">;I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    .line 140
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lt p2, v0, :cond_7

    return p2

    .line 141
    :cond_7
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ConfigLine;

    invoke-virtual {v0, p3, p4, p5}, Lorg/eclipse/jgit/lib/ConfigLine;->match(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_16
    return p2
.end method

.method private find(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ConfigLine;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    .line 112
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-lt v1, v0, :cond_b

    add-int/lit8 v1, v1, 0x1

    neg-int v0, v1

    return v0

    :cond_b
    add-int v2, v1, v0

    ushr-int/lit8 v5, v2, 0x1

    move-object v2, p1

    .line 115
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/ConfigLine;

    .line 118
    iget-object v9, v3, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    iget-object v10, v3, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    iget-object v11, v3, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    move-object v6, p2

    move-object v7, p3

    move-object/from16 v8, p4

    .line 116
    invoke-static/range {v6 .. v11}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->compare2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-gez v3, :cond_28

    move v0, v5

    goto :goto_5

    :cond_28
    if-nez v3, :cond_35

    move-object v3, p0

    move-object v4, p1

    move-object v6, p2

    move-object v7, p3

    move-object/from16 v8, p4

    .line 122
    invoke-direct/range {v3 .. v8}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->first(Ljava/util/List;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0

    :cond_35
    add-int/lit8 v1, v5, 0x1

    goto :goto_5
.end method

.method private first(Ljava/util/List;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ConfigLine;",
            ">;I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    :goto_0
    if-gtz p2, :cond_3

    return p2

    :cond_3
    add-int/lit8 v0, p2, -0x1

    .line 131
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ConfigLine;

    invoke-virtual {v0, p3, p4, p5}, Lorg/eclipse/jgit/lib/ConfigLine;->match(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_14
    return p2
.end method

.method private getNamesInternal(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/Map;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 77
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->sorted()Ljava/util/List;

    move-result-object v0

    const-string v1, ""

    .line 78
    invoke-direct {p0, v0, p1, p2, v1}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->find(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_f

    add-int/lit8 v1, v1, 0x1

    neg-int v1, v1

    .line 82
    :cond_f
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 83
    :goto_14
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v1, v3, :cond_1b

    goto :goto_29

    :cond_1b
    add-int/lit8 v3, v1, 0x1

    .line 84
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/ConfigLine;

    .line 85
    invoke-virtual {v1, p1, p2}, Lorg/eclipse/jgit/lib/ConfigLine;->match(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_37

    :goto_29
    if-eqz p3, :cond_36

    .line 93
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot;->baseState:Lorg/eclipse/jgit/lib/ConfigSnapshot;

    if-eqz v0, :cond_36

    .line 94
    invoke-direct {v0, p1, p2, p3}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->getNamesInternal(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/Map;

    move-result-object p1

    invoke-interface {v2, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_36
    return-object v2

    .line 87
    :cond_37
    iget-object v4, v1, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    if-nez v4, :cond_3c

    goto :goto_4d

    .line 89
    :cond_3c
    iget-object v4, v1, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    invoke-static {v4}, Lorg/eclipse/jgit/util/StringUtils;->toLowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 90
    invoke-interface {v2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4d

    .line 91
    iget-object v1, v1, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    invoke-interface {v2, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4d
    :goto_4d
    move v1, v3

    goto :goto_14
.end method

.method private names()Lorg/eclipse/jgit/lib/ConfigSnapshot$SectionNames;
    .registers 2

    .line 196
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot;->names:Lorg/eclipse/jgit/lib/ConfigSnapshot$SectionNames;

    if-nez v0, :cond_b

    .line 198
    new-instance v0, Lorg/eclipse/jgit/lib/ConfigSnapshot$SectionNames;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/lib/ConfigSnapshot$SectionNames;-><init>(Lorg/eclipse/jgit/lib/ConfigSnapshot;)V

    iput-object v0, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot;->names:Lorg/eclipse/jgit/lib/ConfigSnapshot$SectionNames;

    :cond_b
    return-object v0
.end method

.method private static sort(Ljava/util/List;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ConfigLine;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ConfigLine;",
            ">;"
        }
    .end annotation

    .line 157
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 158
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_d
    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1d

    .line 162
    new-instance p0, Lorg/eclipse/jgit/lib/ConfigSnapshot$LineComparator;

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/lib/ConfigSnapshot$LineComparator;-><init>(Lorg/eclipse/jgit/lib/ConfigSnapshot$LineComparator;)V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0

    .line 158
    :cond_1d
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/ConfigLine;

    .line 159
    iget-object v2, v1, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    if-eqz v2, :cond_d

    iget-object v2, v1, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    if-eqz v2, :cond_d

    .line 160
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d
.end method

.method private sorted()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ConfigLine;",
            ">;"
        }
    .end annotation

    .line 150
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot;->sorted:Ljava/util/List;

    if-nez v0, :cond_c

    .line 152
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot;->entryList:Ljava/util/List;

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->sort(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot;->sorted:Ljava/util/List;

    :cond_c
    return-object v0
.end method


# virtual methods
.method get(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .registers 12

    .line 99
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->sorted()Ljava/util/List;

    move-result-object v6

    .line 100
    invoke-direct {p0, v6, p1, p2, p3}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->find(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-gez v7, :cond_c

    const/4 p1, 0x0

    return-object p1

    :cond_c
    move-object v0, p0

    move-object v1, v6

    move v2, v7

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    .line 103
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->end(Ljava/util/List;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    sub-int p2, p1, v7

    .line 104
    new-array p2, p2, [Ljava/lang/String;

    const/4 p3, 0x0

    :goto_1b
    if-lt v7, p1, :cond_1e

    return-object p2

    :cond_1e
    add-int/lit8 v0, p3, 0x1

    add-int/lit8 v1, v7, 0x1

    .line 106
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/ConfigLine;

    iget-object v2, v2, Lorg/eclipse/jgit/lib/ConfigLine;->value:Ljava/lang/String;

    aput-object v2, p2, p3

    move p3, v0

    move v7, v1

    goto :goto_1b
.end method

.method getNames(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 67
    invoke-virtual {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->getNames(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method getNames(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 71
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->getNamesInternal(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/Map;

    move-result-object p1

    .line 72
    new-instance p2, Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;

    invoke-direct {p2, p1}, Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;-><init>(Ljava/util/Map;)V

    return-object p2
.end method

.method getSections()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->names()Lorg/eclipse/jgit/lib/ConfigSnapshot$SectionNames;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/lib/ConfigSnapshot$SectionNames;->sections:Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;

    return-object v0
.end method

.method getSubsections(Ljava/lang/String;)Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 57
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->names()Lorg/eclipse/jgit/lib/ConfigSnapshot$SectionNames;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/lib/ConfigSnapshot$SectionNames;->subsections:Ljava/util/Map;

    .line 58
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    if-nez v1, :cond_19

    .line 60
    invoke-static {p1}, Lorg/eclipse/jgit/util/StringUtils;->toLowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/util/Set;

    :cond_19
    if-nez v1, :cond_20

    .line 62
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 63
    :cond_20
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.lib.ConfigSnapshot.CaseFoldingSet (org.eclipse.jgit.lib.ConfigSnapshot$CaseFoldingSet)
.class Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;
.super Ljava/util/AbstractSet;
.source "ConfigSnapshot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/ConfigSnapshot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CaseFoldingSet"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSet<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private final names:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/Map;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 239
    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    .line 240
    iput-object p1, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;->names:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public contains(Ljava/lang/Object;)Z
    .registers 4

    .line 245
    instance-of v0, p1, Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_1e

    .line 246
    check-cast p1, Ljava/lang/String;

    .line 247
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;->names:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    .line 248
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;->names:Ljava/util/Map;

    invoke-static {p1}, Lorg/eclipse/jgit/util/StringUtils;->toLowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    return v1

    :cond_1c
    const/4 p1, 0x1

    return p1

    :cond_1e
    return v1
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 255
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;->names:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 256
    new-instance v1, Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet$1;

    invoke-direct {v1, p0, v0}, Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet$1;-><init>(Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;Ljava/util/Iterator;)V

    return-object v1
.end method

.method public size()I
    .registers 2

    .line 276
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;->names:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    return v0
.end method

###### Class org.eclipse.jgit.lib.ConfigSnapshot.CaseFoldingSet.AnonymousClass1 (org.eclipse.jgit.lib.ConfigSnapshot$CaseFoldingSet$1)
.class Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet$1;
.super Ljava/lang/Object;
.source "ConfigSnapshot.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;

.field private final synthetic val$i:Ljava/util/Iterator;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;Ljava/util/Iterator;)V
    .registers 3

    .line 256
    iput-object p1, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet$1;->this$1:Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;

    iput-object p2, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet$1;->val$i:Ljava/util/Iterator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 259
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet$1;->val$i:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet$1;->next()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public next()Ljava/lang/String;
    .registers 2

    .line 264
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet$1;->val$i:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public remove()V
    .registers 2

    .line 269
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

###### Class org.eclipse.jgit.lib.ConfigSnapshot.LineComparator (org.eclipse.jgit.lib.ConfigSnapshot$LineComparator)
.class Lorg/eclipse/jgit/lib/ConfigSnapshot$LineComparator;
.super Ljava/lang/Object;
.source "ConfigSnapshot.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/ConfigSnapshot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LineComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lorg/eclipse/jgit/lib/ConfigLine;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/lib/ConfigSnapshot$LineComparator;)V
    .registers 2

    .line 186
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ConfigSnapshot$LineComparator;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 1
    check-cast p1, Lorg/eclipse/jgit/lib/ConfigLine;

    check-cast p2, Lorg/eclipse/jgit/lib/ConfigLine;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/lib/ConfigSnapshot$LineComparator;->compare(Lorg/eclipse/jgit/lib/ConfigLine;Lorg/eclipse/jgit/lib/ConfigLine;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/eclipse/jgit/lib/ConfigLine;Lorg/eclipse/jgit/lib/ConfigLine;)I
    .registers 9

    .line 190
    iget-object v0, p1, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    iget-object v1, p1, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    iget-object v2, p1, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    .line 191
    iget-object v3, p2, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    iget-object v4, p2, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    iget-object v5, p2, Lorg/eclipse/jgit/lib/ConfigLine;->name:Ljava/lang/String;

    .line 189
    invoke-static/range {v0 .. v5}, Lorg/eclipse/jgit/lib/ConfigSnapshot;->access$0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.lib.ConfigSnapshot.SectionNames (org.eclipse.jgit.lib.ConfigSnapshot$SectionNames)
.class Lorg/eclipse/jgit/lib/ConfigSnapshot$SectionNames;
.super Ljava/lang/Object;
.source "ConfigSnapshot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/ConfigSnapshot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SectionNames"
.end annotation


# instance fields
.field final sections:Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;

.field final subsections:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/ConfigSnapshot;)V
    .registers 8

    .line 206
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 207
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 208
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    :goto_d
    if-nez p1, :cond_19

    .line 231
    new-instance p1, Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;-><init>(Ljava/util/Map;)V

    iput-object p1, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot$SectionNames;->sections:Lorg/eclipse/jgit/lib/ConfigSnapshot$CaseFoldingSet;

    .line 232
    iput-object v1, p0, Lorg/eclipse/jgit/lib/ConfigSnapshot$SectionNames;->subsections:Ljava/util/Map;

    return-void

    .line 210
    :cond_19
    iget-object v2, p1, Lorg/eclipse/jgit/lib/ConfigSnapshot;->entryList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_28

    .line 228
    iget-object p1, p1, Lorg/eclipse/jgit/lib/ConfigSnapshot;->baseState:Lorg/eclipse/jgit/lib/ConfigSnapshot;

    goto :goto_d

    .line 210
    :cond_28
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/ConfigLine;

    .line 211
    iget-object v4, v3, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    if-nez v4, :cond_33

    goto :goto_1f

    .line 214
    :cond_33
    iget-object v4, v3, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    invoke-static {v4}, Lorg/eclipse/jgit/util/StringUtils;->toLowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 215
    invoke-interface {v0, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_44

    .line 216
    iget-object v5, v3, Lorg/eclipse/jgit/lib/ConfigLine;->section:Ljava/lang/String;

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    :cond_44
    iget-object v5, v3, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    if-nez v5, :cond_49

    goto :goto_1f

    .line 221
    :cond_49
    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Set;

    if-nez v5, :cond_59

    .line 223
    new-instance v5, Ljava/util/LinkedHashSet;

    invoke-direct {v5}, Ljava/util/LinkedHashSet;-><init>()V

    .line 224
    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 226
    :cond_59
    iget-object v3, v3, Lorg/eclipse/jgit/lib/ConfigLine;->subsection:Ljava/lang/String;

    invoke-interface {v5, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1f
.end method
