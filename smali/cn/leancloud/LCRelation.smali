###### Class cn.leancloud.LCRelation (cn.leancloud.LCRelation)
.class public Lcn/leancloud/LCRelation;
.super Ljava/lang/Object;
.source "LCRelation.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcn/leancloud/LCObject;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private key:Ljava/lang/String;

.field private transient parent:Lcn/leancloud/LCObject;

.field private targetClass:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcn/leancloud/LCObject;Ljava/lang/String;)V
    .registers 3

    .line 21
    invoke-direct {p0}, Lcn/leancloud/LCRelation;-><init>()V

    .line 22
    iput-object p1, p0, Lcn/leancloud/LCRelation;->parent:Lcn/leancloud/LCObject;

    .line 23
    iput-object p2, p0, Lcn/leancloud/LCRelation;->key:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, v0, v0}, Lcn/leancloud/LCRelation;-><init>(Lcn/leancloud/LCObject;Ljava/lang/String;)V

    .line 28
    iput-object p1, p0, Lcn/leancloud/LCRelation;->targetClass:Ljava/lang/String;

    return-void
.end method

.method public static reverseQuery(Ljava/lang/Class;Ljava/lang/String;Lcn/leancloud/LCObject;)Lcn/leancloud/LCQuery;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<M:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Ljava/lang/Class<",
            "TM;>;",
            "Ljava/lang/String;",
            "Lcn/leancloud/LCObject;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TM;>;"
        }
    .end annotation

    .line 158
    new-instance v0, Lcn/leancloud/LCQuery;

    invoke-static {p0}, Lcn/leancloud/Transformer;->getSubClassName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    .line 159
    invoke-static {p2}, Lcn/leancloud/ops/Utils;->mapFromPointerObject(Lcn/leancloud/LCObject;)Ljava/util/Map;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Lcn/leancloud/LCQuery;->whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    return-object v0
.end method

.method public static reverseQuery(Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/LCObject;)Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<M:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcn/leancloud/LCObject;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TM;>;"
        }
    .end annotation

    .line 142
    new-instance v0, Lcn/leancloud/LCQuery;

    invoke-direct {v0, p0}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;)V

    .line 143
    invoke-static {p2}, Lcn/leancloud/ops/Utils;->mapFromPointerObject(Lcn/leancloud/LCObject;)Ljava/util/Map;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Lcn/leancloud/LCQuery;->whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    return-object v0
.end method


