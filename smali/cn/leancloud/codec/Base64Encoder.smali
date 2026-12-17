###### Class cn.leancloud.codec.Base64Encoder (cn.leancloud.codec.Base64Encoder)
.class public Lcn/leancloud/codec/Base64Encoder;
.super Ljava/io/FilterOutputStream;
.source "Base64Encoder.java"


# static fields
.field private static final chars:[C


# instance fields
.field private carryOver:I

.field private charCount:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x40

    new-array v0, v0, [C

    .line 32
    fill-array-data v0, :array_a

    sput-object v0, Lcn/leancloud/codec/Base64Encoder;->chars:[C

    return-void

    :array_a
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

.method public constructor <init>(Ljava/io/OutputStream;)V
    .registers 2

    .line 46
    invoke-direct {p0, p1}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    return-void
.end method

.method public static encode(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "UTF-8"

    .line 143
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0
    :try_end_7
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_7} :catch_8

    goto :goto_9

    :catch_8
    move-object p0, v0

    :goto_9
    if-nez p0, :cond_c

    return-object v0

    .line 150
    :cond_c
    invoke-static {p0}, Lcn/leancloud/codec/Base64Encoder;->encode([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static encode([B)Ljava/lang/String;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 163
    :cond_4
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    array-length v2, p0

    int-to-double v2, v2

    const-wide v4, 0x3ff5eb851eb851ecL    # 1.37

    mul-double/2addr v2, v4

    double-to-int v2, v2

    invoke-direct {v1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 164
    new-instance v2, Lcn/leancloud/codec/Base64Encoder;

    invoke-direct {v2, v1}, Lcn/leancloud/codec/Base64Encoder;-><init>(Ljava/io/OutputStream;)V

    .line 167
    :try_start_17
    invoke-virtual {v2, p0}, Lcn/leancloud/codec/Base64Encoder;->write([B)V

    .line 168
    invoke-virtual {v2}, Lcn/leancloud/codec/Base64Encoder;->close()V

    const-string p0, "UTF-8"

    .line 170
    invoke-virtual {v1, p0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_23} :catch_24

    return-object p0

    :catch_24
    return-object v0
.end method


# virtual methods
.method public close()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 119
    iget v0, p0, Lcn/leancloud/codec/Base64Encoder;->charCount:I

    rem-int/lit8 v1, v0, 0x3

    const/4 v2, 0x1

    const/16 v3, 0x3d

    if-ne v1, v2, :cond_23

    .line 120
    iget v0, p0, Lcn/leancloud/codec/Base64Encoder;->carryOver:I

    shl-int/lit8 v0, v0, 0x4

    and-int/lit8 v0, v0, 0x3f

    .line 121
    iget-object v1, p0, Lcn/leancloud/codec/Base64Encoder;->out:Ljava/io/OutputStream;

    sget-object v2, Lcn/leancloud/codec/Base64Encoder;->chars:[C

    aget-char v0, v2, v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 122
    iget-object v0, p0, Lcn/leancloud/codec/Base64Encoder;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, v3}, Ljava/io/OutputStream;->write(I)V

    .line 123
    iget-object v0, p0, Lcn/leancloud/codec/Base64Encoder;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, v3}, Ljava/io/OutputStream;->write(I)V

    goto :goto_3b

    .line 124
    :cond_23
    rem-int/lit8 v0, v0, 0x3

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3b

    .line 125
    iget v0, p0, Lcn/leancloud/codec/Base64Encoder;->carryOver:I

    shl-int/2addr v0, v1

    and-int/lit8 v0, v0, 0x3f

    .line 126
    iget-object v1, p0, Lcn/leancloud/codec/Base64Encoder;->out:Ljava/io/OutputStream;

    sget-object v2, Lcn/leancloud/codec/Base64Encoder;->chars:[C

    aget-char v0, v2, v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 127
    iget-object v0, p0, Lcn/leancloud/codec/Base64Encoder;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, v3}, Ljava/io/OutputStream;->write(I)V

    .line 129
    :cond_3b
    :goto_3b
    invoke-super {p0}, Ljava/io/FilterOutputStream;->close()V

    return-void
.end method

.method public write(I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-gez p1, :cond_4

    add-int/lit16 p1, p1, 0x100

    .line 67
    :cond_4
    iget v0, p0, Lcn/leancloud/codec/Base64Encoder;->charCount:I

    rem-int/lit8 v1, v0, 0x3

    const/4 v2, 0x1

    if-nez v1, :cond_1b

    shr-int/lit8 v0, p1, 0x2

    and-int/lit8 p1, p1, 0x3

    .line 69
    iput p1, p0, Lcn/leancloud/codec/Base64Encoder;->carryOver:I

    .line 70
    iget-object p1, p0, Lcn/leancloud/codec/Base64Encoder;->out:Ljava/io/OutputStream;

    sget-object v1, Lcn/leancloud/codec/Base64Encoder;->chars:[C

    aget-char v0, v1, v0

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    goto :goto_58

    .line 74
    :cond_1b
    rem-int/lit8 v1, v0, 0x3

    if-ne v1, v2, :cond_36

    .line 75
    iget v0, p0, Lcn/leancloud/codec/Base64Encoder;->carryOver:I

    shl-int/lit8 v0, v0, 0x4

    shr-int/lit8 v1, p1, 0x4

    add-int/2addr v0, v1

    and-int/lit8 v0, v0, 0x3f

    and-int/lit8 p1, p1, 0xf

    .line 76
    iput p1, p0, Lcn/leancloud/codec/Base64Encoder;->carryOver:I

    .line 77
    iget-object p1, p0, Lcn/leancloud/codec/Base64Encoder;->out:Ljava/io/OutputStream;

    sget-object v1, Lcn/leancloud/codec/Base64Encoder;->chars:[C

    aget-char v0, v1, v0

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    goto :goto_58

    .line 81
    :cond_36
    rem-int/lit8 v0, v0, 0x3

    const/4 v1, 0x2

    if-ne v0, v1, :cond_58

    .line 82
    iget v0, p0, Lcn/leancloud/codec/Base64Encoder;->carryOver:I

    shl-int/2addr v0, v1

    shr-int/lit8 v1, p1, 0x6

    add-int/2addr v0, v1

    and-int/lit8 v0, v0, 0x3f

    .line 83
    iget-object v1, p0, Lcn/leancloud/codec/Base64Encoder;->out:Ljava/io/OutputStream;

    sget-object v3, Lcn/leancloud/codec/Base64Encoder;->chars:[C

    aget-char v0, v3, v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write(I)V

    and-int/lit8 p1, p1, 0x3f

    .line 85
    iget-object v0, p0, Lcn/leancloud/codec/Base64Encoder;->out:Ljava/io/OutputStream;

    aget-char p1, v3, p1

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    const/4 p1, 0x0

    .line 86
    iput p1, p0, Lcn/leancloud/codec/Base64Encoder;->carryOver:I

    .line 88
    :cond_58
    :goto_58
    iget p1, p0, Lcn/leancloud/codec/Base64Encoder;->charCount:I

    add-int/2addr p1, v2

    iput p1, p0, Lcn/leancloud/codec/Base64Encoder;->charCount:I

    .line 91
    rem-int/lit8 p1, p1, 0x39

    if-nez p1, :cond_68

    .line 92
    iget-object p1, p0, Lcn/leancloud/codec/Base64Encoder;->out:Ljava/io/OutputStream;

    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    :cond_68
    return-void
.end method

.method public write([BII)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p3, :cond_d

    add-int v1, p2, v0

    .line 107
    aget-byte v1, p1, v1

    invoke-virtual {p0, v1}, Lcn/leancloud/codec/Base64Encoder;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_d
    return-void
.end method
