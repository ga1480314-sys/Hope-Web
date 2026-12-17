###### Class org.apache.commons.codec.digest.MurmurHash3 (org.apache.commons.codec.digest.MurmurHash3)
.class public final Lorg/apache/commons/codec/digest/MurmurHash3;
.super Ljava/lang/Object;
.source "MurmurHash3.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32;,
        Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;
    }
.end annotation


# static fields
.field private static final C1:J = -0x783c846eeebdac2bL

.field private static final C1_32:I = -0x3361d2af

.field private static final C2:J = 0x4cf5ad432745937fL

.field private static final C2_32:I = 0x1b873593

.field public static final DEFAULT_SEED:I = 0x19919

.field private static final M:I = 0x5

.field private static final M_32:I = 0x5

.field private static final N1:I = 0x52dce729

.field private static final N2:I = 0x38495ab5

.field public static final NULL_HASHCODE:J = 0x27bb2ee687b0b0fdL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final N_32:I = -0x19ab949c

.field private static final R1:I = 0x1f

.field private static final R1_32:I = 0xf

.field private static final R2:I = 0x1b

.field private static final R2_32:I = 0xd

.field private static final R3:I = 0x21


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(II)I
    .registers 2

    .line 58
    invoke-static {p0, p1}, Lorg/apache/commons/codec/digest/MurmurHash3;->mix32(II)I

    move-result p0

    return p0
.end method