# virtual methods
.method public add(Lcn/leancloud/LCObject;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-eqz p1, :cond_58

    .line 62
    iget-object v0, p0, Lcn/leancloud/LCRelation;->targetClass:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 63
    invoke-virtual {p1}, Lcn/leancloud/LCObject;->getClassName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/leancloud/LCRelation;->targetClass:Ljava/lang/String;

    .line 65
    :cond_10
    iget-object v0, p0, Lcn/leancloud/LCRelation;->targetClass:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_50

    iget-object v0, p0, Lcn/leancloud/LCRelation;->targetClass:Ljava/lang/String;

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    goto :goto_50

    .line 66
    :cond_25
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Could not add class \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->getClassName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\' to this relation,expect class is \'"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcn/leancloud/LCRelation;->targetClass:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\'"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 69
    :cond_50
    :goto_50
    iget-object v0, p0, Lcn/leancloud/LCRelation;->parent:Lcn/leancloud/LCObject;

    iget-object v1, p0, Lcn/leancloud/LCRelation;->key:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lcn/leancloud/LCObject;->addRelation(Lcn/leancloud/LCObject;Ljava/lang/String;)V

    return-void

    .line 61
    :cond_58
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "null AVObject"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addAll(Ljava/util/Collection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "TT;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_16

    .line 79
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCObject;

    .line 80
    invoke-virtual {p0, v0}, Lcn/leancloud/LCRelation;->add(Lcn/leancloud/LCObject;)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public getKey()Ljava/lang/String;
    .registers 2

    .line 32
    iget-object v0, p0, Lcn/leancloud/LCRelation;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getParent()Lcn/leancloud/LCObject;
    .registers 2

    .line 40
    iget-object v0, p0, Lcn/leancloud/LCRelation;->parent:Lcn/leancloud/LCObject;

    return-object v0
.end method

.method public getQuery()Lcn/leancloud/LCQuery;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 100
    invoke-virtual {p0, v0}, Lcn/leancloud/LCRelation;->getQuery(Ljava/lang/Class;)Lcn/leancloud/LCQuery;

    move-result-object v0

    return-object v0
.end method

.method public getQuery(Ljava/lang/Class;)Lcn/leancloud/LCQuery;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 110
    invoke-virtual {p0}, Lcn/leancloud/LCRelation;->getParent()Lcn/leancloud/LCObject;

    move-result-object v0

    if-eqz v0, :cond_64

    invoke-virtual {p0}, Lcn/leancloud/LCRelation;->getParent()Lcn/leancloud/LCObject;

    move-result-object v0

    invoke-virtual {v0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_64

    .line 114
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 115
    invoke-virtual {p0}, Lcn/leancloud/LCRelation;->getParent()Lcn/leancloud/LCObject;

    move-result-object v1

    invoke-static {v1}, Lcn/leancloud/ops/Utils;->mapFromPointerObject(Lcn/leancloud/LCObject;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "object"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "key"

    .line 116
    invoke-virtual {p0}, Lcn/leancloud/LCRelation;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    invoke-virtual {p0}, Lcn/leancloud/LCRelation;->getTargetClass()Ljava/lang/String;

    move-result-object v1

    .line 119
    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_41

    .line 120
    invoke-virtual {p0}, Lcn/leancloud/LCRelation;->getParent()Lcn/leancloud/LCObject;

    move-result-object v1

    invoke-virtual {v1}, Lcn/leancloud/LCObject;->getClassName()Ljava/lang/String;

    move-result-object v1

    .line 122
    :cond_41
    new-instance v2, Lcn/leancloud/LCQuery;

    invoke-direct {v2, v1, p1}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const-string p1, "$relatedTo"

    const/4 v1, 0x0

    .line 123
    invoke-virtual {v2, p1, v1, v0}, Lcn/leancloud/LCQuery;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    .line 124
    invoke-virtual {p0}, Lcn/leancloud/LCRelation;->getTargetClass()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_63

    .line 125
    invoke-virtual {v2}, Lcn/leancloud/LCQuery;->getParameters()Ljava/util/Map;

    move-result-object p1

    const-string v0, "redirectClassNameForKey"

    invoke-virtual {p0}, Lcn/leancloud/LCRelation;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_63
    return-object v2

    .line 111
    :cond_64
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string/jumbo v0, "unable to encode an association with an unsaved AVObject"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getTargetClass()Ljava/lang/String;
    .registers 2

    .line 48
    iget-object v0, p0, Lcn/leancloud/LCRelation;->targetClass:Ljava/lang/String;

    return-object v0
.end method

.method public remove(Lcn/leancloud/LCObject;)V
    .registers 4

    .line 91
    iget-object v0, p0, Lcn/leancloud/LCRelation;->parent:Lcn/leancloud/LCObject;

    iget-object v1, p0, Lcn/leancloud/LCRelation;->key:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lcn/leancloud/LCObject;->removeRelation(Lcn/leancloud/LCObject;Ljava/lang/String;)V

    return-void
.end method

.method public setKey(Ljava/lang/String;)V
    .registers 2

    .line 36
    iput-object p1, p0, Lcn/leancloud/LCRelation;->key:Ljava/lang/String;

    return-void
.end method

.method public setParent(Lcn/leancloud/LCObject;)V
    .registers 2

    .line 44
    iput-object p1, p0, Lcn/leancloud/LCRelation;->parent:Lcn/leancloud/LCObject;

    return-void
.end method

.method public setTargetClass(Ljava/lang/String;)V
    .registers 2

    .line 52
    iput-object p1, p0, Lcn/leancloud/LCRelation;->targetClass:Ljava/lang/String;

    return-void
.end method
