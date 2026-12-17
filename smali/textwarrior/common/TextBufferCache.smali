###### Class textwarrior.common.TextBufferCache (textwarrior.common.TextBufferCache)
.class public Ltextwarrior/common/TextBufferCache;
.super Ljava/lang/Object;
.source "TextBufferCache.java"


# static fields
.field private static final CACHE_SIZE:I = 0x4


# instance fields
.field private _cache:[Ltextwarrior/common/Pair;


# direct methods
.method public constructor <init>()V
    .registers 6

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    new-array v1, v0, [Ltextwarrior/common/Pair;

    .line 28
    iput-object v1, p0, Ltextwarrior/common/TextBufferCache;->_cache:[Ltextwarrior/common/Pair;

    .line 31
    new-instance v2, Ltextwarrior/common/Pair;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3}, Ltextwarrior/common/Pair;-><init>(II)V

    aput-object v2, v1, v3

    const/4 v1, 0x1

    :goto_11
    if-ge v1, v0, :cond_20

    .line 33
    iget-object v2, p0, Ltextwarrior/common/TextBufferCache;->_cache:[Ltextwarrior/common/Pair;

    new-instance v3, Ltextwarrior/common/Pair;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Ltextwarrior/common/Pair;-><init>(II)V

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    :cond_20
    return-void
.end method

.method private insertEntry(II)V
    .registers 5

    const/4 v0, 0x3

    .line 108
    invoke-direct {p0, v0}, Ltextwarrior/common/TextBufferCache;->makeHead(I)V

    .line 110
    iget-object v0, p0, Ltextwarrior/common/TextBufferCache;->_cache:[Ltextwarrior/common/Pair;

    new-instance v1, Ltextwarrior/common/Pair;

    invoke-direct {v1, p1, p2}, Ltextwarrior/common/Pair;-><init>(II)V

    const/4 p1, 0x1

    aput-object v1, v0, p1

    return-void
.end method

.method private makeHead(I)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 79
    :cond_3
    iget-object v0, p0, Ltextwarrior/common/TextBufferCache;->_cache:[Ltextwarrior/common/Pair;

    aget-object v0, v0, p1

    :goto_7
    const/4 v1, 0x1

    if-le p1, v1, :cond_15

    .line 81
    iget-object v1, p0, Ltextwarrior/common/TextBufferCache;->_cache:[Ltextwarrior/common/Pair;

    add-int/lit8 v2, p1, -0x1

    aget-object v2, v1, v2

    aput-object v2, v1, p1

    add-int/lit8 p1, p1, -0x1

    goto :goto_7

    .line 83
    :cond_15
    iget-object p1, p0, Ltextwarrior/common/TextBufferCache;->_cache:[Ltextwarrior/common/Pair;

    aput-object v0, p1, v1

    return-void
.end method

.method private replaceEntry(II)Z
    .registers 6

    const/4 v0, 0x1

    move v1, v0

    :goto_2
    const/4 v2, 0x4

    if-ge v1, v2, :cond_1a

    .line 99
    iget-object v2, p0, Ltextwarrior/common/TextBufferCache;->_cache:[Ltextwarrior/common/Pair;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Ltextwarrior/common/Pair;->getFirst()I

    move-result v2

    if-ne v2, p1, :cond_17

    .line 100
    iget-object p1, p0, Ltextwarrior/common/TextBufferCache;->_cache:[Ltextwarrior/common/Pair;

    aget-object p1, p1, v1

    invoke-virtual {p1, p2}, Ltextwarrior/common/Pair;->setSecond(I)V

    return v0

    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1a
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public getNearestCharOffset(I)Ltextwarrior/common/Pair;
    .registers 6

    const/4 v0, 0x0

    const v1, 0x7fffffff

    move v2, v1

    move v1, v0

    :goto_6
    const/4 v3, 0x4

    if-ge v0, v3, :cond_1e

    .line 59
    iget-object v3, p0, Ltextwarrior/common/TextBufferCache;->_cache:[Ltextwarrior/common/Pair;

    aget-object v3, v3, v0

    invoke-virtual {v3}, Ltextwarrior/common/Pair;->getSecond()I

    move-result v3

    sub-int v3, p1, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-ge v3, v2, :cond_1b

    move v1, v0

    move v2, v3

    :cond_1b
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 66
    :cond_1e
    iget-object p1, p0, Ltextwarrior/common/TextBufferCache;->_cache:[Ltextwarrior/common/Pair;

    aget-object p1, p1, v1

    .line 67
    invoke-direct {p0, v1}, Ltextwarrior/common/TextBufferCache;->makeHead(I)V

    return-object p1
.end method

.method public getNearestLine(I)Ltextwarrior/common/Pair;
    .registers 6

    const/4 v0, 0x0

    const v1, 0x7fffffff

    move v2, v1

    move v1, v0

    :goto_6
    const/4 v3, 0x4

    if-ge v0, v3, :cond_1e

    .line 43
    iget-object v3, p0, Ltextwarrior/common/TextBufferCache;->_cache:[Ltextwarrior/common/Pair;

    aget-object v3, v3, v0

    invoke-virtual {v3}, Ltextwarrior/common/Pair;->getFirst()I

    move-result v3

    sub-int v3, p1, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-ge v3, v2, :cond_1b

    move v1, v0

    move v2, v3

    :cond_1b
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 50
    :cond_1e
    iget-object p1, p0, Ltextwarrior/common/TextBufferCache;->_cache:[Ltextwarrior/common/Pair;

    aget-object p1, p1, v1

    .line 51
    invoke-direct {p0, v1}, Ltextwarrior/common/TextBufferCache;->makeHead(I)V

    return-object p1
.end method

.method protected final invalidateCache(I)V
    .registers 6

    const/4 v0, 0x1

    :goto_1
    const/4 v1, 0x4

    if-ge v0, v1, :cond_1b

    .line 118
    iget-object v1, p0, Ltextwarrior/common/TextBufferCache;->_cache:[Ltextwarrior/common/Pair;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Ltextwarrior/common/Pair;->getSecond()I

    move-result v1

    if-lt v1, p1, :cond_18

    .line 119
    iget-object v1, p0, Ltextwarrior/common/TextBufferCache;->_cache:[Ltextwarrior/common/Pair;

    new-instance v2, Ltextwarrior/common/Pair;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Ltextwarrior/common/Pair;-><init>(II)V

    aput-object v2, v1, v0

    :cond_18
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1b
    return-void
.end method

.method public updateEntry(II)V
    .registers 4

    if-gtz p1, :cond_3

    return-void

    .line 92
    :cond_3
    invoke-direct {p0, p1, p2}, Ltextwarrior/common/TextBufferCache;->replaceEntry(II)Z

    move-result v0

    if-nez v0, :cond_c

    .line 93
    invoke-direct {p0, p1, p2}, Ltextwarrior/common/TextBufferCache;->insertEntry(II)V

    :cond_c
    return-void
.end method
