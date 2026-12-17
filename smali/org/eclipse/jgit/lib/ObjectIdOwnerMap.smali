###### Class org.eclipse.jgit.lib.ObjectIdOwnerMap (org.eclipse.jgit.lib.ObjectIdOwnerMap)
.class public Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
.super Ljava/lang/Object;
.source "ObjectIdOwnerMap.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Lorg/eclipse/jgit/lib/ObjectIdSet;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "TV;>;",
        "Lorg/eclipse/jgit/lib/ObjectIdSet;"
    }
.end annotation


# static fields
.field private static final INITIAL_DIRECTORY:I = 0x400

.field private static final SEGMENT_BITS:I = 0xb

.field private static final SEGMENT_SHIFT:I = 0x15


# instance fields
.field bits:I

.field directory:[[Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[[TV;"
        }
    .end annotation
.end field

.field private grow:I

.field private mask:I

.field size:I


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 75
    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->bits:I

    .line 76
    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->mask:I

    .line 77
    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->computeGrowAt(I)I

    move-result v1

    iput v1, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->grow:I

    const/16 v1, 0x400

    new-array v1, v1, [[Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    .line 79
    iput-object v1, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->directory:[[Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    .line 80
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->newSegment()[Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v2

    aput-object v2, v1, v0

    return-void
.end method

.method private static final computeGrowAt(I)I
    .registers 2

    add-int/lit8 p0, p0, 0xb

    const/4 v0, 0x1

    shl-int p0, v0, p0

    return p0
.end method

.method private static final equals(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 4

    .line 317
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    iget v1, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w2:I

    if-ne v0, v1, :cond_20

    .line 318
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    iget v1, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w3:I

    if-ne v0, v1, :cond_20

    .line 319
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    iget v1, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w4:I

    if-ne v0, v1, :cond_20

    .line 320
    iget v0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    iget v1, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w5:I

    if-ne v0, v1, :cond_20

    .line 321
    iget p0, p0, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    iget p1, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    if-ne p0, p1, :cond_20

    const/4 p0, 0x1

    return p0

    :cond_20
    const/4 p0, 0x0

    return p0
.end method

.method private grow()V
    .registers 13

    .line 254
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->bits:I

    const/4 v1, 0x1

    shl-int v2, v1, v0

    shl-int v3, v1, v0

    add-int/2addr v0, v1

    .line 257
    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->bits:I

    shl-int v4, v1, v0

    sub-int/2addr v4, v1

    .line 258
    iput v4, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->mask:I

    .line 259
    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->computeGrowAt(I)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->grow:I

    .line 265
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->bits:I

    shl-int v0, v1, v0

    .line 266
    iget-object v4, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->directory:[[Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    array-length v5, v4

    const/4 v6, 0x0

    if-ge v5, v0, :cond_27

    shl-int/2addr v0, v1

    .line 267
    new-array v0, v0, [[Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    .line 268
    invoke-static {v4, v6, v0, v6, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 269
    iput-object v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->directory:[[Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    :cond_27
    move v0, v6

    :goto_28
    if-lt v0, v2, :cond_2b

    return-void

    .line 278
    :cond_2b
    iget-object v1, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->directory:[[Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    aget-object v1, v1, v0

    .line 279
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->newSegment()[Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v4

    move v5, v6

    .line 281
    :goto_34
    array-length v7, v1

    if-lt v5, v7, :cond_40

    .line 302
    iget-object v1, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->directory:[[Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    add-int v5, v2, v0

    aput-object v4, v1, v5

    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 286
    :cond_40
    aget-object v7, v1, v5

    const/4 v8, 0x0

    move-object v9, v8

    :goto_44
    if-nez v7, :cond_4d

    .line 298
    aput-object v8, v1, v5

    .line 299
    aput-object v9, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_34

    .line 287
    :cond_4d
    iget-object v10, v7, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;->next:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    .line 289
    iget v11, v7, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;->w1:I

    and-int/2addr v11, v3

    if-nez v11, :cond_58

    .line 290
    iput-object v8, v7, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;->next:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-object v8, v7

    goto :goto_5b

    .line 293
    :cond_58
    iput-object v9, v7, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;->next:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-object v9, v7

    :goto_5b
    move-object v7, v10

    goto :goto_44
.end method

.method private final newSegment()[Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[TV;"
        }
    .end annotation

    const/16 v0, 0x800

    new-array v0, v0, [Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    return-object v0
.end method


# virtual methods
.method public add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Q:TV;>(TQ;)V"
        }
    .end annotation

    .line 137
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->size:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->size:I

    iget v1, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->grow:I

    if-ne v0, v1, :cond_d

    .line 138
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->grow()V

    .line 140
    :cond_d
    iget v0, p1, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;->w1:I

    .line 141
    iget-object v1, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->directory:[[Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    iget v2, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->mask:I

    and-int/2addr v2, v0

    aget-object v1, v1, v2

    ushr-int/lit8 v0, v0, 0x15

    .line 144
    aget-object v2, v1, v0

    iput-object v2, p1, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;->next:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    .line 145
    aput-object p1, v1, v0

    return-void
.end method

.method public addIfAbsent(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Q:TV;>(TQ;)TV;"
        }
    .end annotation

    .line 168
    iget v0, p1, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;->w1:I

    .line 169
    iget-object v1, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->directory:[[Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    iget v2, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->mask:I

    and-int/2addr v2, v0

    aget-object v1, v1, v2

    ushr-int/lit8 v0, v0, 0x15

    .line 172
    aget-object v2, v1, v0

    :goto_d
    if-nez v2, :cond_23

    .line 176
    aget-object v2, v1, v0

    iput-object v2, p1, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;->next:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    .line 177
    aput-object p1, v1, v0

    .line 179
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->size:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->size:I

    iget v1, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->grow:I

    if-ne v0, v1, :cond_22

    .line 180
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->grow()V

    :cond_22
    return-object p1

    .line 173
    :cond_23
    invoke-static {v2, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    if-eqz v3, :cond_2a

    return-object v2

    .line 172
    :cond_2a
    iget-object v2, v2, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;->next:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    goto :goto_d
.end method

.method public clear()V
    .registers 6

    const/4 v0, 0x0

    .line 87
    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->size:I

    .line 89
    iget-object v1, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->directory:[[Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    array-length v2, v1

    :goto_6
    if-lt v0, v2, :cond_9

    goto :goto_d

    :cond_9
    aget-object v3, v1, v0

    if-nez v3, :cond_e

    :goto_d
    return-void

    :cond_e
    const/4 v4, 0x0

    .line 92
    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_6
.end method

.method public contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 2

    .line 123
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public get(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            ")TV;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 108
    :cond_4
    iget v1, p1, Lorg/eclipse/jgit/lib/AnyObjectId;->w1:I

    .line 109
    iget-object v2, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->directory:[[Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    iget v3, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->mask:I

    and-int/2addr v3, v1

    aget-object v2, v2, v3

    ushr-int/lit8 v1, v1, 0x15

    aget-object v1, v2, v1

    :goto_11
    if-nez v1, :cond_14

    return-object v0

    .line 111
    :cond_14
    invoke-static {v1, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-eqz v2, :cond_1b

    return-object v1

    .line 110
    :cond_1b
    iget-object v1, v1, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;->next:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    goto :goto_11
.end method

.method public isEmpty()Z
    .registers 2

    .line 199
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->size:I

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

    .line 205
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;-><init>(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;)V

    return-object v0
.end method

.method public size()I
    .registers 2

    .line 190
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->size:I

    return v0
.end method

###### Class org.eclipse.jgit.lib.ObjectIdOwnerMap.AnonymousClass1 (org.eclipse.jgit.lib.ObjectIdOwnerMap$1)
.class Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;
.super Ljava/lang/Object;
.source "ObjectIdOwnerMap.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->iterator()Ljava/util/Iterator;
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
.field private dirIdx:I

.field private found:I

.field private next:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TV;"
        }
    .end annotation
.end field

.field private tblIdx:I

.field final synthetic this$0:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;)V
    .registers 2

    .line 205
    iput-object p1, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->this$0:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private found(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)TV;"
        }
    .end annotation

    .line 240
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->found:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->found:I

    .line 241
    iget-object v0, p1, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;->next:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    iput-object v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->next:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    return-object p1
.end method


# virtual methods
.method public hasNext()Z
    .registers 3

    .line 213
    iget v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->found:I

    iget-object v1, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->this$0:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    iget v1, v1, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->size:I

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
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->next()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v0

    return-object v0
.end method

.method public next()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .line 218
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->next:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    if-eqz v0, :cond_9

    .line 219
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->found(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v0

    return-object v0

    .line 222
    :cond_9
    :goto_9
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->this$0:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    iget-object v0, v0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->directory:[[Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    iget v1, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->dirIdx:I

    aget-object v0, v0, v1

    .line 223
    iget v2, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->tblIdx:I

    array-length v3, v0

    if-ne v2, v3, :cond_35

    add-int/lit8 v1, v1, 0x1

    .line 224
    iput v1, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->dirIdx:I

    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->this$0:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    iget v0, v0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->bits:I

    const/4 v2, 0x1

    shl-int v0, v2, v0

    if-ge v1, v0, :cond_2f

    .line 226
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->this$0:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    iget-object v0, v0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->directory:[[Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    iget v1, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->dirIdx:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    .line 227
    iput v1, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->tblIdx:I

    goto :goto_35

    .line 225
    :cond_2f
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    .line 230
    :cond_35
    :goto_35
    iget v1, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->tblIdx:I

    array-length v2, v0

    if-lt v1, v2, :cond_3b

    goto :goto_9

    :cond_3b
    add-int/lit8 v2, v1, 0x1

    .line 231
    iput v2, p0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->tblIdx:I

    aget-object v1, v0, v1

    if-eqz v1, :cond_35

    .line 233
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$1;->found(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .registers 2

    .line 247
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

###### Class org.eclipse.jgit.lib.ObjectIdOwnerMap.Entry (org.eclipse.jgit.lib.ObjectIdOwnerMap$Entry)
.class public abstract Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
.super Lorg/eclipse/jgit/lib/ObjectId;
.source "ObjectIdOwnerMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Entry"
.end annotation


# instance fields
.field transient next:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 335
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectId;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method
