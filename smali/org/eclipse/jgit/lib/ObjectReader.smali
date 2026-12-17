###### Class org.eclipse.jgit.lib.ObjectReader (org.eclipse.jgit.lib.ObjectReader)
.class public abstract Lorg/eclipse/jgit/lib/ObjectReader;
.super Ljava/lang/Object;
.source "ObjectReader.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/ObjectReader$Filter;
    }
.end annotation


# static fields
.field public static final OBJ_ANY:I = -0x1


# instance fields
.field protected streamFileThreshold:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abbreviate(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x7

    .line 79
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/lib/ObjectReader;->abbreviate(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p1

    return-object p1
.end method

.method public abbreviate(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x28

    if-ne p2, v0, :cond_9

    .line 107
    invoke-static {p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p1

    return-object p1

    .line 109
    :cond_9
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->abbreviate(I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v1

    .line 110
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/lib/ObjectReader;->resolve(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)Ljava/util/Collection;

    move-result-object v2

    .line 111
    :goto_11
    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ge v4, v3, :cond_51

    if-lt p2, v0, :cond_1b

    goto :goto_51

    :cond_1b
    add-int/lit8 p2, p2, 0x1

    .line 112
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->abbreviate(I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v3

    .line 113
    new-instance v5, Ljava/util/ArrayList;

    const/16 v1, 0x8

    invoke-direct {v5, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 114
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2c
    :goto_2c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_41

    .line 118
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_3b

    move-object v1, v3

    move-object v2, v5

    goto :goto_11

    .line 121
    :cond_3b
    invoke-virtual {p0, v3}, Lorg/eclipse/jgit/lib/ObjectReader;->resolve(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)Ljava/util/Collection;

    move-result-object v2

    move-object v1, v3

    goto :goto_11

    .line 114
    :cond_41
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/ObjectId;

    .line 115
    invoke-virtual {v3, v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->prefixCompare(Lorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v6

    if-nez v6, :cond_2c

    .line 116
    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2c

    :cond_51
    :goto_51
    return-object v1
.end method

.method public abstract close()V
.end method

.method public createObjectReachabilityChecker(Lorg/eclipse/jgit/revwalk/ObjectWalk;)Lorg/eclipse/jgit/revwalk/ObjectReachabilityChecker;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 460
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader;->getBitmapIndex()Lorg/eclipse/jgit/lib/BitmapIndex;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 461
    new-instance v0, Lorg/eclipse/jgit/internal/revwalk/BitmappedObjectReachabilityChecker;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/internal/revwalk/BitmappedObjectReachabilityChecker;-><init>(Lorg/eclipse/jgit/revwalk/ObjectWalk;)V

    return-object v0

    .line 464
    :cond_c
    new-instance v0, Lorg/eclipse/jgit/internal/revwalk/PedestrianObjectReachabilityChecker;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/internal/revwalk/PedestrianObjectReachabilityChecker;-><init>(Lorg/eclipse/jgit/revwalk/ObjectWalk;)V

    return-object v0
.end method

.method public createReachabilityChecker(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/revwalk/ReachabilityChecker;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 433
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader;->getBitmapIndex()Lorg/eclipse/jgit/lib/BitmapIndex;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 434
    new-instance v0, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/internal/revwalk/BitmappedReachabilityChecker;-><init>(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    return-object v0

    .line 437
    :cond_c
    new-instance v0, Lorg/eclipse/jgit/internal/revwalk/PedestrianReachabilityChecker;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/internal/revwalk/PedestrianReachabilityChecker;-><init>(ZLorg/eclipse/jgit/revwalk/RevWalk;)V

    return-object v0
.end method

.method public getBitmapIndex()Lorg/eclipse/jgit/lib/BitmapIndex;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getCreatedFromInserter()Lorg/eclipse/jgit/lib/ObjectInserter;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getObjectSize(Lorg/eclipse/jgit/lib/AnyObjectId;I)J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 330
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectLoader;->getSize()J

    move-result-wide p1

    return-wide p1
.end method

.method public getObjectSize(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;Z)",
            "Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue<",
            "TT;>;"
        }
    .end annotation

    .line 349
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 350
    new-instance p2, Lorg/eclipse/jgit/lib/ObjectReader$2;

    invoke-direct {p2, p0, p1}, Lorg/eclipse/jgit/lib/ObjectReader$2;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;Ljava/util/Iterator;)V

    return-object p2
.end method

.method public abstract getShallowCommits()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public getStreamFileThreshold()I
    .registers 2

    .line 514
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectReader;->streamFileThreshold:I

    return v0
.end method

.method public has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, -0x1

    .line 169
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/lib/ObjectReader;->has(Lorg/eclipse/jgit/lib/AnyObjectId;I)Z

    move-result p1

    return p1
.end method

.method public has(Lorg/eclipse/jgit/lib/AnyObjectId;I)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 191
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;
    :try_end_3
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_0 .. :try_end_3} :catch_5

    const/4 p1, 0x1

    return p1

    :catch_5
    const/4 p1, 0x0

    return p1
.end method

.method public abstract newReader()Lorg/eclipse/jgit/lib/ObjectReader;
.end method

.method public open(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;Z)",
            "Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue<",
            "TT;>;"
        }
    .end annotation

    .line 263
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 264
    new-instance p2, Lorg/eclipse/jgit/lib/ObjectReader$1;

    invoke-direct {p2, p0, p1}, Lorg/eclipse/jgit/lib/ObjectReader$1;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;Ljava/util/Iterator;)V

    return-object p2
.end method

.method public open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, -0x1

    .line 212
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    return-object p1
.end method

.method public abstract open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract resolve(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/AbbreviatedObjectId;",
            ")",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public setAvoidUnreachableObjects(Z)V
    .registers 2

    return-void
.end method

.method public setStreamFileThreshold(I)V
    .registers 2

    .line 503
    iput p1, p0, Lorg/eclipse/jgit/lib/ObjectReader;->streamFileThreshold:I

    return-void
.end method

###### Class org.eclipse.jgit.lib.ObjectReader.AnonymousClass1 (org.eclipse.jgit.lib.ObjectReader$1)
.class Lorg/eclipse/jgit/lib/ObjectReader$1;
.super Ljava/lang/Object;
.source "ObjectReader.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/lib/ObjectReader;->open(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private cur:Lorg/eclipse/jgit/lib/ObjectId;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/eclipse/jgit/lib/ObjectReader;

.field private final synthetic val$idItr:Ljava/util/Iterator;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/ObjectReader;Ljava/util/Iterator;)V
    .registers 3

    .line 264
    iput-object p1, p0, Lorg/eclipse/jgit/lib/ObjectReader$1;->this$0:Lorg/eclipse/jgit/lib/ObjectReader;

    iput-object p2, p0, Lorg/eclipse/jgit/lib/ObjectReader$1;->val$idItr:Ljava/util/Iterator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cancel(Z)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public getCurrent()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 278
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectReader$1;->cur:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 283
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectReader$1;->cur:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public next()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 269
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectReader$1;->val$idItr:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 270
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectReader$1;->val$idItr:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ObjectId;

    iput-object v0, p0, Lorg/eclipse/jgit/lib/ObjectReader$1;->cur:Lorg/eclipse/jgit/lib/ObjectId;

    const/4 v0, 0x1

    return v0

    :cond_14
    const/4 v0, 0x0

    return v0
.end method

.method public open()Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 288
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectReader$1;->this$0:Lorg/eclipse/jgit/lib/ObjectReader;

    iget-object v1, p0, Lorg/eclipse/jgit/lib/ObjectReader$1;->cur:Lorg/eclipse/jgit/lib/ObjectId;

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    return-object v0
.end method

.method public release()V
    .registers 1

    return-void
.end method

###### Class org.eclipse.jgit.lib.ObjectReader.AnonymousClass2 (org.eclipse.jgit.lib.ObjectReader$2)
.class Lorg/eclipse/jgit/lib/ObjectReader$2;
.super Ljava/lang/Object;
.source "ObjectReader.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/lib/ObjectReader;->getObjectSize(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private cur:Lorg/eclipse/jgit/lib/ObjectId;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private sz:J

.field final synthetic this$0:Lorg/eclipse/jgit/lib/ObjectReader;

.field private final synthetic val$idItr:Ljava/util/Iterator;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/ObjectReader;Ljava/util/Iterator;)V
    .registers 3

    .line 350
    iput-object p1, p0, Lorg/eclipse/jgit/lib/ObjectReader$2;->this$0:Lorg/eclipse/jgit/lib/ObjectReader;

    iput-object p2, p0, Lorg/eclipse/jgit/lib/ObjectReader$2;->val$idItr:Ljava/util/Iterator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cancel(Z)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public getCurrent()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 367
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectReader$2;->cur:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 372
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectReader$2;->cur:Lorg/eclipse/jgit/lib/ObjectId;

    return-object v0
.end method

.method public getSize()J
    .registers 3

    .line 377
    iget-wide v0, p0, Lorg/eclipse/jgit/lib/ObjectReader$2;->sz:J

    return-wide v0
.end method

.method public next()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 357
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectReader$2;->val$idItr:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 358
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectReader$2;->val$idItr:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ObjectId;

    iput-object v0, p0, Lorg/eclipse/jgit/lib/ObjectReader$2;->cur:Lorg/eclipse/jgit/lib/ObjectId;

    .line 359
    iget-object v1, p0, Lorg/eclipse/jgit/lib/ObjectReader$2;->this$0:Lorg/eclipse/jgit/lib/ObjectReader;

    const/4 v2, -0x1

    invoke-virtual {v1, v0, v2}, Lorg/eclipse/jgit/lib/ObjectReader;->getObjectSize(Lorg/eclipse/jgit/lib/AnyObjectId;I)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/lib/ObjectReader$2;->sz:J

    const/4 v0, 0x1

    return v0

    :cond_1d
    const/4 v0, 0x0

    return v0
.end method

.method public release()V
    .registers 1

    return-void
.end method

###### Class org.eclipse.jgit.lib.ObjectReader.Filter (org.eclipse.jgit.lib.ObjectReader$Filter)
.class public abstract Lorg/eclipse/jgit/lib/ObjectReader$Filter;
.super Lorg/eclipse/jgit/lib/ObjectReader;
.source "ObjectReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/ObjectReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Filter"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 522
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectReader;-><init>()V

    return-void
.end method


# virtual methods
.method public abbreviate(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 537
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectReader;->abbreviate(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p1

    return-object p1
.end method

.method public abbreviate(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 543
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/lib/ObjectReader;->abbreviate(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .registers 2

    .line 617
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    return-void
.end method

.method protected abstract delegate()Lorg/eclipse/jgit/lib/ObjectReader;
.end method

.method public getBitmapIndex()Lorg/eclipse/jgit/lib/BitmapIndex;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 606
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->getBitmapIndex()Lorg/eclipse/jgit/lib/BitmapIndex;

    move-result-object v0

    return-object v0
.end method

.method public getCreatedFromInserter()Lorg/eclipse/jgit/lib/ObjectInserter;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 612
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->getCreatedFromInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v0

    return-object v0
.end method

.method public getObjectSize(Lorg/eclipse/jgit/lib/AnyObjectId;I)J
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 590
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/lib/ObjectReader;->getObjectSize(Lorg/eclipse/jgit/lib/AnyObjectId;I)J

    move-result-wide p1

    return-wide p1
.end method

.method public getObjectSize(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;Z)",
            "Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue<",
            "TT;>;"
        }
    .end annotation

    .line 596
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/lib/ObjectReader;->getObjectSize(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/lib/AsyncObjectSizeQueue;

    move-result-object p1

    return-object p1
.end method

.method public getShallowCommits()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 577
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->getShallowCommits()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 554
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectReader;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    return p1
.end method

.method public has(Lorg/eclipse/jgit/lib/AnyObjectId;I)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 559
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/lib/ObjectReader;->has(Lorg/eclipse/jgit/lib/AnyObjectId;I)Z

    move-result p1

    return p1
.end method

.method public newReader()Lorg/eclipse/jgit/lib/ObjectReader;
    .registers 2

    .line 531
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->newReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    return-object v0
.end method

.method public open(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;Z)",
            "Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue<",
            "TT;>;"
        }
    .end annotation

    .line 583
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/lib/AsyncObjectLoaderQueue;

    move-result-object p1

    return-object p1
.end method

.method public open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 565
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    return-object p1
.end method

.method public open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 572
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    return-object p1
.end method

.method public resolve(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)Ljava/util/Collection;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/AbbreviatedObjectId;",
            ")",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 549
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectReader;->resolve(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)Ljava/util/Collection;

    move-result-object p1

    return-object p1
.end method

.method public setAvoidUnreachableObjects(Z)V
    .registers 3

    .line 601
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader$Filter;->delegate()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectReader;->setAvoidUnreachableObjects(Z)V

    return-void
.end method
