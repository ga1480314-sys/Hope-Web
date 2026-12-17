###### Class org.eclipse.jgit.util.SimpleLruCache (org.eclipse.jgit.util.SimpleLruCache)
.class public Lorg/eclipse/jgit/util/SimpleLruCache;
.super Ljava/lang/Object;
.source "SimpleLruCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/SimpleLruCache$Entry;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private lock:Ljava/util/concurrent/locks/Lock;

.field private map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "TK;",
            "Lorg/eclipse/jgit/util/SimpleLruCache$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation
.end field

.field private volatile maximumSize:I

.field private purgeSize:I

.field private volatile time:J


# direct methods
.method public constructor <init>(IF)V
    .registers 5

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->lock:Ljava/util/concurrent/locks/Lock;

    .line 70
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->map:Ljava/util/Map;

    const-wide/16 v0, 0x0

    .line 77
    iput-wide v0, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->time:J

    .line 106
    invoke-static {p2}, Lorg/eclipse/jgit/util/SimpleLruCache;->checkPurgeFactor(F)V

    .line 107
    iput p1, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->maximumSize:I

    .line 108
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/SimpleLruCache;->purgeSize(IF)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->purgeSize:I

    return-void
.end method

.method private static checkPurgeFactor(F)V
    .registers 5

    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-lez v0, :cond_c

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p0, v0

    if-gez v0, :cond_c

    return-void

    .line 81
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 82
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidPurgeFactor:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 83
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    aput-object p0, v2, v3

    .line 82
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 81
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/util/SimpleLruCache$Entry;)J
    .registers 3

    .line 217
    invoke-static {p0}, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;->access$2(Lorg/eclipse/jgit/util/SimpleLruCache$Entry;)J

    move-result-wide v0

    neg-long v0, v0

    return-wide v0
.end method

.method private purge()V
    .registers 5

    .line 208
    iget-object v0, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->tryLock()Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 210
    :try_start_8
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->map:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 213
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_17
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_49

    .line 217
    new-instance v1, Lorg/eclipse/jgit/util/SimpleLruCache$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/eclipse/jgit/util/SimpleLruCache$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v1

    .line 216
    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 218
    iget v1, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->purgeSize:I

    .line 219
    :goto_2b
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2
    :try_end_2f
    .catchall {:try_start_8 .. :try_end_2f} :catchall_53

    if-lt v1, v2, :cond_37

    .line 223
    iget-object v0, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_5a

    .line 220
    :cond_37
    :try_start_37
    iget-object v2, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->map:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;

    invoke-static {v3}, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;->access$3(Lorg/eclipse/jgit/util/SimpleLruCache$Entry;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    .line 213
    :cond_49
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;

    .line 214
    invoke-virtual {v2}, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;->copyAccessTime()V
    :try_end_52
    .catchall {:try_start_37 .. :try_end_52} :catchall_53

    goto :goto_17

    :catchall_53
    move-exception v0

    .line 223
    iget-object v1, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 224
    throw v0

    :cond_5a
    :goto_5a
    return-void
.end method

.method private static purgeSize(IF)I
    .registers 3

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    int-to-float p0, p0

    mul-float/2addr v0, p0

    float-to-int p0, v0

    return p0
.end method

.method private tick()J
    .registers 5

    .line 167
    iget-wide v0, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->time:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->time:J

    return-wide v0
.end method


# virtual methods
.method public configure(IF)V
    .registers 4

    .line 193
    iget-object v0, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 195
    :try_start_5
    invoke-static {p2}, Lorg/eclipse/jgit/util/SimpleLruCache;->checkPurgeFactor(F)V

    .line 196
    iput p1, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->maximumSize:I

    .line 197
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/SimpleLruCache;->purgeSize(IF)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->purgeSize:I

    .line 198
    iget-object p1, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->map:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    iget p2, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->maximumSize:I

    if-lt p1, p2, :cond_1d

    .line 199
    invoke-direct {p0}, Lorg/eclipse/jgit/util/SimpleLruCache;->purge()V
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_23

    .line 202
    :cond_1d
    iget-object p1, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_23
    move-exception p1

    iget-object p2, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 203
    throw p1
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    .line 131
    iget-object v0, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;

    if-eqz p1, :cond_16

    .line 133
    invoke-direct {p0}, Lorg/eclipse/jgit/util/SimpleLruCache;->tick()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;->access$0(Lorg/eclipse/jgit/util/SimpleLruCache$Entry;J)V

    .line 134
    invoke-static {p1}, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;->access$1(Lorg/eclipse/jgit/util/SimpleLruCache$Entry;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_16
    const/4 p1, 0x0

    return-object p1
.end method

.method public put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)TV;"
        }
    .end annotation

    .line 158
    iget-object v0, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->map:Ljava/util/Map;

    new-instance v1, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;

    invoke-direct {p0}, Lorg/eclipse/jgit/util/SimpleLruCache;->tick()J

    move-result-wide v2

    invoke-direct {v1, p1, p2, v2, v3}, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;-><init>(Ljava/lang/Object;Ljava/lang/Object;J)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    iget-object p1, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->map:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    iget v0, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->maximumSize:I

    if-le p1, v0, :cond_1b

    .line 160
    invoke-direct {p0}, Lorg/eclipse/jgit/util/SimpleLruCache;->purge()V

    :cond_1b
    return-object p2
