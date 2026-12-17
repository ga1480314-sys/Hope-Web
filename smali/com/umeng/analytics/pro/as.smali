###### Class com.umeng.analytics.pro.as (com.umeng.analytics.pro.as)
.class public Lcom/umeng/analytics/pro/as;
.super Ljava/lang/Object;
.source "ZipUtils.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a([BLjava/io/OutputStream;)V
    .registers 5

    const-string v0, "gzip error: "

    const/4 v1, 0x0

    .line 32
    :try_start_3
    new-instance v2, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {v2, p1}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_12

    .line 33
    :try_start_8
    invoke-virtual {v2, p0}, Ljava/util/zip/GZIPOutputStream;->write([B)V
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_f

    .line 37
    invoke-static {v2}, Lcom/umeng/analytics/pro/ap;->a(Ljava/io/Closeable;)V

    goto :goto_2c

    :catchall_f
    move-exception p0

    move-object v1, v2

    goto :goto_13

    :catchall_12
    move-exception p0

    :goto_13
    :try_start_13
    const-string p1, "MobclickRT"

    .line 35
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/umeng/commonsdk/debug/UMRTLog;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_29
    .catchall {:try_start_13 .. :try_end_29} :catchall_2d

    .line 37
    invoke-static {v1}, Lcom/umeng/analytics/pro/ap;->a(Ljava/io/Closeable;)V

    :goto_2c
    return-void

    :catchall_2d
    move-exception p0

    invoke-static {v1}, Lcom/umeng/analytics/pro/ap;->a(Ljava/io/Closeable;)V

    .line 38
    throw p0
.end method

.method public static a([B[B)[B
    .registers 5

    if-eqz p0, :cond_20

    .line 19
    array-length v0, p0

    if-eqz v0, :cond_20

    if-eqz p1, :cond_20

    array-length v0, p1

    if-nez v0, :cond_b

    goto :goto_20

    :cond_b
    const/4 v0, 0x0

    .line 22
    :goto_c
    array-length v1, p0

    if-ge v0, v1, :cond_20

    .line 23
    aget-byte v1, p0, v0

    array-length v2, p1

    rem-int v2, v0, v2

    aget-byte v2, p1, v2

    xor-int/2addr v1, v2

    and-int/lit16 v2, v0, 0xff

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_20
    :goto_20
    return-object p0
.end method

.method public static b([BLjava/io/OutputStream;)V
    .registers 5

    const/4 v0, 0x0

    .line 45
    :try_start_1
    new-instance v1, Ljava/util/zip/GZIPInputStream;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v1, v2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_22

    const/16 p0, 0x400

    :try_start_d
    new-array p0, p0, [B

    .line 48
    :goto_f
    invoke-virtual {v1, p0}, Ljava/util/zip/GZIPInputStream;->read([B)I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_1b

    const/4 v2, 0x0

    .line 49
    invoke-virtual {p1, p0, v2, v0}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1a
    .catchall {:try_start_d .. :try_end_1a} :catchall_1f

    goto :goto_f

    .line 54
    :cond_1b
    invoke-static {v1}, Lcom/umeng/analytics/pro/ap;->a(Ljava/io/Closeable;)V

    goto :goto_43

    :catchall_1f
    move-exception p0

    move-object v0, v1

    goto :goto_23

    :catchall_22
    move-exception p0

    :goto_23
    :try_start_23
    const-string p1, "MobclickRT"

    .line 52
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "unGzip error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/umeng/commonsdk/debug/UMRTLog;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_40
    .catchall {:try_start_23 .. :try_end_40} :catchall_44

    .line 54
    invoke-static {v0}, Lcom/umeng/analytics/pro/ap;->a(Ljava/io/Closeable;)V

    :goto_43
    return-void

    :catchall_44
    move-exception p0

    invoke-static {v0}, Lcom/umeng/analytics/pro/ap;->a(Ljava/io/Closeable;)V

    .line 55
    throw p0
.end method
