###### Class com.android.apksig.SourceStampVerifier (com.android.apksig.SourceStampVerifier)
.class public Lcom/android/apksig/SourceStampVerifier;
.super Ljava/lang/Object;
.source "SourceStampVerifier.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/apksig/SourceStampVerifier$Builder;,
        Lcom/android/apksig/SourceStampVerifier$Result;
    }
.end annotation


# instance fields
.field private final mApkDataSource:Lcom/android/apksig/util/DataSource;

.field private final mApkFile:Ljava/io/File;

.field private final mMaxSdkVersion:I

.field private final mMinSdkVersion:I


# direct methods
.method private constructor <init>(Ljava/io/File;Lcom/android/apksig/util/DataSource;II)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "apkFile",
            "apkDataSource",
            "minSdkVersion",
            "maxSdkVersion"
        }
    .end annotation

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    iput-object p1, p0, Lcom/android/apksig/SourceStampVerifier;->mApkFile:Ljava/io/File;

    .line 88
    iput-object p2, p0, Lcom/android/apksig/SourceStampVerifier;->mApkDataSource:Lcom/android/apksig/util/DataSource;

    .line 89
    iput p3, p0, Lcom/android/apksig/SourceStampVerifier;->mMinSdkVersion:I

    .line 90
    iput p4, p0, Lcom/android/apksig/SourceStampVerifier;->mMaxSdkVersion:I

    return-void
.end method

.method synthetic constructor <init>(Ljava/io/File;Lcom/android/apksig/util/DataSource;IILcom/android/apksig/SourceStampVerifier$1;)V
    .registers 6

    .line 75
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/apksig/SourceStampVerifier;-><init>(Ljava/io/File;Lcom/android/apksig/util/DataSource;II)V

    return-void
.end method

