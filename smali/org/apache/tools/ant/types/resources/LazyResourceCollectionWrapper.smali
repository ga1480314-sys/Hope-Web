###### Class org.apache.tools.ant.types.resources.LazyResourceCollectionWrapper (org.apache.tools.ant.types.resources.LazyResourceCollectionWrapper)
.class public Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;
.super Lorg/apache/tools/ant/types/resources/AbstractResourceCollectionWrapper;
.source "LazyResourceCollectionWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;,
        Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;
    }
.end annotation


# instance fields
.field private final cachedResources:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;"
        }
    .end annotation
.end field

.field private filteringIterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;"
        }
    .end annotation
.end field

.field private final filteringIteratorSupplier:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Ljava/util/Iterator<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Lorg/apache/tools/ant/types/resources/AbstractResourceCollectionWrapper;-><init>()V

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;->cachedResources:Ljava/util/List;

    .line 40
    new-instance v0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$$ExternalSyntheticLambda0;-><init>(Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;)V

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;->filteringIteratorSupplier:Ljava/util/function/Supplier;

    return-void
.end method

.method static synthetic access$000(Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;)Ljava/util/List;
    .registers 1

    .line 32
    iget-object p0, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;->cachedResources:Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method protected createIterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;"
        }
    .end annotation

    .line 45
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;->isCache()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 46
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;->filteringIterator:Ljava/util/Iterator;

    if-nez v0, :cond_14

    .line 48
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;->filteringIteratorSupplier:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Iterator;

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;->filteringIterator:Ljava/util/Iterator;

    .line 50
    :cond_14
    new-instance v0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;

    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;->filteringIterator:Ljava/util/Iterator;

    invoke-direct {v0, p0, v1}, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;-><init>(Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;Ljava/util/Iterator;)V

    return-object v0

    .line 52
    :cond_1c
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;->filteringIteratorSupplier:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Iterator;

    return-object v0
.end method

.method protected filterResource(Lorg/apache/tools/ant/types/Resource;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method protected getSize()I
    .registers 4

    .line 59
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;->createIterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    .line 61
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_11

    .line 62
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_11
    return v1
.end method

.method synthetic lambda$new$0$org-apache-tools-ant-types-resources-LazyResourceCollectionWrapper()Ljava/util/Iterator;
    .registers 3

    .line 41
    new-instance v0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;->getResourceCollection()Lorg/apache/tools/ant/types/ResourceCollection;

    move-result-object v1

    invoke-interface {v1}, Lorg/apache/tools/ant/types/ResourceCollection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;-><init>(Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;Ljava/util/Iterator;)V

    return-object v0
.end method

###### Class org.apache.tools.ant.types.resources.LazyResourceCollectionWrapper.CachedIterator (org.apache.tools.ant.types.resources.LazyResourceCollectionWrapper$CachedIterator)
.class Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;
.super Ljava/lang/Object;
.source "LazyResourceCollectionWrapper.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CachedIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lorg/apache/tools/ant/types/Resource;",
        ">;"
    }
.end annotation


# instance fields
.field cursor:I

