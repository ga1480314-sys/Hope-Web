###### Class com.sun.mail.auth.Ntlm (com.sun.mail.auth.Ntlm)
.class public Lcom/sun/mail/auth/Ntlm;
.super Ljava/lang/Object;
.source "Ntlm.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final HIRESPONSERVERSION:B = 0x1t

.field private static final NTLMSSP_NEGOTIATE_128:I = 0x20000000

.field private static final NTLMSSP_NEGOTIATE_56:I = -0x80000000

.field private static final NTLMSSP_NEGOTIATE_ALWAYS_SIGN:I = 0x8000

.field private static final NTLMSSP_NEGOTIATE_DATAGRAM:I = 0x40

.field private static final NTLMSSP_NEGOTIATE_EXTENDED_SESSIONSECURITY:I = 0x80000

.field private static final NTLMSSP_NEGOTIATE_IDENTIFY:I = 0x100000

.field private static final NTLMSSP_NEGOTIATE_KEY_EXCH:I = 0x40000000

.field private static final NTLMSSP_NEGOTIATE_LM_KEY:I = 0x80

.field private static final NTLMSSP_NEGOTIATE_NTLM:I = 0x200

.field private static final NTLMSSP_NEGOTIATE_OEM:I = 0x2

.field private static final NTLMSSP_NEGOTIATE_OEM_DOMAIN_SUPPLIED:I = 0x1000

.field private static final NTLMSSP_NEGOTIATE_OEM_WORKSTATION_SUPPLIED:I = 0x2000

.field private static final NTLMSSP_NEGOTIATE_SEAL:I = 0x20

.field private static final NTLMSSP_NEGOTIATE_SIGN:I = 0x10

.field private static final NTLMSSP_NEGOTIATE_TARGET_INFO:I = 0x800000

.field private static final NTLMSSP_NEGOTIATE_UNICODE:I = 0x1

.field private static final NTLMSSP_NEGOTIATE_VERSION:I = 0x2000000

.field private static final NTLMSSP_REQUEST_NON_NT_SESSION_KEY:I = 0x400000

.field private static final NTLMSSP_REQUEST_TARGET:I = 0x4

.field private static final NTLMSSP_TARGET_TYPE_DOMAIN:I = 0x10000

.field private static final NTLMSSP_TARGET_TYPE_SERVER:I = 0x20000

.field private static final RESPONSERVERSION:B = 0x1t

