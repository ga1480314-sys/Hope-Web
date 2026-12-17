###### Class org.eclipse.jgit.util.RefMap (org.eclipse.jgit.util.RefMap)
.class public Lorg/eclipse/jgit/util/RefMap;
.super Ljava/util/AbstractMap;
.source "RefMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/RefMap$Ent;,
        Lorg/eclipse/jgit/util/RefMap$SetIterator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractMap<",
        "Ljava/lang/String;",
        "Lorg/eclipse/jgit/lib/Ref;",
        ">;"
    }
.end annotation


# instance fields
.field private entrySet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;>;"
        }
    .end annotation
.end field

.field loose:Lorg/eclipse/jgit/util/RefList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field packed:Lorg/eclipse/jgit/util/RefList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field final prefix:Ljava/lang/String;

.field resolved:Lorg/eclipse/jgit/util/RefList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field size:I

.field sizeIsValid:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 87
    invoke-direct {p0}, Ljava/util/AbstractMap;-><init>()V

    const-string v0, ""

    .line 88
    iput-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->prefix:Ljava/lang/String;

    .line 89
    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->emptyList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->packed:Lorg/eclipse/jgit/util/RefList;

    .line 90
    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->emptyList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    .line 91
    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->emptyList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->resolved:Lorg/eclipse/jgit/util/RefList;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/util/RefList<",
            "+",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Lorg/eclipse/jgit/util/RefList<",
            "+",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Lorg/eclipse/jgit/util/RefList<",
            "+",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    .line 114
    invoke-direct {p0}, Ljava/util/AbstractMap;-><init>()V

    .line 116
    iput-object p1, p0, Lorg/eclipse/jgit/util/RefMap;->prefix:Ljava/lang/String;

    .line 117
    iput-object p2, p0, Lorg/eclipse/jgit/util/RefMap;->packed:Lorg/eclipse/jgit/util/RefList;

    .line 118
    iput-object p3, p0, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    .line 119
    iput-object p4, p0, Lorg/eclipse/jgit/util/RefMap;->resolved:Lorg/eclipse/jgit/util/RefList;

    return-void
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/util/RefMap;
    .registers 5

    .line 267
    new-instance v0, Lorg/eclipse/jgit/util/RefMap;

    .line 268
    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->emptyList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v1

    .line 269
    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->emptyList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v2

    const-string v3, ""

    .line 267
    invoke-direct {v0, v3, p0, v1, v2}, Lorg/eclipse/jgit/util/RefMap;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;)V

    return-object v0
.end method

.method public static toRefMap(Ljava/util/function/BinaryOperator;)Ljava/util/stream/Collector;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BinaryOperator<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)",
            "Ljava/util/stream/Collector<",
            "Lorg/eclipse/jgit/lib/Ref;",
            "*",
            "Lorg/eclipse/jgit/util/RefMap;",
            ">;"
        }
    .end annotation

    .line 266
    invoke-static {p0}, Lorg/eclipse/jgit/util/RefList;->toRefList(Ljava/util/function/BinaryOperator;)Ljava/util/stream/Collector;

    move-result-object p0

    .line 267
    new-instance v0, Lorg/eclipse/jgit/util/RefMap$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/RefMap$$ExternalSyntheticLambda0;-><init>()V

    .line 266
    invoke-static {p0, v0}, Ljava/util/stream/Collectors;->collectingAndThen(Ljava/util/stream/Collector;Ljava/util/function/Function;)Ljava/util/stream/Collector;

    move-result-object p0

    return-object p0
.end method

