###### Class org.eclipse.jgit.util.RawCharUtil (org.eclipse.jgit.util.RawCharUtil)
.class public Lorg/eclipse/jgit/util/RawCharUtil;
.super Ljava/lang/Object;
.source "RawCharUtil.java"


# static fields
.field private static final WHITESPACE:[Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x100

    new-array v0, v0, [Z

    .line 19
    sput-object v0, Lorg/eclipse/jgit/util/RawCharUtil;->WHITESPACE:[Z

    const/16 v1, 0xd

    const/4 v2, 0x1

    aput-boolean v2, v0, v1

    const/16 v1, 0xa

    aput-boolean v2, v0, v1

    const/16 v1, 0x9

    aput-boolean v2, v0, v1

    const/16 v1, 0x20

    aput-boolean v2, v0, v1

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isWhitespace(B)Z
    .registers 2

    .line 36
    sget-object v0, Lorg/eclipse/jgit/util/RawCharUtil;->WHITESPACE:[Z

    and-int/lit16 p0, p0, 0xff

    aget-boolean p0, v0, p0

    return p0
.end method

.method public static trimLeadingWhitespace([BII)I
    .registers 4

    :goto_0
    if-ge p1, p2, :cond_e

    .line 74
    aget-byte v0, p0, p1

    invoke-static {v0}, Lorg/eclipse/jgit/util/RawCharUtil;->isWhitespace(B)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_e

    :cond_b
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_e
    :goto_e
    return p1
.end method

.method public static trimTrailingWhitespace([BII)I
    .registers 4

    add-int/lit8 p2, p2, -0x1

    :goto_2
    if-gt p1, p2, :cond_10

    .line 54
    aget-byte v0, p0, p2

    invoke-static {v0}, Lorg/eclipse/jgit/util/RawCharUtil;->isWhitespace(B)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_10

    :cond_d
    add-int/lit8 p2, p2, -0x1

    goto :goto_2

    :cond_10
    :goto_10
    add-int/lit8 p2, p2, 0x1

    return p2
.end method
