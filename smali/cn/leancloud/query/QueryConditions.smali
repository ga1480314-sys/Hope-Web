###### Class cn.leancloud.query.QueryConditions (cn.leancloud.query.QueryConditions)
.class public Lcn/leancloud/query/QueryConditions;
.super Ljava/lang/Object;
.source "QueryConditions.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field private include:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private includeACL:Z

.field private limit:I

.field private order:Ljava/lang/String;

.field private parameters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private selectedKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private skip:I

.field private trace:Z

.field where:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcn/leancloud/query/QueryOperation;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 17
    iput v0, p0, Lcn/leancloud/query/QueryConditions;->skip:I

    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lcn/leancloud/query/QueryConditions;->includeACL:Z

    .line 23
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcn/leancloud/query/QueryConditions;->where:Ljava/util/Map;

    .line 24
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lcn/leancloud/query/QueryConditions;->include:Ljava/util/List;

    .line 25
    iput-boolean v0, p0, Lcn/leancloud/query/QueryConditions;->includeACL:Z

    .line 26
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcn/leancloud/query/QueryConditions;->parameters:Ljava/util/Map;

    return-void
.end method

.method private removeDuplications(Lcn/leancloud/query/QueryOperation;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/query/QueryOperation;",
            "Ljava/util/List<",
            "Lcn/leancloud/query/QueryOperation;",
            ">;)V"
        }
    .end annotation

    .line 307
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 308
    :cond_4
    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 309
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/query/QueryOperation;

    .line 310
    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryOperation;->sameOp(Lcn/leancloud/query/QueryOperation;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 311
    invoke-interface {p2}, Ljava/util/Iterator;->remove()V

    goto :goto_4

    :cond_1a
    return-void
.end method


# virtual methods
.method public addAndItems(Lcn/leancloud/query/QueryConditions;)V
    .registers 5

    .line 336
    invoke-virtual {p1}, Lcn/leancloud/query/QueryConditions;->compileWhereOperationMap()Ljava/util/Map;

    move-result-object p1

    .line 337
    new-instance v0, Lcn/leancloud/query/QueryOperation;

    const-string v1, "$and"

    invoke-direct {v0, v1, v1, p1}, Lcn/leancloud/query/QueryOperation;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 339
    iget-object p1, p0, Lcn/leancloud/query/QueryConditions;->where:Ljava/util/Map;

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-nez p1, :cond_1f

    .line 341
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    .line 342
    iget-object v2, p0, Lcn/leancloud/query/QueryConditions;->where:Ljava/util/Map;

    invoke-interface {v2, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 345
    :cond_1f
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 346
    :cond_23
    :goto_23
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_39

    .line 347
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcn/leancloud/query/QueryOperation;

    .line 348
    invoke-virtual {v2, v0}, Lcn/leancloud/query/QueryOperation;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23

    .line 349
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_23

    .line 352
    :cond_39
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addAscendingOrder(Ljava/lang/String;)V
    .registers 5

    .line 110
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->order:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 111
    invoke-virtual {p0, p1}, Lcn/leancloud/query/QueryConditions;->orderByAscending(Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 115
    iget-object v2, p0, Lcn/leancloud/query/QueryConditions;->order:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const-string p1, "%s,%s"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/query/QueryConditions;->order:Ljava/lang/String;

    return-void
.end method

.method public addDescendingOrder(Ljava/lang/String;)V
    .registers 5

    .line 123
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->order:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 124
    invoke-virtual {p0, p1}, Lcn/leancloud/query/QueryConditions;->orderByDescending(Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 128
    iget-object v2, p0, Lcn/leancloud/query/QueryConditions;->order:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const-string p1, "%s,-%s"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/query/QueryConditions;->order:Ljava/lang/String;

    return-void
.end method

.method public addOrItems(Lcn/leancloud/query/QueryOperation;)V
    .registers 5

    .line 317
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->where:Ljava/util/Map;

    const-string v1, "$or"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_16

    .line 319
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 320
    iget-object v2, p0, Lcn/leancloud/query/QueryConditions;->where:Ljava/util/Map;

    invoke-interface {v2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 323
    :cond_16
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 324
    :cond_1a
    :goto_1a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_30

    .line 325
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcn/leancloud/query/QueryOperation;

    .line 326
    invoke-virtual {v2, p1}, Lcn/leancloud/query/QueryOperation;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 327
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_1a

    .line 331
    :cond_30
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addWhereItem(Lcn/leancloud/query/QueryOperation;)V
    .registers 5

    .line 293
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->where:Ljava/util/Map;

    invoke-virtual {p1}, Lcn/leancloud/query/QueryOperation;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_1c

    .line 295
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 296
    iget-object v1, p0, Lcn/leancloud/query/QueryConditions;->where:Ljava/util/Map;

    invoke-virtual {p1}, Lcn/leancloud/query/QueryOperation;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    :cond_1c
    invoke-direct {p0, p1, v0}, Lcn/leancloud/query/QueryConditions;->removeDuplications(Lcn/leancloud/query/QueryOperation;Ljava/util/List;)V

    .line 299
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    .line 303
    new-instance v0, Lcn/leancloud/query/QueryOperation;

    invoke-direct {v0, p1, p2, p3}, Lcn/leancloud/query/QueryOperation;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Lcn/leancloud/query/QueryOperation;)V

    return-void
.end method

.method public assembleJsonParam()Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 234
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 235
    iget-object v1, p0, Lcn/leancloud/query/QueryConditions;->where:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    if-lez v1, :cond_1b

    .line 236
    invoke-virtual {p0}, Lcn/leancloud/query/QueryConditions;->compileWhereOperationMap()Ljava/util/Map;

    move-result-object v1

    const-string/jumbo v2, "where"

    .line 237
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    :cond_1b
    iget v1, p0, Lcn/leancloud/query/QueryConditions;->limit:I

    if-lez v1, :cond_28

    const-string v2, "limit"

    .line 240
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 242
    :cond_28
    iget v1, p0, Lcn/leancloud/query/QueryConditions;->skip:I

    if-ltz v1, :cond_35

    const-string v2, "skip"

    .line 243
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 245
    :cond_35
    iget-boolean v1, p0, Lcn/leancloud/query/QueryConditions;->includeACL:Z

    if-eqz v1, :cond_41

    const-string v1, "returnACL"

    const-string/jumbo v2, "true"

    .line 246
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    :cond_41
    iget-object v1, p0, Lcn/leancloud/query/QueryConditions;->order:Ljava/lang/String;

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_50

    const-string v1, "order"

    .line 249
    iget-object v2, p0, Lcn/leancloud/query/QueryConditions;->order:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    :cond_50
    iget-object v1, p0, Lcn/leancloud/query/QueryConditions;->include:Ljava/util/List;

    const-string v2, ","

    if-eqz v1, :cond_67

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_67

    .line 252
    iget-object v1, p0, Lcn/leancloud/query/QueryConditions;->include:Ljava/util/List;

    invoke-static {v2, v1}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "include"

    .line 253
    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    :cond_67
    iget-object v1, p0, Lcn/leancloud/query/QueryConditions;->selectedKeys:Ljava/util/Set;

    if-eqz v1, :cond_7c

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    if-lez v1, :cond_7c

    .line 256
    iget-object v1, p0, Lcn/leancloud/query/QueryConditions;->selectedKeys:Ljava/util/Set;

    invoke-static {v2, v1}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "keys"

    .line 257
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7c
    return-object v0
.end method

.method public assembleParameters()Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 263
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->where:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-lez v0, :cond_20

    .line 264
    invoke-virtual {p0}, Lcn/leancloud/query/QueryConditions;->compileWhereOperationMap()Ljava/util/Map;

    move-result-object v0

    .line 265
    invoke-static {v0}, Lcn/leancloud/ops/Utils;->getParsedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/LCUtils;->jsonStringFromMapWithNull(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 266
    iget-object v1, p0, Lcn/leancloud/query/QueryConditions;->parameters:Ljava/util/Map;

    const-string/jumbo v2, "where"

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    :cond_20
    iget v0, p0, Lcn/leancloud/query/QueryConditions;->limit:I

    if-lez v0, :cond_2f

    .line 269
    iget-object v1, p0, Lcn/leancloud/query/QueryConditions;->parameters:Ljava/util/Map;

    const-string v2, "limit"

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 271
    :cond_2f
    iget v0, p0, Lcn/leancloud/query/QueryConditions;->skip:I

    if-ltz v0, :cond_3e

    .line 272
    iget-object v1, p0, Lcn/leancloud/query/QueryConditions;->parameters:Ljava/util/Map;

    const-string v2, "skip"

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    :cond_3e
    iget-boolean v0, p0, Lcn/leancloud/query/QueryConditions;->includeACL:Z

    if-eqz v0, :cond_4c

    .line 275
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->parameters:Ljava/util/Map;

    const-string v1, "returnACL"

    const-string/jumbo v2, "true"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    :cond_4c
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->order:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5d

    .line 278
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->parameters:Ljava/util/Map;

    const-string v1, "order"

    iget-object v2, p0, Lcn/leancloud/query/QueryConditions;->order:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    :cond_5d
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->include:Ljava/util/List;

    const-string v1, ","

    if-eqz v0, :cond_76

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_76

    .line 281
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->include:Ljava/util/List;

    invoke-static {v1, v0}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    .line 282
    iget-object v2, p0, Lcn/leancloud/query/QueryConditions;->parameters:Ljava/util/Map;

    const-string v3, "include"

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    :cond_76
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->selectedKeys:Ljava/util/Set;

    if-eqz v0, :cond_8d

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-lez v0, :cond_8d

    .line 285
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->selectedKeys:Ljava/util/Set;

    invoke-static {v1, v0}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    .line 286
    iget-object v1, p0, Lcn/leancloud/query/QueryConditions;->parameters:Ljava/util/Map;

    const-string v2, "keys"

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    :cond_8d
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->parameters:Ljava/util/Map;

    return-object v0
.end method

.method public clone()Lcn/leancloud/query/QueryConditions;
    .registers 4

    .line 32
    new-instance v0, Lcn/leancloud/query/QueryConditions;

    invoke-direct {v0}, Lcn/leancloud/query/QueryConditions;-><init>()V

    .line 33
    iget-object v1, v0, Lcn/leancloud/query/QueryConditions;->where:Ljava/util/Map;

    iget-object v2, p0, Lcn/leancloud/query/QueryConditions;->where:Ljava/util/Map;

    invoke-interface {v1, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 34
    iget-object v1, v0, Lcn/leancloud/query/QueryConditions;->include:Ljava/util/List;

    iget-object v2, p0, Lcn/leancloud/query/QueryConditions;->include:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 35
    iget-object v1, v0, Lcn/leancloud/query/QueryConditions;->parameters:Ljava/util/Map;

    iget-object v2, p0, Lcn/leancloud/query/QueryConditions;->parameters:Ljava/util/Map;

    invoke-interface {v1, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 36
    iget-object v1, p0, Lcn/leancloud/query/QueryConditions;->selectedKeys:Ljava/util/Set;

    invoke-virtual {v0, v1}, Lcn/leancloud/query/QueryConditions;->selectKeys(Ljava/util/Collection;)V

    .line 37
    iget v1, p0, Lcn/leancloud/query/QueryConditions;->limit:I

    invoke-virtual {v0, v1}, Lcn/leancloud/query/QueryConditions;->setLimit(I)V

    .line 38
    iget-boolean v1, p0, Lcn/leancloud/query/QueryConditions;->trace:Z

    invoke-virtual {v0, v1}, Lcn/leancloud/query/QueryConditions;->setTrace(Z)V

    .line 39
    iget v1, p0, Lcn/leancloud/query/QueryConditions;->skip:I

    invoke-virtual {v0, v1}, Lcn/leancloud/query/QueryConditions;->setSkip(I)V

    .line 40
    iget-object v1, p0, Lcn/leancloud/query/QueryConditions;->order:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcn/leancloud/query/QueryConditions;->setOrder(Ljava/lang/String;)V

    .line 41
    iget-boolean v1, p0, Lcn/leancloud/query/QueryConditions;->includeACL:Z

    invoke-virtual {v0, v1}, Lcn/leancloud/query/QueryConditions;->includeACL(Z)V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 11
    invoke-virtual {p0}, Lcn/leancloud/query/QueryConditions;->clone()Lcn/leancloud/query/QueryConditions;

    move-result-object v0

    return-object v0
.end method

.method public compileWhereOperationMap()Ljava/util/Map;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 165
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 166
    iget-object v1, p0, Lcn/leancloud/query/QueryConditions;->where:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_107

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 167
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 168
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v4, "$or"

    .line 169
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5c

    .line 170
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 171
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_38
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcn/leancloud/query/QueryOperation;

    .line 172
    invoke-virtual {v5}, Lcn/leancloud/query/QueryOperation;->toResult()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_38

    .line 174
    :cond_4c
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_58

    .line 176
    invoke-interface {v3, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_f

    .line 178
    :cond_58
    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f

    :cond_5c
    const-string v4, "$and"

    .line 180
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_92

    .line 181
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 182
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_6d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_81

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcn/leancloud/query/QueryOperation;

    .line 183
    invoke-virtual {v5}, Lcn/leancloud/query/QueryOperation;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6d

    .line 185
    :cond_81
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_8d

    .line 187
    invoke-interface {v3, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_f

    .line 189
    :cond_8d
    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_f

    .line 192
    :cond_92
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-eqz v5, :cond_f

    const/4 v6, 0x1

    if-eq v5, v6, :cond_ef

    .line 203
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 204
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 206
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v8, 0x0

    :cond_aa
    :goto_aa
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_d6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcn/leancloud/query/QueryOperation;

    .line 207
    invoke-virtual {v9, v2}, Lcn/leancloud/query/QueryOperation;->toResult(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v10, "__eq"

    .line 208
    invoke-virtual {v9}, Lcn/leancloud/query/QueryOperation;->getOp()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_ca

    move v8, v6

    :cond_ca
    if-nez v8, :cond_aa

    .line 212
    invoke-virtual {v9}, Lcn/leancloud/query/QueryOperation;->toResult()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map;

    invoke-interface {v7, v9}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    goto :goto_aa

    :cond_d6
    if-eqz v8, :cond_ea

    .line 216
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_e5

    .line 218
    invoke-interface {v2, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_f

    .line 220
    :cond_e5
    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_f

    .line 223
    :cond_ea
    invoke-interface {v0, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_f

    .line 196
    :cond_ef
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 197
    :goto_f3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f

    .line 198
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcn/leancloud/query/QueryOperation;

    .line 199
    invoke-virtual {v4}, Lcn/leancloud/query/QueryOperation;->toResult()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v0, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f3

    :cond_107
    return-object v0
.end method

.method public getInclude()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->include:Ljava/util/List;

    return-object v0
.end method

.method public getLimit()I
    .registers 2

    .line 46
    iget v0, p0, Lcn/leancloud/query/QueryConditions;->limit:I

    return v0
.end method

.method public getOrder()Ljava/lang/String;
    .registers 2

    .line 62
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->order:Ljava/lang/String;

    return-object v0
.end method

.method public getParameters()Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 94
    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p0, Lcn/leancloud/query/QueryConditions;->parameters:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    return-object v0
.end method

.method public getSelectedKeys()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 78
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->selectedKeys:Ljava/util/Set;

    return-object v0
.end method

.method public getSkip()I
    .registers 2

    .line 54
    iget v0, p0, Lcn/leancloud/query/QueryConditions;->skip:I

    return v0
.end method

.method public getWhere()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcn/leancloud/query/QueryOperation;",
            ">;>;"
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->where:Ljava/util/Map;

    return-object v0
.end method

.method public include(Ljava/lang/String;)V
    .registers 3

    .line 136
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->include:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public includeACL(Z)V
    .registers 2

    .line 161
    iput-boolean p1, p0, Lcn/leancloud/query/QueryConditions;->includeACL:Z

    return-void
.end method

.method public isIncludeACL()Z
    .registers 2

    .line 153
    iget-boolean v0, p0, Lcn/leancloud/query/QueryConditions;->includeACL:Z

    return v0
.end method

.method public isTrace()Z
    .registers 2

    .line 102
    iget-boolean v0, p0, Lcn/leancloud/query/QueryConditions;->trace:Z

    return v0
.end method

.method public orderByAscending(Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "%s"

    .line 119
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/query/QueryConditions;->order:Ljava/lang/String;

    return-void
.end method

.method public orderByDescending(Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "-%s"

    .line 132
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/query/QueryConditions;->order:Ljava/lang/String;

    return-void
.end method

.method public selectKeys(Ljava/util/Collection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->selectedKeys:Ljava/util/Set;

    if-nez v0, :cond_b

    .line 141
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcn/leancloud/query/QueryConditions;->selectedKeys:Ljava/util/Set;

    :cond_b
    if-eqz p1, :cond_12

    .line 144
    iget-object v0, p0, Lcn/leancloud/query/QueryConditions;->selectedKeys:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_12
    return-void
.end method

.method public setInclude(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 74
    iput-object p1, p0, Lcn/leancloud/query/QueryConditions;->include:Ljava/util/List;

    return-void
.end method

.method public setLimit(I)V
    .registers 2

    .line 50
    iput p1, p0, Lcn/leancloud/query/QueryConditions;->limit:I

    return-void
.end method

.method public setOrder(Ljava/lang/String;)V
    .registers 2

    .line 66
    iput-object p1, p0, Lcn/leancloud/query/QueryConditions;->order:Ljava/lang/String;

    return-void
.end method

.method public setParameters(Ljava/util/Map;)V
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

    .line 98
    iput-object p1, p0, Lcn/leancloud/query/QueryConditions;->parameters:Ljava/util/Map;

    return-void
.end method

.method public setSelectedKeys(Ljava/util/Set;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 82
    iput-object p1, p0, Lcn/leancloud/query/QueryConditions;->selectedKeys:Ljava/util/Set;

    return-void
.end method

.method public setSkip(I)V
    .registers 2

    .line 58
    iput p1, p0, Lcn/leancloud/query/QueryConditions;->skip:I

    return-void
.end method

.method public setTrace(Z)V
    .registers 2

    .line 106
    iput-boolean p1, p0, Lcn/leancloud/query/QueryConditions;->trace:Z

    return-void
.end method

.method public setWhere(Ljava/util/Map;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcn/leancloud/query/QueryOperation;",
            ">;>;)V"
        }
    .end annotation

    .line 90
    iput-object p1, p0, Lcn/leancloud/query/QueryConditions;->where:Ljava/util/Map;

    return-void
.end method

.method public whereContainedIn(Ljava/lang/String;Ljava/util/Collection;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "$in"

    .line 376
    invoke-virtual {p0, p1, v0, p2}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public whereContains(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, ".*%s.*"

    .line 474
    invoke-static {p2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 475
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/query/QueryConditions;->whereMatches(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public whereContainsAll(Ljava/lang/String;Ljava/util/Collection;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "*>;)V"
        }
    .end annotation

    const-string v0, "$all"

    .line 483
    invoke-virtual {p0, p1, v0, p2}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public whereDoesNotExist(Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    .line 487
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "$exists"

    invoke-virtual {p0, p1, v1, v0}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public whereEndsWith(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, ".*%s$"

    .line 470
    invoke-static {p2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/query/QueryConditions;->whereMatches(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    .line 417
    instance-of v0, p2, Lcn/leancloud/LCObject;

    const-string v1, "__eq"

    if-eqz v0, :cond_10

    .line 418
    check-cast p2, Lcn/leancloud/LCObject;

    invoke-static {p2}, Lcn/leancloud/ops/Utils;->mapFromPointerObject(Lcn/leancloud/LCObject;)Ljava/util/Map;

    move-result-object p2

    invoke-virtual {p0, p1, v1, p2}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_13

    .line 420
    :cond_10
    invoke-virtual {p0, p1, v1, p2}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :goto_13
    return-void
.end method

.method public whereExists(Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x1

    .line 380
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "$exists"

    invoke-virtual {p0, p1, v1, v0}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public whereGreaterThan(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    const-string v0, "$gt"

    .line 384
    invoke-virtual {p0, p1, v0, p2}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public whereGreaterThanOrEqualTo(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    .line 372
    new-instance v0, Lcn/leancloud/query/QueryOperation;

    const-string v1, "$gte"

    invoke-direct {v0, p1, v1, p2}, Lcn/leancloud/query/QueryOperation;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Lcn/leancloud/query/QueryOperation;)V

    return-void
.end method

.method public whereLessThan(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    const-string v0, "$lt"

    .line 388
    invoke-virtual {p0, p1, v0, p2}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public whereLessThanOrEqualTo(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    const-string v0, "$lte"

    .line 392
    invoke-virtual {p0, p1, v0, p2}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public whereMatches(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    const-string v0, "$regex"

    .line 396
    invoke-virtual {p0, p1, v0, p2}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public whereMatches(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const-string v0, "$regex"

    .line 400
    invoke-virtual {p0, p1, v0, p2}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p2, "$options"

    .line 401
    invoke-virtual {p0, p1, p2, p3}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public whereNear(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;)V
    .registers 4

    const-string v0, "$nearSphere"

    .line 405
    invoke-static {p2}, Lcn/leancloud/ops/Utils;->mapFromGeoPoint(Lcn/leancloud/types/LCGeoPoint;)Ljava/util/Map;

    move-result-object p2

    invoke-virtual {p0, p1, v0, p2}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public whereNotContainedIn(Ljava/lang/String;Ljava/util/Collection;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "$nin"

    .line 409
    invoke-virtual {p0, p1, v0, p2}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public whereNotEqualTo(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    const-string v0, "$ne"

    .line 413
    invoke-virtual {p0, p1, v0, p2}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public whereSizeEqual(Ljava/lang/String;I)V
    .registers 4

    const-string v0, "$size"

    .line 479
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p1, v0, p2}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public whereStartsWith(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "^%s.*"

    .line 425
    invoke-static {p2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/query/QueryConditions;->whereMatches(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public whereWithinGeoBox(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;Lcn/leancloud/types/LCGeoPoint;)V
    .registers 5

    .line 429
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 430
    invoke-static {p2}, Lcn/leancloud/ops/Utils;->mapFromGeoPoint(Lcn/leancloud/types/LCGeoPoint;)Ljava/util/Map;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 431
    invoke-static {p3}, Lcn/leancloud/ops/Utils;->mapFromGeoPoint(Lcn/leancloud/types/LCGeoPoint;)Ljava/util/Map;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p2, "$box"

    .line 432
    invoke-static {p2, v0}, Lcn/leancloud/utils/LCUtils;->createMap(Ljava/lang/String;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p2

    const-string p3, "$within"

    .line 433
    invoke-virtual {p0, p1, p3, p2}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public whereWithinKilometers(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;D)V
    .registers 12

    const-wide/high16 v5, -0x4010000000000000L    # -1.0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    .line 437
    invoke-virtual/range {v0 .. v6}, Lcn/leancloud/query/QueryConditions;->whereWithinKilometers(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;DD)V

    return-void
.end method

.method public whereWithinKilometers(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;DD)V
    .registers 10

    const-string v0, "$nearSphere"

    .line 442
    invoke-static {p2}, Lcn/leancloud/ops/Utils;->mapFromGeoPoint(Lcn/leancloud/types/LCGeoPoint;)Ljava/util/Map;

    move-result-object p2

    invoke-static {v0, p2}, Lcn/leancloud/utils/LCUtils;->createMap(Ljava/lang/String;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p2

    const-wide/16 v0, 0x0

    cmpl-double v2, p3, v0

    if-ltz v2, :cond_19

    const-string v2, "$maxDistanceInKilometers"

    .line 444
    invoke-static {p3, p4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p3

    invoke-interface {p2, v2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_19
    cmpl-double p3, p5, v0

    if-ltz p3, :cond_26

    const-string p3, "$minDistanceInKilometers"

    .line 447
    invoke-static {p5, p6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p4

    invoke-interface {p2, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_26
    const/4 p3, 0x0

    .line 449
    invoke-virtual {p0, p1, p3, p2}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public whereWithinMiles(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;D)V
    .registers 12

    const-wide/high16 v5, -0x4010000000000000L    # -1.0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    .line 453
    invoke-virtual/range {v0 .. v6}, Lcn/leancloud/query/QueryConditions;->whereWithinMiles(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;DD)V

    return-void
.end method

.method public whereWithinMiles(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;DD)V
    .registers 10

    const-string v0, "$nearSphere"

    .line 459
    invoke-static {p2}, Lcn/leancloud/ops/Utils;->mapFromGeoPoint(Lcn/leancloud/types/LCGeoPoint;)Ljava/util/Map;

    move-result-object p2

    invoke-static {v0, p2}, Lcn/leancloud/utils/LCUtils;->createMap(Ljava/lang/String;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p2

    const-wide/16 v0, 0x0

    cmpl-double v2, p3, v0

    if-ltz v2, :cond_19

    const-string v2, "$maxDistanceInMiles"

    .line 461
    invoke-static {p3, p4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p3

    invoke-interface {p2, v2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_19
    cmpl-double p3, p5, v0

    if-ltz p3, :cond_26

    const-string p3, "$minDistanceInMiles"

    .line 464
    invoke-static {p5, p6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p4

    invoke-interface {p2, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_26
    const/4 p3, 0x0

    .line 466
    invoke-virtual {p0, p1, p3, p2}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public whereWithinRadians(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;D)V
    .registers 12

    const-wide/high16 v5, -0x4010000000000000L    # -1.0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    .line 356
    invoke-virtual/range {v0 .. v6}, Lcn/leancloud/query/QueryConditions;->whereWithinRadians(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;DD)V

    return-void
.end method

.method public whereWithinRadians(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;DD)V
    .registers 10

    const-string v0, "$nearSphere"

    .line 361
    invoke-static {p2}, Lcn/leancloud/ops/Utils;->mapFromGeoPoint(Lcn/leancloud/types/LCGeoPoint;)Ljava/util/Map;

    move-result-object p2

    invoke-static {v0, p2}, Lcn/leancloud/utils/LCUtils;->createMap(Ljava/lang/String;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p2

    const-wide/16 v0, 0x0

    cmpl-double v2, p3, v0

    if-ltz v2, :cond_19

    const-string v2, "$maxDistanceInRadians"

    .line 363
    invoke-static {p3, p4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p3

    invoke-interface {p2, v2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_19
    cmpl-double p3, p5, v0

    if-ltz p3, :cond_26

    const-string p3, "$minDistanceInRadians"

    .line 366
    invoke-static {p5, p6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p4

    invoke-interface {p2, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    :cond_26
    new-instance p3, Lcn/leancloud/query/QueryOperation;

    const/4 p4, 0x0

    invoke-direct {p3, p1, p4, p2}, Lcn/leancloud/query/QueryOperation;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, p3}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Lcn/leancloud/query/QueryOperation;)V

    return-void
.end method