.method private toRefName(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 273
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->prefix:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1b

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/util/RefMap;->prefix:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_1b
    return-object p1
.end method


# virtual methods
.method public containsKey(Ljava/lang/Object;)Z
    .registers 2

    .line 125
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/RefMap;->get(Ljava/lang/Object;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public entrySet()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;>;"
        }
    .end annotation

    .line 201
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->entrySet:Ljava/util/Set;

    if-nez v0, :cond_b

    .line 202
    new-instance v0, Lorg/eclipse/jgit/util/RefMap$1;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/util/RefMap$1;-><init>(Lorg/eclipse/jgit/util/RefMap;)V

    iput-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->entrySet:Ljava/util/Set;

    .line 237
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->entrySet:Ljava/util/Set;

    return-object v0
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/RefMap;->get(Ljava/lang/Object;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1
.end method

.method public get(Ljava/lang/Object;)Lorg/eclipse/jgit/lib/Ref;
    .registers 3

    .line 131
    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/util/RefMap;->toRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 132
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->resolved:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/RefList;->get(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-nez v0, :cond_14

    .line 134
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/RefList;->get(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    :cond_14
    if-nez v0, :cond_1c

    .line 136
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->packed:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/RefList;->get(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    :cond_1c
    return-object v0
.end method

.method public isEmpty()Z
    .registers 2

    .line 195
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/RefMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 1
    check-cast p1, Ljava/lang/String;

    check-cast p2, Lorg/eclipse/jgit/lib/Ref;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/util/RefMap;->put(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1
.end method

.method public put(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;
    .registers 7

    .line 143
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/util/RefMap;->toRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 145
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5f

    .line 148
    iget-object v1, p0, Lorg/eclipse/jgit/util/RefMap;->resolved:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/RefList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_38

    .line 151
    iget-object v1, p0, Lorg/eclipse/jgit/util/RefMap;->resolved:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/RefList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_29

    .line 153
    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->emptyList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/util/RefMap;->resolved:Lorg/eclipse/jgit/util/RefList;

    goto :goto_38

    .line 151
    :cond_29
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/Ref;

    .line 152
    iget-object v3, p0, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/util/RefList;->put(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefList;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    goto :goto_1c

    .line 156
    :cond_38
    :goto_38
    iget-object v1, p0, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_4f

    .line 158
    iget-object p1, p0, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/RefList;->get(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    .line 159
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v0, v1, p2}, Lorg/eclipse/jgit/util/RefList;->set(ILorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefList;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    return-object p1

    .line 162
    :cond_4f
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/RefMap;->get(Ljava/lang/Object;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    .line 163
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v0, v1, p2}, Lorg/eclipse/jgit/util/RefList;->add(ILorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefList;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    const/4 p2, 0x0

    .line 164
    iput-boolean p2, p0, Lorg/eclipse/jgit/util/RefMap;->sizeIsValid:Z

    return-object p1

    .line 146
    :cond_5f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public bridge synthetic remove(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/RefMap;->remove(Ljava/lang/Object;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1
.end method

.method public remove(Ljava/lang/Object;)Lorg/eclipse/jgit/lib/Ref;
    .registers 6

    .line 171
    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/util/RefMap;->toRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 174
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->packed:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-ltz v0, :cond_20

    .line 175
    iget-object v2, p0, Lorg/eclipse/jgit/util/RefMap;->packed:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/util/RefList;->get(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    .line 176
    iget-object v3, p0, Lorg/eclipse/jgit/util/RefMap;->packed:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/util/RefList;->remove(I)Lorg/eclipse/jgit/util/RefList;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->packed:Lorg/eclipse/jgit/util/RefList;

    .line 177
    iput-boolean v1, p0, Lorg/eclipse/jgit/util/RefMap;->sizeIsValid:Z

    goto :goto_21

    :cond_20
    const/4 v2, 0x0

    .line 179
    :goto_21
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_39

    .line 180
    iget-object v2, p0, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/util/RefList;->get(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    .line 181
    iget-object v3, p0, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/util/RefList;->remove(I)Lorg/eclipse/jgit/util/RefList;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    .line 182
    iput-boolean v1, p0, Lorg/eclipse/jgit/util/RefMap;->sizeIsValid:Z

    .line 184
    :cond_39
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->resolved:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_51

    .line 185
    iget-object v2, p0, Lorg/eclipse/jgit/util/RefMap;->resolved:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/util/RefList;->get(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    .line 186
    iget-object p1, p0, Lorg/eclipse/jgit/util/RefMap;->resolved:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/RefList;->remove(I)Lorg/eclipse/jgit/util/RefList;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/util/RefMap;->resolved:Lorg/eclipse/jgit/util/RefList;

    .line 187
    iput-boolean v1, p0, Lorg/eclipse/jgit/util/RefMap;->sizeIsValid:Z

    :cond_51
    return-object v2
.end method

.method toMapKey(Lorg/eclipse/jgit/lib/Ref;)Ljava/lang/String;
    .registers 3

    .line 279
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    .line 280
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->prefix:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_16

    .line 281
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap;->prefix:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_16
    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 243
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 246
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/RefMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_20

    const/16 v1, 0x5d

    .line 253
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 254
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 246
    :cond_20
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/Ref;

    if-eqz v2, :cond_2a

    const/4 v2, 0x0

    goto :goto_2f

    :cond_2a
    const-string v4, ", "

    .line 250
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 251
    :goto_2f
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_10
.end method

###### Class org.eclipse.jgit.util.RefMap.AnonymousClass1 (org.eclipse.jgit.util.RefMap$1)
.class Lorg/eclipse/jgit/util/RefMap$1;
.super Ljava/util/AbstractSet;
.source "RefMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/util/RefMap;->entrySet()Ljava/util/Set;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSet<",
        "Ljava/util/Map$Entry<",
        "Ljava/lang/String;",
        "Lorg/eclipse/jgit/lib/Ref;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/util/RefMap;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/util/RefMap;)V
    .registers 2

    .line 202
    iput-object p1, p0, Lorg/eclipse/jgit/util/RefMap$1;->this$0:Lorg/eclipse/jgit/util/RefMap;

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 3

    .line 229
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$1;->this$0:Lorg/eclipse/jgit/util/RefMap;

    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->emptyList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v1

    iput-object v1, v0, Lorg/eclipse/jgit/util/RefMap;->packed:Lorg/eclipse/jgit/util/RefList;

    .line 230
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$1;->this$0:Lorg/eclipse/jgit/util/RefMap;

    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->emptyList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v1

    iput-object v1, v0, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    .line 231
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$1;->this$0:Lorg/eclipse/jgit/util/RefMap;

    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->emptyList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v1

    iput-object v1, v0, Lorg/eclipse/jgit/util/RefMap;->resolved:Lorg/eclipse/jgit/util/RefList;

    .line 232
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$1;->this$0:Lorg/eclipse/jgit/util/RefMap;

    const/4 v1, 0x0

    iput v1, v0, Lorg/eclipse/jgit/util/RefMap;->size:I

    .line 233
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$1;->this$0:Lorg/eclipse/jgit/util/RefMap;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lorg/eclipse/jgit/util/RefMap;->sizeIsValid:Z

    return-void
.end method

.method public isEmpty()Z
    .registers 3

    .line 222
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$1;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget-boolean v0, v0, Lorg/eclipse/jgit/util/RefMap;->sizeIsValid:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_10

    .line 223
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$1;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget v0, v0, Lorg/eclipse/jgit/util/RefMap;->size:I

    if-nez v0, :cond_e

    return v1

    :cond_e
    const/4 v0, 0x0

    return v0

    .line 224
    :cond_10
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/RefMap$1;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    xor-int/2addr v0, v1

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;>;"
        }
    .end annotation

    .line 205
    new-instance v0, Lorg/eclipse/jgit/util/RefMap$SetIterator;

    iget-object v1, p0, Lorg/eclipse/jgit/util/RefMap$1;->this$0:Lorg/eclipse/jgit/util/RefMap;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/util/RefMap$SetIterator;-><init>(Lorg/eclipse/jgit/util/RefMap;)V

    return-object v0
.end method

.method public size()I
    .registers 5

    .line 210
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$1;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget-boolean v0, v0, Lorg/eclipse/jgit/util/RefMap;->sizeIsValid:Z

    if-nez v0, :cond_2c

    .line 211
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$1;->this$0:Lorg/eclipse/jgit/util/RefMap;

    const/4 v1, 0x0

    iput v1, v0, Lorg/eclipse/jgit/util/RefMap;->size:I

    .line 212
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$1;->this$0:Lorg/eclipse/jgit/util/RefMap;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/RefMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 213
    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_21

    .line 215
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$1;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iput-boolean v2, v0, Lorg/eclipse/jgit/util/RefMap;->sizeIsValid:Z

    goto :goto_2c

    .line 214
    :cond_21
    iget-object v1, p0, Lorg/eclipse/jgit/util/RefMap$1;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget v3, v1, Lorg/eclipse/jgit/util/RefMap;->size:I

    add-int/2addr v3, v2

    iput v3, v1, Lorg/eclipse/jgit/util/RefMap;->size:I

    .line 213
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    goto :goto_15

    .line 217
    :cond_2c
    :goto_2c
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$1;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget v0, v0, Lorg/eclipse/jgit/util/RefMap;->size:I

    return v0
.end method

###### Class org.eclipse.jgit.util.RefMap.Ent (org.eclipse.jgit.util.RefMap$Ent)
.class Lorg/eclipse/jgit/util/RefMap$Ent;
.super Ljava/lang/Object;
.source "RefMap.java"

# interfaces
.implements Ljava/util/Map$Entry;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/RefMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Ent"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Map$Entry<",
        "Ljava/lang/String;",
        "Lorg/eclipse/jgit/lib/Ref;",
        ">;"
    }
.end annotation


# instance fields
.field private ref:Lorg/eclipse/jgit/lib/Ref;

.field final synthetic this$0:Lorg/eclipse/jgit/util/RefMap;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/util/RefMap;Lorg/eclipse/jgit/lib/Ref;)V
    .registers 3

    .line 376
    iput-object p1, p0, Lorg/eclipse/jgit/util/RefMap$Ent;->this$0:Lorg/eclipse/jgit/util/RefMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 377
    iput-object p2, p0, Lorg/eclipse/jgit/util/RefMap$Ent;->ref:Lorg/eclipse/jgit/lib/Ref;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 4

    .line 404
    instance-of v0, p1, Ljava/util/Map$Entry;

    if-eqz v0, :cond_3e

    .line 405
    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    .line 406
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    .line 407
    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_3e

    instance-of v0, p1, Lorg/eclipse/jgit/lib/Ref;

    if-eqz v0, :cond_3e

    .line 408
    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    .line 409
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/util/RefMap$Ent;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 410
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 411
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$Ent;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz p1, :cond_3e

    if-eqz v0, :cond_3e

    .line 413
    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-eqz p1, :cond_3e

    const/4 p1, 0x1

    return p1

    :cond_3e
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic getKey()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/RefMap$Ent;->getKey()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .registers 3

    .line 382
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$Ent;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget-object v1, p0, Lorg/eclipse/jgit/util/RefMap$Ent;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/RefMap;->toMapKey(Lorg/eclipse/jgit/lib/Ref;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getValue()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/RefMap$Ent;->getValue()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    return-object v0
.end method

.method public getValue()Lorg/eclipse/jgit/lib/Ref;
    .registers 2

    .line 387
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$Ent;->ref:Lorg/eclipse/jgit/lib/Ref;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    .line 399
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/RefMap$Ent;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/RefMap$Ent;->setValue(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1
.end method

.method public setValue(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;
    .registers 4

    .line 392
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$Ent;->this$0:Lorg/eclipse/jgit/util/RefMap;

    invoke-virtual {p0}, Lorg/eclipse/jgit/util/RefMap$Ent;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lorg/eclipse/jgit/util/RefMap;->put(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 393
    iput-object p1, p0, Lorg/eclipse/jgit/util/RefMap$Ent;->ref:Lorg/eclipse/jgit/lib/Ref;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 424
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$Ent;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.util.RefMap.SetIterator (org.eclipse.jgit.util.RefMap$SetIterator)
.class Lorg/eclipse/jgit/util/RefMap$SetIterator;
.super Ljava/lang/Object;
.source "RefMap.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/RefMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SetIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/util/Map$Entry<",
        "Ljava/lang/String;",
        "Lorg/eclipse/jgit/lib/Ref;",
        ">;>;"
    }
.end annotation


# instance fields
.field private looseIdx:I

.field private next:Ljava/util/Map$Entry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field private packedIdx:I

.field private resolvedIdx:I

.field final synthetic this$0:Lorg/eclipse/jgit/util/RefMap;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/util/RefMap;)V
    .registers 4

    .line 294
    iput-object p1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->this$0:Lorg/eclipse/jgit/util/RefMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 295
    iget-object v0, p1, Lorg/eclipse/jgit/util/RefMap;->prefix:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_34

    .line 296
    iget-object v0, p1, Lorg/eclipse/jgit/util/RefMap;->packed:Lorg/eclipse/jgit/util/RefList;

    iget-object v1, p1, Lorg/eclipse/jgit/util/RefMap;->prefix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    neg-int v0, v0

    iput v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->packedIdx:I

    .line 297
    iget-object v0, p1, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    iget-object v1, p1, Lorg/eclipse/jgit/util/RefMap;->prefix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    neg-int v0, v0

    iput v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->looseIdx:I

    .line 298
    iget-object v0, p1, Lorg/eclipse/jgit/util/RefMap;->resolved:Lorg/eclipse/jgit/util/RefList;

    iget-object p1, p1, Lorg/eclipse/jgit/util/RefMap;->prefix:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    neg-int p1, p1

    iput p1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->resolvedIdx:I

    :cond_34
    return-void
.end method

.method private resolveLoose(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;
    .registers 4

    .line 343
    iget v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->resolvedIdx:I

    iget-object v1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget-object v1, v1, Lorg/eclipse/jgit/util/RefMap;->resolved:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result v1

    if-ge v0, v1, :cond_2c

    .line 344
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget-object v0, v0, Lorg/eclipse/jgit/util/RefMap;->resolved:Lorg/eclipse/jgit/util/RefList;

    iget v1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->resolvedIdx:I

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/RefList;->get(I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 345
    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/RefComparator;->compareTo(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)I

    move-result v1

    if-nez v1, :cond_23

    .line 347
    iget p1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->resolvedIdx:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->resolvedIdx:I

    return-object v0

    :cond_23
    if-gtz v1, :cond_26

    goto :goto_2c

    .line 352
    :cond_26
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_2c
    :goto_2c
    return-object p1
.end method

.method private toEntry(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefMap$Ent;
    .registers 4

    .line 359
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget-object v1, v1, Lorg/eclipse/jgit/util/RefMap;->prefix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 360
    new-instance v0, Lorg/eclipse/jgit/util/RefMap$Ent;

    iget-object v1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->this$0:Lorg/eclipse/jgit/util/RefMap;

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/util/RefMap$Ent;-><init>(Lorg/eclipse/jgit/util/RefMap;Lorg/eclipse/jgit/lib/Ref;)V

    return-object v0

    .line 361
    :cond_16
    iget-object p1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget-object p1, p1, Lorg/eclipse/jgit/util/RefMap;->packed:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {p1}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->packedIdx:I

    .line 362
    iget-object p1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget-object p1, p1, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {p1}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->looseIdx:I

    .line 363
    iget-object p1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget-object p1, p1, Lorg/eclipse/jgit/util/RefMap;->resolved:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {p1}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->resolvedIdx:I

    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 304
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->next:Ljava/util/Map$Entry;

    if-nez v0, :cond_a

    .line 305
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/RefMap$SetIterator;->peek()Ljava/util/Map$Entry;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->next:Ljava/util/Map$Entry;

    .line 306
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->next:Ljava/util/Map$Entry;

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/RefMap$SetIterator;->next()Ljava/util/Map$Entry;

    move-result-object v0

    return-object v0
.end method

.method public next()Ljava/util/Map$Entry;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .line 311
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/RefMap$SetIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 312
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->next:Ljava/util/Map$Entry;

    .line 313
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/RefMap$SetIterator;->peek()Ljava/util/Map$Entry;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->next:Ljava/util/Map$Entry;

    return-object v0

    .line 316
    :cond_f
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public peek()Ljava/util/Map$Entry;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .line 320
    iget v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->packedIdx:I

    iget-object v1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget-object v1, v1, Lorg/eclipse/jgit/util/RefMap;->packed:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result v1

    if-ge v0, v1, :cond_54

    iget v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->looseIdx:I

    iget-object v1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget-object v1, v1, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result v1

    if-ge v0, v1, :cond_54

    .line 321
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget-object v0, v0, Lorg/eclipse/jgit/util/RefMap;->packed:Lorg/eclipse/jgit/util/RefList;

    iget v1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->packedIdx:I

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/RefList;->get(I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 322
    iget-object v1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget-object v1, v1, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    iget v2, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->looseIdx:I

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/util/RefList;->get(I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    .line 323
    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/RefComparator;->compareTo(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)I

    move-result v2

    if-gez v2, :cond_3d

    .line 325
    iget v1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->packedIdx:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->packedIdx:I

    .line 326
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/RefMap$SetIterator;->toEntry(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefMap$Ent;

    move-result-object v0

    return-object v0

    :cond_3d
    if-nez v2, :cond_45

    .line 330
    iget v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->packedIdx:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->packedIdx:I

    .line 331
    :cond_45
    iget v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->looseIdx:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->looseIdx:I

    .line 332
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/util/RefMap$SetIterator;->resolveLoose(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/RefMap$SetIterator;->toEntry(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefMap$Ent;

    move-result-object v0

    return-object v0

    .line 335
    :cond_54
    iget v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->looseIdx:I

    iget-object v1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget-object v1, v1, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result v1

    if-ge v0, v1, :cond_77

    .line 336
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget-object v0, v0, Lorg/eclipse/jgit/util/RefMap;->loose:Lorg/eclipse/jgit/util/RefList;

    iget v1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->looseIdx:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->looseIdx:I

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/RefList;->get(I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/RefMap$SetIterator;->resolveLoose(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/RefMap$SetIterator;->toEntry(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefMap$Ent;

    move-result-object v0

    return-object v0

    .line 337
    :cond_77
    iget v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->packedIdx:I

    iget-object v1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget-object v1, v1, Lorg/eclipse/jgit/util/RefMap;->packed:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result v1

    if-ge v0, v1, :cond_96

    .line 338
    iget-object v0, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->this$0:Lorg/eclipse/jgit/util/RefMap;

    iget-object v0, v0, Lorg/eclipse/jgit/util/RefMap;->packed:Lorg/eclipse/jgit/util/RefList;

    iget v1, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->packedIdx:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/util/RefMap$SetIterator;->packedIdx:I

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/RefList;->get(I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/util/RefMap$SetIterator;->toEntry(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefMap$Ent;

    move-result-object v0

    return-object v0

    :cond_96
    const/4 v0, 0x0

    return-object v0
.end method

.method public remove()V
    .registers 2

    .line 369
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

###### Class org.eclipse.jgit.util.RefMap$$ExternalSyntheticLambda0 (org.eclipse.jgit.util.RefMap$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/util/RefMap$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lorg/eclipse/jgit/util/RefList;

    invoke-static {p1}, Lorg/eclipse/jgit/util/RefMap;->lambda$0(Lorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/util/RefMap;

    move-result-object p1

    return-object p1
.end method
