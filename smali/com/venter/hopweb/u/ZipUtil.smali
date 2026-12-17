###### Class com.venter.hopweb.u.ZipUtil (com.venter.hopweb.u.ZipUtil)
.class public Lcom/venter/hopweb/u/ZipUtil;
.super Ljava/lang/Object;
.source "ZipUtil.java"


# static fields
.field private static final BUFFER_SIZE:I = 0x800


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static compress(Ljava/io/File;Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Z)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/16 v0, 0x800

    new-array v0, v0, [B

    .line 169
    :try_start_4
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_28

    .line 171
    new-instance p3, Ljava/util/zip/ZipEntry;

    invoke-direct {p3, p2}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 174
    new-instance p2, Ljava/io/FileInputStream;

    invoke-direct {p2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 175
    :goto_18
    invoke-virtual {p2, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result p0

    const/4 p3, -0x1

    if-eq p0, p3, :cond_23

    .line 176
    invoke-virtual {p1, v0, v2, p0}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    goto :goto_18

    .line 180
    :cond_23
    invoke-virtual {p2}, Ljava/io/FileInputStream;->close()V

    goto/16 :goto_93

    .line 182
    :cond_28
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_2c} :catch_96
    .catchall {:try_start_4 .. :try_end_2c} :catchall_94

    const-string v0, "/"

    const-string v1, ""

    if-eqz p0, :cond_75

    .line 183
    :try_start_32
    array-length v3, p0

    if-nez v3, :cond_36

    goto :goto_75

    .line 192
    :cond_36
    array-length v3, p0

    :goto_37
    if-ge v2, v3, :cond_93

    aget-object v4, p0, v2

    if-eqz p3, :cond_6b

    .line 197
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p2, :cond_46

    move-object v6, v1

    goto :goto_57

    :cond_46
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_57
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, p1, v5, p3}, Lcom/venter/hopweb/u/ZipUtil;->compress(Ljava/io/File;Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Z)V

    goto :goto_72

    .line 199
    :cond_6b
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, p1, v5, p3}, Lcom/venter/hopweb/u/ZipUtil;->compress(Ljava/io/File;Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Z)V

    :goto_72
    add-int/lit8 v2, v2, 0x1

    goto :goto_37

    :cond_75
    :goto_75
    if-eqz p3, :cond_93

    .line 187
    new-instance p0, Ljava/util/zip/ZipEntry;

    if-nez p2, :cond_7c

    goto :goto_8d

    :cond_7c
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_8d
    invoke-direct {p0, v1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V
    :try_end_93
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_93} :catch_96
    .catchall {:try_start_32 .. :try_end_93} :catchall_94

    :cond_93
    :goto_93
    return-void

    :catchall_94
    move-exception p0

    .line 209
    throw p0

    :catch_96
    move-exception p0

    .line 205
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 206
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static toZip(Ljava/lang/String;Ljava/io/OutputStream;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 40
    :try_start_1
    new-instance v1, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v1, p1}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_6} :catch_24
    .catchall {:try_start_1 .. :try_end_6} :catchall_22

    .line 41
    :try_start_6
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 42
    invoke-static {p1, v1, v0, p2}, Lcom/venter/hopweb/u/ZipUtil;->compress(Ljava/io/File;Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Z)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_e} :catch_1f
    .catchall {:try_start_6 .. :try_end_e} :catchall_1c

    .line 50
    :try_start_e
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_11} :catch_12

    return-void

    :catch_12
    move-exception p0

    .line 52
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 53
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catchall_1c
    move-exception p0

    move-object v0, v1

    goto :goto_2e

    :catch_1f
    move-exception p0

    move-object v0, v1

    goto :goto_25

    :catchall_22
    move-exception p0

    goto :goto_2e

    :catch_24
    move-exception p0

    .line 45
    :goto_25
    :try_start_25
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 46
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p1
    :try_end_2e
    .catchall {:try_start_25 .. :try_end_2e} :catchall_22

    :goto_2e
    if-eqz v0, :cond_3e

    .line 50
    :try_start_30
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_30 .. :try_end_33} :catch_34

    goto :goto_3e

    :catch_34
    move-exception p0

    .line 52
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 53
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 56
    :cond_3e
    :goto_3e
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

    .line 73
    :try_start_1
    new-instance v1, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v1, p1}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_6} :catch_54
    .catchall {:try_start_1 .. :try_end_6} :catchall_52

    .line 74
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

    .line 76
    new-instance v2, Ljava/util/zip/ZipEntry;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 78
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 79
    :goto_2b
    invoke-virtual {v2, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result p1

    const/4 v3, -0x1

    if-eq p1, v3, :cond_37

    const/4 v3, 0x0

    .line 80
    invoke-virtual {v1, v0, v3, p1}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    goto :goto_2b

    .line 82
    :cond_37
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 83
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_3d} :catch_4f
    .catchall {:try_start_6 .. :try_end_3d} :catchall_4c

    goto :goto_a

    .line 93
    :cond_3e
    :try_start_3e
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_41
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_41} :catch_42

    return-void

    :catch_42
    move-exception p0

    .line 95
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 96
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

    .line 88
    :goto_55
    :try_start_55
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 89
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p1
    :try_end_5e
    .catchall {:try_start_55 .. :try_end_5e} :catchall_52

    :goto_5e
    if-eqz v0, :cond_6e

    .line 93
    :try_start_60
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_63
    .catch Ljava/io/IOException; {:try_start_60 .. :try_end_63} :catch_64

    goto :goto_6e

    :catch_64
    move-exception p0

    .line 95
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 96
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 99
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

    .line 116
    :try_start_1
    new-instance v1, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v1, p1}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_6} :catch_4c
    .catchall {:try_start_1 .. :try_end_6} :catchall_4a

    .line 117
    :try_start_6
    array-length p1, p0

    const/4 v0, 0x0

    move v2, v0

    :goto_9
    if-ge v2, p1, :cond_36

    aget-object v3, p0, v2

    const/16 v4, 0x800

    new-array v4, v4, [B

    .line 119
    new-instance v5, Ljava/util/zip/ZipEntry;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 121
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 122
    :goto_22
    invoke-virtual {v5, v4}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    const/4 v6, -0x1

    if-eq v3, v6, :cond_2d

    .line 123
    invoke-virtual {v1, v4, v0, v3}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    goto :goto_22

    .line 125
    :cond_2d
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 126
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_33} :catch_47
    .catchall {:try_start_6 .. :try_end_33} :catchall_44

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 135
    :cond_36
    :try_start_36
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_39} :catch_3a

    return-void

    :catch_3a
    move-exception p0

    .line 137
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 138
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

    .line 130
    :goto_4d
    :try_start_4d
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 131
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p1
    :try_end_56
    .catchall {:try_start_4d .. :try_end_56} :catchall_4a

    :goto_56
    if-eqz v0, :cond_66

    .line 135
    :try_start_58
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_5b
    .catch Ljava/io/IOException; {:try_start_58 .. :try_end_5b} :catch_5c

    goto :goto_66

    :catch_5c
    move-exception p0

    .line 137
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 138
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 141
    :cond_66
    :goto_66
    throw p0
.end method