.method static synthetic access$100([BI)I
    .registers 2

    .line 58
    invoke-static {p0, p1}, Lorg/apache/commons/codec/digest/MurmurHash3;->getLittleEndianInt([BI)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(I)I
    .registers 1

    .line 58
    invoke-static {p0}, Lorg/apache/commons/codec/digest/MurmurHash3;->fmix32(I)I

    move-result p0

    return p0
.end method

.method private static fmix32(I)I
    .registers 2

    ushr-int/lit8 v0, p0, 0x10

    xor-int/2addr p0, v0

    const v0, -0x7a143595

    mul-int/2addr p0, v0

    ushr-int/lit8 v0, p0, 0xd

    xor-int/2addr p0, v0

    const v0, -0x3d4d51cb

    mul-int/2addr p0, v0

    ushr-int/lit8 v0, p0, 0x10

    xor-int/2addr p0, v0

    return p0
.end method

.method private static fmix64(J)J
    .registers 5

    const/16 v0, 0x21

    ushr-long v1, p0, v0

    xor-long/2addr p0, v1

    const-wide v1, -0xae502812aa7333L

    mul-long/2addr p0, v1

    ushr-long v1, p0, v0

    xor-long/2addr p0, v1

    const-wide v1, -0x3b314601e57a13adL    # -2.902039044684214E23

    mul-long/2addr p0, v1

    ushr-long v0, p0, v0

    xor-long/2addr p0, v0

    return-wide p0
.end method

.method private static getLittleEndianInt([BI)I
    .registers 4

    .line 947
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private static getLittleEndianLong([BI)J
    .registers 9

    .line 929
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x3

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x18

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x4

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x20

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x5

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x28

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x6

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x30

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x7

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x38

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method public static hash128(Ljava/lang/String;)[J
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 768
    invoke-static {p0}, Lorg/apache/commons/codec/binary/StringUtils;->getBytesUtf8(Ljava/lang/String;)[B

    move-result-object p0

    .line 769
    array-length v0, p0

    const v1, 0x19919

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lorg/apache/commons/codec/digest/MurmurHash3;->hash128([BIII)[J

    move-result-object p0

    return-object p0
.end method

.method public static hash128([B)[J
    .registers 4

    .line 718
    array-length v0, p0

    const v1, 0x19919

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lorg/apache/commons/codec/digest/MurmurHash3;->hash128([BIII)[J

    move-result-object p0

    return-object p0
.end method

.method public static hash128([BIII)[J
    .registers 6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    int-to-long v0, p3

    .line 796
    invoke-static {p0, p1, p2, v0, v1}, Lorg/apache/commons/codec/digest/MurmurHash3;->hash128x64Internal([BIIJ)[J

    move-result-object p0

    return-object p0
.end method

.method public static hash128x64([B)[J
    .registers 3

    const/4 v0, 0x0

    .line 737
    array-length v1, p0

    invoke-static {p0, v0, v1, v0}, Lorg/apache/commons/codec/digest/MurmurHash3;->hash128x64([BIII)[J

    move-result-object p0

    return-object p0
.end method

.method public static hash128x64([BIII)[J
    .registers 8

    int-to-long v0, p3

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    .line 814
    invoke-static {p0, p1, p2, v0, v1}, Lorg/apache/commons/codec/digest/MurmurHash3;->hash128x64Internal([BIIJ)[J

    move-result-object p0

    return-object p0
.end method

.method private static hash128x64Internal([BIIJ)[J
    .registers 30

    move-object/from16 v0, p0

    move/from16 v1, p2

    shr-int/lit8 v2, v1, 0x4

    move-wide/from16 v4, p3

    move-wide v6, v4

    const/4 v8, 0x0

    :goto_a
    const/16 v9, 0x21

    const/16 v10, 0x1f

    const-wide v11, 0x4cf5ad432745937fL    # 5.573325460219186E62

    const-wide v13, -0x783c846eeebdac2bL

    const/16 v15, 0x8

    if-ge v8, v2, :cond_5b

    shl-int/lit8 v16, v8, 0x4

    add-int v3, p1, v16

    .line 837
    invoke-static {v0, v3}, Lorg/apache/commons/codec/digest/MurmurHash3;->getLittleEndianLong([BI)J

    move-result-wide v17

    add-int/2addr v3, v15

    .line 838
    invoke-static {v0, v3}, Lorg/apache/commons/codec/digest/MurmurHash3;->getLittleEndianLong([BI)J

    move-result-wide v15

    mul-long v0, v17, v13

    .line 842
    invoke-static {v0, v1, v10}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v0

    mul-long/2addr v0, v11

    xor-long/2addr v0, v4

    const/16 v3, 0x1b

    .line 845
    invoke-static {v0, v1, v3}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v0

    add-long/2addr v0, v6

    const-wide/16 v3, 0x5

    mul-long/2addr v0, v3

    const-wide/32 v17, 0x52dce729

    add-long v0, v0, v17

    mul-long/2addr v11, v15

    .line 851
    invoke-static {v11, v12, v9}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v11

    mul-long/2addr v11, v13

    xor-long v5, v6, v11

    .line 854
    invoke-static {v5, v6, v10}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v5

    add-long/2addr v5, v0

    mul-long/2addr v5, v3

    const-wide/32 v3, 0x38495ab5

    add-long v6, v5, v3

    add-int/lit8 v8, v8, 0x1

    move-wide v4, v0

    move-object/from16 v0, p0

    move/from16 v1, p2

    goto :goto_a

    :cond_5b
    shl-int/lit8 v0, v2, 0x4

    add-int v0, p1, v0

    move/from16 v1, p2

    add-int v2, p1, v1

    sub-int/2addr v2, v0

    const/16 v3, 0x30

    const/16 v8, 0x28

    const/16 v16, 0x20

    const/16 v17, 0x18

    const/16 v18, 0x10

    const-wide/16 v19, 0x0

    const-wide/16 v21, 0xff

    packed-switch v2, :pswitch_data_178

    move-wide/from16 v23, v4

    goto/16 :goto_15e

    :pswitch_79
    add-int/lit8 v2, v0, 0xe

    .line 865
    aget-byte v2, p0, v2

    int-to-long v13, v2

    and-long v13, v13, v21

    shl-long/2addr v13, v3

    xor-long v13, v13, v19

    goto :goto_86

    :pswitch_84
    move-wide/from16 v13, v19

    :goto_86
    add-int/lit8 v2, v0, 0xd

    .line 867
    aget-byte v2, p0, v2

    move-wide/from16 v23, v4

    int-to-long v3, v2

    and-long v2, v3, v21

    shl-long/2addr v2, v8

    xor-long/2addr v2, v13

    goto :goto_96

    :pswitch_92
    move-wide/from16 v23, v4

    move-wide/from16 v2, v19

    :goto_96
    add-int/lit8 v4, v0, 0xc

    .line 869
    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long v4, v4, v21

    shl-long v4, v4, v16

    xor-long/2addr v2, v4

    goto :goto_a5

    :pswitch_a1
    move-wide/from16 v23, v4

    move-wide/from16 v2, v19

    :goto_a5
    add-int/lit8 v4, v0, 0xb

    .line 871
    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long v4, v4, v21

    shl-long v4, v4, v17

    xor-long/2addr v2, v4

    goto :goto_b4

    :pswitch_b0
    move-wide/from16 v23, v4

    move-wide/from16 v2, v19

    :goto_b4
    add-int/lit8 v4, v0, 0xa

    .line 873
    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long v4, v4, v21

    shl-long v4, v4, v18

    xor-long/2addr v2, v4

    goto :goto_c3

    :pswitch_bf
    move-wide/from16 v23, v4

    move-wide/from16 v2, v19

    :goto_c3
    add-int/lit8 v4, v0, 0x9

    .line 875
    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long v4, v4, v21

    shl-long/2addr v4, v15

    xor-long/2addr v2, v4

    goto :goto_d1

    :pswitch_cd
    move-wide/from16 v23, v4

    move-wide/from16 v2, v19

    :goto_d1
    add-int/lit8 v4, v0, 0x8

    .line 877
    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    int-to-long v4, v4

    xor-long/2addr v2, v4

    mul-long/2addr v2, v11

    .line 879
    invoke-static {v2, v3, v9}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v2

    const-wide v4, -0x783c846eeebdac2bL

    mul-long/2addr v2, v4

    xor-long/2addr v6, v2

    goto :goto_e8

    :pswitch_e6
    move-wide/from16 v23, v4

    :goto_e8
    add-int/lit8 v2, v0, 0x7

    .line 884
    aget-byte v2, p0, v2

    int-to-long v2, v2

    and-long v2, v2, v21

    const/16 v4, 0x38

    shl-long/2addr v2, v4

    xor-long v19, v19, v2

    goto :goto_f7

    :pswitch_f5
    move-wide/from16 v23, v4

    :goto_f7
    add-int/lit8 v2, v0, 0x6

    .line 886
    aget-byte v2, p0, v2

    int-to-long v2, v2

    and-long v2, v2, v21

    const/16 v4, 0x30

    shl-long/2addr v2, v4

    xor-long v19, v19, v2

    goto :goto_106

    :pswitch_104
    move-wide/from16 v23, v4

    :goto_106
    add-int/lit8 v2, v0, 0x5

    .line 888
    aget-byte v2, p0, v2

    int-to-long v2, v2

    and-long v2, v2, v21

    shl-long/2addr v2, v8

    xor-long v19, v19, v2

    goto :goto_113

    :pswitch_111
    move-wide/from16 v23, v4

    :goto_113
    add-int/lit8 v2, v0, 0x4

    .line 890
    aget-byte v2, p0, v2

    int-to-long v2, v2

    and-long v2, v2, v21

    shl-long v2, v2, v16

    xor-long v19, v19, v2

    goto :goto_121

    :pswitch_11f
    move-wide/from16 v23, v4

    :goto_121
    add-int/lit8 v2, v0, 0x3

    .line 892
    aget-byte v2, p0, v2

    int-to-long v2, v2

    and-long v2, v2, v21

    shl-long v2, v2, v17

    xor-long v19, v19, v2

    goto :goto_12f

    :pswitch_12d
    move-wide/from16 v23, v4

    :goto_12f
    add-int/lit8 v2, v0, 0x2

    .line 894
    aget-byte v2, p0, v2

    int-to-long v2, v2

    and-long v2, v2, v21

    shl-long v2, v2, v18

    xor-long v19, v19, v2

    goto :goto_13d

    :pswitch_13b
    move-wide/from16 v23, v4

    :goto_13d
    add-int/lit8 v2, v0, 0x1

    .line 896
    aget-byte v2, p0, v2

    int-to-long v2, v2

    and-long v2, v2, v21

    shl-long/2addr v2, v15

    xor-long v19, v19, v2

    goto :goto_14a

    :pswitch_148
    move-wide/from16 v23, v4

    .line 898
    :goto_14a
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    int-to-long v2, v0

    xor-long v2, v19, v2

    const-wide v4, -0x783c846eeebdac2bL

    mul-long/2addr v2, v4

    .line 900
    invoke-static {v2, v3, v10}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v2

    mul-long/2addr v2, v11

    xor-long v4, v23, v2

    :goto_15e
    int-to-long v0, v1

    xor-long v2, v4, v0

    xor-long/2addr v0, v6

    add-long/2addr v2, v0

    add-long/2addr v0, v2

    .line 912
    invoke-static {v2, v3}, Lorg/apache/commons/codec/digest/MurmurHash3;->fmix64(J)J

    move-result-wide v2

    .line 913
    invoke-static {v0, v1}, Lorg/apache/commons/codec/digest/MurmurHash3;->fmix64(J)J

    move-result-wide v0

    add-long/2addr v2, v0

    add-long/2addr v0, v2

    const/4 v4, 0x2

    new-array v4, v4, [J

    const/4 v5, 0x0

    aput-wide v2, v4, v5

    const/4 v2, 0x1

    aput-wide v0, v4, v2

    return-object v4

    :pswitch_data_178
    .packed-switch 0x1
        :pswitch_148
        :pswitch_13b
        :pswitch_12d
        :pswitch_11f
        :pswitch_111
        :pswitch_104
        :pswitch_f5
        :pswitch_e6
        :pswitch_cd
        :pswitch_bf
        :pswitch_b0
        :pswitch_a1
        :pswitch_92
        :pswitch_84
        :pswitch_79
    .end packed-switch
.end method

.method public static hash32(J)I
    .registers 3

    const v0, 0x19919

    .line 167
    invoke-static {p0, p1, v0}, Lorg/apache/commons/codec/digest/MurmurHash3;->hash32(JI)I

    move-result p0

    return p0
.end method

.method public static hash32(JI)I
    .registers 4

    .line 188
    invoke-static {p0, p1}, Ljava/lang/Long;->reverseBytes(J)J

    move-result-wide p0

    long-to-int v0, p0

    .line 190
    invoke-static {v0, p2}, Lorg/apache/commons/codec/digest/MurmurHash3;->mix32(II)I

    move-result p2

    const/16 v0, 0x20

    ushr-long/2addr p0, v0

    long-to-int p0, p0

    .line 191
    invoke-static {p0, p2}, Lorg/apache/commons/codec/digest/MurmurHash3;->mix32(II)I

    move-result p0

    xor-int/lit8 p0, p0, 0x8

    .line 194
    invoke-static {p0}, Lorg/apache/commons/codec/digest/MurmurHash3;->fmix32(I)I

    move-result p0

    return p0
.end method

.method public static hash32(JJ)I
    .registers 5

    const v0, 0x19919

    .line 115
    invoke-static {p0, p1, p2, p3, v0}, Lorg/apache/commons/codec/digest/MurmurHash3;->hash32(JJI)I

    move-result p0

    return p0
.end method

.method public static hash32(JJI)I
    .registers 6

    .line 138
    invoke-static {p0, p1}, Ljava/lang/Long;->reverseBytes(J)J

    move-result-wide p0

    .line 139
    invoke-static {p2, p3}, Ljava/lang/Long;->reverseBytes(J)J

    move-result-wide p2

    long-to-int v0, p0

    .line 141
    invoke-static {v0, p4}, Lorg/apache/commons/codec/digest/MurmurHash3;->mix32(II)I

    move-result p4

    const/16 v0, 0x20

    ushr-long/2addr p0, v0

    long-to-int p0, p0

    .line 142
    invoke-static {p0, p4}, Lorg/apache/commons/codec/digest/MurmurHash3;->mix32(II)I

    move-result p0

    long-to-int p1, p2

    .line 143
    invoke-static {p1, p0}, Lorg/apache/commons/codec/digest/MurmurHash3;->mix32(II)I

    move-result p0

    ushr-long p1, p2, v0

    long-to-int p1, p1

    .line 144
    invoke-static {p1, p0}, Lorg/apache/commons/codec/digest/MurmurHash3;->mix32(II)I

    move-result p0

    xor-int/lit8 p0, p0, 0x10

    .line 147
    invoke-static {p0}, Lorg/apache/commons/codec/digest/MurmurHash3;->fmix32(I)I

    move-result p0

    return p0
.end method

.method public static hash32(Ljava/lang/String;)I
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 248
    invoke-static {p0}, Lorg/apache/commons/codec/binary/StringUtils;->getBytesUtf8(Ljava/lang/String;)[B

    move-result-object p0

    .line 249
    array-length v0, p0

    const v1, 0x19919

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lorg/apache/commons/codec/digest/MurmurHash3;->hash32([BIII)I

    move-result p0

    return p0
.end method

.method public static hash32([B)I
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 218
    array-length v0, p0

    const v1, 0x19919

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lorg/apache/commons/codec/digest/MurmurHash3;->hash32([BIII)I

    move-result p0

    return p0
.end method

.method public static hash32([BI)I
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const v0, 0x19919

    .line 274
    invoke-static {p0, p1, v0}, Lorg/apache/commons/codec/digest/MurmurHash3;->hash32([BII)I

    move-result p0

    return p0
.end method

.method public static hash32([BII)I
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 299
    invoke-static {p0, v0, p1, p2}, Lorg/apache/commons/codec/digest/MurmurHash3;->hash32([BIII)I

    move-result p0

    return p0
.end method

.method public static hash32([BIII)I
    .registers 8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    shr-int/lit8 v0, p2, 0x2

    const/4 v1, 0x0

    move v2, v1

    :goto_4
    if-ge v2, v0, :cond_14

    shl-int/lit8 v3, v2, 0x2

    add-int/2addr v3, p1

    .line 327
    invoke-static {p0, v3}, Lorg/apache/commons/codec/digest/MurmurHash3;->getLittleEndianInt([BI)I

    move-result v3

    .line 328
    invoke-static {v3, p3}, Lorg/apache/commons/codec/digest/MurmurHash3;->mix32(II)I

    move-result p3

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_14
    const/4 v2, 0x2

    shl-int/2addr v0, v2

    add-int/2addr v0, p1

    add-int/2addr p1, p2

    sub-int/2addr p1, v0

    const/4 v3, 0x1

    if-eq p1, v3, :cond_30

    if-eq p1, v2, :cond_29

    const/4 v2, 0x3

    if-eq p1, v2, :cond_22

    goto :goto_42

    :cond_22
    add-int/lit8 p1, v0, 0x2

    .line 339
    aget-byte p1, p0, p1

    shl-int/lit8 p1, p1, 0x10

    xor-int/2addr v1, p1

    :cond_29
    add-int/lit8 p1, v0, 0x1

    .line 341
    aget-byte p1, p0, p1

    shl-int/lit8 p1, p1, 0x8

    xor-int/2addr v1, p1

    .line 343
    :cond_30
    aget-byte p0, p0, v0

    xor-int/2addr p0, v1

    const p1, -0x3361d2af    # -8.293031E7f

    mul-int/2addr p0, p1

    const/16 p1, 0xf

    .line 347
    invoke-static {p0, p1}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result p0

    const p1, 0x1b873593

    mul-int/2addr p0, p1

    xor-int/2addr p3, p0

    :goto_42
    xor-int p0, p3, p2

    .line 353
    invoke-static {p0}, Lorg/apache/commons/codec/digest/MurmurHash3;->fmix32(I)I

    move-result p0

    return p0
.end method

.method public static hash32x86([B)I
    .registers 3

    const/4 v0, 0x0

    .line 372
    array-length v1, p0

    invoke-static {p0, v0, v1, v0}, Lorg/apache/commons/codec/digest/MurmurHash3;->hash32x86([BIII)I

    move-result p0

    return p0
.end method

.method public static hash32x86([BIII)I
    .registers 8

    shr-int/lit8 v0, p2, 0x2

    const/4 v1, 0x0

    move v2, v1

    :goto_4
    if-ge v2, v0, :cond_14

    shl-int/lit8 v3, v2, 0x2

    add-int/2addr v3, p1

    .line 395
    invoke-static {p0, v3}, Lorg/apache/commons/codec/digest/MurmurHash3;->getLittleEndianInt([BI)I

    move-result v3

    .line 396
    invoke-static {v3, p3}, Lorg/apache/commons/codec/digest/MurmurHash3;->mix32(II)I

    move-result p3

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_14
    const/4 v2, 0x2

    shl-int/2addr v0, v2

    add-int/2addr v0, p1

    add-int/2addr p1, p2

    sub-int/2addr p1, v0

    const/4 v3, 0x1

    if-eq p1, v3, :cond_34

    if-eq p1, v2, :cond_2b

    const/4 v2, 0x3

    if-eq p1, v2, :cond_22

    goto :goto_48

    :cond_22
    add-int/lit8 p1, v0, 0x2

    .line 404
    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x10

    xor-int/2addr v1, p1

    :cond_2b
    add-int/lit8 p1, v0, 0x1

    .line 406
    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x8

    xor-int/2addr v1, p1

    .line 408
    :cond_34
    aget-byte p0, p0, v0

    and-int/lit16 p0, p0, 0xff

    xor-int/2addr p0, v1

    const p1, -0x3361d2af    # -8.293031E7f

    mul-int/2addr p0, p1

    const/16 p1, 0xf

    .line 412
    invoke-static {p0, p1}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result p0

    const p1, 0x1b873593

    mul-int/2addr p0, p1

    xor-int/2addr p3, p0

    :goto_48
    xor-int p0, p3, p2

    .line 418
    invoke-static {p0}, Lorg/apache/commons/codec/digest/MurmurHash3;->fmix32(I)I

    move-result p0

    return p0
.end method

.method public static hash64(I)J
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 497
    invoke-static {p0}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result p0

    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    const-wide v2, -0x783c846eeebdac2bL

    mul-long/2addr v0, v2

    const/16 p0, 0x1f

    .line 500
    invoke-static {v0, v1, p0}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v0

    const-wide v2, 0x4cf5ad432745937fL    # 5.573325460219186E62

    mul-long/2addr v0, v2

    const-wide/32 v2, 0x19919

    xor-long/2addr v0, v2

    const-wide/16 v2, 0x4

    xor-long/2addr v0, v2

    .line 505
    invoke-static {v0, v1}, Lorg/apache/commons/codec/digest/MurmurHash3;->fmix64(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static hash64(J)J
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 453
    invoke-static {p0, p1}, Ljava/lang/Long;->reverseBytes(J)J

    move-result-wide p0

    const-wide v0, -0x783c846eeebdac2bL

    mul-long/2addr p0, v0

    const/16 v0, 0x1f

    .line 456
    invoke-static {p0, p1, v0}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide p0

    const-wide v0, 0x4cf5ad432745937fL    # 5.573325460219186E62

    mul-long/2addr p0, v0

    const-wide/32 v0, 0x19919

    xor-long/2addr p0, v0

    const/16 v0, 0x1b

    .line 459
    invoke-static {p0, p1, v0}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide p0

    const-wide/16 v0, 0x5

    mul-long/2addr p0, v0

    const-wide/32 v0, 0x52dce729

    add-long/2addr p0, v0

    const-wide/16 v0, 0x8

    xor-long/2addr p0, v0

    .line 462
    invoke-static {p0, p1}, Lorg/apache/commons/codec/digest/MurmurHash3;->fmix64(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static hash64(S)J
    .registers 8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    int-to-long v0, p0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    const/16 v4, 0x8

    shl-long/2addr v0, v4

    const-wide/16 v5, 0x0

    xor-long/2addr v0, v5

    const v5, 0xff00

    and-int/2addr p0, v5

    shr-int/2addr p0, v4

    int-to-long v4, p0

    and-long/2addr v2, v4

    xor-long/2addr v0, v2

    const-wide v2, -0x783c846eeebdac2bL

    mul-long/2addr v0, v2

    const/16 p0, 0x1f

    .line 545
    invoke-static {v0, v1, p0}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v0

    const-wide v2, 0x4cf5ad432745937fL    # 5.573325460219186E62

    mul-long/2addr v0, v2

    const-wide/32 v2, 0x19919

    xor-long/2addr v0, v2

    const-wide/16 v2, 0x2

    xor-long/2addr v0, v2

    .line 551
    invoke-static {v0, v1}, Lorg/apache/commons/codec/digest/MurmurHash3;->fmix64(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static hash64([B)J
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 584
    array-length v0, p0

    const v1, 0x19919

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lorg/apache/commons/codec/digest/MurmurHash3;->hash64([BIII)J

    move-result-wide v0

    return-wide v0
.end method

.method public static hash64([BII)J
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const v0, 0x19919

    .line 617
    invoke-static {p0, p1, p2, v0}, Lorg/apache/commons/codec/digest/MurmurHash3;->hash64([BIII)J

    move-result-wide p0

    return-wide p0
.end method

.method public static hash64([BIII)J
    .registers 19
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    move-object v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    int-to-long v2, v2

    shr-int/lit8 v4, v1, 0x3

    const/4 v5, 0x0

    :goto_9
    const-wide v6, 0x4cf5ad432745937fL    # 5.573325460219186E62

    const/16 v8, 0x1f

    const-wide v9, -0x783c846eeebdac2bL

    if-ge v5, v4, :cond_36

    shl-int/lit8 v11, v5, 0x3

    add-int v11, p1, v11

    .line 659
    invoke-static {p0, v11}, Lorg/apache/commons/codec/digest/MurmurHash3;->getLittleEndianLong([BI)J

    move-result-wide v11

    mul-long/2addr v11, v9

    .line 663
    invoke-static {v11, v12, v8}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v8

    mul-long/2addr v8, v6

    xor-long/2addr v2, v8

    const/16 v6, 0x1b

    .line 666
    invoke-static {v2, v3, v6}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v2

    const-wide/16 v6, 0x5

    mul-long/2addr v2, v6

    const-wide/32 v6, 0x52dce729

    add-long/2addr v2, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    :cond_36
    shl-int/lit8 v4, v4, 0x3

    add-int v4, p1, v4

    add-int v5, p1, v1

    sub-int/2addr v5, v4

    const-wide/16 v11, 0xff

    const-wide/16 v13, 0x0

    packed-switch v5, :pswitch_data_9a

    goto :goto_93

    :pswitch_45
    add-int/lit8 v5, v4, 0x6

    .line 674
    aget-byte v5, v0, v5

    int-to-long v6, v5

    and-long v5, v6, v11

    const/16 v7, 0x30

    shl-long/2addr v5, v7

    xor-long/2addr v13, v5

    :pswitch_50
    add-int/lit8 v5, v4, 0x5

    .line 676
    aget-byte v5, v0, v5

    int-to-long v5, v5

    and-long/2addr v5, v11

    const/16 v7, 0x28

    shl-long/2addr v5, v7

    xor-long/2addr v13, v5

    :pswitch_5a
    add-int/lit8 v5, v4, 0x4

    .line 678
    aget-byte v5, v0, v5

    int-to-long v5, v5

    and-long/2addr v5, v11

    const/16 v7, 0x20

    shl-long/2addr v5, v7

    xor-long/2addr v13, v5

    :pswitch_64
    add-int/lit8 v5, v4, 0x3

    .line 680
    aget-byte v5, v0, v5

    int-to-long v5, v5

    and-long/2addr v5, v11

    const/16 v7, 0x18

    shl-long/2addr v5, v7

    xor-long/2addr v13, v5

    :pswitch_6e
    add-int/lit8 v5, v4, 0x2

    .line 682
    aget-byte v5, v0, v5

    int-to-long v5, v5

    and-long/2addr v5, v11

    const/16 v7, 0x10

    shl-long/2addr v5, v7

    xor-long/2addr v13, v5

    :pswitch_78
    add-int/lit8 v5, v4, 0x1

    .line 684
    aget-byte v5, v0, v5

    int-to-long v5, v5

    and-long/2addr v5, v11

    const/16 v7, 0x8

    shl-long/2addr v5, v7

    xor-long/2addr v13, v5

    .line 686
    :pswitch_82
    aget-byte v0, v0, v4

    int-to-long v4, v0

    and-long/2addr v4, v11

    xor-long/2addr v4, v13

    mul-long/2addr v4, v9

    .line 688
    invoke-static {v4, v5, v8}, Ljava/lang/Long;->rotateLeft(JI)J

    move-result-wide v4

    const-wide v6, 0x4cf5ad432745937fL    # 5.573325460219186E62

    mul-long/2addr v4, v6

    xor-long/2addr v2, v4

    :goto_93
    int-to-long v0, v1

    xor-long/2addr v0, v2

    .line 695
    invoke-static {v0, v1}, Lorg/apache/commons/codec/digest/MurmurHash3;->fmix64(J)J

    move-result-wide v0

    return-wide v0

    :pswitch_data_9a
    .packed-switch 0x1
        :pswitch_82
        :pswitch_78
        :pswitch_6e
        :pswitch_64
        :pswitch_5a
        :pswitch_50
        :pswitch_45
    .end packed-switch
.end method

.method private static mix32(II)I
    .registers 3

    const v0, -0x3361d2af    # -8.293031E7f

    mul-int/2addr p0, v0

    const/16 v0, 0xf

    .line 962
    invoke-static {p0, v0}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result p0

    const v0, 0x1b873593

    mul-int/2addr p0, v0

    xor-int/2addr p0, p1

    const/16 p1, 0xd

    .line 965
    invoke-static {p0, p1}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result p0

    mul-int/lit8 p0, p0, 0x5

    const p1, -0x19ab949c

    add-int/2addr p0, p1

    return p0
.end method

###### Class org.apache.commons.codec.digest.MurmurHash3.IncrementalHash32 (org.apache.commons.codec.digest.MurmurHash3$IncrementalHash32)
.class public Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32;
.super Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;
.source "MurmurHash3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/codec/digest/MurmurHash3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IncrementalHash32"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1190
    invoke-direct {p0}, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;-><init>()V

    return-void
.end method


# virtual methods
.method finalise(II[BI)I
    .registers 9
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p2, v0, :cond_18

    const/4 v2, 0x2

    if-eq p2, v2, :cond_11

    const/4 v3, 0x3

    if-eq p2, v3, :cond_b

    goto :goto_2b

    .line 1211
    :cond_b
    aget-byte p2, p3, v2

    shl-int/lit8 p2, p2, 0x10

    xor-int/2addr p2, v1

    goto :goto_12

    :cond_11
    move p2, v1

    .line 1213
    :goto_12
    aget-byte v0, p3, v0

    shl-int/lit8 v0, v0, 0x8

    xor-int/2addr p2, v0

    goto :goto_19

    :cond_18
    move p2, v1

    .line 1215
    :goto_19
    aget-byte p3, p3, v1

    xor-int/2addr p2, p3

    const p3, -0x3361d2af    # -8.293031E7f

    mul-int/2addr p2, p3

    const/16 p3, 0xf

    .line 1219
    invoke-static {p2, p3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result p2

    const p3, 0x1b873593

    mul-int/2addr p2, p3

    xor-int/2addr p1, p2

    :goto_2b
    xor-int/2addr p1, p4

    .line 1226
    invoke-static {p1}, Lorg/apache/commons/codec/digest/MurmurHash3;->access$200(I)I

    move-result p1

    return p1
.end method

###### Class org.apache.commons.codec.digest.MurmurHash3.IncrementalHash32x86 (org.apache.commons.codec.digest.MurmurHash3$IncrementalHash32x86)
.class public Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;
.super Ljava/lang/Object;
.source "MurmurHash3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/codec/digest/MurmurHash3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IncrementalHash32x86"
.end annotation


# static fields
.field private static final BLOCK_SIZE:I = 0x4


# instance fields
.field private hash:I

.field private totalLen:I

.field private final unprocessed:[B

.field private unprocessedLength:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1007
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    new-array v0, v0, [B

    .line 1013
    iput-object v0, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->unprocessed:[B

    return-void
.end method

.method private static orBytes(BBBB)I
    .registers 4

    and-int/lit16 p0, p0, 0xff

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    and-int/lit16 p1, p2, 0xff

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p0, p1

    and-int/lit16 p1, p3, 0xff

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method public final add([BII)V
    .registers 10

    if-gtz p3, :cond_3

    return-void

    .line 1050
    :cond_3
    iget v0, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->totalLen:I

    add-int/2addr v0, p3

    iput v0, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->totalLen:I

    .line 1064
    iget v0, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->unprocessedLength:I

    add-int v1, v0, p3

    add-int/lit8 v1, v1, -0x4

    if-gez v1, :cond_1b

    .line 1066
    iget-object v1, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->unprocessed:[B

    invoke-static {p1, p2, v1, v0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1067
    iget p1, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->unprocessedLength:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->unprocessedLength:I

    return-void

    :cond_1b
    const/4 v1, 0x0

    const/4 v2, 0x2

    if-lez v0, :cond_7e

    const/4 v3, 0x1

    if-eq v0, v3, :cond_5e

    if-eq v0, v2, :cond_4d

    const/4 v4, 0x3

    if-ne v0, v4, :cond_36

    .line 1084
    iget-object v0, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->unprocessed:[B

    aget-byte v4, v0, v1

    aget-byte v3, v0, v3

    aget-byte v0, v0, v2

    aget-byte v5, p1, p2

    invoke-static {v4, v3, v0, v5}, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->orBytes(BBBB)I

    move-result v0

    goto :goto_70

    .line 1087
    :cond_36
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Unprocessed length should be 1, 2, or 3: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->unprocessedLength:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1081
    :cond_4d
    iget-object v0, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->unprocessed:[B

    aget-byte v4, v0, v1

    aget-byte v0, v0, v3

    aget-byte v3, p1, p2

    add-int/lit8 v5, p2, 0x1

    aget-byte v5, p1, v5

    invoke-static {v4, v0, v3, v5}, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->orBytes(BBBB)I

    move-result v0

    goto :goto_70

    .line 1078
    :cond_5e
    iget-object v0, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->unprocessed:[B

    aget-byte v0, v0, v1

    aget-byte v3, p1, p2

    add-int/lit8 v4, p2, 0x1

    aget-byte v4, p1, v4

    add-int/lit8 v5, p2, 0x2

    aget-byte v5, p1, v5

    invoke-static {v0, v3, v4, v5}, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->orBytes(BBBB)I

    move-result v0

    .line 1089
    :goto_70
    iget v3, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->hash:I

    invoke-static {v0, v3}, Lorg/apache/commons/codec/digest/MurmurHash3;->access$000(II)I

    move-result v0

    iput v0, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->hash:I

    .line 1091
    iget v0, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->unprocessedLength:I

    rsub-int/lit8 v0, v0, 0x4

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    :cond_7e
    shr-int/lit8 v0, p3, 0x2

    move v3, v1

    :goto_81
    if-ge v3, v0, :cond_95

    shl-int/lit8 v4, v3, 0x2

    add-int/2addr v4, p2

    .line 1104
    invoke-static {p1, v4}, Lorg/apache/commons/codec/digest/MurmurHash3;->access$100([BI)I

    move-result v4

    .line 1105
    iget v5, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->hash:I

    invoke-static {v4, v5}, Lorg/apache/commons/codec/digest/MurmurHash3;->access$000(II)I

    move-result v4

    iput v4, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->hash:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_81

    :cond_95
    shl-int/2addr v0, v2

    sub-int/2addr p3, v0

    .line 1110
    iput p3, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->unprocessedLength:I

    if-eqz p3, :cond_a1

    add-int/2addr p2, v0

    .line 1112
    iget-object v0, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->unprocessed:[B

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_a1
    return-void
.end method

.method public final end()I
    .registers 5

    .line 1124
    iget v0, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->hash:I

    iget v1, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->unprocessedLength:I

    iget-object v2, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->unprocessed:[B

    iget v3, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->totalLen:I

    invoke-virtual {p0, v0, v1, v2, v3}, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->finalise(II[BI)I

    move-result v0

    return v0
.end method

.method finalise(II[BI)I
    .registers 9

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p2, v0, :cond_1c

    const/4 v2, 0x2

    if-eq p2, v2, :cond_13

    const/4 v3, 0x3

    if-eq p2, v3, :cond_b

    goto :goto_31

    .line 1142
    :cond_b
    aget-byte p2, p3, v2

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x10

    xor-int/2addr p2, v1

    goto :goto_14

    :cond_13
    move p2, v1

    .line 1144
    :goto_14
    aget-byte v0, p3, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    xor-int/2addr p2, v0

    goto :goto_1d

    :cond_1c
    move p2, v1

    .line 1146
    :goto_1d
    aget-byte p3, p3, v1

    and-int/lit16 p3, p3, 0xff

    xor-int/2addr p2, p3

    const p3, -0x3361d2af    # -8.293031E7f

    mul-int/2addr p2, p3

    const/16 p3, 0xf

    .line 1150
    invoke-static {p2, p3}, Ljava/lang/Integer;->rotateLeft(II)I

    move-result p2

    const p3, 0x1b873593

    mul-int/2addr p2, p3

    xor-int/2addr p1, p2

    :goto_31
    xor-int/2addr p1, p4

    .line 1157
    invoke-static {p1}, Lorg/apache/commons/codec/digest/MurmurHash3;->access$200(I)I

    move-result p1

    return p1
.end method

.method public final start(I)V
    .registers 3

    const/4 v0, 0x0

    .line 1034
    iput v0, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->totalLen:I

    iput v0, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->unprocessedLength:I

    .line 1035
    iput p1, p0, Lorg/apache/commons/codec/digest/MurmurHash3$IncrementalHash32x86;->hash:I

    return-void
.end method
