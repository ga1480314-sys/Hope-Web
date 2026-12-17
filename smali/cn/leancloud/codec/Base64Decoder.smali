###### Class cn.leancloud.codec.Base64Decoder (cn.leancloud.codec.Base64Decoder)
.class public Lcn/leancloud/codec/Base64Decoder;
.super Ljava/io/FilterInputStream;
.source "Base64Decoder.java"


# static fields
.field private static final chars:[C

.field private static final ints:[I


# instance fields
.field private carryOver:I

.field private charCount:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/16 v0, 0x40

    new-array v1, v0, [C

    .line 31
    fill-array-data v1, :array_1e

    sput-object v1, Lcn/leancloud/codec/Base64Decoder;->chars:[C

    const/16 v1, 0x80

    new-array v1, v1, [I

    .line 37
    sput-object v1, Lcn/leancloud/codec/Base64Decoder;->ints:[I

    const/4 v1, 0x0

    :goto_10
    if-ge v1, v0, :cond_1d

    .line 40
    sget-object v2, Lcn/leancloud/codec/Base64Decoder;->ints:[I

    sget-object v3, Lcn/leancloud/codec/Base64Decoder;->chars:[C

    aget-char v3, v3, v1

    aput v1, v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    :cond_1d
    return-void

    :array_1e
    .array-data 2
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
        0x47s
        0x48s
        0x49s
        0x4as
        0x4bs
        0x4cs
        0x4ds
        0x4es
        0x4fs
        0x50s
        0x51s
        0x52s
        0x53s
        0x54s
        0x55s
        0x56s
        0x57s
        0x58s
        0x59s
        0x5as
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
        0x67s
        0x68s
        0x69s
        0x6as
        0x6bs
        0x6cs
        0x6ds
        0x6es
        0x6fs
        0x70s
        0x71s
        0x72s
        0x73s
        0x74s
        0x75s
        0x76s
        0x77s
        0x78s
        0x79s
        0x7as
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x2bs
        0x2fs
    .end array-data
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .registers 2

    .line 53
    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    return-void
.end method

.method public static decode(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 151
    new-instance v0, Ljava/lang/String;

    invoke-static {p0}, Lcn/leancloud/codec/Base64Decoder;->decodeToBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([B)V

    return-object v0
.end method

.method public static decodeToBytes(Ljava/lang/String;)[B
    .registers 8

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "UTF-8"

    .line 162
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    .line 163
    new-instance v1, Lcn/leancloud/codec/Base64Decoder;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v1, v2}, Lcn/leancloud/codec/Base64Decoder;-><init>(Ljava/io/InputStream;)V

    .line 165
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    array-length p0, p0

    int-to-double v3, p0

    const-wide v5, 0x3fe570a3d70a3d71L    # 0.67

    mul-double/2addr v3, v5

    double-to-int p0, v3

    invoke-direct {v2, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V
    :try_end_1f
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1f} :catch_37

    const/16 p0, 0x1000

    :try_start_21
    new-array p0, p0, [B

    .line 170
    :goto_23
    invoke-virtual {v1, p0}, Lcn/leancloud/codec/Base64Decoder;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_2f

    const/4 v4, 0x0

    .line 171
    invoke-virtual {v2, p0, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_23

    .line 173
    :cond_2f
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 175
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_36} :catch_37
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_21 .. :try_end_36} :catch_37

    return-object p0

    :catch_37
    return-object v0
.end method

.method public static main([Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 185
    array-length v0, p0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_c

    .line 186
    sget-object p0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v0, "Usage: java Base64Decoder fileToDecode"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v0, 0x0

    .line 192
    :try_start_d
    new-instance v1, Lcn/leancloud/codec/Base64Decoder;

    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    const/4 v4, 0x0

    aget-object p0, p0, v4

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Lcn/leancloud/codec/Base64Decoder;-><init>(Ljava/io/InputStream;)V
    :try_end_1f
    .catchall {:try_start_d .. :try_end_1f} :catchall_37

    const/16 p0, 0x1000

    :try_start_21
    new-array p0, p0, [B

    .line 195
    :goto_23
    invoke-virtual {v1, p0}, Lcn/leancloud/codec/Base64Decoder;->read([B)I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_30

    .line 196
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v2, p0, v4, v0}, Ljava/io/PrintStream;->write([BII)V
    :try_end_2f
    .catchall {:try_start_21 .. :try_end_2f} :catchall_34

    goto :goto_23

    .line 199
    :cond_30
    invoke-virtual {v1}, Lcn/leancloud/codec/Base64Decoder;->close()V

    return-void

    :catchall_34
    move-exception p0

    move-object v0, v1

    goto :goto_38

    :catchall_37
    move-exception p0

    :goto_38
    if-eqz v0, :cond_3d

    invoke-virtual {v0}, Lcn/leancloud/codec/Base64Decoder;->close()V

    .line 200
    :cond_3d
    throw p0
.end method


# virtual methods
.method public read()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    :cond_0
    iget-object v0, p0, Lcn/leancloud/codec/Base64Decoder;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_a

    return v1

    :cond_a
    int-to-char v2, v0

    .line 70
    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-nez v2, :cond_0

    .line 71
    iget v2, p0, Lcn/leancloud/codec/Base64Decoder;->charCount:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, p0, Lcn/leancloud/codec/Base64Decoder;->charCount:I

    const/16 v4, 0x3d

    if-ne v0, v4, :cond_1c

    return v1

    .line 79
    :cond_1c
    sget-object v4, Lcn/leancloud/codec/Base64Decoder;->ints:[I

    aget v0, v4, v0

    sub-int/2addr v2, v3

    .line 82
    rem-int/lit8 v2, v2, 0x4

    if-nez v2, :cond_2e

    and-int/lit8 v0, v0, 0x3f

    .line 86
    iput v0, p0, Lcn/leancloud/codec/Base64Decoder;->carryOver:I

    .line 87
    invoke-virtual {p0}, Lcn/leancloud/codec/Base64Decoder;->read()I

    move-result v0

    return v0

    :cond_2e
    const/4 v4, 0x2

    if-ne v2, v3, :cond_3e

    .line 92
    iget v1, p0, Lcn/leancloud/codec/Base64Decoder;->carryOver:I

    shl-int/2addr v1, v4

    shr-int/lit8 v2, v0, 0x4

    add-int/2addr v1, v2

    and-int/lit16 v1, v1, 0xff

    and-int/lit8 v0, v0, 0xf

    .line 93
    iput v0, p0, Lcn/leancloud/codec/Base64Decoder;->carryOver:I

    return v1

    :cond_3e
    const/4 v3, 0x3

    if-ne v2, v4, :cond_4e

    .line 99
    iget v1, p0, Lcn/leancloud/codec/Base64Decoder;->carryOver:I

    shl-int/lit8 v1, v1, 0x4

    shr-int/lit8 v2, v0, 0x2

    add-int/2addr v1, v2

    and-int/lit16 v1, v1, 0xff

    and-int/2addr v0, v3

    .line 100
    iput v0, p0, Lcn/leancloud/codec/Base64Decoder;->carryOver:I

    return v1

    :cond_4e
    if-ne v2, v3, :cond_58

    .line 105
    iget v1, p0, Lcn/leancloud/codec/Base64Decoder;->carryOver:I

    shl-int/lit8 v1, v1, 0x6

    add-int/2addr v1, v0

    and-int/lit16 v0, v1, 0xff

    return v0

    :cond_58
    return v1
.end method

.method public read([BII)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    array-length v0, p1

    add-int v1, p3, p2

    add-int/lit8 v1, v1, -0x1

    if-lt v0, v1, :cond_20

    const/4 v0, 0x0

    :goto_8
    if-ge v0, p3, :cond_1f

    .line 131
    invoke-virtual {p0}, Lcn/leancloud/codec/Base64Decoder;->read()I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_14

    if-nez v0, :cond_14

    return v2

    :cond_14
    if-ne v1, v2, :cond_17

    goto :goto_1f

    :cond_17
    add-int v2, p2, v0

    int-to-byte v1, v1

    .line 137
    aput-byte v1, p1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_1f
    :goto_1f
    return v0

    .line 123
    :cond_20
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The input buffer is too small: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, " bytes requested starting at offset "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " while the buffer  is only "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    array-length p1, p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " bytes long."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
