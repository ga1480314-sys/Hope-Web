###### Class org.eclipse.jgit.util.Base85 (org.eclipse.jgit.util.Base85)
.class public final Lorg/eclipse/jgit/util/Base85;
.super Ljava/lang/Object;
.source "Base85.java"


# static fields
.field private static final DECODE:[I

.field private static final ENCODE:[B


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz!#$%&()*+-;<=>?@^_`{|}~"

    .line 29
    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 25
    sput-object v0, Lorg/eclipse/jgit/util/Base85;->ENCODE:[B

    const/16 v0, 0x100

    new-array v0, v0, [I

    .line 31
    sput-object v0, Lorg/eclipse/jgit/util/Base85;->DECODE:[I

    const/4 v1, -0x1

    .line 34
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    const/4 v0, 0x0

    .line 35
    :goto_15
    sget-object v1, Lorg/eclipse/jgit/util/Base85;->ENCODE:[B

    array-length v2, v1

    if-lt v0, v2, :cond_1b

    return-void

    .line 36
    :cond_1b
    sget-object v2, Lorg/eclipse/jgit/util/Base85;->DECODE:[I

    aget-byte v1, v1, v0

    aput v0, v2, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_15
.end method

.method private constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decode([BI)[B
    .registers 4

    const/4 v0, 0x0

    .line 122
    array-length v1, p0

    invoke-static {p0, v0, v1, p1}, Lorg/eclipse/jgit/util/Base85;->decode([BIII)[B

    move-result-object p0

    return-object p0
.end method

.method public static decode([BIII)[B
    .registers 15

    .line 146
    rem-int/lit8 v0, p2, 0x5

    if-nez v0, :cond_ca

    .line 149
    new-array v0, p3, [B

    add-int/2addr p2, p1

    const/4 v1, 0x0

    move v2, v1

    :cond_9
    :goto_9
    const/4 v3, 0x1

    if-ge p1, p2, :cond_95

    if-lt v2, p3, :cond_10

    goto/16 :goto_95

    :cond_10
    const-wide/16 v4, 0x0

    const/4 v6, 0x4

    :goto_13
    if-gez v6, :cond_63

    const-wide v6, 0xffffffffL

    cmp-long v6, v4, v6

    if-gtz v6, :cond_4b

    add-int/lit8 v3, v2, 0x1

    const/16 v6, 0x18

    ushr-long v6, v4, v6

    long-to-int v6, v6

    int-to-byte v6, v6

    .line 171
    aput-byte v6, v0, v2

    if-ge v3, p3, :cond_49

    add-int/lit8 v2, v3, 0x1

    const/16 v6, 0x10

    ushr-long v6, v4, v6

    long-to-int v6, v6

    int-to-byte v6, v6

    .line 173
    aput-byte v6, v0, v3

    if-ge v2, p3, :cond_9

    add-int/lit8 v3, v2, 0x1

    const/16 v6, 0x8

    ushr-long v6, v4, v6

    long-to-int v6, v6

    int-to-byte v6, v6

    .line 175
    aput-byte v6, v0, v2

    if-ge v3, p3, :cond_49

    add-int/lit8 v2, v3, 0x1

    long-to-int v4, v4

    int-to-byte v4, v4

    .line 177
    aput-byte v4, v0, v3

    goto :goto_9

    :cond_49
    move v2, v3

    goto :goto_9

    .line 166
    :cond_4b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 167
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->base85overflow:Ljava/lang/String;

    new-array p2, v3, [Ljava/lang/Object;

    .line 168
    invoke-static {v4, v5}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p3

    aput-object p3, p2, v1

    .line 167
    invoke-static {p1, p2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 166
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 157
    :cond_63
    sget-object v7, Lorg/eclipse/jgit/util/Base85;->DECODE:[I

    add-int/lit8 v8, p1, 0x1

    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    aget p1, v7, p1

    if-ltz p1, :cond_78

    const-wide/16 v9, 0x55

    mul-long/2addr v4, v9

    int-to-long v9, p1

    add-long/2addr v4, v9

    add-int/lit8 v6, v6, -0x1

    move p1, v8

    goto :goto_13

    .line 159
    :cond_78
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 160
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->base85invalidChar:Ljava/lang/String;

    new-array p3, v3, [Ljava/lang/Object;

    sub-int/2addr v8, v3

    .line 161
    aget-byte p0, p0, v8

    and-int/lit16 p0, p0, 0xff

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    aput-object p0, p3, v1

    .line 159
    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_95
    :goto_95
    if-lt p1, p2, :cond_b2

    if-lt v2, p3, :cond_9a

    return-object v0

    .line 189
    :cond_9a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 190
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->base85tooShort:Ljava/lang/String;

    new-array p2, v3, [Ljava/lang/Object;

    .line 191
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, p2, v1

    .line 190
    invoke-static {p1, p2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 189
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 184
    :cond_b2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 185
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->base85tooLong:Ljava/lang/String;

    new-array p2, v3, [Ljava/lang/Object;

    .line 186
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, p2, v1

    .line 185
    invoke-static {p1, p2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 184
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 147
    :cond_ca
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->base85length:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static encode([B)[B
    .registers 3

    const/4 v0, 0x0

    .line 65
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lorg/eclipse/jgit/util/Base85;->encode([BII)[B

    move-result-object p0

    return-object p0
.end method

.method public static encode([BII)[B
    .registers 14

    .line 81
    invoke-static {p2}, Lorg/eclipse/jgit/util/Base85;->encodedLength(I)I

    move-result v0

    new-array v0, v0, [B

    add-int/2addr p2, p1

    const/4 v1, 0x0

    :goto_8
    if-lt p1, p2, :cond_b

    return-object v0

    :cond_b
    add-int/lit8 v2, p1, 0x1

    .line 87
    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    int-to-long v3, p1

    const/16 p1, 0x18

    shl-long/2addr v3, p1

    if-ge v2, p2, :cond_38

    add-int/lit8 p1, v2, 0x1

    .line 89
    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    int-to-long v5, v2

    or-long/2addr v3, v5

    if-ge p1, p2, :cond_39

    add-int/lit8 v2, p1, 0x1

    .line 91
    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x8

    int-to-long v5, p1

    or-long/2addr v3, v5

    if-ge v2, p2, :cond_38

    add-int/lit8 p1, v2, 0x1

    .line 93
    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    int-to-long v5, v2

    or-long/2addr v3, v5

    goto :goto_39

    :cond_38
    move p1, v2

    :cond_39
    :goto_39
    const/4 v2, 0x4

    :goto_3a
    if-gez v2, :cond_3f

    add-int/lit8 v1, v1, 0x5

    goto :goto_8

    :cond_3f
    add-int v5, v1, v2

    .line 99
    sget-object v6, Lorg/eclipse/jgit/util/Base85;->ENCODE:[B

    const-wide/16 v7, 0x55

    rem-long v9, v3, v7

    long-to-int v9, v9

    aget-byte v6, v6, v9

    aput-byte v6, v0, v5

    .line 100
    div-long/2addr v3, v7

    add-int/lit8 v2, v2, -0x1

    goto :goto_3a
.end method

.method public static encodedLength(I)I
    .registers 1

    add-int/lit8 p0, p0, 0x3

    .line 54
    div-int/lit8 p0, p0, 0x4

    mul-int/lit8 p0, p0, 0x5

    return p0
.end method
