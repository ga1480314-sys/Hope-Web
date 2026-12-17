###### Class org.eclipse.jgit.util.RawParseUtils (org.eclipse.jgit.util.RawParseUtils)
.class public final Lorg/eclipse/jgit/util/RawParseUtils;
.super Ljava/lang/Object;
.source "RawParseUtils.java"


# static fields
.field public static final UTF8_CHARSET:Ljava/nio/charset/Charset;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final base10byte:[B

.field private static final digits10:[B

.field private static final digits16:[B

.field private static final encodingAliases:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/nio/charset/Charset;",
            ">;"
        }
    .end annotation
.end field

.field private static final footerLineKeyChars:[B


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 48
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    sput-object v0, Lorg/eclipse/jgit/util/RawParseUtils;->UTF8_CHARSET:Ljava/nio/charset/Charset;

    .line 59
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/util/RawParseUtils;->encodingAliases:Ljava/util/Map;

    const-string v1, "latin-1"

    .line 60
    sget-object v2, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "iso-latin-1"

    .line 61
    sget-object v2, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0x3a

    new-array v0, v0, [B

    .line 63
    sput-object v0, Lorg/eclipse/jgit/util/RawParseUtils;->digits10:[B

    const/4 v1, -0x1

    .line 64
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    const/16 v0, 0x30

    move v2, v0

    :goto_26
    const/16 v3, 0x39

    if-le v2, v3, :cond_9e

    const/16 v2, 0x67

    new-array v2, v2, [B

    .line 68
    sput-object v2, Lorg/eclipse/jgit/util/RawParseUtils;->digits16:[B

    .line 69
    invoke-static {v2, v1}, Ljava/util/Arrays;->fill([BB)V

    move v1, v0

    :goto_34
    if-le v1, v3, :cond_93

    const/16 v2, 0x61

    move v1, v2

    :goto_39
    const/16 v4, 0x66

    const/16 v5, 0xa

    if-le v1, v4, :cond_87

    const/16 v4, 0x41

    move v1, v4

    :goto_42
    const/16 v6, 0x46

    if-le v1, v6, :cond_7b

    const/16 v1, 0x7b

    new-array v1, v1, [B

    .line 77
    sput-object v1, Lorg/eclipse/jgit/util/RawParseUtils;->footerLineKeyChars:[B

    const/16 v6, 0x2d

    const/4 v7, 0x1

    aput-byte v7, v1, v6

    :goto_51
    if-le v0, v3, :cond_73

    :goto_53
    const/16 v0, 0x5a

    if-le v4, v0, :cond_6b

    :goto_57
    const/16 v0, 0x7a

    if-le v2, v0, :cond_63

    new-array v0, v5, [B

    .line 107
    fill-array-data v0, :array_aa

    sput-object v0, Lorg/eclipse/jgit/util/RawParseUtils;->base10byte:[B

    return-void

    .line 84
    :cond_63
    sget-object v0, Lorg/eclipse/jgit/util/RawParseUtils;->footerLineKeyChars:[B

    aput-byte v7, v0, v2

    add-int/lit8 v2, v2, 0x1

    int-to-char v2, v2

    goto :goto_57

    .line 82
    :cond_6b
    sget-object v0, Lorg/eclipse/jgit/util/RawParseUtils;->footerLineKeyChars:[B

    aput-byte v7, v0, v4

    add-int/lit8 v4, v4, 0x1

    int-to-char v4, v4

    goto :goto_53

    .line 80
    :cond_73
    sget-object v1, Lorg/eclipse/jgit/util/RawParseUtils;->footerLineKeyChars:[B

    aput-byte v7, v1, v0

    add-int/lit8 v0, v0, 0x1

    int-to-char v0, v0

    goto :goto_51

    .line 75
    :cond_7b
    sget-object v6, Lorg/eclipse/jgit/util/RawParseUtils;->digits16:[B

    add-int/lit8 v7, v1, -0x41

    add-int/2addr v7, v5

    int-to-byte v7, v7

    aput-byte v7, v6, v1

    add-int/lit8 v1, v1, 0x1

    int-to-char v1, v1

    goto :goto_42

    .line 73
    :cond_87
    sget-object v4, Lorg/eclipse/jgit/util/RawParseUtils;->digits16:[B

    add-int/lit8 v6, v1, -0x61

    add-int/2addr v6, v5

    int-to-byte v5, v6

    aput-byte v5, v4, v1

    add-int/lit8 v1, v1, 0x1

    int-to-char v1, v1

    goto :goto_39

    .line 71
    :cond_93
    sget-object v2, Lorg/eclipse/jgit/util/RawParseUtils;->digits16:[B

    add-int/lit8 v4, v1, -0x30

    int-to-byte v4, v4

    aput-byte v4, v2, v1

    add-int/lit8 v1, v1, 0x1

    int-to-char v1, v1

    goto :goto_34

    .line 66
    :cond_9e
    sget-object v3, Lorg/eclipse/jgit/util/RawParseUtils;->digits10:[B

    add-int/lit8 v4, v2, -0x30

    int-to-byte v4, v4

    aput-byte v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    int-to-char v2, v2

    goto/16 :goto_26

    :array_aa
    .array-data 1
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 1304
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final author([BI)I
    .registers 5

    .line 731
    array-length v0, p0

    if-nez p1, :cond_5

    add-int/lit8 p1, p1, 0x2e

    :cond_5
    :goto_5
    if-ge p1, v0, :cond_11

    .line 734
    aget-byte v1, p0, p1

    const/16 v2, 0x70

    if-eq v1, v2, :cond_e

    goto :goto_11

    :cond_e
    add-int/lit8 p1, p1, 0x30

    goto :goto_5

    .line 736
    :cond_11
    :goto_11
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->author:[B

    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result p0

    return p0
.end method

.method private static charsetForAlias(Ljava/lang/String;)Ljava/nio/charset/Charset;
    .registers 2

    .line 1301
    sget-object v0, Lorg/eclipse/jgit/util/RawParseUtils;->encodingAliases:Ljava/util/Map;

    invoke-static {p0}, Lorg/eclipse/jgit/util/StringUtils;->toLowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/nio/charset/Charset;

    return-object p0
.end method

.method public static final commitMessage([BI)I
    .registers 5

    .line 1218
    array-length v0, p0

    if-nez p1, :cond_5

    add-int/lit8 p1, p1, 0x2e

    :cond_5
    :goto_5
    if-ge p1, v0, :cond_11

    .line 1221
    aget-byte v1, p0, p1

    const/16 v2, 0x70

    if-eq v1, v2, :cond_e

    goto :goto_11

    :cond_e
    add-int/lit8 p1, p1, 0x30

    goto :goto_5

    .line 1227
    :cond_11
    :goto_11
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->tagMessage([BI)I

    move-result p0

    return p0
.end method

.method public static final committer([BI)I
    .registers 5

    .line 753
    array-length v0, p0

    if-nez p1, :cond_5

    add-int/lit8 p1, p1, 0x2e

    :cond_5
    :goto_5
    if-ge p1, v0, :cond_11

    .line 756
    aget-byte v1, p0, p1

    const/16 v2, 0x70

    if-eq v1, v2, :cond_e

    goto :goto_11

    :cond_e
    add-int/lit8 p1, p1, 0x30

    goto :goto_5

    :cond_11
    :goto_11
    if-ge p1, v0, :cond_1d

    .line 758
    aget-byte v0, p0, p1

    const/16 v1, 0x61

    if-ne v0, v1, :cond_1d

    .line 759
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    .line 760
    :cond_1d
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->committer:[B

    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result p0

    return p0
.end method

.method private static decode(Ljava/nio/ByteBuffer;Ljava/nio/charset/Charset;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    .line 1200
    invoke-virtual {p1}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object p1

    .line 1201
    sget-object v0, Ljava/nio/charset/CodingErrorAction;->REPORT:Ljava/nio/charset/CodingErrorAction;

    invoke-virtual {p1, v0}, Ljava/nio/charset/CharsetDecoder;->onMalformedInput(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    .line 1202
    sget-object v0, Ljava/nio/charset/CodingErrorAction;->REPORT:Ljava/nio/charset/CodingErrorAction;

    invoke-virtual {p1, v0}, Ljava/nio/charset/CharsetDecoder;->onUnmappableCharacter(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    .line 1203
    invoke-virtual {p1, p0}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static decode(Ljava/nio/charset/Charset;[B)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    .line 1082
    array-length v1, p1

    invoke-static {p0, p1, v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;
    .registers 4

    .line 1106
    :try_start_0
    invoke-static {p0, p1, p2, p3}, Lorg/eclipse/jgit/util/RawParseUtils;->decodeNoFallback(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object p0
    :try_end_4
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    .line 1111
    :catch_5
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/util/RawParseUtils;->extractBinaryString([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static decode([B)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    .line 1044
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static decode([BII)Ljava/lang/String;
    .registers 4

    .line 1065
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v0, p0, p1, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static decodeNoFallback(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    sub-int/2addr p3, p2

    .line 1139
    invoke-static {p1, p2, p3}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 1140
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->mark()Ljava/nio/Buffer;

    .line 1146
    :try_start_8
    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/ByteBuffer;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0
    :try_end_e
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_8 .. :try_end_e} :catch_f

    return-object p0

    .line 1148
    :catch_f
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;

    .line 1151
    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p2}, Ljava/nio/charset/Charset;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_22

    .line 1155
    :try_start_1a
    invoke-static {p1, p0}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/ByteBuffer;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0
    :try_end_1e
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_1a .. :try_end_1e} :catch_1f

    return-object p0

    .line 1157
    :catch_1f
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;

    .line 1163
    :cond_22
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object p2

    .line 1164
    invoke-virtual {p2, p0}, Ljava/nio/charset/Charset;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3c

    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p0}, Ljava/nio/charset/Charset;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3c

    .line 1166
    :try_start_34
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/ByteBuffer;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0
    :try_end_38
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_34 .. :try_end_38} :catch_39

    return-object p0

    .line 1168
    :catch_39
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;

    .line 1172
    :cond_3c
    new-instance p0, Ljava/nio/charset/CharacterCodingException;

    invoke-direct {p0}, Ljava/nio/charset/CharacterCodingException;-><init>()V

    throw p0
.end method

.method public static final encoding([BI)I
    .registers 5

    .line 805
    array-length v0, p0

    :goto_1
    if-lt p1, v0, :cond_4

    goto :goto_10

    .line 807
    :cond_4
    aget-byte v1, p0, p1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_c

    const/4 p0, -0x1

    return p0

    :cond_c
    const/16 v2, 0x65

    if-ne v1, v2, :cond_17

    .line 813
    :goto_10
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->encoding:[B

    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result p0

    return p0

    .line 811
    :cond_17
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    goto :goto_1
.end method

.method public static endOfFooterLineKey([BI)I
    .registers 5

    :goto_0
    const/4 v0, -0x1

    .line 1019
    :try_start_1
    aget-byte v1, p0, p1

    .line 1020
    sget-object v2, Lorg/eclipse/jgit/util/RawParseUtils;->footerLineKeyChars:[B

    aget-byte v2, v2, v1
    :try_end_7
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1 .. :try_end_7} :catch_12

    if-nez v2, :cond_f

    const/16 p0, 0x3a

    if-ne v1, p0, :cond_e

    return p1

    :cond_e
    return v0

    :cond_f
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :catch_12
    return v0
.end method

.method public static final endOfParagraph([BI)I
    .registers 7

    .line 1268
    array-length v0, p0

    move v1, p1

    :goto_2
    const/16 v2, 0xd

    const/16 v3, 0xa

    if-ge v1, v0, :cond_14

    .line 1269
    aget-byte v4, p0, v1

    if-eq v4, v3, :cond_14

    if-ne v4, v2, :cond_f

    goto :goto_14

    .line 1270
    :cond_f
    invoke-static {p0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v1

    goto :goto_2

    :cond_14
    :goto_14
    if-le v1, p1, :cond_1e

    add-int/lit8 v0, v1, -0x1

    .line 1271
    aget-byte v0, p0, v0

    if-ne v0, v3, :cond_1e

    add-int/lit8 v1, v1, -0x1

    :cond_1e
    if-le v1, p1, :cond_28

    add-int/lit8 p1, v1, -0x1

    .line 1273
    aget-byte p0, p0, p1

    if-ne p0, v2, :cond_28

    add-int/lit8 v1, v1, -0x1

    :cond_28
    return v1
.end method

.method public static extractBinaryString([BII)Ljava/lang/String;
    .registers 5

    .line 1192
    new-instance v0, Ljava/lang/StringBuilder;

    sub-int v1, p2, p1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    :goto_7
    if-lt p1, p2, :cond_e

    .line 1195
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1194
    :cond_e
    aget-byte v1, p0, p1

    and-int/lit16 v1, v1, 0xff

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    goto :goto_7
.end method

.method public static formatBase10([BII)I
    .registers 6

    if-nez p2, :cond_9

    add-int/lit8 p1, p1, -0x1

    const/16 p2, 0x30

    .line 146
    aput-byte p2, p0, p1

    return p1

    :cond_9
    if-gez p2, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    if-eqz v0, :cond_11

    neg-int p2, p2

    :cond_11
    :goto_11
    if-nez p2, :cond_1c

    if-eqz v0, :cond_1b

    add-int/lit8 p1, p1, -0x1

    const/16 p2, 0x2d

    .line 157
    aput-byte p2, p0, p1

    :cond_1b
    return p1

    :cond_1c
    add-int/lit8 p1, p1, -0x1

    .line 153
    sget-object v1, Lorg/eclipse/jgit/util/RawParseUtils;->base10byte:[B

    rem-int/lit8 v2, p2, 0xa

    aget-byte v1, v1, v2

    aput-byte v1, p0, p1

    .line 154
    div-int/lit8 p2, p2, 0xa

    goto :goto_11
.end method

.method public static final headerEnd([BI)I
    .registers 5

    .line 532
    array-length v0, p0

    :goto_1
    if-lt p1, v0, :cond_6

    add-int/lit8 p1, p1, -0x1

    return p1

    :cond_6
    add-int/lit8 v1, p1, 0x1

    .line 534
    aget-byte p1, p0, p1

    const/16 v2, 0xa

    if-ne p1, v2, :cond_19

    if-eq v1, v0, :cond_16

    .line 535
    aget-byte p1, p0, v1

    const/16 v2, 0x20

    if-eq p1, v2, :cond_19

    :cond_16
    add-int/lit8 v1, v1, -0x1

    return v1

    :cond_19
    move p1, v1

    goto :goto_1
.end method

.method public static final headerStart([B[BI)I
    .registers 9

    if-eqz p2, :cond_8

    add-int/lit8 p2, p2, -0x1

    .line 558
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p2

    .line 560
    :cond_8
    :goto_8
    array-length v0, p1

    array-length v1, p0

    const/4 v2, 0x1

    add-int/2addr v1, v2

    sub-int/2addr v0, v1

    if-lt p2, v0, :cond_11

    const/4 p0, -0x1

    return p0

    .line 562
    :cond_11
    array-length v0, p0

    const/4 v1, 0x0

    move v3, v1

    :goto_14
    if-lt v3, v0, :cond_17

    goto :goto_21

    :cond_17
    aget-byte v4, p0, v3

    add-int/lit8 v5, p2, 0x1

    .line 563
    aget-byte p2, p1, p2

    if-eq v4, p2, :cond_32

    move v2, v1

    move p2, v5

    :goto_21
    if-eqz v2, :cond_2d

    add-int/lit8 v0, p2, 0x1

    .line 568
    aget-byte p2, p1, p2

    const/16 v1, 0x20

    if-ne p2, v1, :cond_2c

    return v0

    :cond_2c
    move p2, v0

    .line 571
    :cond_2d
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p2

    goto :goto_8

    :cond_32
    add-int/lit8 v3, v3, 0x1

    move p2, v5

    goto :goto_14
.end method

.method public static lastIndexOfTrim([BCI)I
    .registers 5

    :goto_0
    if-ltz p2, :cond_c

    .line 1291
    aget-byte v0, p0, p2

    const/16 v1, 0x20

    if-eq v0, v1, :cond_9

    goto :goto_c

    :cond_9
    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_c
    :goto_c
    if-ltz p2, :cond_16

    .line 1294
    aget-byte v0, p0, p2

    if-ne v0, p1, :cond_13

    goto :goto_16

    :cond_13
    add-int/lit8 p2, p2, -0x1

    goto :goto_c

    :cond_16
    :goto_16
    return p2
.end method

.method public static final lineMap([BII)Lorg/eclipse/jgit/util/IntList;
    .registers 6

    .line 660
    new-instance v0, Lorg/eclipse/jgit/util/IntList;

    sub-int v1, p2, p1

    div-int/lit8 v1, v1, 0x24

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/util/IntList;-><init>(I)V

    const/4 v1, 0x1

    const/high16 v2, -0x80000000

    .line 661
    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/util/IntList;->fillTo(II)V

    :goto_f
    if-lt p1, p2, :cond_15

    .line 665
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/util/IntList;->add(I)V

    return-object v0

    .line 663
    :cond_15
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/IntList;->add(I)V

    .line 662
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    goto :goto_f
.end method

.method public static final lineMapOrBinary([BII)Lorg/eclipse/jgit/util/IntList;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/BinaryBlobException;
        }
    .end annotation

    .line 687
    invoke-static {p0, p1, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->lineMapOrNull([BII)Lorg/eclipse/jgit/util/IntList;

    move-result-object p0

    if-eqz p0, :cond_7

    return-object p0

    .line 689
    :cond_7
    new-instance p0, Lorg/eclipse/jgit/errors/BinaryBlobException;

    invoke-direct {p0}, Lorg/eclipse/jgit/errors/BinaryBlobException;-><init>()V

    throw p0
.end method

.method private static lineMapOrNull([BII)Lorg/eclipse/jgit/util/IntList;
    .registers 7
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 699
    new-instance v0, Lorg/eclipse/jgit/util/IntList;

    sub-int v1, p2, p1

    div-int/lit8 v1, v1, 0x24

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/util/IntList;-><init>(I)V

    const/high16 v1, -0x80000000

    .line 700
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/IntList;->add(I)V

    const/4 v1, 0x1

    move v2, v1

    :goto_10
    if-lt p1, p2, :cond_16

    .line 713
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/util/IntList;->add(I)V

    return-object v0

    :cond_16
    if-eqz v2, :cond_1b

    .line 704
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/IntList;->add(I)V

    .line 707
    :cond_1b
    aget-byte v2, p0, p1

    if-nez v2, :cond_21

    const/4 p0, 0x0

    return-object p0

    :cond_21
    const/16 v3, 0xa

    if-ne v2, v3, :cond_27

    move v2, v1

    goto :goto_28

    :cond_27
    const/4 v2, 0x0

    :goto_28
    add-int/lit8 p1, p1, 0x1

    goto :goto_10
.end method

.method public static final match([BI[B)I
    .registers 7

    .line 99
    array-length v0, p2

    add-int/2addr v0, p1

    array-length v1, p0

    const/4 v2, -0x1

    if-le v0, v1, :cond_7

    return v2

    :cond_7
    const/4 v0, 0x0

    .line 101
    :goto_8
    array-length v1, p2

    if-lt v0, v1, :cond_c

    return p1

    .line 102
    :cond_c
    aget-byte v1, p0, p1

    aget-byte v3, p2, v0

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    add-int/lit8 v0, v0, 0x1

    add-int/lit8 p1, p1, 0x1

    goto :goto_8
.end method

.method public static final next([BIC)I
    .registers 5

    .line 474
    array-length v0, p0

    :goto_1
    if-lt p1, v0, :cond_4

    return p1

    :cond_4
    add-int/lit8 v1, p1, 0x1

    .line 476
    aget-byte p1, p0, p1

    if-ne p1, p2, :cond_b

    return v1

    :cond_b
    move p1, v1

    goto :goto_1
.end method

.method public static final nextLF([BI)I
    .registers 3

    const/16 v0, 0xa

    .line 494
    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->next([BIC)I

    move-result p0

    return p0
.end method

.method public static final nextLF([BIC)I
    .registers 6

    .line 511
    array-length v0, p0

    :goto_1
    if-lt p1, v0, :cond_4

    return p1

    :cond_4
    add-int/lit8 v1, p1, 0x1

    .line 513
    aget-byte p1, p0, p1

    if-eq p1, p2, :cond_11

    const/16 v2, 0xa

    if-ne p1, v2, :cond_f

    goto :goto_11

    :cond_f
    move p1, v1

    goto :goto_1

    :cond_11
    :goto_11
    return v1
.end method

.method public static final parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I
    .registers 8

    const/4 v0, 0x0

    .line 184
    :try_start_1
    array-length v1, p0

    :goto_2
    if-ge p1, v1, :cond_e

    .line 185
    aget-byte v2, p0, p1

    const/16 v3, 0x20

    if-eq v2, v3, :cond_b

    goto :goto_e

    :cond_b
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_e
    :goto_e
    if-lt p1, v1, :cond_11

    return v0

    .line 190
    :cond_11
    aget-byte v2, p0, p1
    :try_end_13
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1 .. :try_end_13} :catch_35

    const/16 v3, 0x2b

    if-eq v2, v3, :cond_20

    const/16 v3, 0x2d

    if-eq v2, v3, :cond_1c

    goto :goto_22

    :cond_1c
    add-int/lit8 p1, p1, 0x1

    const/4 v2, -0x1

    goto :goto_23

    :cond_20
    add-int/lit8 p1, p1, 0x1

    :goto_22
    move v2, v0

    :goto_23
    if-lt p1, v1, :cond_26

    goto :goto_36

    .line 201
    :cond_26
    :try_start_26
    sget-object v3, Lorg/eclipse/jgit/util/RawParseUtils;->digits10:[B

    aget-byte v4, p0, p1

    aget-byte v3, v3, v4
    :try_end_2c
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_26 .. :try_end_2c} :catch_36

    if-gez v3, :cond_2f

    goto :goto_36

    :cond_2f
    mul-int/lit8 v0, v0, 0xa

    add-int/2addr v0, v3

    add-int/lit8 p1, p1, 0x1

    goto :goto_23

    :catch_35
    move v2, v0

    :catch_36
    :goto_36
    if-eqz p2, :cond_3a

    .line 211
    iput p1, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    :cond_3a
    if-gez v2, :cond_3d

    neg-int v0, v0

    :cond_3d
    return v0
.end method

.method public static parseEncoding([B)Ljava/nio/charset/Charset;
    .registers 2

    .line 857
    invoke-static {p0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseEncodingName([B)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_9

    .line 859
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    return-object p0

    .line 862
    :cond_9
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 864
    :try_start_d
    invoke-static {p0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p0
    :try_end_11
    .catch Ljava/nio/charset/IllegalCharsetNameException; {:try_start_d .. :try_end_11} :catch_14
    .catch Ljava/nio/charset/UnsupportedCharsetException; {:try_start_d .. :try_end_11} :catch_12

    return-object p0

    :catch_12
    move-exception v0

    goto :goto_15

    :catch_14
    move-exception v0

    .line 867
    :goto_15
    invoke-static {p0}, Lorg/eclipse/jgit/util/RawParseUtils;->charsetForAlias(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p0

    if-eqz p0, :cond_1c

    return-object p0

    .line 871
    :cond_1c
    throw v0
.end method

.method public static parseEncodingName([B)Ljava/lang/String;
    .registers 4
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const/4 v0, 0x0

    .line 829
    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->encoding([BI)I

    move-result v0

    if-gez v0, :cond_9

    const/4 p0, 0x0

    return-object p0

    .line 833
    :cond_9
    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v1

    .line 834
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    add-int/lit8 v1, v1, -0x1

    invoke-static {v2, p0, v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final parseHexInt16([BI)I
    .registers 5

    .line 285
    sget-object v0, Lorg/eclipse/jgit/util/RawParseUtils;->digits16:[B

    aget-byte v1, p0, p1

    aget-byte v1, v0, v1

    shl-int/lit8 v1, v1, 0x4

    add-int/lit8 v2, p1, 0x1

    .line 287
    aget-byte v2, p0, v2

    aget-byte v2, v0, v2

    or-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0x4

    add-int/lit8 v2, p1, 0x2

    .line 290
    aget-byte v2, p0, v2

    aget-byte v2, v0, v2

    or-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0x4

    add-int/lit8 p1, p1, 0x3

    .line 293
    aget-byte p0, p0, p1

    aget-byte p0, v0, p0

    or-int/2addr p0, v1

    if-ltz p0, :cond_24

    return p0

    .line 295
    :cond_24
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public static final parseHexInt32([BI)I
    .registers 5

    .line 315
    sget-object v0, Lorg/eclipse/jgit/util/RawParseUtils;->digits16:[B

    aget-byte v1, p0, p1

    aget-byte v1, v0, v1

    shl-int/lit8 v1, v1, 0x4

    add-int/lit8 v2, p1, 0x1

    .line 317
    aget-byte v2, p0, v2

    aget-byte v2, v0, v2

    or-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0x4

    add-int/lit8 v2, p1, 0x2

    .line 320
    aget-byte v2, p0, v2

    aget-byte v2, v0, v2

    or-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0x4

    add-int/lit8 v2, p1, 0x3

    .line 323
    aget-byte v2, p0, v2

    aget-byte v2, v0, v2

    or-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0x4

    add-int/lit8 v2, p1, 0x4

    .line 326
    aget-byte v2, p0, v2

    aget-byte v2, v0, v2

    or-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0x4

    add-int/lit8 v2, p1, 0x5

    .line 329
    aget-byte v2, p0, v2

    aget-byte v2, v0, v2

    or-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0x4

    add-int/lit8 v2, p1, 0x6

    .line 332
    aget-byte v2, p0, v2

    aget-byte v2, v0, v2

    or-int/2addr v1, v2

    add-int/lit8 p1, p1, 0x7

    .line 334
    aget-byte p0, p0, p1

    aget-byte p0, v0, p0

    if-ltz v1, :cond_4a

    if-ltz p0, :cond_4a

    shl-int/lit8 p1, v1, 0x4

    or-int/2addr p0, p1

    return p0

    .line 336
    :cond_4a
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public static final parseHexInt4(B)I
    .registers 2

    .line 416
    sget-object v0, Lorg/eclipse/jgit/util/RawParseUtils;->digits16:[B

    aget-byte p0, v0, p0

    if-ltz p0, :cond_7

    return p0

    .line 418
    :cond_7
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public static final parseHexInt64([BI)J
    .registers 9

    .line 357
    sget-object v0, Lorg/eclipse/jgit/util/RawParseUtils;->digits16:[B

    aget-byte v1, p0, p1

    aget-byte v1, v0, v1

    const/4 v2, 0x4

    shl-int/2addr v1, v2

    int-to-long v3, v1

    add-int/lit8 v1, p1, 0x1

    .line 359
    aget-byte v1, p0, v1

    aget-byte v1, v0, v1

    int-to-long v5, v1

    or-long/2addr v3, v5

    shl-long/2addr v3, v2

    add-int/lit8 v1, p1, 0x2

    .line 362
    aget-byte v1, p0, v1

    aget-byte v1, v0, v1

    int-to-long v5, v1

    or-long/2addr v3, v5

    shl-long/2addr v3, v2

    add-int/lit8 v1, p1, 0x3

    .line 365
    aget-byte v1, p0, v1

    aget-byte v1, v0, v1

    int-to-long v5, v1

    or-long/2addr v3, v5

    shl-long/2addr v3, v2

    add-int/lit8 v1, p1, 0x4

    .line 368
    aget-byte v1, p0, v1

    aget-byte v1, v0, v1

    int-to-long v5, v1

    or-long/2addr v3, v5

    shl-long/2addr v3, v2

    add-int/lit8 v1, p1, 0x5

    .line 371
    aget-byte v1, p0, v1

    aget-byte v1, v0, v1

    int-to-long v5, v1

    or-long/2addr v3, v5

    shl-long/2addr v3, v2

    add-int/lit8 v1, p1, 0x6

    .line 374
    aget-byte v1, p0, v1

    aget-byte v1, v0, v1

    int-to-long v5, v1

    or-long/2addr v3, v5

    shl-long/2addr v3, v2

    add-int/lit8 v1, p1, 0x7

    .line 377
    aget-byte v1, p0, v1

    aget-byte v1, v0, v1

    int-to-long v5, v1

    or-long/2addr v3, v5

    shl-long/2addr v3, v2

    add-int/lit8 v1, p1, 0x8

    .line 380
    aget-byte v1, p0, v1

    aget-byte v1, v0, v1

    int-to-long v5, v1

    or-long/2addr v3, v5

    shl-long/2addr v3, v2

    add-int/lit8 v1, p1, 0x9

    .line 383
    aget-byte v1, p0, v1

    aget-byte v1, v0, v1

    int-to-long v5, v1

    or-long/2addr v3, v5

    shl-long/2addr v3, v2

    add-int/lit8 v1, p1, 0xa

    .line 386
    aget-byte v1, p0, v1

    aget-byte v1, v0, v1

    int-to-long v5, v1

    or-long/2addr v3, v5

    shl-long/2addr v3, v2

    add-int/lit8 v1, p1, 0xb

    .line 389
    aget-byte v1, p0, v1

    aget-byte v1, v0, v1

    int-to-long v5, v1

    or-long/2addr v3, v5

    shl-long/2addr v3, v2

    add-int/lit8 v1, p1, 0xc

    .line 392
    aget-byte v1, p0, v1

    aget-byte v1, v0, v1

    int-to-long v5, v1

    or-long/2addr v3, v5

    shl-long/2addr v3, v2

    add-int/lit8 v1, p1, 0xd

    .line 395
    aget-byte v1, p0, v1

    aget-byte v1, v0, v1

    int-to-long v5, v1

    or-long/2addr v3, v5

    shl-long/2addr v3, v2

    add-int/lit8 v1, p1, 0xe

    .line 398
    aget-byte v1, p0, v1

    aget-byte v1, v0, v1

    int-to-long v5, v1

    or-long/2addr v3, v5

    add-int/lit8 p1, p1, 0xf

    .line 400
    aget-byte p0, p0, p1

    aget-byte p0, v0, p0

    const-wide/16 v0, 0x0

    cmp-long p1, v3, v0

    if-ltz p1, :cond_99

    if-ltz p0, :cond_99

    shl-long v0, v3, v2

    int-to-long p0, p0

    or-long/2addr p0, v0

    return-wide p0

    .line 402
    :cond_99
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public static final parseLongBase10([BILorg/eclipse/jgit/util/MutableInteger;)J
    .registers 10

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 238
    :try_start_3
    array-length v3, p0

    :goto_4
    if-ge p1, v3, :cond_10

    .line 239
    aget-byte v4, p0, p1

    const/16 v5, 0x20

    if-eq v4, v5, :cond_d

    goto :goto_10

    :cond_d
    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_10
    :goto_10
    if-lt p1, v3, :cond_13

    return-wide v0

    .line 244
    :cond_13
    aget-byte v4, p0, p1

    const/16 v5, 0x2b

    if-eq v4, v5, :cond_32

    const/16 v5, 0x2d

    if-eq v4, v5, :cond_1e

    goto :goto_21

    :cond_1e
    add-int/lit8 p1, p1, 0x1

    const/4 v2, -0x1

    :goto_21
    if-lt p1, v3, :cond_24

    goto :goto_35

    .line 255
    :cond_24
    sget-object v4, Lorg/eclipse/jgit/util/RawParseUtils;->digits10:[B

    aget-byte v5, p0, p1

    aget-byte v4, v4, v5
    :try_end_2a
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_3 .. :try_end_2a} :catch_35

    if-gez v4, :cond_2d

    goto :goto_35

    :cond_2d
    const-wide/16 v5, 0xa

    mul-long/2addr v0, v5

    int-to-long v4, v4

    add-long/2addr v0, v4

    :cond_32
    add-int/lit8 p1, p1, 0x1

    goto :goto_21

    :catch_35
    :goto_35
    if-eqz p2, :cond_39

    .line 265
    iput p1, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    :cond_39
    if-gez v2, :cond_3c

    neg-long v0, v0

    :cond_3c
    return-wide v0
.end method

.method public static parsePersonIdent(Ljava/lang/String;)Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 2

    .line 887
    invoke-static {p0}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->parsePersonIdent([BI)Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object p0

    return-object p0
.end method

.method public static parsePersonIdent([BI)Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 14

    .line 911
    :try_start_0
    invoke-static {p0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseEncoding([B)Ljava/nio/charset/Charset;

    move-result-object v0
    :try_end_4
    .catch Ljava/nio/charset/IllegalCharsetNameException; {:try_start_0 .. :try_end_4} :catch_5
    .catch Ljava/nio/charset/UnsupportedCharsetException; {:try_start_0 .. :try_end_4} :catch_5

    goto :goto_7

    .line 915
    :catch_5
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    :goto_7
    const/16 v1, 0x3c

    .line 918
    invoke-static {p0, p1, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v1

    const/16 v2, 0x3e

    .line 919
    invoke-static {p0, v1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v3

    .line 920
    array-length v4, p0

    const/4 v5, 0x0

    if-ge v1, v4, :cond_83

    aget-byte v4, p0, v1

    const/16 v6, 0xa

    if-eq v4, v6, :cond_83

    .line 921
    array-length v4, p0

    add-int/lit8 v4, v4, -0x1

    if-lt v3, v4, :cond_29

    add-int/lit8 v4, v3, -0x1

    aget-byte v4, p0, v4

    if-eq v4, v2, :cond_29

    goto :goto_83

    :cond_29
    add-int/lit8 v2, v1, -0x2

    const/16 v4, 0x20

    if-lt v2, p1, :cond_34

    .line 924
    aget-byte v6, p0, v2

    if-ne v6, v4, :cond_34

    goto :goto_36

    :cond_34
    add-int/lit8 v2, v1, -0x1

    .line 926
    :goto_36
    invoke-static {v0, p0, p1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v7

    add-int/lit8 p1, v3, -0x1

    .line 927
    invoke-static {v0, p0, v1, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v8

    .line 938
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    add-int/lit8 p1, p1, -0x2

    .line 937
    invoke-static {p0, v4, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->lastIndexOfTrim([BCI)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    if-gt p1, v3, :cond_58

    .line 940
    new-instance p0, Lorg/eclipse/jgit/lib/PersonIdent;

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;JI)V

    return-object p0

    :cond_58
    add-int/lit8 v0, p1, -0x1

    .line 943
    invoke-static {p0, v4, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->lastIndexOfTrim([BCI)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    .line 942
    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-lt v1, v0, :cond_70

    .line 945
    new-instance p0, Lorg/eclipse/jgit/lib/PersonIdent;

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;JI)V

    return-object p0

    .line 947
    :cond_70
    invoke-static {p0, v1, v5}, Lorg/eclipse/jgit/util/RawParseUtils;->parseLongBase10([BILorg/eclipse/jgit/util/MutableInteger;)J

    move-result-wide v0

    .line 948
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseTimeZoneOffset([BI)I

    move-result v11

    .line 949
    new-instance p0, Lorg/eclipse/jgit/lib/PersonIdent;

    const-wide/16 v2, 0x3e8

    mul-long v9, v0, v2

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;JI)V

    return-object p0

    :cond_83
    :goto_83
    return-object v5
.end method

.method public static parsePersonIdentOnly([BI)Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 12

    .line 971
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v0

    const/16 v1, 0x3c

    .line 972
    invoke-static {p0, p1, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v1

    const/16 v2, 0x3e

    .line 973
    invoke-static {p0, v1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v2

    if-ge v2, v0, :cond_19

    add-int/lit8 v3, v2, -0x1

    .line 977
    invoke-static {p0, v1, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object v3

    goto :goto_1b

    :cond_19
    const-string v3, "invalid"

    :goto_1b
    move-object v6, v3

    if-ge v1, v0, :cond_25

    add-int/lit8 v1, v1, -0x2

    .line 982
    invoke-static {p0, p1, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object p1

    goto :goto_29

    .line 984
    :cond_25
    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object p1

    :goto_29
    move-object v5, p1

    .line 986
    new-instance p1, Lorg/eclipse/jgit/util/MutableInteger;

    invoke-direct {p1}, Lorg/eclipse/jgit/util/MutableInteger;-><init>()V

    if-ge v2, v0, :cond_3e

    add-int/lit8 v2, v2, 0x1

    .line 990
    invoke-static {p0, v2, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseLongBase10([BILorg/eclipse/jgit/util/MutableInteger;)J

    move-result-wide v0

    .line 991
    iget p1, p1, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseTimeZoneOffset([BI)I

    move-result p0

    goto :goto_41

    :cond_3e
    const-wide/16 v0, 0x0

    const/4 p0, 0x0

    :goto_41
    move v9, p0

    .line 996
    new-instance p0, Lorg/eclipse/jgit/lib/PersonIdent;

    const-wide/16 v2, 0x3e8

    mul-long v7, v0, v2

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;JI)V

    return-object p0
.end method

.method public static final parseTimeZoneOffset([BI)I
    .registers 3

    const/4 v0, 0x0

    .line 435
    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseTimeZoneOffset([BILorg/eclipse/jgit/util/MutableInteger;)I

    move-result p0

    return p0
.end method

.method public static final parseTimeZoneOffset([BILorg/eclipse/jgit/util/MutableInteger;)I
    .registers 3

    .line 456
    invoke-static {p0, p1, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I

    move-result p0

    .line 457
    rem-int/lit8 p1, p0, 0x64

    .line 458
    div-int/lit8 p0, p0, 0x64

    mul-int/lit8 p0, p0, 0x3c

    add-int/2addr p0, p1

    return p0
.end method

.method public static final prev([BIC)I
    .registers 4

    .line 588
    array-length v0, p0

    if-ne p1, v0, :cond_5

    add-int/lit8 p1, p1, -0x1

    :cond_5
    :goto_5
    if-gez p1, :cond_8

    return p1

    :cond_8
    add-int/lit8 v0, p1, -0x1

    .line 591
    aget-byte p1, p0, p1

    if-ne p1, p2, :cond_f

    return v0

    :cond_f
    move p1, v0

    goto :goto_5
.end method

.method public static final prevLF([BI)I
    .registers 3

    const/16 v0, 0xa

    .line 609
    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->prev([BIC)I

    move-result p0

    return p0
.end method

.method public static final prevLF([BIC)I
    .registers 5

    .line 627
    array-length v0, p0

    if-ne p1, v0, :cond_5

    add-int/lit8 p1, p1, -0x1

    :cond_5
    :goto_5
    if-gez p1, :cond_8

    return p1

    :cond_8
    add-int/lit8 v0, p1, -0x1

    .line 630
    aget-byte p1, p0, p1

    if-eq p1, p2, :cond_15

    const/16 v1, 0xa

    if-ne p1, v1, :cond_13

    goto :goto_15

    :cond_13
    move p1, v0

    goto :goto_5

    :cond_15
    :goto_15
    return v0
.end method

.method public static final tagMessage([BI)I
    .registers 5

    .line 1242
    array-length v0, p0

    if-nez p1, :cond_5

    add-int/lit8 p1, p1, 0x30

    :cond_5
    :goto_5
    const/16 v1, 0xa

    if-ge p1, v0, :cond_13

    .line 1245
    aget-byte v2, p0, p1

    if-ne v2, v1, :cond_e

    goto :goto_13

    .line 1246
    :cond_e
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    goto :goto_5

    :cond_13
    :goto_13
    if-ge p1, v0, :cond_1c

    .line 1247
    aget-byte p0, p0, p1

    if-ne p0, v1, :cond_1c

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_1c
    const/4 p0, -0x1

    return p0
.end method

.method public static final tagger([BI)I
    .registers 6

    .line 777
    array-length v0, p0

    if-nez p1, :cond_5

    add-int/lit8 p1, p1, 0x30

    :cond_5
    :goto_5
    const/4 v1, -0x1

    if-lt p1, v0, :cond_9

    return v1

    .line 781
    :cond_9
    aget-byte v2, p0, p1

    const/16 v3, 0xa

    if-ne v2, v3, :cond_10

    return v1

    .line 783
    :cond_10
    sget-object v1, Lorg/eclipse/jgit/lib/ObjectChecker;->tagger:[B

    invoke-static {p0, p1, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v1

    if-ltz v1, :cond_19

    return v1

    .line 786
    :cond_19
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    goto :goto_5
.end method