.field private static final Z4:[B

.field private static final Z6:[B

.field private static hex:[C


# instance fields
.field private cipher:Ljavax/crypto/Cipher;

.field private fac:Ljavax/crypto/SecretKeyFactory;

.field private hmac:Ljavax/crypto/Mac;

.field private hostname:Ljava/lang/String;

.field private logger:Lcom/sun/mail/util/MailLogger;

.field private md4:Lcom/sun/mail/auth/MD4;

.field private ntdomain:Ljava/lang/String;

.field private password:Ljava/lang/String;

.field private type1:[B

.field private type3:[B

.field private username:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x6

    new-array v0, v0, [B

    .line 94
    fill-array-data v0, :array_1a

    sput-object v0, Lcom/sun/mail/auth/Ntlm;->Z6:[B

    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 95
    fill-array-data v0, :array_22

    sput-object v0, Lcom/sun/mail/auth/Ntlm;->Z4:[B

    const/16 v0, 0x10

    new-array v0, v0, [C

    .line 489
    fill-array-data v0, :array_28

    sput-object v0, Lcom/sun/mail/auth/Ntlm;->hex:[C

    return-void

    :array_1a
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    nop

    :array_22
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_28
    .array-data 2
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
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sun/mail/util/MailLogger;)V
    .registers 9

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2e

    .line 130
    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_11

    .line 132
    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    :cond_11
    const/16 v0, 0x5c

    .line 134
    invoke-virtual {p3, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-eq v0, v2, :cond_2a

    .line 136
    invoke-virtual {p3, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    add-int/lit8 v0, v0, 0x1

    .line 137
    invoke-virtual {p3, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    goto :goto_2e

    :cond_2a
    if-nez p1, :cond_2e

    const-string p1, ""

    .line 141
    :cond_2e
    :goto_2e
    iput-object p1, p0, Lcom/sun/mail/auth/Ntlm;->ntdomain:Ljava/lang/String;

    .line 142
    iput-object p2, p0, Lcom/sun/mail/auth/Ntlm;->hostname:Ljava/lang/String;

    .line 143
    iput-object p3, p0, Lcom/sun/mail/auth/Ntlm;->username:Ljava/lang/String;

    .line 144
    iput-object p4, p0, Lcom/sun/mail/auth/Ntlm;->password:Ljava/lang/String;

    .line 145
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string p2, "DEBUG NTLM"

    invoke-virtual {p5, p1, p2}, Lcom/sun/mail/util/MailLogger;->getLogger(Ljava/lang/Class;Ljava/lang/String;)Lcom/sun/mail/util/MailLogger;

    move-result-object p1

    iput-object p1, p0, Lcom/sun/mail/auth/Ntlm;->logger:Lcom/sun/mail/util/MailLogger;

    .line 146
    invoke-direct {p0}, Lcom/sun/mail/auth/Ntlm;->init0()V

    return-void
.end method

.method private calcLMHash()[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    const/16 v0, 0x8

    new-array v1, v0, [B

    .line 249
    fill-array-data v1, :array_6a

    .line 252
    :try_start_7
    iget-object v2, p0, Lcom/sun/mail/auth/Ntlm;->password:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "iso-8859-1"

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2
    :try_end_15
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_7 .. :try_end_15} :catch_16

    goto :goto_17

    :catch_16
    const/4 v2, 0x0

    :goto_17
    const/16 v3, 0xe

    new-array v4, v3, [B

    .line 258
    iget-object v5, p0, Lcom/sun/mail/auth/Ntlm;->password:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-le v5, v3, :cond_24

    goto :goto_25

    :cond_24
    move v3, v5

    :goto_25
    const/4 v5, 0x0

    .line 261
    invoke-static {v2, v5, v4, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 263
    new-instance v2, Ljavax/crypto/spec/DESKeySpec;

    invoke-direct {p0, v4, v5}, Lcom/sun/mail/auth/Ntlm;->makeDesKey([BI)[B

    move-result-object v3

    invoke-direct {v2, v3}, Ljavax/crypto/spec/DESKeySpec;-><init>([B)V

    .line 264
    new-instance v3, Ljavax/crypto/spec/DESKeySpec;

    const/4 v6, 0x7

    invoke-direct {p0, v4, v6}, Lcom/sun/mail/auth/Ntlm;->makeDesKey([BI)[B

    move-result-object v4

    invoke-direct {v3, v4}, Ljavax/crypto/spec/DESKeySpec;-><init>([B)V

    .line 266
    iget-object v4, p0, Lcom/sun/mail/auth/Ntlm;->fac:Ljavax/crypto/SecretKeyFactory;

    invoke-virtual {v4, v2}, Ljavax/crypto/SecretKeyFactory;->generateSecret(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;

    move-result-object v2

    .line 267
    iget-object v4, p0, Lcom/sun/mail/auth/Ntlm;->fac:Ljavax/crypto/SecretKeyFactory;

    invoke-virtual {v4, v3}, Ljavax/crypto/SecretKeyFactory;->generateSecret(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;

    move-result-object v3

    .line 268
    iget-object v4, p0, Lcom/sun/mail/auth/Ntlm;->cipher:Ljavax/crypto/Cipher;

    const/4 v6, 0x1

    invoke-virtual {v4, v6, v2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 269
    iget-object v2, p0, Lcom/sun/mail/auth/Ntlm;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v2, v1, v5, v0}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object v2

    .line 270
    iget-object v4, p0, Lcom/sun/mail/auth/Ntlm;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v4, v6, v3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 271
    iget-object v3, p0, Lcom/sun/mail/auth/Ntlm;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v3, v1, v5, v0}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object v1

    const/16 v3, 0x15

    new-array v3, v3, [B

    .line 274
    invoke-static {v2, v5, v3, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 275
    invoke-static {v1, v5, v3, v0, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v3

    :array_6a
    .array-data 1
        0x4bt
        0x47t
        0x53t
        0x21t
        0x40t
        0x23t
        0x24t
        0x25t
    .end array-data
.end method

.method private calcNTHash()[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 282
    :try_start_0
    iget-object v0, p0, Lcom/sun/mail/auth/Ntlm;->password:Ljava/lang/String;

    const-string v1, "UnicodeLittleUnmarked"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0
    :try_end_8
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_8} :catch_9

    goto :goto_a

    :catch_9
    const/4 v0, 0x0

    .line 286
    :goto_a
    iget-object v1, p0, Lcom/sun/mail/auth/Ntlm;->md4:Lcom/sun/mail/auth/MD4;

    invoke-virtual {v1, v0}, Lcom/sun/mail/auth/MD4;->digest([B)[B

    move-result-object v0

    const/16 v1, 0x15

    new-array v1, v1, [B

    const/16 v2, 0x10

    const/4 v3, 0x0

    .line 288
    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

.method private calcResponse([B[B)[B
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 300
    new-instance v0, Ljavax/crypto/spec/DESKeySpec;

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1}, Lcom/sun/mail/auth/Ntlm;->makeDesKey([BI)[B

    move-result-object v2

    invoke-direct {v0, v2}, Ljavax/crypto/spec/DESKeySpec;-><init>([B)V

    .line 301
    new-instance v2, Ljavax/crypto/spec/DESKeySpec;

    const/4 v3, 0x7

    invoke-direct {p0, p1, v3}, Lcom/sun/mail/auth/Ntlm;->makeDesKey([BI)[B

    move-result-object v3

    invoke-direct {v2, v3}, Ljavax/crypto/spec/DESKeySpec;-><init>([B)V

    .line 302
    new-instance v3, Ljavax/crypto/spec/DESKeySpec;

    const/16 v4, 0xe

    invoke-direct {p0, p1, v4}, Lcom/sun/mail/auth/Ntlm;->makeDesKey([BI)[B

    move-result-object p1

    invoke-direct {v3, p1}, Ljavax/crypto/spec/DESKeySpec;-><init>([B)V

    .line 303
    iget-object p1, p0, Lcom/sun/mail/auth/Ntlm;->fac:Ljavax/crypto/SecretKeyFactory;

    invoke-virtual {p1, v0}, Ljavax/crypto/SecretKeyFactory;->generateSecret(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;

    move-result-object p1

    .line 304
    iget-object v0, p0, Lcom/sun/mail/auth/Ntlm;->fac:Ljavax/crypto/SecretKeyFactory;

    invoke-virtual {v0, v2}, Ljavax/crypto/SecretKeyFactory;->generateSecret(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;

    move-result-object v0

    .line 305
    iget-object v2, p0, Lcom/sun/mail/auth/Ntlm;->fac:Ljavax/crypto/SecretKeyFactory;

    invoke-virtual {v2, v3}, Ljavax/crypto/SecretKeyFactory;->generateSecret(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;

    move-result-object v2

    .line 306
    iget-object v3, p0, Lcom/sun/mail/auth/Ntlm;->cipher:Ljavax/crypto/Cipher;

    const/4 v4, 0x1

    invoke-virtual {v3, v4, p1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 307
    iget-object p1, p0, Lcom/sun/mail/auth/Ntlm;->cipher:Ljavax/crypto/Cipher;

    const/16 v3, 0x8

    invoke-virtual {p1, p2, v1, v3}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object p1

    .line 308
    iget-object v5, p0, Lcom/sun/mail/auth/Ntlm;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v5, v4, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 309
    iget-object v0, p0, Lcom/sun/mail/auth/Ntlm;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v0, p2, v1, v3}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object v0

    .line 310
    iget-object v5, p0, Lcom/sun/mail/auth/Ntlm;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v5, v4, v2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 311
    iget-object v2, p0, Lcom/sun/mail/auth/Ntlm;->cipher:Ljavax/crypto/Cipher;

    invoke-virtual {v2, p2, v1, v3}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object p2

    const/16 v2, 0x18

    new-array v2, v2, [B

    .line 313
    invoke-static {p1, v1, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 314
    invoke-static {v0, v1, v2, v3, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 p1, 0x10

    .line 315
    invoke-static {p2, v1, v2, p1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

.method private calcV2Response([B[B[B)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 327
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sun/mail/auth/Ntlm;->username:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/sun/mail/auth/Ntlm;->ntdomain:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UnicodeLittleUnmarked"

    .line 328
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0
    :try_end_21
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_21} :catch_22

    goto :goto_23

    :catch_22
    const/4 v0, 0x0

    .line 333
    :goto_23
    invoke-direct {p0, p1, v0}, Lcom/sun/mail/auth/Ntlm;->hmacMD5([B[B)[B

    move-result-object p1

    .line 334
    array-length v0, p2

    const/16 v1, 0x8

    add-int/2addr v0, v1

    new-array v0, v0, [B

    const/4 v2, 0x0

    .line 335
    invoke-static {p3, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 336
    array-length p3, p2

    invoke-static {p2, v2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 337
    array-length p3, p2

    const/16 v1, 0x10

    add-int/2addr p3, v1

    new-array p3, p3, [B

    .line 338
    invoke-direct {p0, p1, v0}, Lcom/sun/mail/auth/Ntlm;->hmacMD5([B[B)[B

    move-result-object p1

    invoke-static {p1, v2, p3, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 339
    array-length p1, p2

    invoke-static {p2, v2, p3, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p3
.end method

.method private copybytes([BILjava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 151
    :try_start_0
    invoke-virtual {p3, p4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p3

    .line 152
    array-length p4, p3

    const/4 v0, 0x0

    invoke-static {p3, v0, p1, p2, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_9
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_9} :catch_9

    :catch_9
    return-void
.end method

.method private hmacMD5([B[B)[B
    .registers 7

    .line 229
    :try_start_0
    iget-object v0, p0, Lcom/sun/mail/auth/Ntlm;->hmac:Ljavax/crypto/Mac;
    :try_end_2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_2} :catch_2c

    const-string v1, "HmacMD5"

    if-nez v0, :cond_c

    .line 230
    :try_start_6
    invoke-static {v1}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v0

    iput-object v0, p0, Lcom/sun/mail/auth/Ntlm;->hmac:Ljavax/crypto/Mac;
    :try_end_c
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_6 .. :try_end_c} :catch_2c

    :cond_c
    const/16 v0, 0x10

    :try_start_e
    new-array v2, v0, [B

    .line 236
    array-length v3, p1

    if-le v3, v0, :cond_14

    goto :goto_15

    :cond_14
    array-length v0, p1

    :goto_15
    const/4 v3, 0x0

    invoke-static {p1, v3, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 237
    new-instance p1, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {p1, v2, v1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 238
    iget-object v0, p0, Lcom/sun/mail/auth/Ntlm;->hmac:Ljavax/crypto/Mac;

    invoke-virtual {v0, p1}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 239
    iget-object p1, p0, Lcom/sun/mail/auth/Ntlm;->hmac:Ljavax/crypto/Mac;

    invoke-virtual {p1, p2}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object p1
    :try_end_29
    .catch Ljava/security/InvalidKeyException; {:try_start_e .. :try_end_29} :catch_2a
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_29} :catch_2a

    return-object p1

    :catch_2a
    const/4 p1, 0x0

    return-object p1

    .line 232
    :catch_2c
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1}, Ljava/lang/AssertionError;-><init>()V

    throw p1
.end method

.method private init0()V
    .registers 5

    const/16 v0, 0x100

    new-array v0, v0, [B

    .line 98
    iput-object v0, p0, Lcom/sun/mail/auth/Ntlm;->type1:[B

    const/16 v1, 0x200

    new-array v1, v1, [B

    .line 99
    iput-object v1, p0, Lcom/sun/mail/auth/Ntlm;->type3:[B

    const/16 v1, 0x9

    new-array v2, v1, [B

    .line 100
    fill-array-data v2, :array_3a

    const/4 v3, 0x0

    invoke-static {v2, v3, v0, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-array v0, v1, [B

    .line 102
    fill-array-data v0, :array_44

    iget-object v2, p0, Lcom/sun/mail/auth/Ntlm;->type3:[B

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :try_start_21
    const-string v0, "DES"

    .line 106
    invoke-static {v0}, Ljavax/crypto/SecretKeyFactory;->getInstance(Ljava/lang/String;)Ljavax/crypto/SecretKeyFactory;

    move-result-object v0

    iput-object v0, p0, Lcom/sun/mail/auth/Ntlm;->fac:Ljavax/crypto/SecretKeyFactory;

    const-string v0, "DES/ECB/NoPadding"

    .line 107
    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    iput-object v0, p0, Lcom/sun/mail/auth/Ntlm;->cipher:Ljavax/crypto/Cipher;

    .line 108
    new-instance v0, Lcom/sun/mail/auth/MD4;

    invoke-direct {v0}, Lcom/sun/mail/auth/MD4;-><init>()V

    iput-object v0, p0, Lcom/sun/mail/auth/Ntlm;->md4:Lcom/sun/mail/auth/MD4;
    :try_end_38
    .catch Ljavax/crypto/NoSuchPaddingException; {:try_start_21 .. :try_end_38} :catch_38
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_21 .. :try_end_38} :catch_38

    :catch_38
    return-void

    nop

    :array_3a
    .array-data 1
        0x4et
        0x54t
        0x4ct
        0x4dt
        0x53t
        0x53t
        0x50t
        0x0t
        0x1t
    .end array-data

    nop

    :array_44
    .array-data 1
        0x4et
        0x54t
        0x4ct
        0x4dt
        0x53t
        0x53t
        0x50t
        0x0t
        0x3t
    .end array-data
.end method

.method private makeDesKey([BI)[B
    .registers 14

    .line 208
    array-length v0, p1

    new-array v1, v0, [I

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v0, :cond_12

    .line 210
    aget-byte v4, p1, v3

    if-gez v4, :cond_d

    add-int/lit16 v4, v4, 0x100

    :cond_d
    aput v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_12
    const/16 p1, 0x8

    new-array p1, p1, [B

    add-int/lit8 v0, p2, 0x0

    .line 213
    aget v0, v1, v0

    int-to-byte v3, v0

    aput-byte v3, p1, v2

    const/4 v2, 0x7

    shl-int/2addr v0, v2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v3, p2, 0x1

    .line 214
    aget v3, v1, v3

    shr-int/lit8 v4, v3, 0x1

    or-int/2addr v0, v4

    int-to-byte v0, v0

    const/4 v4, 0x1

    aput-byte v0, p1, v4

    const/4 v0, 0x6

    shl-int/2addr v3, v0

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v5, p2, 0x2

    .line 215
    aget v5, v1, v5

    shr-int/lit8 v6, v5, 0x2

    or-int/2addr v3, v6

    int-to-byte v3, v3

    const/4 v6, 0x2

    aput-byte v3, p1, v6

    const/4 v3, 0x5

    shl-int/2addr v5, v3

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v7, p2, 0x3

    .line 216
    aget v7, v1, v7

    shr-int/lit8 v8, v7, 0x3

    or-int/2addr v5, v8

    int-to-byte v5, v5

    const/4 v8, 0x3

    aput-byte v5, p1, v8

    const/4 v5, 0x4

    shl-int/2addr v7, v5

    and-int/lit16 v7, v7, 0xff

    add-int/lit8 v9, p2, 0x4

    .line 217
    aget v9, v1, v9

    shr-int/lit8 v10, v9, 0x4

    or-int/2addr v7, v10

    int-to-byte v7, v7

    aput-byte v7, p1, v5

    shl-int/lit8 v5, v9, 0x3

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v7, p2, 0x5

    .line 218
    aget v7, v1, v7

    shr-int/lit8 v8, v7, 0x5

    or-int/2addr v5, v8

    int-to-byte v5, v5

    aput-byte v5, p1, v3

    shl-int/lit8 v3, v7, 0x2

    and-int/lit16 v3, v3, 0xff

    add-int/2addr p2, v0

    .line 219
    aget p2, v1, p2

    shr-int/lit8 v1, p2, 0x6

    or-int/2addr v1, v3

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    shl-int/2addr p2, v4

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    aput-byte p2, p1, v2

    return-object p1
.end method

.method private static readInt([BI)I
    .registers 4

    .line 476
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

.method private static readShort([BI)I
    .registers 3

    .line 466
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static toHex([B)Ljava/lang/String;
    .registers 6

    .line 493
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x3

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    .line 494
    :goto_9
    array-length v2, p0

    if-ge v1, v2, :cond_2e

    .line 495
    sget-object v2, Lcom/sun/mail/auth/Ntlm;->hex:[C

    aget-byte v3, p0, v1

    shr-int/lit8 v3, v3, 0x4

    and-int/lit8 v3, v3, 0xf

    aget-char v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/sun/mail/auth/Ntlm;->hex:[C

    aget-byte v4, p0, v1

    and-int/lit8 v4, v4, 0xf

    aget-char v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 496
    :cond_2e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private writeInt([BII)V
    .registers 6

    and-int/lit16 v0, p3, 0xff

    int-to-byte v0, v0

    .line 483
    aput-byte v0, p1, p2

    add-int/lit8 v0, p2, 0x1

    shr-int/lit8 v1, p3, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 484
    aput-byte v1, p1, v0

    add-int/lit8 v0, p2, 0x2

    shr-int/lit8 v1, p3, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 485
    aput-byte v1, p1, v0

    add-int/lit8 p2, p2, 0x3

    shr-int/lit8 p3, p3, 0x18

    and-int/lit16 p3, p3, 0xff

    int-to-byte p3, p3

    .line 486
    aput-byte p3, p1, p2

    return-void
.end method

.method private writeShort([BII)V
    .registers 5

    and-int/lit16 v0, p3, 0xff

    int-to-byte v0, v0

    .line 471
    aput-byte v0, p1, p2

    add-int/lit8 p2, p2, 0x1

    shr-int/lit8 p3, p3, 0x8

    and-int/lit16 p3, p3, 0xff

    int-to-byte p3, p3

    .line 472
    aput-byte p3, p1, p2

    return-void
.end method


# virtual methods
.method public generateType1Msg(I)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    .line 160
    invoke-virtual {p0, p1, v0}, Lcom/sun/mail/auth/Ntlm;->generateType1Msg(IZ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public generateType1Msg(IZ)Ljava/lang/String;
    .registers 7

    .line 164
    iget-object v0, p0, Lcom/sun/mail/auth/Ntlm;->ntdomain:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const v1, 0xa203

    or-int/2addr p1, v1

    if-eqz v0, :cond_e

    or-int/lit16 p1, p1, 0x1000

    :cond_e
    if-eqz p2, :cond_13

    const/high16 p2, 0x80000

    or-int/2addr p1, p2

    .line 176
    :cond_13
    iget-object p2, p0, Lcom/sun/mail/auth/Ntlm;->type1:[B

    const/16 v1, 0xc

    invoke-direct {p0, p2, v1, p1}, Lcom/sun/mail/auth/Ntlm;->writeInt([BII)V

    .line 177
    iget-object p1, p0, Lcom/sun/mail/auth/Ntlm;->type1:[B

    const/16 p2, 0x1c

    const/16 v1, 0x20

    aput-byte v1, p1, p2

    const/16 p2, 0x10

    .line 178
    invoke-direct {p0, p1, p2, v0}, Lcom/sun/mail/auth/Ntlm;->writeShort([BII)V

    .line 179
    iget-object p1, p0, Lcom/sun/mail/auth/Ntlm;->type1:[B

    const/16 p2, 0x12

    invoke-direct {p0, p1, p2, v0}, Lcom/sun/mail/auth/Ntlm;->writeShort([BII)V

    .line 181
    iget-object p1, p0, Lcom/sun/mail/auth/Ntlm;->hostname:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    .line 182
    iget-object p2, p0, Lcom/sun/mail/auth/Ntlm;->type1:[B

    const/16 v2, 0x18

    invoke-direct {p0, p2, v2, p1}, Lcom/sun/mail/auth/Ntlm;->writeShort([BII)V

    .line 183
    iget-object p2, p0, Lcom/sun/mail/auth/Ntlm;->type1:[B

    const/16 v2, 0x1a

    invoke-direct {p0, p2, v2, p1}, Lcom/sun/mail/auth/Ntlm;->writeShort([BII)V

    .line 185
    iget-object p2, p0, Lcom/sun/mail/auth/Ntlm;->type1:[B

    iget-object v2, p0, Lcom/sun/mail/auth/Ntlm;->hostname:Ljava/lang/String;

    const-string v3, "iso-8859-1"

    invoke-direct {p0, p2, v1, v2, v3}, Lcom/sun/mail/auth/Ntlm;->copybytes([BILjava/lang/String;Ljava/lang/String;)V

    .line 186
    iget-object p2, p0, Lcom/sun/mail/auth/Ntlm;->type1:[B

    add-int/2addr p1, v1

    iget-object v1, p0, Lcom/sun/mail/auth/Ntlm;->ntdomain:Ljava/lang/String;

    invoke-direct {p0, p2, p1, v1, v3}, Lcom/sun/mail/auth/Ntlm;->copybytes([BILjava/lang/String;Ljava/lang/String;)V

    .line 187
    iget-object p2, p0, Lcom/sun/mail/auth/Ntlm;->type1:[B

    const/16 v1, 0x14

    invoke-direct {p0, p2, v1, p1}, Lcom/sun/mail/auth/Ntlm;->writeInt([BII)V

    add-int/2addr p1, v0

    .line 189
    new-array p2, p1, [B

    .line 190
    iget-object v0, p0, Lcom/sun/mail/auth/Ntlm;->type1:[B

    const/4 v1, 0x0

    invoke-static {v0, v1, p2, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 191
    iget-object p1, p0, Lcom/sun/mail/auth/Ntlm;->logger:Lcom/sun/mail/util/MailLogger;

    sget-object v0, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {p1, v0}, Lcom/sun/mail/util/MailLogger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result p1

    if-eqz p1, :cond_86

    .line 192
    iget-object p1, p0, Lcom/sun/mail/auth/Ntlm;->logger:Lcom/sun/mail/util/MailLogger;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "type 1 message: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/sun/mail/auth/Ntlm;->toHex([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/sun/mail/util/MailLogger;->fine(Ljava/lang/String;)V

    .line 196
    :cond_86
    :try_start_86
    new-instance p1, Ljava/lang/String;

    invoke-static {p2}, Lcom/sun/mail/util/BASE64EncoderStream;->encode([B)[B

    move-result-object p2

    invoke-direct {p1, p2, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_8f
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_86 .. :try_end_8f} :catch_90

    goto :goto_91

    :catch_90
    const/4 p1, 0x0

    :goto_91
    return-object p1
.end method

.method public generateType3Msg(Ljava/lang/String;)Ljava/lang/String;
    .registers 21

    move-object/from16 v1, p0

    const-string v0, "UnicodeLittleUnmarked"

    const-string/jumbo v2, "type 2 message: "

    :try_start_7
    const-string/jumbo v4, "us-ascii"

    move-object/from16 v5, p1

    .line 350
    invoke-virtual {v5, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-static {v4}, Lcom/sun/mail/util/BASE64DecoderStream;->decode([B)[B

    move-result-object v4
    :try_end_14
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_7 .. :try_end_14} :catch_18
    .catch Ljava/security/GeneralSecurityException; {:try_start_7 .. :try_end_14} :catch_15

    goto :goto_19

    :catch_15
    move-exception v0

    goto/16 :goto_1df

    :catch_18
    const/4 v4, 0x0

    .line 355
    :goto_19
    :try_start_19
    iget-object v5, v1, Lcom/sun/mail/auth/Ntlm;->logger:Lcom/sun/mail/util/MailLogger;

    sget-object v6, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v5, v6}, Lcom/sun/mail/util/MailLogger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v5

    if-eqz v5, :cond_39

    .line 356
    iget-object v5, v1, Lcom/sun/mail/auth/Ntlm;->logger:Lcom/sun/mail/util/MailLogger;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lcom/sun/mail/auth/Ntlm;->toHex([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Lcom/sun/mail/util/MailLogger;->fine(Ljava/lang/String;)V

    :cond_39
    const/16 v2, 0x8

    new-array v5, v2, [B

    const/16 v6, 0x18

    const/4 v7, 0x0

    .line 359
    invoke-static {v4, v6, v5, v7, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 366
    iget-object v8, v1, Lcom/sun/mail/auth/Ntlm;->username:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v9, 0x2

    mul-int/2addr v8, v9

    .line 367
    iget-object v10, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    const/16 v11, 0x24

    invoke-direct {v1, v10, v11, v8}, Lcom/sun/mail/auth/Ntlm;->writeShort([BII)V

    .line 368
    iget-object v10, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    const/16 v11, 0x26

    invoke-direct {v1, v10, v11, v8}, Lcom/sun/mail/auth/Ntlm;->writeShort([BII)V

    .line 369
    iget-object v10, v1, Lcom/sun/mail/auth/Ntlm;->ntdomain:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    mul-int/2addr v10, v9

    .line 370
    iget-object v11, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    const/16 v12, 0x1c

    invoke-direct {v1, v11, v12, v10}, Lcom/sun/mail/auth/Ntlm;->writeShort([BII)V

    .line 371
    iget-object v11, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    const/16 v13, 0x1e

    invoke-direct {v1, v11, v13, v10}, Lcom/sun/mail/auth/Ntlm;->writeShort([BII)V

    .line 372
    iget-object v11, v1, Lcom/sun/mail/auth/Ntlm;->hostname:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    mul-int/2addr v11, v9

    .line 373
    iget-object v13, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    const/16 v14, 0x2c

    invoke-direct {v1, v13, v14, v11}, Lcom/sun/mail/auth/Ntlm;->writeShort([BII)V

    .line 374
    iget-object v13, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    const/16 v15, 0x2e

    invoke-direct {v1, v13, v15, v11}, Lcom/sun/mail/auth/Ntlm;->writeShort([BII)V

    .line 377
    iget-object v13, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    iget-object v15, v1, Lcom/sun/mail/auth/Ntlm;->ntdomain:Ljava/lang/String;

    const/16 v3, 0x40

    invoke-direct {v1, v13, v3, v15, v0}, Lcom/sun/mail/auth/Ntlm;->copybytes([BILjava/lang/String;Ljava/lang/String;)V

    .line 378
    iget-object v13, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    const/16 v15, 0x20

    invoke-direct {v1, v13, v15, v3}, Lcom/sun/mail/auth/Ntlm;->writeInt([BII)V

    add-int/2addr v10, v3

    .line 380
    iget-object v3, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    iget-object v13, v1, Lcom/sun/mail/auth/Ntlm;->username:Ljava/lang/String;

    invoke-direct {v1, v3, v10, v13, v0}, Lcom/sun/mail/auth/Ntlm;->copybytes([BILjava/lang/String;Ljava/lang/String;)V

    .line 381
    iget-object v3, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    const/16 v13, 0x28

    invoke-direct {v1, v3, v13, v10}, Lcom/sun/mail/auth/Ntlm;->writeInt([BII)V

    add-int/2addr v10, v8

    .line 383
    iget-object v3, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    iget-object v8, v1, Lcom/sun/mail/auth/Ntlm;->hostname:Ljava/lang/String;

    invoke-direct {v1, v3, v10, v8, v0}, Lcom/sun/mail/auth/Ntlm;->copybytes([BILjava/lang/String;Ljava/lang/String;)V

    .line 384
    iget-object v0, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    const/16 v3, 0x30

    invoke-direct {v1, v0, v3, v10}, Lcom/sun/mail/auth/Ntlm;->writeInt([BII)V

    add-int/2addr v10, v11

    const/16 v0, 0x14

    .line 390
    invoke-static {v4, v0}, Lcom/sun/mail/auth/Ntlm;->readInt([BI)I

    move-result v3

    const/high16 v8, 0x80000

    and-int/2addr v8, v3

    const/16 v11, 0x10

    if-eqz v8, :cond_13f

    .line 395
    iget-object v8, v1, Lcom/sun/mail/auth/Ntlm;->logger:Lcom/sun/mail/util/MailLogger;

    const-string v0, "Using NTLMv2"

    invoke-virtual {v8, v0}, Lcom/sun/mail/util/MailLogger;->fine(Ljava/lang/String;)V

    new-array v0, v2, [B

    .line 399
    new-instance v8, Ljava/util/Random;

    invoke-direct {v8}, Ljava/util/Random;-><init>()V

    invoke-virtual {v8, v0}, Ljava/util/Random;->nextBytes([B)V

    .line 400
    invoke-direct/range {p0 .. p0}, Lcom/sun/mail/auth/Ntlm;->calcNTHash()[B

    move-result-object v8

    .line 401
    invoke-direct {v1, v8, v0, v5}, Lcom/sun/mail/auth/Ntlm;->calcV2Response([B[B[B)[B

    move-result-object v16

    new-array v12, v7, [B

    const/high16 v17, 0x800000

    and-int v3, v3, v17

    if-eqz v3, :cond_ee

    .line 404
    invoke-static {v4, v13}, Lcom/sun/mail/auth/Ntlm;->readShort([BI)I

    move-result v3

    .line 405
    invoke-static {v4, v14}, Lcom/sun/mail/auth/Ntlm;->readInt([BI)I

    move-result v12

    .line 406
    new-array v13, v3, [B

    .line 407
    invoke-static {v4, v12, v13, v7, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v12, v13

    .line 409
    :cond_ee
    array-length v3, v12

    add-int/2addr v3, v15

    new-array v3, v3, [B

    const/4 v4, 0x1

    .line 410
    aput-byte v4, v3, v7

    .line 411
    aput-byte v4, v3, v4

    .line 412
    sget-object v4, Lcom/sun/mail/auth/Ntlm;->Z6:[B

    const/4 v13, 0x6

    invoke-static {v4, v7, v3, v9, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 414
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    const-wide v17, 0xa9730b66800L

    add-long v13, v13, v17

    const-wide/16 v17, 0x2710

    mul-long v13, v13, v17

    move v4, v7

    :goto_10d
    if-ge v4, v2, :cond_120

    add-int/lit8 v9, v4, 0x8

    const-wide/16 v17, 0xff

    and-long v6, v13, v17

    long-to-int v6, v6

    int-to-byte v6, v6

    .line 416
    aput-byte v6, v3, v9

    shr-long/2addr v13, v2

    add-int/lit8 v4, v4, 0x1

    const/16 v6, 0x18

    const/4 v7, 0x0

    goto :goto_10d

    :cond_120
    move v4, v7

    .line 419
    invoke-static {v0, v4, v3, v11, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 420
    sget-object v0, Lcom/sun/mail/auth/Ntlm;->Z4:[B

    const/4 v2, 0x4

    const/16 v6, 0x18

    invoke-static {v0, v4, v3, v6, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 421
    array-length v6, v12

    const/16 v7, 0x1c

    invoke-static {v12, v4, v3, v7, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 422
    array-length v6, v12

    add-int/2addr v6, v7

    invoke-static {v0, v4, v3, v6, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 423
    invoke-direct {v1, v8, v3, v5}, Lcom/sun/mail/auth/Ntlm;->calcV2Response([B[B[B)[B

    move-result-object v0

    const v2, 0x88201

    goto :goto_152

    .line 425
    :cond_13f
    invoke-direct/range {p0 .. p0}, Lcom/sun/mail/auth/Ntlm;->calcLMHash()[B

    move-result-object v0

    .line 426
    invoke-direct {v1, v0, v5}, Lcom/sun/mail/auth/Ntlm;->calcResponse([B[B)[B

    move-result-object v16

    .line 427
    invoke-direct/range {p0 .. p0}, Lcom/sun/mail/auth/Ntlm;->calcNTHash()[B

    move-result-object v0

    .line 428
    invoke-direct {v1, v0, v5}, Lcom/sun/mail/auth/Ntlm;->calcResponse([B[B)[B

    move-result-object v0

    const v2, 0x8201

    :goto_152
    move-object/from16 v3, v16

    .line 430
    iget-object v4, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    array-length v5, v3

    const/4 v6, 0x0

    invoke-static {v3, v6, v4, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 431
    iget-object v4, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    array-length v5, v3

    const/16 v6, 0xc

    invoke-direct {v1, v4, v6, v5}, Lcom/sun/mail/auth/Ntlm;->writeShort([BII)V

    .line 432
    iget-object v4, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    array-length v3, v3

    const/16 v5, 0xe

    invoke-direct {v1, v4, v5, v3}, Lcom/sun/mail/auth/Ntlm;->writeShort([BII)V

    .line 433
    iget-object v3, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    invoke-direct {v1, v3, v11, v10}, Lcom/sun/mail/auth/Ntlm;->writeInt([BII)V

    const/16 v3, 0x18

    add-int/2addr v10, v3

    .line 435
    iget-object v3, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    array-length v4, v0

    const/4 v5, 0x0

    invoke-static {v0, v5, v3, v10, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 436
    iget-object v3, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    array-length v4, v0

    const/16 v5, 0x14

    invoke-direct {v1, v3, v5, v4}, Lcom/sun/mail/auth/Ntlm;->writeShort([BII)V

    .line 437
    iget-object v3, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    array-length v4, v0

    const/16 v5, 0x16

    invoke-direct {v1, v3, v5, v4}, Lcom/sun/mail/auth/Ntlm;->writeShort([BII)V

    .line 438
    iget-object v3, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    const/16 v4, 0x18

    invoke-direct {v1, v3, v4, v10}, Lcom/sun/mail/auth/Ntlm;->writeInt([BII)V

    .line 439
    array-length v0, v0

    add-int/2addr v10, v0

    .line 440
    iget-object v0, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    const/16 v3, 0x38

    invoke-direct {v1, v0, v3, v10}, Lcom/sun/mail/auth/Ntlm;->writeShort([BII)V

    .line 442
    new-array v0, v10, [B

    .line 443
    iget-object v3, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    const/4 v4, 0x0

    invoke-static {v3, v4, v0, v4, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 445
    iget-object v3, v1, Lcom/sun/mail/auth/Ntlm;->type3:[B

    const/16 v4, 0x3c

    invoke-direct {v1, v3, v4, v2}, Lcom/sun/mail/auth/Ntlm;->writeInt([BII)V

    .line 447
    iget-object v2, v1, Lcom/sun/mail/auth/Ntlm;->logger:Lcom/sun/mail/util/MailLogger;

    sget-object v3, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v2, v3}, Lcom/sun/mail/util/MailLogger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v2

    if-eqz v2, :cond_1d0

    .line 448
    iget-object v2, v1, Lcom/sun/mail/auth/Ntlm;->logger:Lcom/sun/mail/util/MailLogger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "type 3 message: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Lcom/sun/mail/auth/Ntlm;->toHex([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sun/mail/util/MailLogger;->fine(Ljava/lang/String;)V
    :try_end_1d0
    .catch Ljava/security/GeneralSecurityException; {:try_start_19 .. :try_end_1d0} :catch_15

    .line 452
    :cond_1d0
    :try_start_1d0
    new-instance v2, Ljava/lang/String;

    invoke-static {v0}, Lcom/sun/mail/util/BASE64EncoderStream;->encode([B)[B

    move-result-object v0

    const-string v3, "iso-8859-1"

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_1db
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1d0 .. :try_end_1db} :catch_1dd
    .catch Ljava/security/GeneralSecurityException; {:try_start_1d0 .. :try_end_1db} :catch_15

    move-object v3, v2

    goto :goto_1de

    :catch_1dd
    const/4 v3, 0x0

    :goto_1de
    return-object v3

    .line 460
    :goto_1df
    iget-object v2, v1, Lcom/sun/mail/auth/Ntlm;->logger:Lcom/sun/mail/util/MailLogger;

    sget-object v3, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    const-string v4, "GeneralSecurityException"

    invoke-virtual {v2, v3, v4, v0}, Lcom/sun/mail/util/MailLogger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string v0, ""

    return-object v0
.end method
