###### Class org.eclipse.jgit.util.NB (org.eclipse.jgit.util.NB)
.class public final Lorg/eclipse/jgit/util/NB;
.super Ljava/lang/Object;
.source "NB.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 297
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static compareUInt32(II)I
    .registers 4

    ushr-int/lit8 v0, p0, 0x1

    ushr-int/lit8 v1, p1, 0x1

    sub-int/2addr v0, v1

    if-eqz v0, :cond_8

    return v0

    :cond_8
    and-int/lit8 p0, p0, 0x1

    and-int/lit8 p1, p1, 0x1

    sub-int/2addr p0, p1

    return p0
.end method

.method public static compareUInt64(JJ)I
    .registers 11

    const/4 v0, 0x1

    ushr-long v1, p0, v0

    ushr-long v3, p2, v0

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_d

    return v0

    :cond_d
    const/4 v2, -0x1

    if-gez v1, :cond_11

    return v2

    :cond_11
    const-wide/16 v5, 0x1

    and-long/2addr p0, v5

    and-long/2addr p2, v5

    sub-long/2addr p0, p2

    cmp-long p0, p0, v3

    if-lez p0, :cond_1b

    return v0

    :cond_1b
    if-gez p0, :cond_1e

    return v2

    :cond_1e
    const/4 p0, 0x0

    return p0
.end method

.method public static decodeInt32([BI)I
    .registers 4

    .line 114
    aget-byte v0, p0, p1

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 v1, p1, 0x1

    .line 116
    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 v1, p1, 0x2

    .line 119
    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x3

    .line 120
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method

.method public static decodeInt64([BI)J
    .registers 8

    .line 136
    aget-byte v0, p0, p1

    const/16 v1, 0x8

    shl-int/2addr v0, v1

    int-to-long v2, v0

    add-int/lit8 v0, p1, 0x1

    .line 138
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    int-to-long v4, v0

    or-long/2addr v2, v4

    shl-long/2addr v2, v1

    add-int/lit8 v0, p1, 0x2

    .line 141
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    int-to-long v4, v0

    or-long/2addr v2, v4

    shl-long/2addr v2, v1

    add-int/lit8 v0, p1, 0x3

    .line 144
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    int-to-long v4, v0

    or-long/2addr v2, v4

    shl-long/2addr v2, v1

    add-int/lit8 v0, p1, 0x4

    .line 147
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    int-to-long v4, v0

    or-long/2addr v2, v4

    shl-long/2addr v2, v1

    add-int/lit8 v0, p1, 0x5

    .line 150
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    int-to-long v4, v0

    or-long/2addr v2, v4

    shl-long/2addr v2, v1

    add-int/lit8 v0, p1, 0x6

    .line 153
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    int-to-long v4, v0

    or-long/2addr v2, v4

    shl-long v0, v2, v1

    add-int/lit8 p1, p1, 0x7

    .line 154
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    int-to-long p0, p0

    or-long/2addr p0, v0

    return-wide p0
.end method

.method public static decodeUInt16([BI)I
    .registers 3

    .line 80
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x1

    .line 81
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method

.method public static decodeUInt24([BI)I
    .registers 4

    .line 97
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 v1, p1, 0x1

    .line 98
    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x2

    .line 99
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method

.method public static decodeUInt32([BI)J
    .registers 4

    add-int/lit8 v0, p1, 0x1

    .line 169
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 v1, p1, 0x2

    .line 170
    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 v1, p1, 0x3

    .line 173
    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    .line 174
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    int-to-long p0, p0

    const/16 v1, 0x18

    shl-long/2addr p0, v1

    int-to-long v0, v0

    or-long/2addr p0, v0

    return-wide p0
.end method

.method public static decodeUInt64([BI)J
    .registers 5

    .line 189
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/NB;->decodeUInt32([BI)J

    move-result-wide v0

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x4

    .line 190
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/NB;->decodeUInt32([BI)J

    move-result-wide p0

    or-long/2addr p0, v0

    return-wide p0
.end method

.method public static encodeInt16([BII)V
    .registers 5

    add-int/lit8 v0, p1, 0x1

    int-to-byte v1, p2

    .line 206
    aput-byte v1, p0, v0

    ushr-int/lit8 p2, p2, 0x8

    int-to-byte p2, p2

    .line 209
    aput-byte p2, p0, p1

    return-void
.end method

.method public static encodeInt24([BII)V
    .registers 5

    add-int/lit8 v0, p1, 0x2

    int-to-byte v1, p2

    .line 226
    aput-byte v1, p0, v0

    ushr-int/lit8 p2, p2, 0x8

    add-int/lit8 v0, p1, 0x1

    int-to-byte v1, p2

    .line 229
    aput-byte v1, p0, v0

    ushr-int/lit8 p2, p2, 0x8

    int-to-byte p2, p2

    .line 232
    aput-byte p2, p0, p1

    return-void
.end method

.method public static encodeInt32([BII)V
    .registers 5

    add-int/lit8 v0, p1, 0x3

    int-to-byte v1, p2

    .line 248
    aput-byte v1, p0, v0

    ushr-int/lit8 p2, p2, 0x8

    add-int/lit8 v0, p1, 0x2

    int-to-byte v1, p2

    .line 251
    aput-byte v1, p0, v0

    ushr-int/lit8 p2, p2, 0x8

    add-int/lit8 v0, p1, 0x1

    int-to-byte v1, p2

    .line 254
    aput-byte v1, p0, v0

    ushr-int/lit8 p2, p2, 0x8

    int-to-byte p2, p2

    .line 257
    aput-byte p2, p0, p1

    return-void
.end method

.method public static encodeInt64([BIJ)V
    .registers 7

    add-int/lit8 v0, p1, 0x7

    long-to-int v1, p2

    int-to-byte v1, v1

    .line 273
    aput-byte v1, p0, v0

    const/16 v0, 0x8

    ushr-long/2addr p2, v0

    add-int/lit8 v1, p1, 0x6

    long-to-int v2, p2

    int-to-byte v2, v2

    .line 276
    aput-byte v2, p0, v1

    ushr-long/2addr p2, v0

    add-int/lit8 v1, p1, 0x5

    long-to-int v2, p2

    int-to-byte v2, v2

    .line 279
    aput-byte v2, p0, v1

    ushr-long/2addr p2, v0

    add-int/lit8 v1, p1, 0x4

    long-to-int v2, p2

    int-to-byte v2, v2

    .line 282
    aput-byte v2, p0, v1

    ushr-long/2addr p2, v0

    add-int/lit8 v1, p1, 0x3

    long-to-int v2, p2

    int-to-byte v2, v2

    .line 285
    aput-byte v2, p0, v1

    ushr-long/2addr p2, v0

    add-int/lit8 v1, p1, 0x2

    long-to-int v2, p2

    int-to-byte v2, v2

    .line 288
    aput-byte v2, p0, v1

    ushr-long/2addr p2, v0

    add-int/lit8 v1, p1, 0x1

    long-to-int v2, p2

    int-to-byte v2, v2

    .line 291
    aput-byte v2, p0, v1

    ushr-long/2addr p2, v0

    long-to-int p2, p2

    int-to-byte p2, p2

    .line 294
    aput-byte p2, p0, p1

    return-void
.end method
