###### Class org.apache.tools.ant.types.resources.comparators.DelegatedResourceComparator (org.apache.tools.ant.types.resources.comparators.DelegatedResourceComparator)
.class public Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;
.super Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;
.source "DelegatedResourceComparator.java"


# instance fields
.field private resourceComparators:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 35
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->resourceComparators:Ljava/util/List;

    return-void
.end method

.method private static composite(Ljava/util/List;)Ljava/util/Comparator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ljava/util/Comparator<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;>;)",
            "Ljava/util/Comparator<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_1c

    .line 128
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_7
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Comparator;

    if-nez v0, :cond_17

    move-object v0, v1

    goto :goto_7

    .line 133
    :cond_17
    invoke-interface {v0, v1}, Ljava/util/Comparator;->thenComparing(Ljava/util/Comparator;)Ljava/util/Comparator;

    move-result-object v0

    goto :goto_7

    :cond_1c
    if-nez v0, :cond_22

    .line 136
    invoke-static {}, Ljava/util/Comparator;->naturalOrder()Ljava/util/Comparator;

    move-result-object v0

    :cond_22
    return-object v0
.end method

.method private getRef()Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;
    .registers 2

    .line 122
    const-class v0, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->getCheckedRef(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;

    return-object v0
.end method


# virtual methods
.method public declared-synchronized add(Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;)V
    .registers 3

    monitor-enter p0

    .line 44
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->isReference()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_24

    if-nez v0, :cond_1f

    if-nez p1, :cond_b

    .line 48
    monitor-exit p0

    return-void

    .line 50
    :cond_b
    :try_start_b
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->resourceComparators:Ljava/util/List;

    if-nez v0, :cond_14

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    :cond_14
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->resourceComparators:Ljava/util/List;

    .line 51
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 52
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->setChecked(Z)V
    :try_end_1d
    .catchall {:try_start_b .. :try_end_1d} :catchall_24

    .line 53
    monitor-exit p0

    return-void

    .line 45
    :cond_1f
    :try_start_1f
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
    :try_end_24
    .catchall {:try_start_1f .. :try_end_24} :catchall_24

    :catchall_24
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected dieOnCircularReference(Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Stack<",
            "Ljava/lang/Object;",
            ">;",
            "Lorg/apache/tools/ant/Project;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 104
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 107
    :cond_7
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->isReference()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 108
    invoke-super {p0, p1, p2}, Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;->dieOnCircularReference(Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V

    goto :goto_39

    .line 110
    :cond_11
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->resourceComparators:Ljava/util/List;

    if-eqz v0, :cond_35

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_35

    .line 111
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->resourceComparators:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_21
    :goto_21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/resources/comparators/ResourceComparator;

    .line 112
    instance-of v2, v1, Lorg/apache/tools/ant/types/DataType;

    if-eqz v2, :cond_21

    .line 113
    invoke-static {v1, p1, p2}, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->pushAndInvokeCircularReferenceCheck(Lorg/apache/tools/ant/types/DataType;Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V

    goto :goto_21

    :cond_35
    const/4 p1, 0x1

    .line 117
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->setChecked(Z)V

    :goto_39
    return-void
.end method

.method public declared-synchronized equals(Ljava/lang/Object;)Z
    .registers 5

    monitor-enter p0

    const/4 v0, 0x1

    if-ne p1, p0, :cond_6

    .line 64
    monitor-exit p0

    return v0

    .line 66
    :cond_6
    :try_start_6
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->isReference()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 67
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->getRef()Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_14
    .catchall {:try_start_6 .. :try_end_14} :catchall_30

    monitor-exit p0

    return p1

    .line 69
    :cond_16
    :try_start_16
    instance-of v1, p1, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;

    const/4 v2, 0x0

    if-eqz v1, :cond_2e

    .line 70
    check-cast p1, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;

    iget-object p1, p1, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->resourceComparators:Ljava/util/List;

    .line 71
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->resourceComparators:Ljava/util/List;

    if-nez v1, :cond_28

    if-nez p1, :cond_26

    goto :goto_2c

    :cond_26
    move v0, v2

    goto :goto_2c

    :cond_28
    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_2c
    .catchall {:try_start_16 .. :try_end_2c} :catchall_30

    :goto_2c
    monitor-exit p0

    return v0

    .line 73
    :cond_2e
    monitor-exit p0

    return v2

    :catchall_30
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized hashCode()I
    .registers 2

    monitor-enter p0

    .line 82
    :try_start_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->isReference()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 83
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->getRef()Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->hashCode()I

    move-result v0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_1d

    monitor-exit p0

    return v0

    .line 85
    :cond_11
    :try_start_11
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->resourceComparators:Ljava/util/List;

    if-nez v0, :cond_17

    const/4 v0, 0x0

    goto :goto_1b

    :cond_17
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0
    :try_end_1b
    .catchall {:try_start_11 .. :try_end_1b} :catchall_1d

    :goto_1b
    monitor-exit p0

    return v0

    :catchall_1d
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected declared-synchronized resourceCompare(Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/ant/types/Resource;)I
    .registers 4

    monitor-enter p0

    .line 91
    :try_start_1
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->resourceComparators:Ljava/util/List;

    invoke-static {v0}, Lorg/apache/tools/ant/types/resources/comparators/DelegatedResourceComparator;->composite(Ljava/util/List;)Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    monitor-exit p0

    return p1

    :catchall_d
    move-exception p1

    monitor-exit p0

    throw p1
.end method
