###### Class com.venter.venterweaver.ZipUtil (com.venter.venterweaver.ZipUtil)
.class public Lcom/venter/venterweaver/ZipUtil;
.super Ljava/lang/Object;
.source "ZipUtil.java"


# static fields
.field private static final BUFFER_SIZE:I = 0x800


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static calculateCrc(Ljava/io/File;)Ljava/util/zip/CRC32;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 243
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    .line 244
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int v1, v1

    .line 245
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 p0, 0xa00000

    .line 247
    div-int v3, v1, p0

    add-int/lit8 v3, v3, 0x1

    const/4 v4, 0x0

    move v5, v4

    :goto_17
    if-ge v5, v3, :cond_2b

    add-int/lit8 v6, v3, -0x1

    if-ne v5, v6, :cond_20

    mul-int/2addr p0, v6

    sub-int p0, v1, p0

    .line 252
    :cond_20
    new-array v6, p0, [B

    .line 253
    invoke-virtual {v2, v6, v4, p0}, Ljava/io/InputStream;->read([BII)I

    .line 254
    invoke-virtual {v0, v6}, Ljava/util/zip/CRC32;->update([B)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_17

    :cond_2b
    return-object v0
.end method

.method private static compress(Ljava/io/File;Lorg/apache/tools/zip/ZipOutputStream;Ljava/lang/String;Z)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    .line 154
    invoke-static/range {v0 .. v5}, Lcom/venter/venterweaver/ZipUtil;->compress(Ljava/io/File;Lorg/apache/tools/zip/ZipOutputStream;Ljava/lang/String;ZLjava/util/ArrayList;Ljava/util/ArrayList;)V

    return-void
.end method

.method private static compress(Ljava/io/File;Lorg/apache/tools/zip/ZipOutputStream;Ljava/lang/String;ZLjava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lorg/apache/tools/zip/ZipOutputStream;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p4, :cond_21

    .line 184
    invoke-virtual {p4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 186
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    return-void

    :cond_21
    const/4 v0, 0x0

    if-eqz p5, :cond_44

    .line 191
    invoke-virtual {p5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_28
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_44

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 193
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    const/4 v1, 0x1

    goto :goto_45

    :cond_44
    move v1, v0

    :goto_45
    const/16 v2, 0x800

    new-array v2, v2, [B

    .line 201
    :try_start_49
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_88

    .line 202
    new-instance p3, Lorg/apache/tools/zip/ZipEntry;

    invoke-direct {p3, p2}, Lorg/apache/tools/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    if-eqz v1, :cond_70

    .line 205
    invoke-virtual {p3, v0}, Lorg/apache/tools/zip/ZipEntry;->setMethod(I)V

    .line 206
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide p4

    invoke-virtual {p3, p4, p5}, Lorg/apache/tools/zip/ZipEntry;->setSize(J)V

    const-wide/16 p4, -0x1

    .line 207
    invoke-virtual {p3, p4, p5}, Lorg/apache/tools/zip/ZipEntry;->setCompressedSize(J)V

    .line 208
    invoke-static {p0}, Lcom/venter/venterweaver/ZipUtil;->calculateCrc(Ljava/io/File;)Ljava/util/zip/CRC32;

    move-result-object p2

    .line 209
    invoke-virtual {p2}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide p4

    invoke-virtual {p3, p4, p5}, Lorg/apache/tools/zip/ZipEntry;->setCrc(J)V

    .line 211
    :cond_70
    invoke-virtual {p1, p3}, Lorg/apache/tools/zip/ZipOutputStream;->putNextEntry(Lorg/apache/tools/zip/ZipEntry;)V

    .line 213
    new-instance p2, Ljava/io/FileInputStream;

    invoke-direct {p2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 214
    :goto_78
    invoke-virtual {p2, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result p0

    const/4 p3, -0x1

    if-eq p0, p3, :cond_83

    .line 215
    invoke-virtual {p1, v2, v0, p0}, Lorg/apache/tools/zip/ZipOutputStream;->write([BII)V

    goto :goto_78

    .line 218
    :cond_83
    invoke-virtual {p2}, Ljava/io/FileInputStream;->close()V

    goto/16 :goto_fb

    .line 220
    :cond_88
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0
    :try_end_8c
    .catch Ljava/lang/Exception; {:try_start_49 .. :try_end_8c} :catch_fe
    .catchall {:try_start_49 .. :try_end_8c} :catchall_fc

    const-string v1, "/"

    const-string v2, ""

    if-eqz p0, :cond_dd

    .line 221
    :try_start_92
    array-length v3, p0

    if-nez v3, :cond_96

    goto :goto_dd

    .line 226
    :cond_96
    array-length v3, p0

    :goto_97
    if-ge v0, v3, :cond_fb

    aget-object v4, p0, v0

    if-eqz p3, :cond_cf

    .line 228
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p2, :cond_a6

    move-object v6, v2

    goto :goto_b7

    :cond_a6
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_b7
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    move-object v5, p1

    move-object v8, p4

    move-object v9, p5

    invoke-static/range {v4 .. v9}, Lcom/venter/venterweaver/ZipUtil;->compress(Ljava/io/File;Lorg/apache/tools/zip/ZipOutputStream;Ljava/lang/String;ZLjava/util/ArrayList;Ljava/util/ArrayList;)V

    goto :goto_da

    .line 230
    :cond_cf
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    move-object v5, p1

    move-object v8, p4

    move-object v9, p5

    invoke-static/range {v4 .. v9}, Lcom/venter/venterweaver/ZipUtil;->compress(Ljava/io/File;Lorg/apache/tools/zip/ZipOutputStream;Ljava/lang/String;ZLjava/util/ArrayList;Ljava/util/ArrayList;)V

    :goto_da
    add-int/lit8 v0, v0, 0x1

    goto :goto_97

    :cond_dd
    :goto_dd
    if-eqz p3, :cond_fb

    .line 223
    new-instance p0, Lorg/apache/tools/zip/ZipEntry;

    if-nez p2, :cond_e4

    goto :goto_f5

    :cond_e4
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_f5
    invoke-direct {p0, v2}, Lorg/apache/tools/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Lorg/apache/tools/zip/ZipOutputStream;->putNextEntry(Lorg/apache/tools/zip/ZipEntry;)V
    :try_end_fb
    .catch Ljava/lang/Exception; {:try_start_92 .. :try_end_fb} :catch_fe
    .catchall {:try_start_92 .. :try_end_fb} :catchall_fc

    :cond_fb
    :goto_fb
    return-void

    :catchall_fc
    move-exception p0

    .line 240
    throw p0

    :catch_fe
    move-exception p0

    .line 236
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 237
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static toZip(Ljava/lang/String;Ljava/io/OutputStream;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 26
    invoke-static {p0, p1, p2, v0, v0}, Lcom/venter/venterweaver/ZipUtil;->toZip(Ljava/lang/String;Ljava/io/OutputStream;ZLjava/util/ArrayList;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static toZip(Ljava/lang/String;Ljava/io/OutputStream;ZLjava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/OutputStream;",
            "Z",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 47
    :try_start_1
    new-instance v7, Lorg/apache/tools/zip/ZipOutputStream;

    invoke-direct {v7, p1}, Lorg/apache/tools/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_6} :catch_29
    .catchall {:try_start_1 .. :try_end_6} :catchall_27

    .line 48
    :try_start_6
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    move-object v2, v7

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    .line 49
    invoke-static/range {v1 .. v6}, Lcom/venter/venterweaver/ZipUtil;->compress(Ljava/io/File;Lorg/apache/tools/zip/ZipOutputStream;Ljava/lang/String;ZLjava/util/ArrayList;Ljava/util/ArrayList;)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_13} :catch_24
    .catchall {:try_start_6 .. :try_end_13} :catchall_21

    .line 57
    :try_start_13
    invoke-virtual {v7}, Lorg/apache/tools/zip/ZipOutputStream;->close()V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception p0

    .line 59
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 60
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catchall_21
    move-exception p0

    move-object v0, v7

    goto :goto_33

    :catch_24
    move-exception p0

    move-object v0, v7

    goto :goto_2a

    :catchall_27
    move-exception p0

    goto :goto_33

    :catch_29
    move-exception p0

    .line 52
    :goto_2a
    :try_start_2a
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 53
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p1
    :try_end_33
    .catchall {:try_start_2a .. :try_end_33} :catchall_27

    :goto_33
    if-eqz v0, :cond_43

    .line 57
    :try_start_35
    invoke-virtual {v0}, Lorg/apache/tools/zip/ZipOutputStream;->close()V
    :try_end_38
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_38} :catch_39

    goto :goto_43

    :catch_39
    move-exception p0

    .line 59
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 60
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 63
    :cond_43
    :goto_43
    throw p0
.end method

.method public static toZip(Ljava/util/List;Ljava/io/OutputStream;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/io/OutputStream;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 80
    :try_start_1
    new-instance v1, Lorg/apache/tools/zip/ZipOutputStream;

    invoke-direct {v1, p1}, Lorg/apache/tools/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_6} :catch_54
    .catchall {:try_start_1 .. :try_end_6} :catchall_52

    .line 81
    :try_start_6
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    const/16 v0, 0x800

    new-array v0, v0, [B

    .line 83
    new-instance v2, Lorg/apache/tools/zip/ZipEntry;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/apache/tools/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lorg/apache/tools/zip/ZipOutputStream;->putNextEntry(Lorg/apache/tools/zip/ZipEntry;)V

    .line 85
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 86
    :goto_2b
    invoke-virtual {v2, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result p1

    const/4 v3, -0x1

    if-eq p1, v3, :cond_37

    const/4 v3, 0x0

    .line 87
    invoke-virtual {v1, v0, v3, p1}, Lorg/apache/tools/zip/ZipOutputStream;->write([BII)V

    goto :goto_2b

    .line 89
    :cond_37
    invoke-virtual {v1}, Lorg/apache/tools/zip/ZipOutputStream;->closeEntry()V

    .line 90
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_3d} :catch_4f
    .catchall {:try_start_6 .. :try_end_3d} :catchall_4c

    goto :goto_a

    .line 100
    :cond_3e
    :try_start_3e
    invoke-virtual {v1}, Lorg/apache/tools/zip/ZipOutputStream;->close()V
    :try_end_41
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_41} :catch_42

    return-void

    :catch_42
    move-exception p0

    .line 102
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 103
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catchall_4c
    move-exception p0

    move-object v0, v1

    goto :goto_5e

    :catch_4f
    move-exception p0

    move-object v0, v1

    goto :goto_55

    :catchall_52
    move-exception p0

    goto :goto_5e

    :catch_54
    move-exception p0

    .line 95
    :goto_55
    :try_start_55
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 96
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p1
    :try_end_5e
    .catchall {:try_start_55 .. :try_end_5e} :catchall_52

    :goto_5e
    if-eqz v0, :cond_6e

    .line 100
    :try_start_60
    invoke-virtual {v0}, Lorg/apache/tools/zip/ZipOutputStream;->close()V
    :try_end_63
    .catch Ljava/io/IOException; {:try_start_60 .. :try_end_63} :catch_64

    goto :goto_6e

    :catch_64
    move-exception p0

    .line 102
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 103
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 106
    :cond_6e
    :goto_6e
    throw p0
.end method

.method public static toZip([Ljava/io/File;Ljava/io/OutputStream;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 123
    :try_start_1
    new-instance v1, Lorg/apache/tools/zip/ZipOutputStream;

    invoke-direct {v1, p1}, Lorg/apache/tools/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_6} :catch_4c
    .catchall {:try_start_1 .. :try_end_6} :catchall_4a

    .line 124
    :try_start_6
    array-length p1, p0

    const/4 v0, 0x0

    move v2, v0

    :goto_9
    if-ge v2, p1, :cond_36

    aget-object v3, p0, v2

    const/16 v4, 0x800

    new-array v4, v4, [B

    .line 126
    new-instance v5, Lorg/apache/tools/zip/ZipEntry;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/apache/tools/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Lorg/apache/tools/zip/ZipOutputStream;->putNextEntry(Lorg/apache/tools/zip/ZipEntry;)V

    .line 128
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 129
    :goto_22
    invoke-virtual {v5, v4}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    const/4 v6, -0x1

    if-eq v3, v6, :cond_2d

    .line 130
    invoke-virtual {v1, v4, v0, v3}, Lorg/apache/tools/zip/ZipOutputStream;->write([BII)V

    goto :goto_22

    .line 132
    :cond_2d
    invoke-virtual {v1}, Lorg/apache/tools/zip/ZipOutputStream;->closeEntry()V

    .line 133
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_33} :catch_47
    .catchall {:try_start_6 .. :try_end_33} :catchall_44

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 142
    :cond_36
    :try_start_36
    invoke-virtual {v1}, Lorg/apache/tools/zip/ZipOutputStream;->close()V
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_39} :catch_3a

    return-void

    :catch_3a
    move-exception p0

    .line 144
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 145
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catchall_44
    move-exception p0

    move-object v0, v1

    goto :goto_56

    :catch_47
    move-exception p0

    move-object v0, v1

    goto :goto_4d

    :catchall_4a
    move-exception p0

    goto :goto_56

    :catch_4c
    move-exception p0

    .line 137
    :goto_4d
    :try_start_4d
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 138
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p1
    :try_end_56
    .catchall {:try_start_4d .. :try_end_56} :catchall_4a

    :goto_56
    if-eqz v0, :cond_66

    .line 142
    :try_start_58
    invoke-virtual {v0}, Lorg/apache/tools/zip/ZipOutputStream;->close()V
    :try_end_5b
    .catch Ljava/io/IOException; {:try_start_58 .. :try_end_5b} :catch_5c

    goto :goto_66

    :catch_5c
    move-exception p0

    .line 144
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 145
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 148
    :cond_66
    :goto_66
    throw p0
.end method
