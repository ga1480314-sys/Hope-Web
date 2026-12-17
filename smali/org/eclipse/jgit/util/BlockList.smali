###### Class org.eclipse.jgit.util.BlockList (org.eclipse.jgit.util.BlockList)
.class public Lorg/eclipse/jgit/util/BlockList;
.super Ljava/util/AbstractList;
.source "BlockList.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/BlockList$MyIterator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/AbstractList<",
        "TT;>;"
    }
.end annotation


# static fields
.field private static final BLOCK_BITS:I = 0xa

.field private static final BLOCK_MASK:I = 0x3ff

.field static final BLOCK_SIZE:I = 0x400


# instance fields
.field directory:[[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[[TT;"
        }
    .end annotation
.end field

.field size:I

.field private tailBlkIdx:I

.field private tailBlock:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TT;"
        }
    .end annotation
.end field

.field private tailDirIdx:I


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 57
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    const/16 v0, 0x100

    .line 58
    invoke-static {v0}, Lorg/eclipse/jgit/util/BlockList;->newDirectory(I)[[Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    .line 59
    invoke-static {}, Lorg/eclipse/jgit/util/BlockList;->newBlock()[Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 60
    iget-object v0, p0, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    aget-object v0, v0, v2

    iput-object v0, p0, Lorg/eclipse/jgit/util/BlockList;->tailBlock:[Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(I)V
    .registers 4

    .line 69
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 70
    invoke-static {p1}, Lorg/eclipse/jgit/util/BlockList;->toDirectoryIndex(I)I

    move-result v0

    and-int/lit16 p1, p1, 0x3ff

    if-nez p1, :cond_d

    if-nez v0, :cond_f

    :cond_d
    add-int/lit8 v0, v0, 0x1

    .line 73
    :cond_f
    invoke-static {v0}, Lorg/eclipse/jgit/util/BlockList;->newDirectory(I)[[Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    .line 74
    invoke-static {}, Lorg/eclipse/jgit/util/BlockList;->newBlock()[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p1, v1

    .line 75
    iget-object p1, p0, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    aget-object p1, p1, v1

    iput-object p1, p0, Lorg/eclipse/jgit/util/BlockList;->tailBlock:[Ljava/lang/Object;

    return-void
.end method

.method private static newBlock()[Ljava/lang/Object;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()[TT;"
        }
    .end annotation

    const/16 v0, 0x400

    new-array v0, v0, [Ljava/lang/Object;

    return-object v0
.end method

.method private static newDirectory(I)[[Ljava/lang/Object;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I)[[TT;"
        }
    .end annotation

    .line 272
    new-array p0, p0, [[Ljava/lang/Object;

    return-object p0
.end method

.method private resetTailBlock()V
    .registers 3

    .line 251
    iget v0, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    invoke-static {v0}, Lorg/eclipse/jgit/util/BlockList;->toDirectoryIndex(I)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/util/BlockList;->tailDirIdx:I

    .line 252
    iget v0, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    invoke-static {v0}, Lorg/eclipse/jgit/util/BlockList;->toBlockIndex(I)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/util/BlockList;->tailBlkIdx:I

    .line 253
    iget-object v0, p0, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    iget v1, p0, Lorg/eclipse/jgit/util/BlockList;->tailDirIdx:I

    aget-object v0, v0, v1

    iput-object v0, p0, Lorg/eclipse/jgit/util/BlockList;->tailBlock:[Ljava/lang/Object;

    return-void
.end method

.method static final toBlockIndex(I)I
    .registers 1

    and-int/lit16 p0, p0, 0x3ff

    return p0
.end method

.method static final toDirectoryIndex(I)I
    .registers 1

    ushr-int/lit8 p0, p0, 0xa

    return p0
.end method


# virtual methods
.method public add(ILjava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    .line 197
    iget v0, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    if-ne p1, v0, :cond_8

    .line 199
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/util/BlockList;->add(Ljava/lang/Object;)Z

    goto :goto_19

    :cond_8
    if-ltz p1, :cond_26

    if-lt v0, p1, :cond_26

    const/4 v0, 0x0

    .line 209
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/util/BlockList;->add(Ljava/lang/Object;)Z

    .line 210
    iget v0, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    add-int/lit8 v0, v0, -0x2

    :goto_14
    if-le p1, v0, :cond_1a

    .line 212
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/util/BlockList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :goto_19
    return-void

    :cond_1a
    add-int/lit8 v1, v0, 0x1

    .line 211
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/util/BlockList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/eclipse/jgit/util/BlockList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, -0x1

    goto :goto_14

    .line 202
    :cond_26
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public add(Ljava/lang/Object;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 166
    iget v0, p0, Lorg/eclipse/jgit/util/BlockList;->tailBlkIdx:I

    const/16 v1, 0x400

    const/4 v2, 0x1

    if-ge v0, v1, :cond_14

    .line 169
    iget-object v1, p0, Lorg/eclipse/jgit/util/BlockList;->tailBlock:[Ljava/lang/Object;

    aput-object p1, v1, v0

    add-int/2addr v0, v2

    .line 170
    iput v0, p0, Lorg/eclipse/jgit/util/BlockList;->tailBlkIdx:I

    .line 171
    iget p1, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    add-int/2addr p1, v2

    iput p1, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    return v2

    .line 176
    :cond_14
    iget v0, p0, Lorg/eclipse/jgit/util/BlockList;->tailDirIdx:I

    add-int/2addr v0, v2

    iput v0, p0, Lorg/eclipse/jgit/util/BlockList;->tailDirIdx:I

    iget-object v1, p0, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    array-length v3, v1

    const/4 v4, 0x0

    if-ne v0, v3, :cond_2d

    .line 177
    array-length v0, v1

    shl-int/2addr v0, v2

    invoke-static {v0}, Lorg/eclipse/jgit/util/BlockList;->newDirectory(I)[[Ljava/lang/Object;

    move-result-object v0

    .line 178
    iget-object v1, p0, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    array-length v3, v1

    invoke-static {v1, v4, v0, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 179
    iput-object v0, p0, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    .line 182
    :cond_2d
    iget-object v0, p0, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    iget v1, p0, Lorg/eclipse/jgit/util/BlockList;->tailDirIdx:I

    aget-object v0, v0, v1

    if-nez v0, :cond_3f

    .line 184
    invoke-static {}, Lorg/eclipse/jgit/util/BlockList;->newBlock()[Ljava/lang/Object;

    move-result-object v0

    .line 185
    iget-object v1, p0, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    iget v3, p0, Lorg/eclipse/jgit/util/BlockList;->tailDirIdx:I

    aput-object v0, v1, v3

    .line 187
    :cond_3f
    aput-object p1, v0, v4

    .line 188
    iput-object v0, p0, Lorg/eclipse/jgit/util/BlockList;->tailBlock:[Ljava/lang/Object;

    .line 189
    iput v2, p0, Lorg/eclipse/jgit/util/BlockList;->tailBlkIdx:I

    .line 190
    iget p1, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    add-int/2addr p1, v2

    iput p1, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    return v2
.end method

.method public addAll(Lorg/eclipse/jgit/util/BlockList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/util/BlockList<",
            "TT;>;)V"
        }
    .end annotation

    .line 124
    iget v0, p1, Lorg/eclipse/jgit/util/BlockList;->size:I

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    move v1, v0

    .line 128
    :goto_7
    iget v2, p1, Lorg/eclipse/jgit/util/BlockList;->tailDirIdx:I

    if-lt v1, v2, :cond_15

    .line 130
    iget v1, p1, Lorg/eclipse/jgit/util/BlockList;->tailBlkIdx:I

    if-eqz v1, :cond_14

    .line 131
    iget-object p1, p1, Lorg/eclipse/jgit/util/BlockList;->tailBlock:[Ljava/lang/Object;

    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/util/BlockList;->addAll([Ljava/lang/Object;II)V

    :cond_14
    return-void

    .line 129
    :cond_15
    iget-object v2, p1, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    aget-object v2, v2, v1

    const/16 v3, 0x400

    invoke-virtual {p0, v2, v0, v3}, Lorg/eclipse/jgit/util/BlockList;->addAll([Ljava/lang/Object;II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_7
.end method

.method public addAll([Ljava/lang/Object;II)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;II)V"
        }
    .end annotation

    :goto_0
    if-gtz p3, :cond_3

    return-void

    .line 146
    :cond_3
    iget v0, p0, Lorg/eclipse/jgit/util/BlockList;->tailBlkIdx:I

    rsub-int v1, v0, 0x400

    .line 147
    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-nez v1, :cond_18

    add-int/lit8 v0, p2, 0x1

    .line 150
    aget-object p2, p1, p2

    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/util/BlockList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p3, p3, -0x1

    move p2, v0

    goto :goto_0

    .line 155
    :cond_18
    iget-object v2, p0, Lorg/eclipse/jgit/util/BlockList;->tailBlock:[Ljava/lang/Object;

    invoke-static {p1, p2, v2, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 156
    iget v0, p0, Lorg/eclipse/jgit/util/BlockList;->tailBlkIdx:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/util/BlockList;->tailBlkIdx:I

    .line 157
    iget v0, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    add-int/2addr p2, v1

    sub-int/2addr p3, v1

    goto :goto_0
.end method

.method public clear()V
    .registers 7

    .line 87
    iget-object v0, p0, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-lt v3, v1, :cond_14

    .line 91
    iput v2, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    .line 92
    iput v2, p0, Lorg/eclipse/jgit/util/BlockList;->tailDirIdx:I

    .line 93
    iput v2, p0, Lorg/eclipse/jgit/util/BlockList;->tailBlkIdx:I

    .line 94
    iget-object v0, p0, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    aget-object v0, v0, v2

    iput-object v0, p0, Lorg/eclipse/jgit/util/BlockList;->tailBlock:[Ljava/lang/Object;

    return-void

    .line 87
    :cond_14
    aget-object v4, v0, v3

    if-eqz v4, :cond_1c

    const/4 v5, 0x0

    .line 89
    invoke-static {v4, v5}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_1c
    add-int/lit8 v3, v3, 0x1

    goto :goto_5
.end method

.method public get(I)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    if-ltz p1, :cond_15

    .line 100
    iget v0, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    if-le v0, p1, :cond_15

    .line 102
    iget-object v0, p0, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    invoke-static {p1}, Lorg/eclipse/jgit/util/BlockList;->toDirectoryIndex(I)I

    move-result v1

    aget-object v0, v0, v1

    invoke-static {p1}, Lorg/eclipse/jgit/util/BlockList;->toBlockIndex(I)I

    move-result p1

    aget-object p1, v0, p1

    return-object p1

    .line 101
    :cond_15
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 259
    new-instance v0, Lorg/eclipse/jgit/util/BlockList$MyIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/util/BlockList$MyIterator;-><init>(Lorg/eclipse/jgit/util/BlockList;Lorg/eclipse/jgit/util/BlockList$MyIterator;)V

    return-object v0
.end method

.method public remove(I)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 219
    iget v0, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    add-int/lit8 v1, v0, -0x1

    const/4 v2, 0x0

    if-ne p1, v1, :cond_2a

    .line 221
    iget-object v0, p0, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    invoke-static {p1}, Lorg/eclipse/jgit/util/BlockList;->toDirectoryIndex(I)I

    move-result v1

    aget-object v0, v0, v1

    .line 222
    invoke-static {p1}, Lorg/eclipse/jgit/util/BlockList;->toBlockIndex(I)I

    move-result p1

    .line 223
    aget-object v1, v0, p1

    .line 224
    aput-object v2, v0, p1

    .line 225
    iget p1, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    .line 226
    iget p1, p0, Lorg/eclipse/jgit/util/BlockList;->tailBlkIdx:I

    if-lez p1, :cond_26

    add-int/lit8 p1, p1, -0x1

    .line 227
    iput p1, p0, Lorg/eclipse/jgit/util/BlockList;->tailBlkIdx:I

    goto :goto_29

    .line 229
    :cond_26
    invoke-direct {p0}, Lorg/eclipse/jgit/util/BlockList;->resetTailBlock()V

    :goto_29
    return-object v1

    :cond_2a
    if-ltz p1, :cond_52

    if-le v0, p1, :cond_52

    .line 240
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/BlockList;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 241
    :goto_32
    iget v1, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    add-int/lit8 v3, v1, -0x1

    if-lt p1, v3, :cond_47

    add-int/lit8 v1, v1, -0x1

    .line 243
    invoke-virtual {p0, v1, v2}, Lorg/eclipse/jgit/util/BlockList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 244
    iget p1, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    .line 245
    invoke-direct {p0}, Lorg/eclipse/jgit/util/BlockList;->resetTailBlock()V

    return-object v0

    :cond_47
    add-int/lit8 v1, p1, 0x1

    .line 242
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/util/BlockList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, p1, v3}, Lorg/eclipse/jgit/util/BlockList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move p1, v1

    goto :goto_32

    .line 233
    :cond_52
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public set(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)TT;"
        }
    .end annotation

    if-ltz p1, :cond_17

    .line 108
    iget v0, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    if-le v0, p1, :cond_17

    .line 110
    iget-object v0, p0, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    invoke-static {p1}, Lorg/eclipse/jgit/util/BlockList;->toDirectoryIndex(I)I

    move-result v1

    aget-object v0, v0, v1

    .line 111
    invoke-static {p1}, Lorg/eclipse/jgit/util/BlockList;->toBlockIndex(I)I

    move-result p1

    .line 112
    aget-object v1, v0, p1

    .line 113
    aput-object p2, v0, p1

    return-object v1

    .line 109
    :cond_17
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public size()I
    .registers 2

    .line 81
    iget v0, p0, Lorg/eclipse/jgit/util/BlockList;->size:I

    return v0
.end method

###### Class org.eclipse.jgit.util.BlockList.MyIterator (org.eclipse.jgit.util.BlockList$MyIterator)
.class Lorg/eclipse/jgit/util/BlockList$MyIterator;
.super Ljava/lang/Object;
.source "BlockList.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/BlockList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private blkIdx:I

.field private block:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TT;"
        }
    .end annotation
.end field

.field private dirIdx:I

.field private index:I

.field final synthetic this$0:Lorg/eclipse/jgit/util/BlockList;


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/util/BlockList;)V
    .registers 3

    .line 280
    iput-object p1, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->this$0:Lorg/eclipse/jgit/util/BlockList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 287
    iget-object p1, p1, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    iput-object p1, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->block:[Ljava/lang/Object;

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/util/BlockList;Lorg/eclipse/jgit/util/BlockList$MyIterator;)V
    .registers 3

    .line 280
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/util/BlockList$MyIterator;-><init>(Lorg/eclipse/jgit/util/BlockList;)V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 3

    .line 291
    iget v0, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->index:I

    iget-object v1, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->this$0:Lorg/eclipse/jgit/util/BlockList;

    iget v1, v1, Lorg/eclipse/jgit/util/BlockList;->size:I

    if-ge v0, v1, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public next()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 296
    iget-object v0, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->this$0:Lorg/eclipse/jgit/util/BlockList;

    iget v0, v0, Lorg/eclipse/jgit/util/BlockList;->size:I

    iget v1, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->index:I

    if-le v0, v1, :cond_3b

    .line 299
    iget-object v0, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->block:[Ljava/lang/Object;

    iget v1, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->blkIdx:I

    aget-object v0, v0, v1

    add-int/lit8 v1, v1, 0x1

    .line 300
    iput v1, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->blkIdx:I

    const/16 v2, 0x400

    if-ne v1, v2, :cond_34

    .line 301
    iget v1, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->dirIdx:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->dirIdx:I

    iget-object v2, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->this$0:Lorg/eclipse/jgit/util/BlockList;

    iget-object v2, v2, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    array-length v2, v2

    if-ge v1, v2, :cond_2e

    .line 302
    iget-object v1, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->this$0:Lorg/eclipse/jgit/util/BlockList;

    iget-object v1, v1, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    iget v2, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->dirIdx:I

    aget-object v1, v1, v2

    iput-object v1, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->block:[Ljava/lang/Object;

    goto :goto_31

    :cond_2e
    const/4 v1, 0x0

    .line 304
    iput-object v1, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->block:[Ljava/lang/Object;

    :goto_31
    const/4 v1, 0x0

    .line 305
    iput v1, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->blkIdx:I

    .line 307
    :cond_34
    iget v1, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->index:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->index:I

    return-object v0

    .line 297
    :cond_3b
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .registers 3

    .line 313
    iget v0, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->index:I

    if-eqz v0, :cond_28

    .line 316
    iget-object v1, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->this$0:Lorg/eclipse/jgit/util/BlockList;

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->index:I

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/util/BlockList;->remove(I)Ljava/lang/Object;

    .line 318
    iget v0, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->index:I

    invoke-static {v0}, Lorg/eclipse/jgit/util/BlockList;->toDirectoryIndex(I)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->dirIdx:I

    .line 319
    iget v0, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->index:I

    invoke-static {v0}, Lorg/eclipse/jgit/util/BlockList;->toBlockIndex(I)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->blkIdx:I

    .line 320
    iget-object v0, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->this$0:Lorg/eclipse/jgit/util/BlockList;

    iget-object v0, v0, Lorg/eclipse/jgit/util/BlockList;->directory:[[Ljava/lang/Object;

    iget v1, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->dirIdx:I

    aget-object v0, v0, v1

    iput-object v0, p0, Lorg/eclipse/jgit/util/BlockList$MyIterator;->block:[Ljava/lang/Object;

    return-void

    .line 314
    :cond_28
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method
