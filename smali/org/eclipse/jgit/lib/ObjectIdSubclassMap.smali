###### Class org.eclipse.jgit.lib.ObjectIdSubclassMap (org.eclipse.jgit.lib.ObjectIdSubclassMap)
.class public Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;
.super Ljava/lang/Object;
.source "ObjectIdSubclassMap.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Lorg/eclipse/jgit/lib/ObjectIdSet;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Lorg/eclipse/jgit/lib/ObjectId;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "TV;>;",
        "Lorg/eclipse/jgit/lib/ObjectIdSet;"
    }
.end annotation


# static fields
.field private static final INITIAL_TABLE_SIZE:I = 0x800


# instance fields
.field private grow:I

.field private mask:I

.field size:I

.field table:[Lorg/eclipse/jgit/lib/ObjectId;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TV;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x800

    .line 48
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->initTable(I)V

    return-void
.end method

.method private final createArray(I)[Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)[TV;"
        }
    .end annotation

    .line 226
    new-array p1, p1, [Lorg/eclipse/jgit/lib/ObjectId;

    return-object p1
.end method

.method private grow()V
    .registers 5

    .line 207
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->table:[Lorg/eclipse/jgit/lib/ObjectId;

    .line 208
    array-length v1, v0

    shl-int/lit8 v2, v1, 0x1

    .line 210
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->initTable(I)V

    const/4 v2, 0x0

    :goto_9
    if-lt v2, v1, :cond_c

    return-void

    .line 212
    :cond_c
    aget-object v3, v0, v2

    if-eqz v3, :cond_13

    .line 214
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->insert(Lorg/eclipse/jgit/lib/ObjectId;)V

    :cond_13
    add-int/lit8 v2, v2, 0x1

    goto :goto_9
.end method

.method private initTable(I)V
    .registers 3

    shr-int/lit8 v0, p1, 0x1

    .line 219
    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->grow:I

    add-int/lit8 v0, p1, -0x1

    .line 220
    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->mask:I

    .line 221
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->createArray(I)[Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->table:[Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method

.method private insert(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)V"
        }
    .end annotation

    .line 198
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->mask:I

    .line 199
    iget v1, p1, Lorg/eclipse/jgit/lib/ObjectId;->w1:I

    and-int/2addr v1, v0

    .line 200
    iget-object v2, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->table:[Lorg/eclipse/jgit/lib/ObjectId;

    .line 201
    :goto_7
    aget-object v3, v2, v1

    if-nez v3, :cond_e

    .line 203
    aput-object p1, v2, v1

    return-void

    :cond_e
    add-int/lit8 v1, v1, 0x1

    and-int/2addr v1, v0

    goto :goto_7
.end method


# virtual methods
.method public add(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Q:TV;>(TQ;)V"
        }
    .end annotation

    .line 103
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->size:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->size:I

    iget v1, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->grow:I

    if-ne v0, v1, :cond_d

    .line 104
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->grow()V

    .line 105
    :cond_d
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->insert(Lorg/eclipse/jgit/lib/ObjectId;)V

    return-void
.end method

.method public addIfAbsent(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Q:TV;>(TQ;)TV;"
        }
    .end annotation

    .line 127
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->mask:I

    .line 128
    iget v1, p1, Lorg/eclipse/jgit/lib/ObjectId;->w1:I

    and-int/2addr v1, v0

    .line 129
    iget-object v2, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->table:[Lorg/eclipse/jgit/lib/ObjectId;

    .line 132
    :goto_7
    aget-object v3, v2, v1

    if-nez v3, :cond_1f

    .line 138
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->size:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->size:I

    iget v3, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->grow:I

    if-ne v0, v3, :cond_1c

    .line 139
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->grow()V

    .line 140
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->insert(Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_1e

    .line 142
    :cond_1c
    aput-object p1, v2, v1

    :goto_1e
    return-object p1

    .line 133
    :cond_1f
    invoke-static {v3, p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v4

    if-eqz v4, :cond_26

    return-object v3

    :cond_26
    add-int/lit8 v1, v1, 0x1

    and-int/2addr v1, v0

    goto :goto_7
.end method

.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 55
    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->size:I

    const/16 v0, 0x800

    .line 56
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->initTable(I)V

    return-void
.end method

.method public contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 2

    .line 88
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            ")TV;"
        }
    .end annotation

    .line 67
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->mask:I

    .line 68
    iget v1, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    and-int/2addr v1, v0

    .line 69
    iget-object v2, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->table:[Lorg/eclipse/jgit/lib/ObjectId;

    .line 72
    :goto_7
    aget-object v3, v2, v1

    if-nez v3, :cond_d

    const/4 p1, 0x0

    return-object p1

    .line 73
    :cond_d
    invoke-static {v3, p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v4

    if-eqz v4, :cond_14

    return-object v3

    :cond_14
    add-int/lit8 v1, v1, 0x1

    and-int/2addr v1, v0

    goto :goto_7
.end method

.method public isEmpty()Z
    .registers 2

    .line 162
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->size:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TV;>;"
        }
    .end annotation

    .line 168
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap$1;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap$1;-><init>(Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;)V

    return-object v0
.end method

.method public size()I
    .registers 2

    .line 153
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->size:I

    return v0
.end method

###### Class org.eclipse.jgit.lib.ObjectIdSubclassMap.AnonymousClass1 (org.eclipse.jgit.lib.ObjectIdSubclassMap$1)
.class Lorg/eclipse/jgit/lib/ObjectIdSubclassMap$1;
.super Ljava/lang/Object;
.source "ObjectIdSubclassMap.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TV;>;"
    }
.end annotation


# instance fields
.field private found:I

.field private i:I

.field final synthetic this$0:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;)V
    .registers 2

    .line 168
    iput-object p1, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap$1;->this$0:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 3

    .line 175
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap$1;->found:I

    iget-object v1, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap$1;->this$0:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    iget v1, v1, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->size:I

    if-ge v0, v1, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap$1;->next()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0
.end method

.method public next()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .line 180
    :cond_0
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap$1;->i:I

    iget-object v1, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap$1;->this$0:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    iget-object v1, v1, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->table:[Lorg/eclipse/jgit/lib/ObjectId;

    array-length v1, v1

    if-ge v0, v1, :cond_1e

    .line 181
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap$1;->this$0:Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;

    iget-object v0, v0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap;->table:[Lorg/eclipse/jgit/lib/ObjectId;

    iget v1, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap$1;->i:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap$1;->i:I

    aget-object v0, v0, v1

    if-eqz v0, :cond_0

    .line 183
    iget v1, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap$1;->found:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/eclipse/jgit/lib/ObjectIdSubclassMap$1;->found:I

    return-object v0

    .line 187
    :cond_1e
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .registers 2

    .line 192
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
