###### Class cn.leancloud.codec.MDFive (cn.leancloud.codec.MDFive)
.class public Lcn/leancloud/codec/MDFive;
.super Ljava/lang/Object;
.source "MDFive.java"


# static fields
.field private static final MAX_FILE_BUF_SIZE:I = 0x200000


# instance fields
.field private mdInstance:Ljava/security/MessageDigest;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 78
    iput-object v0, p0, Lcn/leancloud/codec/MDFive;->mdInstance:Ljava/security/MessageDigest;

    :try_start_6
    const-string v0, "MD5"

    .line 81
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    iput-object v0, p0, Lcn/leancloud/codec/MDFive;->mdInstance:Ljava/security/MessageDigest;
    :try_end_e
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_6 .. :try_end_e} :catch_e

    :catch_e
    return-void
.end method

.method public static computeFileMD5(Ljava/io/File;)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_38

    .line 36
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_10

    goto :goto_38

    :cond_10
    :try_start_10
    const-string v1, "MD5"

    .line 41
    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 42
    invoke-static {p0}, Lcn/leancloud/cache/PersistenceUtil;->getInputStreamFromFile(Ljava/io/File;)Ljava/io/InputStream;

    move-result-object p0

    if-eqz p0, :cond_38

    const/high16 v2, 0x200000

    new-array v2, v2, [B

    .line 46
    :goto_20
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_2c

    const/4 v4, 0x0

    .line 47
    invoke-virtual {v1, v2, v4, v3}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_20

    .line 49
    :cond_2c
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    .line 50
    invoke-static {v1}, Lcn/leancloud/codec/MDFive;->hexEncodeBytes([B)Ljava/lang/String;

    move-result-object v1

    .line 51
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_37
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_37} :catch_38
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_10 .. :try_end_37} :catch_38

    move-object v0, v1

    :catch_38
    :cond_38
    :goto_38
    return-object v0
.end method

.method public static computeMD5(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 18
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcn/leancloud/codec/MDFive;->computeMD5([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static computeMD5([B)Ljava/lang/String;
    .registers 5

    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    :try_start_5
    const-string v1, "MD5"

    .line 25
    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 26
    array-length v2, p0

    const/4 v3, 0x0

    invoke-virtual {v1, p0, v3, v2}, Ljava/security/MessageDigest;->update([BII)V

    .line 27
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    .line 29
    invoke-static {p0}, Lcn/leancloud/codec/MDFive;->hexEncodeBytes([B)Ljava/lang/String;

    move-result-object p0
    :try_end_18
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_5 .. :try_end_18} :catch_19

    return-object p0

    :catch_19
    return-object v0
.end method

.method public static getInstance()Lcn/leancloud/codec/MDFive;
    .registers 1

    .line 75
    new-instance v0, Lcn/leancloud/codec/MDFive;

    invoke-direct {v0}, Lcn/leancloud/codec/MDFive;-><init>()V

    return-object v0
.end method

.method public static hexEncodeBytes([B)Ljava/lang/String;
    .registers 6

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 65
    :cond_5
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v1, 0x0

    .line 66
    :goto_b
    array-length v2, p0

    if-ge v1, v2, :cond_28

    .line 67
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    .line 68
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_22

    const/16 v3, 0x30

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 69
    :cond_22
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 71
    :cond_28
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public digest()[B
    .registers 2

    .line 101
    iget-object v0, p0, Lcn/leancloud/codec/MDFive;->mdInstance:Ljava/security/MessageDigest;

    if-eqz v0, :cond_9

    .line 102
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public prepare()Z
    .registers 2

    .line 87
    iget-object v0, p0, Lcn/leancloud/codec/MDFive;->mdInstance:Ljava/security/MessageDigest;

    if-eqz v0, :cond_9

    .line 88
    invoke-virtual {v0}, Ljava/security/MessageDigest;->reset()V

    const/4 v0, 0x1

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public update([BII)V
    .registers 5

    .line 95
    iget-object v0, p0, Lcn/leancloud/codec/MDFive;->mdInstance:Ljava/security/MessageDigest;

    if-eqz v0, :cond_7

    .line 96
    invoke-virtual {v0, p1, p2, p3}, Ljava/security/MessageDigest;->update([BII)V

    :cond_7
    return-void
.end method
