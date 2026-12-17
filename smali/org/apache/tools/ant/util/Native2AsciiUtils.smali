###### Class org.apache.tools.ant.util.Native2AsciiUtils (org.apache.tools.ant.util.Native2AsciiUtils)
.class public Lorg/apache/tools/ant/util/Native2AsciiUtils;
.super Ljava/lang/Object;
.source "Native2AsciiUtils.java"


# static fields
.field private static final MAX_ASCII:I = 0x7f


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ascii2native(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 55
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_40

    .line 57
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5c

    if-ne v3, v4, :cond_3a

    add-int/lit8 v4, v1, -0x5

    if-lt v2, v4, :cond_19

    goto :goto_3a

    :cond_19
    add-int/lit8 v2, v2, 0x1

    .line 61
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x75

    if-ne v4, v5, :cond_32

    add-int/lit8 v5, v2, 0x1

    .line 63
    invoke-static {p0, v5}, Lorg/apache/tools/ant/util/Native2AsciiUtils;->tryParse(Ljava/lang/String;I)I

    move-result v5

    if-ltz v5, :cond_32

    int-to-char v3, v5

    .line 65
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x4

    goto :goto_3d

    .line 71
    :cond_32
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3d

    .line 59
    :cond_3a
    :goto_3a
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_3d
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 74
    :cond_40
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static native2ascii(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 37
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_c
    if-ge v3, v1, :cond_2d

    aget-char v4, p0, v3

    const/16 v5, 0x7f

    if-gt v4, v5, :cond_18

    .line 39
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2a

    :cond_18
    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    .line 41
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v5, v2

    const-string v4, "\\u%04x"

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2a
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 44
    :cond_2d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static tryParse(Ljava/lang/String;I)I
    .registers 3

    add-int/lit8 v0, p1, 0x4

    .line 79
    :try_start_2
    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x10

    invoke-static {p0, p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_c
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_c} :catch_d

    return p0

    :catch_d
    const/4 p0, -0x1

    return p0
.end method
