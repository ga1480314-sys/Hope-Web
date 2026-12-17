###### Class org.eclipse.jgit.util.RawSubStringPattern (org.eclipse.jgit.util.RawSubStringPattern)
.class public Lorg/eclipse/jgit/util/RawSubStringPattern;
.super Ljava/lang/Object;
.source "RawSubStringPattern.java"


# instance fields
.field private final needle:[B

.field private final needleString:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 5

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_26

    .line 39
    iput-object p1, p0, Lorg/eclipse/jgit/util/RawSubStringPattern;->needleString:Ljava/lang/String;

    .line 41
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    .line 42
    array-length v0, p1

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/eclipse/jgit/util/RawSubStringPattern;->needle:[B

    const/4 v0, 0x0

    .line 43
    :goto_15
    array-length v1, p1

    if-lt v0, v1, :cond_19

    return-void

    .line 44
    :cond_19
    iget-object v1, p0, Lorg/eclipse/jgit/util/RawSubStringPattern;->needle:[B

    aget-byte v2, p1, v0

    invoke-static {v2}, Lorg/eclipse/jgit/util/RawSubStringPattern;->lc(B)B

    move-result v2

    aput-byte v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    .line 38
    :cond_26
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->cannotMatchOnEmptyString:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static final lc(B)B
    .registers 1

    and-int/lit16 p0, p0, 0xff

    int-to-char p0, p0

    .line 89
    invoke-static {p0}, Lorg/eclipse/jgit/util/StringUtils;->toLowerCase(C)C

    move-result p0

    int-to-byte p0, p0

    return p0
.end method

.method private static final neq(BB)Z
    .registers 2

    if-eq p0, p1, :cond_a

    .line 85
    invoke-static {p1}, Lorg/eclipse/jgit/util/RawSubStringPattern;->lc(B)B

    move-result p1

    if-eq p0, p1, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public match(Lorg/eclipse/jgit/util/RawCharSequence;)I
    .registers 11

    .line 58
    iget-object v0, p0, Lorg/eclipse/jgit/util/RawSubStringPattern;->needle:[B

    array-length v1, v0

    const/4 v2, 0x0

    .line 59
    aget-byte v0, v0, v2

    .line 61
    iget-object v2, p1, Lorg/eclipse/jgit/util/RawCharSequence;->buffer:[B

    .line 62
    iget v3, p1, Lorg/eclipse/jgit/util/RawCharSequence;->startPtr:I

    .line 63
    iget p1, p1, Lorg/eclipse/jgit/util/RawCharSequence;->endPtr:I

    sub-int/2addr p1, v1

    :goto_d
    const/4 v4, -0x1

    if-le v3, p1, :cond_11

    return v4

    .line 66
    :cond_11
    aget-byte v5, v2, v3

    invoke-static {v0, v5}, Lorg/eclipse/jgit/util/RawSubStringPattern;->neq(BB)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_28

    :cond_1a
    add-int/2addr v3, v6

    if-gt v3, p1, :cond_25

    .line 67
    aget-byte v5, v2, v3

    invoke-static {v0, v5}, Lorg/eclipse/jgit/util/RawSubStringPattern;->neq(BB)Z

    move-result v5

    if-nez v5, :cond_1a

    :cond_25
    if-le v3, p1, :cond_28

    return v4

    :cond_28
    add-int/lit8 v4, v3, 0x1

    move v5, v4

    :goto_2b
    if-lt v6, v1, :cond_2e

    return v3

    .line 76
    :cond_2e
    iget-object v7, p0, Lorg/eclipse/jgit/util/RawSubStringPattern;->needle:[B

    aget-byte v7, v7, v6

    aget-byte v8, v2, v5

    invoke-static {v7, v8}, Lorg/eclipse/jgit/util/RawSubStringPattern;->neq(BB)Z

    move-result v7

    if-eqz v7, :cond_3c

    move v3, v4

    goto :goto_d

    :cond_3c
    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_2b
.end method

.method public pattern()Ljava/lang/String;
    .registers 2

    .line 98
    iget-object v0, p0, Lorg/eclipse/jgit/util/RawSubStringPattern;->needleString:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 104
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/RawSubStringPattern;->pattern()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
