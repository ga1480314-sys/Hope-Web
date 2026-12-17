###### Class org.eclipse.jgit.transport.HMACSHA1NonceGenerator (org.eclipse.jgit.transport.HMACSHA1NonceGenerator)
.class public Lorg/eclipse/jgit/transport/HMACSHA1NonceGenerator;
.super Ljava/lang/Object;
.source "HMACSHA1NonceGenerator.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/NonceGenerator;


# static fields
.field private static final HEX:Ljava/lang/String; = "0123456789ABCDEF"


# instance fields
.field private mac:Ljavax/crypto/Mac;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    const-string v0, "HmacSHA1"

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    :try_start_5
    sget-object v1, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 43
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {v1, p1, v0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 44
    invoke-static {v0}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/HMACSHA1NonceGenerator;->mac:Ljavax/crypto/Mac;

    .line 45
    invoke-virtual {p1, v1}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V
    :try_end_19
    .catch Ljava/security/InvalidKeyException; {:try_start_5 .. :try_end_19} :catch_1c
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_5 .. :try_end_19} :catch_1a

    return-void

    :catch_1a
    move-exception p1

    goto :goto_1d

    :catch_1c
    move-exception p1

    .line 47
    :goto_1d
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static toHex([B)Ljava/lang/String;
    .registers 7

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 113
    array-length v1, p0

    const/4 v2, 0x0

    :goto_a
    if-lt v2, v1, :cond_11

    .line 117
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 113
    :cond_11
    aget-byte v3, p0, v2

    and-int/lit16 v4, v3, 0xf0

    shr-int/lit8 v4, v4, 0x4

    const-string v5, "0123456789ABCDEF"

    .line 114
    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v3, v3, 0xf

    .line 115
    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_a
.end method


# virtual methods
.method public declared-synchronized createNonce(Lorg/eclipse/jgit/lib/Repository;J)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    monitor-enter p0

    .line 55
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getIdentifier()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, ":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 56
    iget-object v0, p0, Lorg/eclipse/jgit/transport/HMACSHA1NonceGenerator;->mac:Ljavax/crypto/Mac;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object p1

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p2, p3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, "-"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Lorg/eclipse/jgit/transport/HMACSHA1NonceGenerator;->toHex([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_4b
    .catchall {:try_start_1 .. :try_end_4b} :catchall_4d

    monitor-exit p0

    return-object p1

    :catchall_4d
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public verify(Ljava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/lib/Repository;ZI)Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;
    .registers 10

    .line 64
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 65
    sget-object p1, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;->MISSING:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    return-object p1

    .line 66
    :cond_9
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 67
    sget-object p1, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;->UNSOLICITED:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    return-object p1

    .line 68
    :cond_12
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 69
    sget-object p1, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;->OK:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    return-object p1

    :cond_1b
    if-nez p4, :cond_20

    .line 73
    sget-object p1, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;->BAD:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    return-object p1

    :cond_20
    const/16 p4, 0x2d

    .line 77
    invoke-virtual {p2, p4}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 78
    invoke-virtual {p1, p4}, Ljava/lang/String;->indexOf(I)I

    move-result p4

    const/4 v1, -0x1

    if-eq v0, v1, :cond_61

    if-ne p4, v1, :cond_30

    goto :goto_61

    :cond_30
    const/4 v1, 0x0

    .line 83
    invoke-virtual {p1, v1, p4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p4

    .line 84
    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 88
    :try_start_39
    invoke-static {p4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 89
    invoke-static {p2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2
    :try_end_41
    .catch Ljava/lang/IllegalArgumentException; {:try_start_39 .. :try_end_41} :catch_5e

    .line 95
    invoke-virtual {p0, p3, v0, v1}, Lorg/eclipse/jgit/transport/HMACSHA1NonceGenerator;->createNonce(Lorg/eclipse/jgit/lib/Repository;J)Ljava/lang/String;

    move-result-object p2

    .line 97
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4e

    .line 98
    sget-object p1, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;->BAD:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    return-object p1

    :cond_4e
    sub-long/2addr v2, v0

    .line 101
    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide p1

    int-to-long p3, p5

    cmp-long p1, p1, p3

    if-gtz p1, :cond_5b

    .line 104
    sget-object p1, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;->OK:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    return-object p1

    .line 106
    :cond_5b
    sget-object p1, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;->SLOP:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    return-object p1

    .line 91
    :catch_5e
    sget-object p1, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;->BAD:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    return-object p1

    .line 80
    :cond_61
    :goto_61
    sget-object p1, Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;->BAD:Lorg/eclipse/jgit/transport/PushCertificate$NonceStatus;

    return-object p1
.end method
