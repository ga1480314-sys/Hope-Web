###### Class org.eclipse.jgit.util.Paths (org.eclipse.jgit.util.Paths)
.class public Lorg/eclipse/jgit/util/Paths;
.super Ljava/lang/Object;
.source "Paths.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static compare([BIII[BIII)I
    .registers 8

    .line 72
    invoke-static/range {p0 .. p7}, Lorg/eclipse/jgit/util/Paths;->coreCompare([BIII[BIII)I

    move-result p0

    if-nez p0, :cond_f

    .line 76
    invoke-static {p3}, Lorg/eclipse/jgit/util/Paths;->lastPathChar(I)I

    move-result p0

    invoke-static {p7}, Lorg/eclipse/jgit/util/Paths;->lastPathChar(I)I

    move-result p1

    sub-int/2addr p0, p1

    :cond_f
    return p0
.end method

.method public static compareSameName([BII[BIII)I
    .registers 15

    const/16 v3, 0x4000

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    .line 123
    invoke-static/range {v0 .. v7}, Lorg/eclipse/jgit/util/Paths;->coreCompare([BIII[BIII)I

    move-result p0

    return p0
.end method

.method private static coreCompare([BIII[BIII)I
    .registers 10

    :goto_0
    if-ge p1, p2, :cond_18

    if-lt p5, p6, :cond_5

    goto :goto_18

    :cond_5
    add-int/lit8 v0, p1, 0x1

    .line 132
    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    add-int/lit8 v1, p5, 0x1

    aget-byte p5, p4, p5

    and-int/lit16 p5, p5, 0xff

    sub-int/2addr p1, p5

    if-eqz p1, :cond_15

    return p1

    :cond_15
    move p1, v0

    move p5, v1

    goto :goto_0

    :cond_18
    :goto_18
    if-ge p1, p2, :cond_24

    .line 138
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    invoke-static {p7}, Lorg/eclipse/jgit/util/Paths;->lastPathChar(I)I

    move-result p1

    :goto_22
    sub-int/2addr p0, p1

    return p0

    :cond_24
    if-ge p5, p6, :cond_2f

    .line 141
    invoke-static {p3}, Lorg/eclipse/jgit/util/Paths;->lastPathChar(I)I

    move-result p0

    aget-byte p1, p4, p5

    and-int/lit16 p1, p1, 0xff

    goto :goto_22

    :cond_2f
    const/4 p0, 0x0

    return p0
.end method

.method private static lastPathChar(I)I
    .registers 2

    const v0, 0xf000

    and-int/2addr p0, v0

    const/16 v0, 0x4000

    if-ne p0, v0, :cond_b

    const/16 p0, 0x2f

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method public static stripTrailingSeparator(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    if-eqz p0, :cond_2b

    .line 31
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_2b

    .line 35
    :cond_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 36
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2f

    if-eq v1, v2, :cond_1c

    return-object p0

    :cond_1c
    add-int/lit8 v0, v0, -0x1

    add-int/lit8 v1, v0, -0x1

    .line 41
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-eq v1, v2, :cond_1c

    const/4 v1, 0x0

    .line 42
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_2b
    :goto_2b
    return-object p0
.end method