.method private static getApkContentDigestFromV1SigningScheme(Ljava/util/List;Lcom/android/apksig/util/DataSource;Lcom/android/apksig/zip/ZipSections;Lcom/android/apksig/SourceStampVerifier$Result;)Ljava/util/Map;
    .registers 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "cdRecords",
            "apk",
            "zipSections",
            "result"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/apksig/internal/zip/CentralDirectoryRecord;",
            ">;",
            "Lcom/android/apksig/util/DataSource;",
            "Lcom/android/apksig/zip/ZipSections;",
            "Lcom/android/apksig/SourceStampVerifier$Result;",
            ")",
            "Ljava/util/Map<",
            "Lcom/android/apksig/internal/apk/ContentDigestAlgorithm;",
            "[B>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/android/apksig/apk/ApkFormatException;
        }
    .end annotation

    .line 434
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 435
    new-instance v2, Ljava/util/EnumMap;

    const-class v3, Lcom/android/apksig/internal/apk/ContentDigestAlgorithm;

    invoke-direct {v2, v3}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 437
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v3, 0x0

    :cond_12
    :goto_12
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_55

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;

    .line 438
    invoke-virtual {v4}, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->getName()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_25

    goto :goto_12

    :cond_25
    if-nez v3, :cond_31

    const-string v6, "META-INF/MANIFEST.MF"

    .line 442
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_31

    move-object v3, v4

    goto :goto_12

    :cond_31
    const-string v6, "META-INF/"

    .line 446
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_12

    const-string v6, ".RSA"

    .line 447
    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_51

    const-string v6, ".DSA"

    .line 448
    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_51

    const-string v6, ".EC"

    .line 449
    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_12

    .line 450
    :cond_51
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_55
    if-nez v3, :cond_58

    return-object v2

    .line 459
    :cond_58
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    const-string v4, "Failed to read APK"

    const/4 v5, 0x0

    if-eqz p0, :cond_69

    const/16 p0, 0x24

    new-array v0, v5, [Ljava/lang/Object;

    .line 460
    invoke-virtual {p3, p0, v0}, Lcom/android/apksig/SourceStampVerifier$Result;->addVerificationWarning(I[Ljava/lang/Object;)V

    goto :goto_ca

    .line 462
    :cond_69
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6d
    :goto_6d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ca

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;

    :try_start_79
    const-string v6, "X.509"

    .line 464
    invoke-static {v6}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v6

    .line 466
    invoke-virtual {p2}, Lcom/android/apksig/zip/ZipSections;->getZipCentralDirectoryOffset()J

    move-result-wide v7

    .line 465
    invoke-static {p1, v0, v7, v8}, Lcom/android/apksig/internal/zip/LocalFileRecord;->getUncompressedData(Lcom/android/apksig/util/DataSource;Lcom/android/apksig/internal/zip/CentralDirectoryRecord;J)[B

    move-result-object v7

    .line 467
    new-instance v8, Ljava/io/ByteArrayInputStream;

    invoke-direct {v8, v7}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v6, v8}, Ljava/security/cert/CertificateFactory;->generateCertificates(Ljava/io/InputStream;)Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_94
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/security/cert/Certificate;

    .line 471
    instance-of v8, v7, Ljava/security/cert/X509Certificate;

    if-eqz v8, :cond_94

    .line 472
    new-instance v6, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;

    invoke-direct {v6}, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;-><init>()V

    .line 473
    check-cast v7, Ljava/security/cert/X509Certificate;

    invoke-virtual {v6, v7}, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->setSigningCertificate(Ljava/security/cert/X509Certificate;)V

    .line 474
    invoke-static {p3, v6}, Lcom/android/apksig/SourceStampVerifier$Result;->access$300(Lcom/android/apksig/SourceStampVerifier$Result;Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;)V
    :try_end_b1
    .catch Ljava/security/cert/CertificateException; {:try_start_79 .. :try_end_b1} :catch_b9
    .catch Lcom/android/apksig/zip/ZipFormatException; {:try_start_79 .. :try_end_b1} :catch_b2

    goto :goto_6d

    :catch_b2
    move-exception p0

    .line 485
    new-instance p1, Lcom/android/apksig/apk/ApkFormatException;

    invoke-direct {p1, v4, p0}, Lcom/android/apksig/apk/ApkFormatException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_b9
    move-exception p0

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    .line 482
    invoke-virtual {v0}, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v6, v5

    aput-object p0, v6, v1

    const/16 p0, 0x25

    .line 481
    invoke-virtual {p3, p0, v6}, Lcom/android/apksig/SourceStampVerifier$Result;->addVerificationWarning(I[Ljava/lang/Object;)V

    .line 492
    :cond_ca
    :goto_ca
    :try_start_ca
    invoke-virtual {p2}, Lcom/android/apksig/zip/ZipSections;->getZipCentralDirectoryOffset()J

    move-result-wide p2

    .line 491
    invoke-static {p1, v3, p2, p3}, Lcom/android/apksig/internal/zip/LocalFileRecord;->getUncompressedData(Lcom/android/apksig/util/DataSource;Lcom/android/apksig/internal/zip/CentralDirectoryRecord;J)[B

    move-result-object p0

    .line 493
    sget-object p1, Lcom/android/apksig/internal/apk/ContentDigestAlgorithm;->SHA256:Lcom/android/apksig/internal/apk/ContentDigestAlgorithm;

    .line 494
    invoke-static {p0}, Lcom/android/apksig/apk/ApkUtilsLite;->computeSha256DigestBytes([B)[B

    move-result-object p0

    .line 493
    invoke-interface {v2, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_db
    .catch Lcom/android/apksig/zip/ZipFormatException; {:try_start_ca .. :try_end_db} :catch_dc

    return-object v2

    :catch_dc
    move-exception p0

    .line 497
    new-instance p1, Lcom/android/apksig/apk/ApkFormatException;

    invoke-direct {p1, v4, p0}, Lcom/android/apksig/apk/ApkFormatException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static parseSigner(Ljava/nio/ByteBuffer;ILjava/security/cert/CertificateFactory;Ljava/util/Map;Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;)V
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "signerBlock",
            "apkSigSchemeVersion",
            "certFactory",
            "apkContentDigests",
            "signerInfo"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/ByteBuffer;",
            "I",
            "Ljava/security/cert/CertificateFactory;",
            "Ljava/util/Map<",
            "Lcom/android/apksig/internal/apk/ContentDigestAlgorithm;",
            "[B>;",
            "Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/apksig/apk/ApkFormatException;
        }
    .end annotation

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-ne p1, v0, :cond_6

    const/4 p1, 0x1

    goto :goto_7

    :cond_6
    move p1, v1

    .line 367
    :goto_7
    invoke-static {p0}, Lcom/android/apksig/internal/apk/ApkSigningBlockUtilsLite;->getLengthPrefixedSlice(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 368
    invoke-static {p0}, Lcom/android/apksig/internal/apk/ApkSigningBlockUtilsLite;->getLengthPrefixedSlice(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 369
    invoke-static {p0}, Lcom/android/apksig/internal/apk/ApkSigningBlockUtilsLite;->getLengthPrefixedSlice(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 372
    :goto_13
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-eqz v2, :cond_41

    .line 374
    :try_start_19
    invoke-static {v0}, Lcom/android/apksig/internal/apk/ApkSigningBlockUtilsLite;->getLengthPrefixedSlice(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 375
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    .line 376
    invoke-static {v2}, Lcom/android/apksig/internal/apk/ApkSigningBlockUtilsLite;->readLengthPrefixedByteArray(Ljava/nio/ByteBuffer;)[B

    move-result-object v2

    .line 377
    invoke-static {v3}, Lcom/android/apksig/internal/apk/SignatureAlgorithm;->findById(I)Lcom/android/apksig/internal/apk/SignatureAlgorithm;

    move-result-object v3

    if-nez v3, :cond_2c

    goto :goto_13

    .line 381
    :cond_2c
    invoke-virtual {v3}, Lcom/android/apksig/internal/apk/SignatureAlgorithm;->getContentDigestAlgorithm()Lcom/android/apksig/internal/apk/ContentDigestAlgorithm;

    move-result-object v3

    invoke-interface {p3, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_33
    .catch Lcom/android/apksig/apk/ApkFormatException; {:try_start_19 .. :try_end_33} :catch_34
    .catch Ljava/nio/BufferUnderflowException; {:try_start_19 .. :try_end_33} :catch_34

    goto :goto_13

    :catch_34
    if-eqz p1, :cond_39

    const/16 p0, 0x8

    goto :goto_3b

    :cond_39
    const/16 p0, 0x10

    :goto_3b
    new-array p1, v1, [Ljava/lang/Object;

    .line 383
    invoke-virtual {p4, p0, p1}, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->addVerificationWarning(I[Ljava/lang/Object;)V

    return-void

    .line 391
    :cond_41
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result p3

    if-eqz p3, :cond_6b

    .line 392
    invoke-static {p0}, Lcom/android/apksig/internal/apk/ApkSigningBlockUtilsLite;->readLengthPrefixedByteArray(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    .line 395
    :try_start_4b
    new-instance p3, Ljava/io/ByteArrayInputStream;

    invoke-direct {p3, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {p2, p3}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object p2

    check-cast p2, Ljava/security/cert/X509Certificate;
    :try_end_56
    .catch Ljava/security/cert/CertificateException; {:try_start_4b .. :try_end_56} :catch_5f

    .line 407
    new-instance p3, Lcom/android/apksig/internal/util/GuaranteedEncodedFormX509Certificate;

    invoke-direct {p3, p2, p0}, Lcom/android/apksig/internal/util/GuaranteedEncodedFormX509Certificate;-><init>(Ljava/security/cert/X509Certificate;[B)V

    .line 408
    invoke-virtual {p4, p3}, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->setSigningCertificate(Ljava/security/cert/X509Certificate;)V

    goto :goto_6b

    :catch_5f
    if-eqz p1, :cond_63

    const/4 p0, 0x6

    goto :goto_65

    :cond_63
    const/16 p0, 0xe

    :goto_65
    new-array p1, v1, [Ljava/lang/Object;

    .line 398
    invoke-virtual {p4, p0, p1}, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->addVerificationWarning(I[Ljava/lang/Object;)V

    return-void

    .line 411
    :cond_6b
    :goto_6b
    invoke-virtual {p4}, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->getSigningCertificate()Ljava/security/cert/X509Certificate;

    move-result-object p0

    if-nez p0, :cond_7c

    if-eqz p1, :cond_75

    const/4 p0, 0x7

    goto :goto_77

    :cond_75
    const/16 p0, 0xf

    :goto_77
    new-array p1, v1, [Ljava/lang/Object;

    .line 412
    invoke-virtual {p4, p0, p1}, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->addVerificationWarning(I[Ljava/lang/Object;)V

    :cond_7c
    return-void
.end method

.method public static parseSigners(Ljava/nio/ByteBuffer;ILjava/util/Map;Lcom/android/apksig/SourceStampVerifier$Result;)V
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "apkSignatureSchemeBlock",
            "apkSigSchemeVersion",
            "apkContentDigests",
            "result"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/ByteBuffer;",
            "I",
            "Ljava/util/Map<",
            "Lcom/android/apksig/internal/apk/ContentDigestAlgorithm;",
            "[B>;",
            "Lcom/android/apksig/SourceStampVerifier$Result;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ne p1, v2, :cond_7

    move v3, v0

    goto :goto_8

    :cond_7
    move v3, v1

    .line 298
    :goto_8
    :try_start_8
    invoke-static {p0}, Lcom/android/apksig/internal/apk/ApkSigningBlockUtilsLite;->getLengthPrefixedSlice(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p0
    :try_end_c
    .catch Lcom/android/apksig/apk/ApkFormatException; {:try_start_8 .. :try_end_c} :catch_54

    .line 304
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_1d

    if-eqz v3, :cond_15

    goto :goto_17

    :cond_15
    const/16 v2, 0xa

    :goto_17
    new-array p0, v1, [Ljava/lang/Object;

    .line 305
    invoke-virtual {p3, v2, p0}, Lcom/android/apksig/SourceStampVerifier$Result;->addVerificationWarning(I[Ljava/lang/Object;)V

    return-void

    :cond_1d
    :try_start_1d
    const-string v0, "X.509"

    .line 312
    invoke-static {v0}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v0
    :try_end_23
    .catch Ljava/security/cert/CertificateException; {:try_start_1d .. :try_end_23} :catch_4b

    .line 316
    :goto_23
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-eqz v2, :cond_4a

    .line 317
    new-instance v2, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;

    invoke-direct {v2}, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;-><init>()V

    if-eqz v3, :cond_34

    .line 319
    invoke-static {p3, v2}, Lcom/android/apksig/SourceStampVerifier$Result;->access$100(Lcom/android/apksig/SourceStampVerifier$Result;Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;)V

    goto :goto_37

    .line 321
    :cond_34
    invoke-static {p3, v2}, Lcom/android/apksig/SourceStampVerifier$Result;->access$200(Lcom/android/apksig/SourceStampVerifier$Result;Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;)V

    .line 324
    :goto_37
    :try_start_37
    invoke-static {p0}, Lcom/android/apksig/internal/apk/ApkSigningBlockUtilsLite;->getLengthPrefixedSlice(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 325
    invoke-static {v4, p1, v0, p2, v2}, Lcom/android/apksig/SourceStampVerifier;->parseSigner(Ljava/nio/ByteBuffer;ILjava/security/cert/CertificateFactory;Ljava/util/Map;Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;)V
    :try_end_3e
    .catch Lcom/android/apksig/apk/ApkFormatException; {:try_start_37 .. :try_end_3e} :catch_3f
    .catch Ljava/nio/BufferUnderflowException; {:try_start_37 .. :try_end_3e} :catch_3f

    goto :goto_23

    :catch_3f
    if-eqz v3, :cond_43

    const/4 p0, 0x3

    goto :goto_45

    :cond_43
    const/16 p0, 0xb

    :goto_45
    new-array p1, v1, [Ljava/lang/Object;

    .line 332
    invoke-virtual {v2, p0, p1}, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->addVerificationWarning(I[Ljava/lang/Object;)V

    :cond_4a
    return-void

    :catch_4b
    move-exception p0

    .line 314
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Failed to obtain X.509 CertificateFactory"

    invoke-direct {p1, p2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_54
    if-eqz v3, :cond_57

    goto :goto_59

    :cond_57
    const/16 v0, 0x9

    :goto_59
    new-array p0, v1, [Ljava/lang/Object;

    .line 300
    invoke-virtual {p3, v0, p0}, Lcom/android/apksig/SourceStampVerifier$Result;->addVerificationWarning(I[Ljava/lang/Object;)V

    return-void
.end method

.method private verifySourceStamp(Lcom/android/apksig/util/DataSource;Ljava/lang/String;)Lcom/android/apksig/SourceStampVerifier$Result;
    .registers 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "apk",
            "expectedCertDigest"
        }
    .end annotation

    .line 163
    new-instance v0, Lcom/android/apksig/SourceStampVerifier$Result;

    invoke-direct {v0}, Lcom/android/apksig/SourceStampVerifier$Result;-><init>()V

    const/16 v1, 0x1c

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 165
    :try_start_9
    invoke-static {p1}, Lcom/android/apksig/apk/ApkUtilsLite;->findZipSections(Lcom/android/apksig/util/DataSource;)Lcom/android/apksig/zip/ZipSections;

    move-result-object v5

    .line 168
    invoke-static {p1, v5}, Lcom/android/apksig/internal/zip/ZipUtils;->parseZipCentralDirectory(Lcom/android/apksig/util/DataSource;Lcom/android/apksig/zip/ZipSections;)Ljava/util/List;

    move-result-object v4

    .line 170
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_15
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_30

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;

    const-string/jumbo v9, "stamp-cert-sha256"

    .line 171
    invoke-virtual {v7}, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_2d
    .catch Lcom/android/apksig/apk/ApkFormatException; {:try_start_9 .. :try_end_2d} :catch_f7
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_2d} :catch_f5
    .catch Lcom/android/apksig/zip/ZipFormatException; {:try_start_9 .. :try_end_2d} :catch_f3
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_9 .. :try_end_2d} :catch_e8
    .catch Lcom/android/apksig/internal/apk/SignatureNotFoundException; {:try_start_9 .. :try_end_2d} :catch_e0

    if-eqz v9, :cond_15

    goto :goto_31

    :cond_30
    move-object v7, v8

    :goto_31
    const/16 v6, 0x18

    if-nez v7, :cond_49

    const p2, 0x6dff800d

    .line 183
    :try_start_38
    invoke-static {p1, v5, p2}, Lcom/android/apksig/internal/apk/ApkSigningBlockUtilsLite;->findSignature(Lcom/android/apksig/util/DataSource;Lcom/android/apksig/zip/ZipSections;I)Lcom/android/apksig/internal/apk/SignatureInfo;
    :try_end_3b
    .catch Lcom/android/apksig/internal/apk/SignatureNotFoundException; {:try_start_38 .. :try_end_3b} :catch_3d
    .catch Lcom/android/apksig/apk/ApkFormatException; {:try_start_38 .. :try_end_3b} :catch_f7
    .catch Ljava/io/IOException; {:try_start_38 .. :try_end_3b} :catch_f5
    .catch Lcom/android/apksig/zip/ZipFormatException; {:try_start_38 .. :try_end_3b} :catch_f3
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_38 .. :try_end_3b} :catch_e8

    move p1, v2

    goto :goto_3e

    :catch_3d
    move p1, v3

    :goto_3e
    if-eqz p1, :cond_41

    goto :goto_43

    :cond_41
    const/16 v6, 0x19

    :goto_43
    :try_start_43
    new-array p1, v3, [Ljava/lang/Object;

    .line 189
    invoke-virtual {v0, v6, p1}, Lcom/android/apksig/SourceStampVerifier$Result;->addVerificationError(I[Ljava/lang/Object;)V

    return-object v0

    .line 201
    :cond_49
    invoke-virtual {v5}, Lcom/android/apksig/zip/ZipSections;->getZipCentralDirectoryOffset()J

    move-result-wide v9

    .line 198
    invoke-static {p1, v7, v9, v10}, Lcom/android/apksig/internal/zip/LocalFileRecord;->getUncompressedData(Lcom/android/apksig/util/DataSource;Lcom/android/apksig/internal/zip/CentralDirectoryRecord;J)[B

    move-result-object v7

    const/4 v9, 0x2

    if-eqz p2, :cond_6a

    .line 203
    invoke-static {v7}, Lcom/android/apksig/internal/apk/ApkSigningBlockUtilsLite;->toHex([B)Ljava/lang/String;

    move-result-object v10

    .line 205
    invoke-virtual {p2, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_6a

    new-array p1, v9, [Ljava/lang/Object;

    aput-object v10, p1, v3

    aput-object p2, p1, v2

    const/16 p2, 0x17

    .line 206
    invoke-virtual {v0, p2, p1}, Lcom/android/apksig/SourceStampVerifier$Result;->addVerificationError(I[Ljava/lang/Object;)V

    return-object v0

    .line 213
    :cond_6a
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 215
    iget v10, p0, Lcom/android/apksig/SourceStampVerifier;->mMaxSdkVersion:I
    :try_end_71
    .catch Lcom/android/apksig/apk/ApkFormatException; {:try_start_43 .. :try_end_71} :catch_f7
    .catch Ljava/io/IOException; {:try_start_43 .. :try_end_71} :catch_f5
    .catch Lcom/android/apksig/zip/ZipFormatException; {:try_start_43 .. :try_end_71} :catch_f3
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_43 .. :try_end_71} :catch_e8
    .catch Lcom/android/apksig/internal/apk/SignatureNotFoundException; {:try_start_43 .. :try_end_71} :catch_e0

    if-lt v10, v1, :cond_92

    const v10, -0xfac9740

    .line 218
    :try_start_76
    invoke-static {p1, v5, v10}, Lcom/android/apksig/internal/apk/ApkSigningBlockUtilsLite;->findSignature(Lcom/android/apksig/util/DataSource;Lcom/android/apksig/zip/ZipSections;I)Lcom/android/apksig/internal/apk/SignatureInfo;

    move-result-object v10
    :try_end_7a
    .catch Lcom/android/apksig/internal/apk/SignatureNotFoundException; {:try_start_76 .. :try_end_7a} :catch_7b
    .catch Lcom/android/apksig/apk/ApkFormatException; {:try_start_76 .. :try_end_7a} :catch_f7
    .catch Ljava/io/IOException; {:try_start_76 .. :try_end_7a} :catch_f5
    .catch Lcom/android/apksig/zip/ZipFormatException; {:try_start_76 .. :try_end_7a} :catch_f3
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_76 .. :try_end_7a} :catch_e8

    goto :goto_7c

    :catch_7b
    move-object v10, v8

    :goto_7c
    if-eqz v10, :cond_92

    .line 224
    :try_start_7e
    new-instance v11, Ljava/util/EnumMap;

    const-class v12, Lcom/android/apksig/internal/apk/ContentDigestAlgorithm;

    invoke-direct {v11, v12}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 226
    iget-object v10, v10, Lcom/android/apksig/internal/apk/SignatureInfo;->signatureBlock:Ljava/nio/ByteBuffer;

    const/4 v12, 0x3

    invoke-static {v10, v12, v11, v0}, Lcom/android/apksig/SourceStampVerifier;->parseSigners(Ljava/nio/ByteBuffer;ILjava/util/Map;Lcom/android/apksig/SourceStampVerifier$Result;)V

    .line 229
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 228
    invoke-interface {p2, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 233
    :cond_92
    iget v10, p0, Lcom/android/apksig/SourceStampVerifier;->mMaxSdkVersion:I

    if-lt v10, v6, :cond_bc

    iget v10, p0, Lcom/android/apksig/SourceStampVerifier;->mMinSdkVersion:I

    if-lt v10, v1, :cond_a0

    .line 234
    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result v10
    :try_end_9e
    .catch Lcom/android/apksig/apk/ApkFormatException; {:try_start_7e .. :try_end_9e} :catch_f7
    .catch Ljava/io/IOException; {:try_start_7e .. :try_end_9e} :catch_f5
    .catch Lcom/android/apksig/zip/ZipFormatException; {:try_start_7e .. :try_end_9e} :catch_f3
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_7e .. :try_end_9e} :catch_e8
    .catch Lcom/android/apksig/internal/apk/SignatureNotFoundException; {:try_start_7e .. :try_end_9e} :catch_e0

    if-eqz v10, :cond_bc

    :cond_a0
    const v10, 0x7109871a

    .line 237
    :try_start_a3
    invoke-static {p1, v5, v10}, Lcom/android/apksig/internal/apk/ApkSigningBlockUtilsLite;->findSignature(Lcom/android/apksig/util/DataSource;Lcom/android/apksig/zip/ZipSections;I)Lcom/android/apksig/internal/apk/SignatureInfo;

    move-result-object v8
    :try_end_a7
    .catch Lcom/android/apksig/internal/apk/SignatureNotFoundException; {:try_start_a3 .. :try_end_a7} :catch_a7
    .catch Lcom/android/apksig/apk/ApkFormatException; {:try_start_a3 .. :try_end_a7} :catch_f7
    .catch Ljava/io/IOException; {:try_start_a3 .. :try_end_a7} :catch_f5
    .catch Lcom/android/apksig/zip/ZipFormatException; {:try_start_a3 .. :try_end_a7} :catch_f3
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_a3 .. :try_end_a7} :catch_e8

    :catch_a7
    if-eqz v8, :cond_bc

    .line 243
    :try_start_a9
    new-instance v10, Ljava/util/EnumMap;

    const-class v11, Lcom/android/apksig/internal/apk/ContentDigestAlgorithm;

    invoke-direct {v10, v11}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 245
    iget-object v8, v8, Lcom/android/apksig/internal/apk/SignatureInfo;->signatureBlock:Ljava/nio/ByteBuffer;

    invoke-static {v8, v9, v10, v0}, Lcom/android/apksig/SourceStampVerifier;->parseSigners(Ljava/nio/ByteBuffer;ILjava/util/Map;Lcom/android/apksig/SourceStampVerifier$Result;)V

    .line 248
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 247
    invoke-interface {p2, v8, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 252
    :cond_bc
    iget v8, p0, Lcom/android/apksig/SourceStampVerifier;->mMinSdkVersion:I

    if-lt v8, v6, :cond_c6

    .line 253
    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_d1

    .line 255
    :cond_c6
    invoke-static {v4, p1, v5, v0}, Lcom/android/apksig/SourceStampVerifier;->getApkContentDigestFromV1SigningScheme(Ljava/util/List;Lcom/android/apksig/util/DataSource;Lcom/android/apksig/zip/ZipSections;Lcom/android/apksig/SourceStampVerifier$Result;)Ljava/util/Map;

    move-result-object v4

    .line 256
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {p2, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 260
    :cond_d1
    iget v8, p0, Lcom/android/apksig/SourceStampVerifier;->mMinSdkVersion:I

    iget v9, p0, Lcom/android/apksig/SourceStampVerifier;->mMaxSdkVersion:I

    move-object v4, p1

    move-object v6, v7

    move-object v7, p2

    .line 261
    invoke-static/range {v4 .. v9}, Lcom/android/apksig/internal/apk/stamp/V2SourceStampVerifier;->verify(Lcom/android/apksig/util/DataSource;Lcom/android/apksig/zip/ZipSections;[BLjava/util/Map;II)Lcom/android/apksig/internal/apk/ApkSigResult;

    move-result-object p1

    .line 268
    invoke-static {v0, p1}, Lcom/android/apksig/SourceStampVerifier$Result;->access$000(Lcom/android/apksig/SourceStampVerifier$Result;Lcom/android/apksig/internal/apk/ApkSigResult;)V
    :try_end_df
    .catch Lcom/android/apksig/apk/ApkFormatException; {:try_start_a9 .. :try_end_df} :catch_f7
    .catch Ljava/io/IOException; {:try_start_a9 .. :try_end_df} :catch_f5
    .catch Lcom/android/apksig/zip/ZipFormatException; {:try_start_a9 .. :try_end_df} :catch_f3
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_a9 .. :try_end_df} :catch_e8
    .catch Lcom/android/apksig/internal/apk/SignatureNotFoundException; {:try_start_a9 .. :try_end_df} :catch_e0

    return-object v0

    :catch_e0
    const/16 p1, 0x1e

    new-array p2, v3, [Ljava/lang/Object;

    .line 275
    invoke-virtual {v0, p1, p2}, Lcom/android/apksig/SourceStampVerifier$Result;->addVerificationError(I[Ljava/lang/Object;)V

    goto :goto_ff

    :catch_e8
    move-exception p1

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v3

    const/16 p1, 0x1d

    .line 273
    invoke-virtual {v0, p1, p2}, Lcom/android/apksig/SourceStampVerifier$Result;->addVerificationError(I[Ljava/lang/Object;)V

    goto :goto_ff

    :catch_f3
    move-exception p1

    goto :goto_f8

    :catch_f5
    move-exception p1

    goto :goto_f8

    :catch_f7
    move-exception p1

    :goto_f8
    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v3

    .line 271
    invoke-virtual {v0, v1, p2}, Lcom/android/apksig/SourceStampVerifier$Result;->addVerificationError(I[Ljava/lang/Object;)V

    :goto_ff
    return-object v0
.end method


# virtual methods
.method public verifySourceStamp()Lcom/android/apksig/SourceStampVerifier$Result;
    .registers 2

    const/4 v0, 0x0

    .line 111
    invoke-virtual {p0, v0}, Lcom/android/apksig/SourceStampVerifier;->verifySourceStamp(Ljava/lang/String;)Lcom/android/apksig/SourceStampVerifier$Result;

    move-result-object v0

    return-object v0
.end method

.method public verifySourceStamp(Ljava/lang/String;)Lcom/android/apksig/SourceStampVerifier$Result;
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "expectedCertDigest"
        }
    .end annotation

    const/4 v0, 0x0

    .line 130
    :try_start_1
    iget-object v1, p0, Lcom/android/apksig/SourceStampVerifier;->mApkDataSource:Lcom/android/apksig/util/DataSource;

    if-eqz v1, :cond_6

    goto :goto_20

    .line 132
    :cond_6
    iget-object v1, p0, Lcom/android/apksig/SourceStampVerifier;->mApkFile:Ljava/io/File;

    if-eqz v1, :cond_30

    .line 133
    new-instance v1, Ljava/io/RandomAccessFile;

    iget-object v2, p0, Lcom/android/apksig/SourceStampVerifier;->mApkFile:Ljava/io/File;

    const-string v3, "r"

    invoke-direct {v1, v2, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_13} :catch_3a
    .catchall {:try_start_1 .. :try_end_13} :catchall_38

    .line 135
    :try_start_13
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    invoke-static {v1, v4, v5, v2, v3}, Lcom/android/apksig/util/DataSources;->asDataSource(Ljava/io/RandomAccessFile;JJ)Lcom/android/apksig/util/DataSource;

    move-result-object v0
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_1d} :catch_2d
    .catchall {:try_start_13 .. :try_end_1d} :catchall_2a

    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    .line 139
    :goto_20
    :try_start_20
    invoke-direct {p0, v1, p1}, Lcom/android/apksig/SourceStampVerifier;->verifySourceStamp(Lcom/android/apksig/util/DataSource;Ljava/lang/String;)Lcom/android/apksig/SourceStampVerifier$Result;

    move-result-object p1
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_24} :catch_3a
    .catchall {:try_start_20 .. :try_end_24} :catchall_38

    if-eqz v0, :cond_29

    .line 147
    :try_start_26
    invoke-interface {v0}, Ljava/io/Closeable;->close()V
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_29} :catch_29

    :catch_29
    :cond_29
    return-object p1

    :catchall_2a
    move-exception p1

    move-object v0, v1

    goto :goto_51

    :catch_2d
    move-exception p1

    move-object v0, v1

    goto :goto_3b

    .line 137
    :cond_30
    :try_start_30
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "APK not provided"

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_38
    .catch Ljava/io/IOException; {:try_start_30 .. :try_end_38} :catch_3a
    .catchall {:try_start_30 .. :try_end_38} :catchall_38

    :catchall_38
    move-exception p1

    goto :goto_51

    :catch_3a
    move-exception p1

    .line 141
    :goto_3b
    :try_start_3b
    new-instance v1, Lcom/android/apksig/SourceStampVerifier$Result;

    invoke-direct {v1}, Lcom/android/apksig/SourceStampVerifier$Result;-><init>()V

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/16 p1, 0x1d

    .line 142
    invoke-virtual {v1, p1, v2}, Lcom/android/apksig/SourceStampVerifier$Result;->addVerificationError(I[Ljava/lang/Object;)V
    :try_end_4b
    .catchall {:try_start_3b .. :try_end_4b} :catchall_38

    if-eqz v0, :cond_50

    .line 147
    :try_start_4d
    invoke-interface {v0}, Ljava/io/Closeable;->close()V
    :try_end_50
    .catch Ljava/io/IOException; {:try_start_4d .. :try_end_50} :catch_50

    :catch_50
    :cond_50
    return-object v1

    :goto_51
    if-eqz v0, :cond_56

    :try_start_53
    invoke-interface {v0}, Ljava/io/Closeable;->close()V
    :try_end_56
    .catch Ljava/io/IOException; {:try_start_53 .. :try_end_56} :catch_56

    .line 151
    :catch_56
    :cond_56
    throw p1
.end method

###### Class com.android.apksig.SourceStampVerifier.AnonymousClass1 (com.android.apksig.SourceStampVerifier$1)
.class synthetic Lcom/android/apksig/SourceStampVerifier$1;
.super Ljava/lang/Object;
.source "SourceStampVerifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/SourceStampVerifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class com.android.apksig.SourceStampVerifier.Builder (com.android.apksig.SourceStampVerifier$Builder)
.class public Lcom/android/apksig/SourceStampVerifier$Builder;
.super Ljava/lang/Object;
.source "SourceStampVerifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/SourceStampVerifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private final mApkDataSource:Lcom/android/apksig/util/DataSource;

.field private final mApkFile:Ljava/io/File;

.field private mMaxSdkVersion:I

.field private mMinSdkVersion:I


# direct methods
.method public constructor <init>(Lcom/android/apksig/util/DataSource;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "apk"
        }
    .end annotation

    .line 860
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 841
    iput v0, p0, Lcom/android/apksig/SourceStampVerifier$Builder;->mMinSdkVersion:I

    const v0, 0x7fffffff

    .line 842
    iput v0, p0, Lcom/android/apksig/SourceStampVerifier$Builder;->mMaxSdkVersion:I

    if-eqz p1, :cond_13

    .line 864
    iput-object p1, p0, Lcom/android/apksig/SourceStampVerifier$Builder;->mApkDataSource:Lcom/android/apksig/util/DataSource;

    const/4 p1, 0x0

    .line 865
    iput-object p1, p0, Lcom/android/apksig/SourceStampVerifier$Builder;->mApkFile:Ljava/io/File;

    return-void

    .line 862
    :cond_13
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "apk == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "apk"
        }
    .end annotation

    .line 848
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 841
    iput v0, p0, Lcom/android/apksig/SourceStampVerifier$Builder;->mMinSdkVersion:I

    const v0, 0x7fffffff

    .line 842
    iput v0, p0, Lcom/android/apksig/SourceStampVerifier$Builder;->mMaxSdkVersion:I

    if-eqz p1, :cond_13

    .line 852
    iput-object p1, p0, Lcom/android/apksig/SourceStampVerifier$Builder;->mApkFile:Ljava/io/File;

    const/4 p1, 0x0

    .line 853
    iput-object p1, p0, Lcom/android/apksig/SourceStampVerifier$Builder;->mApkDataSource:Lcom/android/apksig/util/DataSource;

    return-void

    .line 850
    :cond_13
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "apk == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public build()Lcom/android/apksig/SourceStampVerifier;
    .registers 8

    .line 904
    new-instance v6, Lcom/android/apksig/SourceStampVerifier;

    iget-object v1, p0, Lcom/android/apksig/SourceStampVerifier$Builder;->mApkFile:Ljava/io/File;

    iget-object v2, p0, Lcom/android/apksig/SourceStampVerifier$Builder;->mApkDataSource:Lcom/android/apksig/util/DataSource;

    iget v3, p0, Lcom/android/apksig/SourceStampVerifier$Builder;->mMinSdkVersion:I

    iget v4, p0, Lcom/android/apksig/SourceStampVerifier$Builder;->mMaxSdkVersion:I

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/android/apksig/SourceStampVerifier;-><init>(Ljava/io/File;Lcom/android/apksig/util/DataSource;IILcom/android/apksig/SourceStampVerifier$1;)V

    return-object v6
.end method

.method public setMaxCheckedPlatformVersion(I)Lcom/android/apksig/SourceStampVerifier$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "maxSdkVersion"
        }
    .end annotation

    .line 895
    iput p1, p0, Lcom/android/apksig/SourceStampVerifier$Builder;->mMaxSdkVersion:I

    return-object p0
.end method

.method public setMinCheckedPlatformVersion(I)Lcom/android/apksig/SourceStampVerifier$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "minSdkVersion"
        }
    .end annotation

    .line 879
    iput p1, p0, Lcom/android/apksig/SourceStampVerifier$Builder;->mMinSdkVersion:I

    return-object p0
.end method

###### Class com.android.apksig.SourceStampVerifier.Result (com.android.apksig.SourceStampVerifier$Result)
.class public Lcom/android/apksig/SourceStampVerifier$Result;
.super Ljava/lang/Object;
.source "SourceStampVerifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/SourceStampVerifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Result"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;,
        Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;
    }
.end annotation


# instance fields
.field private final mAllSchemeSigners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mErrors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation
.end field

.field private mSourceStampInfo:Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;

.field private final mV1SchemeSigners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final mV2SchemeSigners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final mV3SchemeSigners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mVerified:Z

.field private final mWarnings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 6

    .line 505
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 506
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mV1SchemeSigners:Ljava/util/List;

    .line 507
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mV2SchemeSigners:Ljava/util/List;

    .line 508
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mV3SchemeSigners:Ljava/util/List;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/util/List;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object v2, v3, v0

    .line 509
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mAllSchemeSigners:Ljava/util/List;

    .line 513
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mErrors:Ljava/util/List;

    .line 514
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mWarnings:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/android/apksig/SourceStampVerifier$Result;Lcom/android/apksig/internal/apk/ApkSigResult;)V
    .registers 2

    .line 505
    invoke-direct {p0, p1}, Lcom/android/apksig/SourceStampVerifier$Result;->mergeFrom(Lcom/android/apksig/internal/apk/ApkSigResult;)V

    return-void
.end method

.method static synthetic access$100(Lcom/android/apksig/SourceStampVerifier$Result;Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;)V
    .registers 2

    .line 505
    invoke-direct {p0, p1}, Lcom/android/apksig/SourceStampVerifier$Result;->addV2Signer(Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;)V

    return-void
.end method

.method static synthetic access$200(Lcom/android/apksig/SourceStampVerifier$Result;Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;)V
    .registers 2

    .line 505
    invoke-direct {p0, p1}, Lcom/android/apksig/SourceStampVerifier$Result;->addV3Signer(Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;)V

    return-void
.end method

.method static synthetic access$300(Lcom/android/apksig/SourceStampVerifier$Result;Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;)V
    .registers 2

    .line 505
    invoke-direct {p0, p1}, Lcom/android/apksig/SourceStampVerifier$Result;->addV1Signer(Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;)V

    return-void
.end method

.method private addV1Signer(Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "signerInfo"
        }
    .end annotation

    .line 527
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mV1SchemeSigners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private addV2Signer(Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "signerInfo"
        }
    .end annotation

    .line 531
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mV2SchemeSigners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private addV3Signer(Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "signerInfo"
        }
    .end annotation

    .line 535
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mV3SchemeSigners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private mergeFrom(Lcom/android/apksig/internal/apk/ApkSigResult;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "source"
        }
    .end annotation

    .line 546
    iget v0, p1, Lcom/android/apksig/internal/apk/ApkSigResult;->signatureSchemeVersion:I

    if-nez v0, :cond_22

    .line 548
    iget-boolean v0, p1, Lcom/android/apksig/internal/apk/ApkSigResult;->verified:Z

    iput-boolean v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mVerified:Z

    .line 549
    iget-object v0, p1, Lcom/android/apksig/internal/apk/ApkSigResult;->mSigners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_21

    .line 550
    new-instance v0, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;

    iget-object p1, p1, Lcom/android/apksig/internal/apk/ApkSigResult;->mSigners:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/apksig/internal/apk/ApkSignerInfo;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;-><init>(Lcom/android/apksig/internal/apk/ApkSignerInfo;Lcom/android/apksig/SourceStampVerifier$1;)V

    iput-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mSourceStampInfo:Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;

    :cond_21
    return-void

    .line 554
    :cond_22
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown ApkSigResult Signing Block Scheme Id "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lcom/android/apksig/internal/apk/ApkSigResult;->signatureSchemeVersion:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method varargs addVerificationError(I[Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "errorId",
            "params"
        }
    .end annotation

    .line 519
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mErrors:Ljava/util/List;

    new-instance v1, Lcom/android/apksig/ApkVerificationIssue;

    invoke-direct {v1, p1, p2}, Lcom/android/apksig/ApkVerificationIssue;-><init>(I[Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method varargs addVerificationWarning(I[Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "warningId",
            "params"
        }
    .end annotation

    .line 523
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mWarnings:Ljava/util/List;

    new-instance v1, Lcom/android/apksig/ApkVerificationIssue;

    invoke-direct {v1, p1, p2}, Lcom/android/apksig/ApkVerificationIssue;-><init>(I[Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public containsErrors()Z
    .registers 5

    .line 599
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mErrors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_a

    return v1

    .line 602
    :cond_a
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mAllSchemeSigners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 603
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_10

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;

    .line 604
    invoke-virtual {v3}, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->containsErrors()Z

    move-result v3

    if-eqz v3, :cond_20

    return v1

    .line 609
    :cond_33
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mSourceStampInfo:Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;

    if-eqz v0, :cond_3e

    .line 610
    invoke-virtual {v0}, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->containsErrors()Z

    move-result v0

    if-eqz v0, :cond_3e

    return v1

    :cond_3e
    const/4 v0, 0x0

    return v0
.end method

.method public getAllErrors()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation

    .line 636
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 637
    iget-object v1, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mErrors:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 639
    iget-object v1, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mAllSchemeSigners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 640
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_10

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;

    .line 641
    invoke-virtual {v3}, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->getErrors()Ljava/util/List;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_20

    .line 644
    :cond_34
    iget-object v1, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mSourceStampInfo:Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;

    if-eqz v1, :cond_3f

    .line 645
    invoke-virtual {v1}, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->getErrors()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_3f
    return-object v0
.end method

.method public getAllWarnings()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation

    .line 655
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 656
    iget-object v1, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mWarnings:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 658
    iget-object v1, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mAllSchemeSigners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 659
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_10

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;

    .line 660
    invoke-virtual {v3}, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->getWarnings()Ljava/util/List;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_20

    .line 663
    :cond_34
    iget-object v1, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mSourceStampInfo:Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;

    if-eqz v1, :cond_3f

    .line 664
    invoke-virtual {v1}, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->getWarnings()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_3f
    return-object v0
.end method

.method public getErrors()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation

    .line 621
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mErrors:Ljava/util/List;

    return-object v0
.end method

.method public getSourceStampInfo()Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;
    .registers 2

    .line 590
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mSourceStampInfo:Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;

    return-object v0
.end method

.method public getV1SchemeSigners()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;",
            ">;"
        }
    .end annotation

    .line 565
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mV1SchemeSigners:Ljava/util/List;

    return-object v0
.end method

.method public getV2SchemeSigners()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;",
            ">;"
        }
    .end annotation

    .line 573
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mV2SchemeSigners:Ljava/util/List;

    return-object v0
.end method

.method public getV3SchemeSigners()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;",
            ">;"
        }
    .end annotation

    .line 581
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mV3SchemeSigners:Ljava/util/List;

    return-object v0
.end method

.method public getWarnings()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation

    .line 628
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mWarnings:Ljava/util/List;

    return-object v0
.end method

.method public isVerified()Z
    .registers 2

    .line 542
    iget-boolean v0, p0, Lcom/android/apksig/SourceStampVerifier$Result;->mVerified:Z

    return v0
.end method

###### Class com.android.apksig.SourceStampVerifier.Result.SignerInfo (com.android.apksig.SourceStampVerifier$Result$SignerInfo)
.class public Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;
.super Ljava/lang/Object;
.source "SourceStampVerifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/SourceStampVerifier$Result;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SignerInfo"
.end annotation


# instance fields
.field private final mErrors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation
.end field

.field private mSigningCertificate:Ljava/security/cert/X509Certificate;

.field private final mWarnings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 673
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 675
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mErrors:Ljava/util/List;

    .line 676
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mWarnings:Ljava/util/List;

    return-void
.end method


# virtual methods
.method varargs addVerificationError(I[Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "errorId",
            "params"
        }
    .end annotation

    .line 683
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mErrors:Ljava/util/List;

    new-instance v1, Lcom/android/apksig/ApkVerificationIssue;

    invoke-direct {v1, p1, p2}, Lcom/android/apksig/ApkVerificationIssue;-><init>(I[Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method varargs addVerificationWarning(I[Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "warningId",
            "params"
        }
    .end annotation

    .line 687
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mWarnings:Ljava/util/List;

    new-instance v1, Lcom/android/apksig/ApkVerificationIssue;

    invoke-direct {v1, p1, p2}, Lcom/android/apksig/ApkVerificationIssue;-><init>(I[Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public containsErrors()Z
    .registers 2

    .line 718
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mErrors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getErrors()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation

    .line 702
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mErrors:Ljava/util/List;

    return-object v0
.end method

.method public getSigningCertificate()Ljava/security/cert/X509Certificate;
    .registers 2

    .line 694
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mSigningCertificate:Ljava/security/cert/X509Certificate;

    return-object v0
.end method

.method public getWarnings()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation

    .line 710
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mWarnings:Ljava/util/List;

    return-object v0
.end method

.method setSigningCertificate(Ljava/security/cert/X509Certificate;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "signingCertificate"
        }
    .end annotation

    .line 679
    iput-object p1, p0, Lcom/android/apksig/SourceStampVerifier$Result$SignerInfo;->mSigningCertificate:Ljava/security/cert/X509Certificate;

    return-void
.end method

###### Class com.android.apksig.SourceStampVerifier.Result.SourceStampInfo (com.android.apksig.SourceStampVerifier$Result$SourceStampInfo)
.class public Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;
.super Ljava/lang/Object;
.source "SourceStampVerifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/SourceStampVerifier$Result;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SourceStampInfo"
.end annotation


# static fields
.field private static final mWarningsAsErrors:Z = true


# instance fields
.field private final mCertificateLineage:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/security/cert/X509Certificate;",
            ">;"
        }
    .end annotation
.end field

.field private final mCertificates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/security/cert/X509Certificate;",
            ">;"
        }
    .end annotation
.end field

.field private final mErrors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation
.end field

.field private final mInfoMessages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation
.end field

.field private final mTimestamp:J

.field private final mWarnings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Lcom/android/apksig/internal/apk/ApkSignerInfo;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "result"
        }
    .end annotation

    .line 745
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 730
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->mErrors:Ljava/util/List;

    .line 731
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->mWarnings:Ljava/util/List;

    .line 732
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->mInfoMessages:Ljava/util/List;

    .line 746
    iget-object v3, p1, Lcom/android/apksig/internal/apk/ApkSignerInfo;->certs:Ljava/util/List;

    iput-object v3, p0, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->mCertificates:Ljava/util/List;

    .line 747
    iget-object v3, p1, Lcom/android/apksig/internal/apk/ApkSignerInfo;->certificateLineage:Ljava/util/List;

    iput-object v3, p0, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->mCertificateLineage:Ljava/util/List;

    .line 748
    invoke-virtual {p1}, Lcom/android/apksig/internal/apk/ApkSignerInfo;->getErrors()Ljava/util/List;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 749
    invoke-virtual {p1}, Lcom/android/apksig/internal/apk/ApkSignerInfo;->getWarnings()Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 750
    invoke-virtual {p1}, Lcom/android/apksig/internal/apk/ApkSignerInfo;->getInfoMessages()Ljava/util/List;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 751
    iget-wide v0, p1, Lcom/android/apksig/internal/apk/ApkSignerInfo;->timestamp:J

    iput-wide v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->mTimestamp:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/apksig/internal/apk/ApkSignerInfo;Lcom/android/apksig/SourceStampVerifier$1;)V
    .registers 3

    .line 726
    invoke-direct {p0, p1}, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;-><init>(Lcom/android/apksig/internal/apk/ApkSignerInfo;)V

    return-void
.end method


# virtual methods
.method public containsErrors()Z
    .registers 2

    .line 778
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->mErrors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->mWarnings:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v0, 0x1

    :goto_14
    return v0
.end method

.method public containsInfoMessages()Z
    .registers 2

    .line 786
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->mInfoMessages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getCertificate()Ljava/security/cert/X509Certificate;
    .registers 3

    .line 762
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->mCertificates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    goto :goto_13

    :cond_a
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->mCertificates:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/security/cert/X509Certificate;

    :goto_13
    return-object v0
.end method

.method public getCertificatesInLineage()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/security/cert/X509Certificate;",
            ">;"
        }
    .end annotation

    .line 771
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->mCertificateLineage:Ljava/util/List;

    return-object v0
.end method

.method public getErrors()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation

    .line 797
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 798
    iget-object v1, p0, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->mErrors:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 799
    iget-object v1, p0, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->mWarnings:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public getInfoMessages()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation

    .line 816
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->mInfoMessages:Ljava/util/List;

    return-object v0
.end method

.method public getTimestampEpochSeconds()J
    .registers 3

    .line 824
    iget-wide v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->mTimestamp:J

    return-wide v0
.end method

.method public getWarnings()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/apksig/ApkVerificationIssue;",
            ">;"
        }
    .end annotation

    .line 808
    iget-object v0, p0, Lcom/android/apksig/SourceStampVerifier$Result$SourceStampInfo;->mWarnings:Ljava/util/List;

    return-object v0
.end method