.end method

.method public size()I
    .registers 2

    .line 176
    iget-object v0, p0, Lorg/eclipse/jgit/util/SimpleLruCache;->map:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    return v0
.end method

###### Class org.eclipse.jgit.util.SimpleLruCache.Entry (org.eclipse.jgit.util.SimpleLruCache$Entry)
.class Lorg/eclipse/jgit/util/SimpleLruCache$Entry;
.super Ljava/lang/Object;
.source "SimpleLruCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/SimpleLruCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Entry"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final key:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TK;"
        }
    .end annotation
.end field

.field private volatile lastAccessed:J

.field private lastAccessedSorting:J

.field private final value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TV;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;J)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;J)V"
        }
    .end annotation

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;->key:Ljava/lang/Object;

    .line 52
    iput-object p2, p0, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;->value:Ljava/lang/Object;

    .line 53
    iput-wide p3, p0, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;->lastAccessed:J

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/util/SimpleLruCache$Entry;J)V
    .registers 3

    .line 46
    iput-wide p1, p0, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;->lastAccessed:J

    return-void
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/util/SimpleLruCache$Entry;)Ljava/lang/Object;
    .registers 1

    .line 43
    iget-object p0, p0, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;->value:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/util/SimpleLruCache$Entry;)J
    .registers 3

    .line 48
    iget-wide v0, p0, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;->lastAccessedSorting:J

    return-wide v0
.end method

.method static synthetic access$3(Lorg/eclipse/jgit/util/SimpleLruCache$Entry;)Ljava/lang/Object;
    .registers 1

    .line 41
    iget-object p0, p0, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;->key:Ljava/lang/Object;

    return-object p0
.end method


# virtual methods
.method copyAccessTime()V
    .registers 3

    .line 57
    iget-wide v0, p0, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;->lastAccessed:J

    iput-wide v0, p0, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;->lastAccessedSorting:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Entry [lastAccessed="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;->lastAccessed:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", key="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;->key:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", value="

    .line 64
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;->value:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 63
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.util.SimpleLruCache$$ExternalSyntheticLambda0 (org.eclipse.jgit.util.SimpleLruCache$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/util/SimpleLruCache$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToLongFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsLong(Ljava/lang/Object;)J
    .registers 4

    check-cast p1, Lorg/eclipse/jgit/util/SimpleLruCache$Entry;

    invoke-static {p1}, Lorg/eclipse/jgit/util/SimpleLruCache;->lambda$0(Lorg/eclipse/jgit/util/SimpleLruCache$Entry;)J

    move-result-wide v0

    return-wide v0
.end method
