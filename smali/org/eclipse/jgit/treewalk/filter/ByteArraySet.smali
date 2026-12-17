###### Class org.eclipse.jgit.treewalk.filter.ByteArraySet (org.eclipse.jgit.treewalk.filter.ByteArraySet)
.class Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;
.super Ljava/lang/Object;
.source "ByteArraySet.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;
    }
.end annotation


# instance fields
.field private grow:I

.field private hasher:Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;

.field private mask:I

.field private size:I

.field private table:[[B


# direct methods
.method constructor <init>(I)V
    .registers 5

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 159
    new-instance v0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;-><init>([BI)V

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->hasher:Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;

    mul-int/lit8 p1, p1, 0x2

    const/4 v0, 0x1

    sub-int/2addr p1, v0

    .line 44
    invoke-static {p1}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result p1

    shl-int p1, v0, p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->initTable(I)V

    return-void
.end method

.method private chainlength([B)I
    .registers 8

    .line 205
    new-instance v0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;

    array-length v1, p1

    invoke-direct {v0, p1, v1}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;-><init>([BI)V

    .line 206
    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->hash()I

    move-result v0

    .line 207
    iget v1, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->mask:I

    and-int/2addr v0, v1

    .line 209
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->table:[[B

    const/4 v3, 0x0

    .line 213
    :goto_10
    aget-object v4, v2, v0

    if-nez v4, :cond_16

    const/4 p1, -0x1

    return p1

    .line 214
    :cond_16
    array-length v5, p1

    invoke-static {v4, p1, v5}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->equals([B[BI)Z

    move-result v4

    if-eqz v4, :cond_1e

    return v3

    :cond_1e
    add-int/lit8 v0, v0, 0x1

    and-int/2addr v0, v1

    add-int/lit8 v3, v3, 0x1

    goto :goto_10
.end method

.method private static copyIfNotSameSize([BI)[B
    .registers 4

    .line 131
    array-length v0, p0

    if-ne v0, p1, :cond_4

    return-object p0

    .line 133
    :cond_4
    new-array v0, p1, [B

    const/4 v1, 0x0

    .line 134
    invoke-static {p0, v1, v0, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private static equals([B[BI)Z
    .registers 7

    .line 62
    array-length v0, p0

    const/4 v1, 0x0

    if-ne v0, p2, :cond_17

    array-length v0, p1

    if-ge v0, p2, :cond_8

    goto :goto_17

    :cond_8
    move v0, v1

    :goto_9
    if-lt v0, p2, :cond_d

    const/4 p0, 0x1

    return p0

    .line 65
    :cond_d
    aget-byte v2, p0, v0

    aget-byte v3, p1, v0

    if-eq v2, v3, :cond_14

    return v1

    :cond_14
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_17
    :goto_17
    return v1
.end method

.method private get([BII)[B
    .registers 8

    .line 48
    iget v0, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->mask:I

    and-int/2addr p3, v0

    .line 50
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->table:[[B

    .line 53
    :goto_5
    aget-object v2, v1, p3

    if-nez v2, :cond_b

    const/4 p1, 0x0

    return-object p1

    .line 54
    :cond_b
    invoke-static {v2, p1, p2}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->equals([B[BI)Z

    move-result v3

    if-eqz v3, :cond_12

    return-object v2

    :cond_12
    add-int/lit8 p3, p3, 0x1

    and-int/2addr p3, v0

    goto :goto_5
.end method

.method private grow()V
    .registers 7

    .line 162
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->table:[[B

    .line 163
    array-length v1, v0

    shl-int/lit8 v2, v1, 0x1

    .line 165
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->initTable(I)V

    const/4 v2, 0x0

    :goto_9
    if-lt v2, v1, :cond_c

    return-void

    .line 167
    :cond_c
    aget-object v3, v0, v2

    if-eqz v3, :cond_1f

    .line 169
    iget-object v4, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->hasher:Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;

    array-length v5, v3

    invoke-virtual {v4, v3, v5}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->init([BI)V

    .line 170
    iget-object v4, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->hasher:Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;

    invoke-virtual {v4}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->hash()I

    move-result v4

    invoke-direct {p0, v3, v4}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->insert([BI)V

    :cond_1f
    add-int/lit8 v2, v2, 0x1

    goto :goto_9
.end method

.method private initTable(I)V
    .registers 3

    const/4 v0, 0x2

    if-ge p1, v0, :cond_4

    move p1, v0

    :cond_4
    shr-int/lit8 v0, p1, 0x1

    .line 178
    iput v0, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->grow:I

    add-int/lit8 v0, p1, -0x1

    .line 179
    iput v0, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->mask:I

    .line 180
    new-array p1, p1, [[B

    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->table:[[B

    return-void
.end method

.method private insert([BI)V
    .registers 6

    .line 151
    iget v0, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->mask:I

    and-int/2addr p2, v0

    .line 153
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->table:[[B

    .line 154
    :goto_5
    aget-object v2, v1, p2

    if-nez v2, :cond_c

    .line 156
    aput-object p1, v1, p2

    return-void

    :cond_c
    add-int/lit8 p2, p2, 0x1

    and-int/2addr p2, v0

    goto :goto_5
.end method


# virtual methods
.method addIfAbsent([BII)[B
    .registers 9

    .line 110
    iget v0, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->mask:I

    and-int v1, p3, v0

    .line 112
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->table:[[B

    .line 115
    :goto_6
    aget-object v3, v2, v1

    if-nez v3, :cond_22

    .line 121
    invoke-static {p1, p2}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->copyIfNotSameSize([BI)[B

    move-result-object p1

    .line 122
    iget p2, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->size:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->size:I

    iget v0, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->grow:I

    if-ne p2, v0, :cond_1f

    .line 123
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->grow()V

    .line 124
    invoke-direct {p0, p1, p3}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->insert([BI)V

    goto :goto_21

    .line 126
    :cond_1f
    aput-object p1, v2, v1

    :goto_21
    return-object p1

    .line 116
    :cond_22
    invoke-static {v3, p1, p2}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->equals([B[BI)Z

    move-result v4

    if-eqz v4, :cond_29

    return-object v3

    :cond_29
    add-int/lit8 v1, v1, 0x1

    and-int/2addr v1, v0

    goto :goto_6
.end method

.method contains([BII)Z
    .registers 4

    .line 83
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->get([BII)[B

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method isEmpty()Z
    .registers 2

    .line 147
    iget v0, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->size:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method size()I
    .registers 2

    .line 142
    iget v0, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->size:I

    return v0
.end method

.method toArray()[[B
    .registers 8

    .line 285
    iget v0, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->size:I

    new-array v0, v0, [[B

    .line 287
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->table:[[B

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_9
    if-lt v3, v2, :cond_c

    return-object v0

    :cond_c
    aget-object v5, v1, v3

    if-eqz v5, :cond_15

    add-int/lit8 v6, v4, 0x1

    .line 289
    aput-object v5, v0, v4

    move v4, v6

    :cond_15
    add-int/lit8 v3, v3, 0x1

    goto :goto_9
.end method

.method public toString()Ljava/lang/String;
    .registers 8

    .line 186
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0x5b

    .line 187
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 188
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->table:[[B

    array-length v2, v1

    const/4 v3, 0x0

    :goto_e
    if-lt v3, v2, :cond_1a

    const/16 v1, 0x5d

    .line 200
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 201
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 188
    :cond_1a
    aget-object v4, v1, v3

    if-nez v4, :cond_1f

    goto :goto_4b

    .line 191
    :cond_1f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_2b

    const-string v5, " , "

    .line 192
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2b
    const/16 v5, 0x22

    .line 193
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 194
    invoke-static {v4}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 195
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v5, 0x28

    .line 196
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 197
    invoke-direct {p0, v4}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;->chainlength([B)I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v4, 0x29

    .line 198
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_4b
    add-int/lit8 v3, v3, 0x1

    goto :goto_e
.end method

###### Class org.eclipse.jgit.treewalk.filter.ByteArraySet.Hasher (org.eclipse.jgit.treewalk.filter.ByteArraySet$Hasher)
.class Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;
.super Ljava/lang/Object;
.source "ByteArraySet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/treewalk/filter/ByteArraySet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Hasher"
.end annotation


# instance fields
.field private data:[B

.field private hash:I

.field private length:I

.field private pos:I


# direct methods
.method constructor <init>([BI)V
    .registers 3

    .line 234
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 235
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->init([BI)V

    return-void
.end method


# virtual methods
.method getHash()I
    .registers 2

    .line 261
    iget v0, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->hash:I

    return v0
.end method

.method hasNext()Z
    .registers 3

    .line 265
    iget v0, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->pos:I

    iget v1, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->length:I

    if-ge v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method hash()I
    .registers 5

    .line 246
    :goto_0
    iget v0, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->pos:I

    iget v1, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->length:I

    if-lt v0, v1, :cond_9

    .line 248
    iget v0, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->hash:I

    return v0

    .line 247
    :cond_9
    iget v1, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->hash:I

    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->data:[B

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->pos:I

    aget-byte v0, v2, v0

    add-int/2addr v1, v0

    iput v1, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->hash:I

    goto :goto_0
.end method

.method init([BI)V
    .registers 3

    .line 239
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->data:[B

    .line 240
    iput p2, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->length:I

    const/4 p1, 0x0

    .line 241
    iput p1, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->pos:I

    .line 242
    iput p1, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->hash:I

    return-void
.end method

.method public length()I
    .registers 2

    .line 269
    iget v0, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->pos:I

    return v0
.end method

.method nextHash()I
    .registers 5

    .line 253
    :cond_0
    iget v0, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->hash:I

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->data:[B

    iget v2, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->pos:I

    aget-byte v3, v1, v2

    add-int/2addr v0, v3

    iput v0, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->hash:I

    add-int/lit8 v2, v2, 0x1

    .line 254
    iput v2, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->pos:I

    .line 255
    iget v3, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->length:I

    if-eq v2, v3, :cond_1b

    aget-byte v1, v1, v2

    const/16 v2, 0x2f

    if-ne v1, v2, :cond_0

    :cond_1b
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 275
    :goto_6
    iget v2, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->pos:I

    if-lt v1, v2, :cond_25

    const-string v1, " | "

    .line 277
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 278
    iget v1, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->pos:I

    :goto_11
    iget v2, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->length:I

    if-lt v1, v2, :cond_1a

    .line 280
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 279
    :cond_1a
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->data:[B

    aget-byte v2, v2, v1

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 276
    :cond_25
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/filter/ByteArraySet$Hasher;->data:[B

    aget-byte v2, v2, v1

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6
.end method