.field private final it:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;Ljava/util/Iterator;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;)V"
        }
    .end annotation

    .line 138
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;->this$0:Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 127
    iput p1, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;->cursor:I

    .line 139
    iput-object p2, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;->it:Ljava/util/Iterator;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 5

    .line 144
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;->this$0:Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;

    invoke-static {v0}, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;->access$000(Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;)Ljava/util/List;

    move-result-object v0

    monitor-enter v0

    .line 146
    :try_start_7
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;->this$0:Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;

    invoke-static {v1}, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;->access$000(Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;->cursor:I

    const/4 v3, 0x1

    if-le v1, v2, :cond_18

    .line 147
    monitor-exit v0

    return v3

    .line 150
    :cond_18
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;->it:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_23

    .line 151
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 154
    :cond_23
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;->it:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Resource;

    .line 155
    iget-object v2, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;->this$0:Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;

    invoke-static {v2}, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;->access$000(Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 156
    monitor-exit v0

    return v3

    :catchall_36
    move-exception v1

    monitor-exit v0
    :try_end_38
    .catchall {:try_start_7 .. :try_end_38} :catchall_36

    throw v1
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 125
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;->next()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    return-object v0
.end method

.method public next()Lorg/apache/tools/ant/types/Resource;
    .registers 5

    .line 163
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 166
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;->this$0:Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;

    invoke-static {v0}, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;->access$000(Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;)Ljava/util/List;

    move-result-object v0

    monitor-enter v0

    .line 169
    :try_start_d
    iget-object v1, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;->this$0:Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;

    invoke-static {v1}, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;->access$000(Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;)Ljava/util/List;

    move-result-object v1

    iget v2, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;->cursor:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$CachedIterator;->cursor:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/types/Resource;

    monitor-exit v0

    return-object v1

    :catchall_21
    move-exception v1

    .line 170
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_d .. :try_end_23} :catchall_21

    throw v1

    .line 164
    :cond_24
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .registers 2

    .line 175
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

###### Class org.apache.tools.ant.types.resources.LazyResourceCollectionWrapper.FilteringIterator (org.apache.tools.ant.types.resources.LazyResourceCollectionWrapper$FilteringIterator)
.class Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;
.super Ljava/lang/Object;
.source "LazyResourceCollectionWrapper.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FilteringIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lorg/apache/tools/ant/types/Resource;",
        ">;"
    }
.end annotation


# instance fields
.field ended:Z

.field protected final it:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;"
        }
    .end annotation
.end field

.field next:Lorg/apache/tools/ant/types/Resource;

.field final synthetic this$0:Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;Ljava/util/Iterator;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lorg/apache/tools/ant/types/Resource;",
            ">;)V"
        }
    .end annotation

    .line 87
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;->this$0:Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 81
    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;->next:Lorg/apache/tools/ant/types/Resource;

    const/4 p1, 0x0

    .line 83
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;->ended:Z

    .line 88
    iput-object p2, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;->it:Ljava/util/Iterator;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 4

    .line 93
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;->ended:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return v1

    .line 96
    :cond_6
    :goto_6
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;->next:Lorg/apache/tools/ant/types/Resource;

    const/4 v2, 0x1

    if-nez v0, :cond_2c

    .line 97
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;->it:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_16

    .line 98
    iput-boolean v2, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;->ended:Z

    return v1

    .line 101
    :cond_16
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;->it:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;->next:Lorg/apache/tools/ant/types/Resource;

    .line 102
    iget-object v2, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;->this$0:Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;

    invoke-virtual {v2, v0}, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;->filterResource(Lorg/apache/tools/ant/types/Resource;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    .line 103
    iput-object v0, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;->next:Lorg/apache/tools/ant/types/Resource;

    goto :goto_6

    :cond_2c
    return v2
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 79
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;->next()Lorg/apache/tools/ant/types/Resource;

    move-result-object v0

    return-object v0
.end method

.method public next()Lorg/apache/tools/ant/types/Resource;
    .registers 3

    .line 111
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 114
    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;->next:Lorg/apache/tools/ant/types/Resource;

    const/4 v1, 0x0

    .line 115
    iput-object v1, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$FilteringIterator;->next:Lorg/apache/tools/ant/types/Resource;

    return-object v0

    .line 112
    :cond_c
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

###### Class org.apache.tools.ant.types.resources.LazyResourceCollectionWrapper$$ExternalSyntheticLambda0 (org.apache.tools.ant.types.resources.LazyResourceCollectionWrapper$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper$$ExternalSyntheticLambda0;->f$0:Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/resources/LazyResourceCollectionWrapper;->lambda$new$0$org-apache-tools-ant-types-resources-LazyResourceCollectionWrapper()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method
