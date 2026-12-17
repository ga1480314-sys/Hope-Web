###### Class org.eclipse.jgit.attributes.Attributes (org.eclipse.jgit.attributes.Attributes)
.class public final Lorg/eclipse/jgit/attributes/Attributes;
.super Ljava/lang/Object;
.source "Attributes.java"


# instance fields
.field private final map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/attributes/Attribute;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public varargs constructor <init>([Lorg/eclipse/jgit/attributes/Attribute;)V
    .registers 5

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/attributes/Attributes;->map:Ljava/util/Map;

    if-eqz p1, :cond_19

    .line 70
    array-length v0, p1

    const/4 v1, 0x0

    :goto_e
    if-lt v1, v0, :cond_11

    goto :goto_19

    :cond_11
    aget-object v2, p1, v1

    .line 71
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/attributes/Attributes;->put(Lorg/eclipse/jgit/attributes/Attribute;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_19
    :goto_19
    return-void
.end method


# virtual methods
.method public canBeContentMerged()Z
    .registers 4

    const-string v0, "merge"

    .line 224
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/attributes/Attributes;->isUnset(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    return v2

    .line 226
    :cond_a
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/attributes/Attributes;->isCustom(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 227
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/attributes/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "binary"

    .line 228
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    return v2

    :cond_1d
    const/4 v0, 0x1

    return v0
.end method

.method public containsKey(Ljava/lang/String;)Z
    .registers 3

    .line 134
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/Attributes;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    .line 260
    :cond_4
    instance-of v0, p1, Lorg/eclipse/jgit/attributes/Attributes;

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return p1

    .line 262
    :cond_a
    check-cast p1, Lorg/eclipse/jgit/attributes/Attributes;

    .line 263
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/Attributes;->map:Ljava/util/Map;

    iget-object p1, p1, Lorg/eclipse/jgit/attributes/Attributes;->map:Ljava/util/Map;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public get(Ljava/lang/String;)Lorg/eclipse/jgit/attributes/Attribute;
    .registers 3

    .line 93
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/Attributes;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/attributes/Attribute;

    return-object p1
.end method

.method public getAll()Ljava/util/Collection;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/attributes/Attribute;",
            ">;"
        }
    .end annotation

    .line 102
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/eclipse/jgit/attributes/Attributes;->map:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getState(Ljava/lang/String;)Lorg/eclipse/jgit/attributes/Attribute$State;
    .registers 3

    .line 145
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/Attributes;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/attributes/Attribute;

    if-eqz p1, :cond_f

    .line 146
    invoke-virtual {p1}, Lorg/eclipse/jgit/attributes/Attribute;->getState()Lorg/eclipse/jgit/attributes/Attribute$State;

    move-result-object p1

    goto :goto_11

    :cond_f
    sget-object p1, Lorg/eclipse/jgit/attributes/Attribute$State;->UNSPECIFIED:Lorg/eclipse/jgit/attributes/Attribute$State;

    :goto_11
    return-object p1
.end method

.method public getValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 210
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/Attributes;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/attributes/Attribute;

    if-eqz p1, :cond_f

    .line 211
    invoke-virtual {p1}, Lorg/eclipse/jgit/attributes/Attribute;->getValue()Ljava/lang/String;

    move-result-object p1

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    return-object p1
.end method

.method public hashCode()I
    .registers 2

    .line 252
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/Attributes;->map:Ljava/util/Map;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public isCustom(Ljava/lang/String;)Z
    .registers 3

    .line 199
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/attributes/Attributes;->getState(Ljava/lang/String;)Lorg/eclipse/jgit/attributes/Attribute$State;

    move-result-object p1

    sget-object v0, Lorg/eclipse/jgit/attributes/Attribute$State;->CUSTOM:Lorg/eclipse/jgit/attributes/Attribute$State;

    if-ne p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public isEmpty()Z
    .registers 2

    .line 82
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/Attributes;->map:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public isSet(Ljava/lang/String;)Z
    .registers 3

    .line 159
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/attributes/Attributes;->getState(Ljava/lang/String;)Lorg/eclipse/jgit/attributes/Attribute$State;

    move-result-object p1

    sget-object v0, Lorg/eclipse/jgit/attributes/Attribute$State;->SET:Lorg/eclipse/jgit/attributes/Attribute$State;

    if-ne p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public isUnset(Ljava/lang/String;)Z
    .registers 3

    .line 172
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/attributes/Attributes;->getState(Ljava/lang/String;)Lorg/eclipse/jgit/attributes/Attribute$State;

    move-result-object p1

    sget-object v0, Lorg/eclipse/jgit/attributes/Attribute$State;->UNSET:Lorg/eclipse/jgit/attributes/Attribute$State;

    if-ne p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public isUnspecified(Ljava/lang/String;)Z
    .registers 3

    .line 185
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/attributes/Attributes;->getState(Ljava/lang/String;)Lorg/eclipse/jgit/attributes/Attribute$State;

    move-result-object p1

    sget-object v0, Lorg/eclipse/jgit/attributes/Attribute$State;->UNSPECIFIED:Lorg/eclipse/jgit/attributes/Attribute$State;

    if-ne p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public put(Lorg/eclipse/jgit/attributes/Attribute;)V
    .registers 4

    .line 112
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/Attributes;->map:Ljava/util/Map;

    invoke-virtual {p1}, Lorg/eclipse/jgit/attributes/Attribute;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public remove(Ljava/lang/String;)V
    .registers 3

    .line 122
    iget-object v0, p0, Lorg/eclipse/jgit/attributes/Attributes;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 237
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 238
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "[ "

    .line 239
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 241
    iget-object v1, p0, Lorg/eclipse/jgit/attributes/Attributes;->map:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2f

    const-string v1, "]"

    .line 245
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 246
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 241
    :cond_2f
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/attributes/Attribute;

    .line 242
    invoke-virtual {v2}, Lorg/eclipse/jgit/attributes/Attribute;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    .line 243
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1f
.end method
