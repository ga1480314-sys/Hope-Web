###### Class org.eclipse.jgit.internal.storage.reftable.MergedReftable (org.eclipse.jgit.internal.storage.reftable.MergedReftable)
.class public Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;
.super Lorg/eclipse/jgit/internal/storage/reftable/Reftable;
.source "MergedReftable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$FilteringMergedRefCursor;,
        Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;,
        Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;,
        Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;,
        Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;
    }
.end annotation


# instance fields
.field private final tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;",
            ">;)V"
        }
    .end annotation

    .line 50
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/Reftable;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    .line 51
    invoke-interface {p1, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    .line 55
    array-length v1, p1

    :goto_f
    if-lt v0, v1, :cond_12

    return-void

    :cond_12
    aget-object v2, p1, v0

    const/4 v3, 0x1

    .line 56
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->setIncludeDeletes(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_f
.end method


# virtual methods
.method public allLogs()Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 147
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;)V

    const/4 v1, 0x0

    .line 148
    :goto_6
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    array-length v2, v2

    if-lt v1, v2, :cond_c

    return-object v0

    .line 149
    :cond_c
    new-instance v2, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->allLogs()Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;I)V

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->add(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_6
.end method

.method public allRefs()Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 107
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;)V

    const/4 v1, 0x0

    .line 108
    :goto_6
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    array-length v2, v2

    if-lt v1, v2, :cond_c

    return-object v0

    .line 109
    :cond_c
    new-instance v2, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->allRefs()Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;I)V

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->add(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_6
.end method

.method public byObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$FilteringMergedRefCursor;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$FilteringMergedRefCursor;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    const/4 v1, 0x0

    .line 138
    :goto_6
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    array-length v2, v2

    if-lt v1, v2, :cond_c

    return-object v0

    .line 139
    :cond_c
    new-instance v2, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    aget-object v3, v3, v1

    invoke-virtual {v3, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->byObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;I)V

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->add(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_6
.end method

.method public hasObjectMap()Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    move v2, v0

    move v3, v1

    :goto_4
    if-eqz v2, :cond_1c

    .line 98
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    array-length v5, v4

    if-lt v3, v5, :cond_c

    goto :goto_1c

    :cond_c
    if-eqz v2, :cond_18

    .line 99
    aget-object v2, v4, v3

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->hasObjectMap()Z

    move-result v2

    if-eqz v2, :cond_18

    move v2, v0

    goto :goto_19

    :cond_18
    move v2, v1

    :goto_19
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_1c
    :goto_1c
    return v2
.end method

.method public maxUpdateIndex()J
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    array-length v1, v0

    if-nez v1, :cond_8

    const-wide/16 v0, 0x0

    return-wide v0

    .line 68
    :cond_8
    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->maxUpdateIndex()J

    move-result-wide v0

    .line 69
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    array-length v2, v2

    add-int/lit8 v2, v2, -0x2

    :goto_16
    if-gez v2, :cond_19

    return-wide v0

    .line 70
    :cond_19
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->maxUpdateIndex()J

    move-result-wide v3

    cmp-long v3, v0, v3

    if-gez v3, :cond_2d

    .line 71
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->maxUpdateIndex()J

    move-result-wide v0

    :cond_2d
    add-int/lit8 v2, v2, -0x1

    goto :goto_16
.end method

.method public minUpdateIndex()J
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    array-length v1, v0

    if-nez v1, :cond_8

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_8
    const/4 v1, 0x0

    .line 85
    aget-object v0, v0, v1

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->minUpdateIndex()J

    move-result-wide v0

    const/4 v2, 0x1

    .line 86
    :goto_10
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    array-length v4, v3

    if-lt v2, v4, :cond_16

    return-wide v0

    .line 87
    :cond_16
    aget-object v3, v3, v2

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->minUpdateIndex()J

    move-result-wide v3

    cmp-long v3, v3, v0

    if-gez v3, :cond_28

    .line 88
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->minUpdateIndex()J

    move-result-wide v0

    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_10
.end method

.method queueSize()I
    .registers 3

    .line 166
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    array-length v0, v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public seekLog(Ljava/lang/String;J)Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 158
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;)V

    const/4 v1, 0x0

    .line 159
    :goto_6
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    array-length v2, v2

    if-lt v1, v2, :cond_c

    return-object v0

    .line 160
    :cond_c
    new-instance v2, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    aget-object v3, v3, v1

    invoke-virtual {v3, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->seekLog(Ljava/lang/String;J)Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;I)V

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->add(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_6
.end method

.method public seekRef(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;)V

    const/4 v1, 0x0

    .line 118
    :goto_6
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    array-length v2, v2

    if-lt v1, v2, :cond_c

    return-object v0

    .line 119
    :cond_c
    new-instance v2, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    aget-object v3, v3, v1

    invoke-virtual {v3, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->seekRef(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;I)V

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->add(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_6
.end method

.method public seekRefsWithPrefix(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    new-instance v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;)V

    const/4 v1, 0x0

    .line 128
    :goto_6
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    array-length v2, v2

    if-lt v1, v2, :cond_c

    return-object v0

    .line 129
    :cond_c
    new-instance v2, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->tables:[Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;

    aget-object v3, v3, v1

    invoke-virtual {v3, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableReader;->seekRefsWithPrefix(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;I)V

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->add(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_6
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.MergedReftable.FilteringMergedRefCursor (org.eclipse.jgit.internal.storage.reftable.MergedReftable$FilteringMergedRefCursor)
.class Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$FilteringMergedRefCursor;
.super Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;
.source "MergedReftable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FilteringMergedRefCursor"
.end annotation


# instance fields
.field final filterId:Lorg/eclipse/jgit/lib/AnyObjectId;

.field filteredRef:Lorg/eclipse/jgit/lib/Ref;

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 3

    .line 277
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$FilteringMergedRefCursor;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;-><init>(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;)V

    .line 278
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$FilteringMergedRefCursor;->filterId:Lorg/eclipse/jgit/lib/AnyObjectId;

    const/4 p1, 0x0

    .line 279
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$FilteringMergedRefCursor;->filteredRef:Lorg/eclipse/jgit/lib/Ref;

    return-void
.end method


# virtual methods
.method public getRef()Lorg/eclipse/jgit/lib/Ref;
    .registers 2

    .line 284
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$FilteringMergedRefCursor;->filteredRef:Lorg/eclipse/jgit/lib/Ref;

    return-object v0
.end method

.method public next()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 290
    :cond_0
    :goto_0
    invoke-super {p0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->next()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    .line 295
    :cond_8
    invoke-super {p0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 297
    :try_start_11
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$FilteringMergedRefCursor;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->seekRef(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    move-result-object v0
    :try_end_17
    .catchall {:try_start_11 .. :try_end_17} :catchall_47

    .line 298
    :try_start_17
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->next()Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 299
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$FilteringMergedRefCursor;->filterId:Lorg/eclipse/jgit/lib/AnyObjectId;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v3

    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/AnyObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 300
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$FilteringMergedRefCursor;->filteredRef:Lorg/eclipse/jgit/lib/Ref;
    :try_end_33
    .catchall {:try_start_17 .. :try_end_33} :catchall_40

    if-eqz v0, :cond_38

    .line 304
    :try_start_35
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V

    :cond_38
    const/4 v0, 0x1

    return v0

    :cond_3a
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V

    goto :goto_0

    :catchall_40
    move-exception v1

    if-eqz v0, :cond_46

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V

    :cond_46
    throw v1
    :try_end_47
    .catchall {:try_start_35 .. :try_end_47} :catchall_47

    :catchall_47
    move-exception v0

    if-eqz v1, :cond_50

    if-eq v1, v0, :cond_4f

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4f
    move-object v0, v1

    :cond_50
    throw v0
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.MergedReftable.LogQueueEntry (org.eclipse.jgit.internal.storage.reftable.MergedReftable$LogQueueEntry)
.class Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;
.super Ljava/lang/Object;
.source "MergedReftable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LogQueueEntry"
.end annotation


# instance fields
.field final lc:Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;

.field final stackIdx:I


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;I)V
    .registers 3

    .line 429
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 430
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->lc:Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;

    .line 431
    iput p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->stackIdx:I

    return-void
.end method

.method static compare(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;)I
    .registers 6

    .line 414
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1b

    .line 417
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->index()J

    move-result-wide v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->index()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->signum(J)I

    move-result v0

    :cond_1b
    if-nez v0, :cond_23

    .line 421
    iget p1, p1, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->stackIdx:I

    iget p0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->stackIdx:I

    sub-int v0, p1, p0

    :cond_23
    return v0
.end method


# virtual methods
.method index()J
    .registers 3

    .line 439
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->lc:Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->getUpdateIndex()J

    move-result-wide v0

    return-wide v0
.end method

.method name()Ljava/lang/String;
    .registers 2

    .line 435
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->lc:Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->getRefName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.MergedReftable.MergedLogCursor (org.eclipse.jgit.internal.storage.reftable.MergedReftable$MergedLogCursor)
.class Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;
.super Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;
.source "MergedReftable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MergedLogCursor"
.end annotation


# instance fields
.field private entry:Lorg/eclipse/jgit/lib/ReflogEntry;

.field private final queue:Ljava/util/PriorityQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/PriorityQueue<",
            "Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;",
            ">;"
        }
    .end annotation
.end field

.field private refName:Ljava/lang/String;

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;

.field private updateIndex:J


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;)V
    .registers 4

    .line 346
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;-><init>()V

    .line 347
    new-instance v0, Ljava/util/PriorityQueue;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->queueSize()I

    move-result p1

    new-instance v1, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v0, p1, v1}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->queue:Ljava/util/PriorityQueue;

    return-void
.end method

.method private skipShadowed(Ljava/lang/String;J)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 380
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->queue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;

    if-eqz v0, :cond_28

    .line 381
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->index()J

    move-result-wide v0

    cmp-long v0, p2, v0

    if-nez v0, :cond_28

    .line 382
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->queue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->add(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;)V

    goto :goto_0

    :cond_28
    return-void
.end method


# virtual methods
.method add(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 351
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->lc:Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->next()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 352
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->queue:Ljava/util/PriorityQueue;

    invoke-virtual {v0, p1}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_13

    .line 354
    :cond_e
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->lc:Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->close()V

    :goto_13
    return-void
.end method

.method public close()V
    .registers 2

    .line 406
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->queue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 407
    :cond_9
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->queue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->lc:Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->close()V

    goto :goto_0
.end method

.method public getRefName()Ljava/lang/String;
    .registers 2

    .line 391
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->refName:Ljava/lang/String;

    return-object v0
.end method

.method public getReflogEntry()Lorg/eclipse/jgit/lib/ReflogEntry;
    .registers 2

    .line 401
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->entry:Lorg/eclipse/jgit/lib/ReflogEntry;

    return-object v0
.end method

.method public getUpdateIndex()J
    .registers 3

    .line 396
    iget-wide v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->updateIndex:J

    return-wide v0
.end method

.method public next()Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 361
    :cond_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->queue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 366
    :cond_c
    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->lc:Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->getRefName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->refName:Ljava/lang/String;

    .line 367
    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->lc:Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->getUpdateIndex()J

    move-result-wide v2

    iput-wide v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->updateIndex:J

    .line 368
    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->lc:Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/reftable/LogCursor;->getReflogEntry()Lorg/eclipse/jgit/lib/ReflogEntry;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->entry:Lorg/eclipse/jgit/lib/ReflogEntry;

    .line 369
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;

    iget-boolean v2, v2, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->includeDeletes:Z

    const/4 v3, 0x1

    if-nez v2, :cond_30

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->entry:Lorg/eclipse/jgit/lib/ReflogEntry;

    if-nez v2, :cond_30

    goto :goto_31

    :cond_30
    move v1, v3

    .line 370
    :goto_31
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->refName:Ljava/lang/String;

    iget-wide v4, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->updateIndex:J

    invoke-direct {p0, v2, v4, v5}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->skipShadowed(Ljava/lang/String;J)V

    .line 371
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor;->add(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;)V

    if-eqz v1, :cond_0

    return v3
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.MergedReftable$MergedLogCursor$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.reftable.MergedReftable$MergedLogCursor$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedLogCursor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;

    check-cast p2, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;->compare(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$LogQueueEntry;)I

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.MergedReftable.MergedRefCursor (org.eclipse.jgit.internal.storage.reftable.MergedReftable$MergedRefCursor)
.class Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;
.super Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;
.source "MergedReftable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MergedRefCursor"
.end annotation


# instance fields
.field private head:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

.field private final queue:Ljava/util/PriorityQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/PriorityQueue<",
            "Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;",
            ">;"
        }
    .end annotation
.end field

.field private ref:Lorg/eclipse/jgit/lib/Ref;

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;)V
    .registers 4

    .line 174
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;-><init>()V

    .line 175
    new-instance v0, Ljava/util/PriorityQueue;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->queueSize()I

    move-result p1

    new-instance v1, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v0, p1, v1}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->queue:Ljava/util/PriorityQueue;

    return-void
.end method

.method private poll()Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;
    .registers 3

    .line 237
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->head:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    .line 239
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->head:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    return-object v0

    .line 242
    :cond_8
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->queue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    return-object v0
.end method

.method private skipShadowedRefs(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 247
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->head:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    if-eqz v0, :cond_5

    goto :goto_d

    :cond_5
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->queue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    :goto_d
    if-eqz v0, :cond_21

    .line 248
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 249
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->poll()Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->add(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;)V

    goto :goto_0

    :cond_21
    return-void
.end method


# virtual methods
.method add(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 183
    iget-object v0, p1, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->rc:Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->next()Z

    move-result v0

    if-nez v0, :cond_e

    .line 184
    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->rc:Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V

    goto :goto_4b

    .line 185
    :cond_e
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->head:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    if-nez v0, :cond_36

    .line 186
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->queue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    if-eqz v0, :cond_33

    .line 187
    invoke-static {p1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->compare(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;)I

    move-result v0

    if-gez v0, :cond_23

    goto :goto_33

    .line 190
    :cond_23
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->queue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->head:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    .line 191
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->queue:Ljava/util/PriorityQueue;

    invoke-virtual {v0, p1}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_4b

    .line 188
    :cond_33
    :goto_33
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->head:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    goto :goto_4b

    .line 193
    :cond_36
    invoke-static {p1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->compare(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;)I

    move-result v0

    if-lez v0, :cond_42

    .line 194
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->queue:Ljava/util/PriorityQueue;

    invoke-virtual {v0, p1}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_4b

    .line 196
    :cond_42
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->queue:Ljava/util/PriorityQueue;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->head:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    invoke-virtual {v0, v1}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    .line 197
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->head:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    :goto_4b
    return-void
.end method

.method public close()V
    .registers 2

    .line 263
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->head:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    if-eqz v0, :cond_c

    .line 264
    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->rc:Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V

    const/4 v0, 0x0

    .line 265
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->head:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    .line 267
    :cond_c
    :goto_c
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->queue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    return-void

    .line 268
    :cond_15
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->queue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    iget-object v0, v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->rc:Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->close()V

    goto :goto_c
.end method

.method public getRef()Lorg/eclipse/jgit/lib/Ref;
    .registers 2

    .line 258
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->ref:Lorg/eclipse/jgit/lib/Ref;

    return-object v0
.end method

.method public next()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 204
    :cond_0
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->poll()Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 209
    :cond_8
    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->rc:Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->ref:Lorg/eclipse/jgit/lib/Ref;

    .line 210
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->this$0:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;

    iget-boolean v2, v2, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;->includeDeletes:Z

    const/4 v3, 0x1

    if-nez v2, :cond_20

    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->rc:Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->wasDeleted()Z

    move-result v2

    if-eqz v2, :cond_20

    goto :goto_21

    :cond_20
    move v1, v3

    .line 211
    :goto_21
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->add(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;)V

    .line 212
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->ref:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->skipShadowedRefs(Ljava/lang/String;)V

    if-eqz v1, :cond_0

    return v3
.end method

.method public seekPastPrefix(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 221
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 222
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->queue:Ljava/util/PriorityQueue;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 223
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->head:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    if-eqz v1, :cond_11

    .line 224
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_11
    const/4 v1, 0x0

    .line 227
    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->head:Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    .line 228
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->queue:Ljava/util/PriorityQueue;

    invoke-virtual {v1}, Ljava/util/PriorityQueue;->clear()V

    .line 230
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_24

    return-void

    :cond_24
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    .line 231
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->rc:Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->seekPastPrefix(Ljava/lang/String;)V

    .line 232
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor;->add(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;)V

    goto :goto_1d
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.MergedReftable$MergedRefCursor$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.reftable.MergedReftable$MergedRefCursor$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$MergedRefCursor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    check-cast p2, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->compare(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;)I

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.internal.storage.reftable.MergedReftable.RefQueueEntry (org.eclipse.jgit.internal.storage.reftable.MergedReftable$RefQueueEntry)
.class Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;
.super Ljava/lang/Object;
.source "MergedReftable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RefQueueEntry"
.end annotation


# instance fields
.field final rc:Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

.field final stackIdx:I


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;I)V
    .registers 3

    .line 326
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 327
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->rc:Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    .line 328
    iput p2, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->stackIdx:I

    return-void
.end method

.method static compare(Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;)I
    .registers 6

    .line 311
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1b

    .line 314
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->updateIndex()J

    move-result-wide v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->updateIndex()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->signum(J)I

    move-result v0

    :cond_1b
    if-nez v0, :cond_23

    .line 318
    iget p1, p1, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->stackIdx:I

    iget p0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->stackIdx:I

    sub-int v0, p1, p0

    :cond_23
    return v0
.end method


# virtual methods
.method name()Ljava/lang/String;
    .registers 2

    .line 332
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->rc:Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method updateIndex()J
    .registers 3

    .line 336
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable$RefQueueEntry;->rc:Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/RefCursor;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getUpdateIndex()J

    move-result-wide v0

    return-wide v0
.end method
