###### Class org.eclipse.jgit.transport.WalkEncryption (org.eclipse.jgit.transport.WalkEncryption)
.class abstract Lorg/eclipse/jgit/transport/WalkEncryption;
.super Ljava/lang/Object;
.source "WalkEncryption.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/WalkEncryption$JGitV1;,
        Lorg/eclipse/jgit/transport/WalkEncryption$JGitV2;,
        Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;,
        Lorg/eclipse/jgit/transport/WalkEncryption$Keys;,
        Lorg/eclipse/jgit/transport/WalkEncryption$NoEncryption;,
        Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;,
        Lorg/eclipse/jgit/transport/WalkEncryption$Vals;
    }
.end annotation


# static fields
.field static final JETS3T_CRYPTO_ALG:Ljava/lang/String; = "jets3t-crypto-alg"

.field static final JETS3T_CRYPTO_VER:Ljava/lang/String; = "jets3t-crypto-ver"

.field static final NONE:Lorg/eclipse/jgit/transport/WalkEncryption;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 42
    new-instance v0, Lorg/eclipse/jgit/transport/WalkEncryption$NoEncryption;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/WalkEncryption$NoEncryption;-><init>(Lorg/eclipse/jgit/transport/WalkEncryption$NoEncryption;)V

    sput-object v0, Lorg/eclipse/jgit/transport/WalkEncryption;->NONE:Lorg/eclipse/jgit/transport/WalkEncryption;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static instance(Ljava/util/Properties;)Lorg/eclipse/jgit/transport/WalkEncryption;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    const-string v0, "crypto.algorithm"

    const-string v1, "PBEWithMD5AndDES"

    .line 525
    invoke-virtual {p0, v0, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "crypto.version"

    const-string v2, "0"

    .line 526
    invoke-virtual {p0, v1, v2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "password"

    .line 527
    invoke-virtual {p0, v3}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1b

    .line 530
    sget-object p0, Lorg/eclipse/jgit/transport/WalkEncryption;->NONE:Lorg/eclipse/jgit/transport/WalkEncryption;

    return-object p0

    .line 532
    :cond_1b
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v4

    packed-switch v4, :pswitch_data_62

    goto :goto_4b

    :pswitch_23
    const-string v0, "2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 538
    new-instance v0, Lorg/eclipse/jgit/transport/WalkEncryption$JGitV2;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/WalkEncryption$JGitV2;-><init>(Ljava/util/Properties;)V

    return-object v0

    :pswitch_31
    const-string p0, "1"

    .line 532
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4b

    .line 536
    new-instance p0, Lorg/eclipse/jgit/transport/WalkEncryption$JGitV1;

    invoke-direct {p0, v0, v3}, Lorg/eclipse/jgit/transport/WalkEncryption$JGitV1;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 532
    :pswitch_3f
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4b

    .line 534
    new-instance p0, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;

    invoke-direct {p0, v0, v3}, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 540
    :cond_4b
    :goto_4b
    new-instance p0, Ljava/security/GeneralSecurityException;

    .line 541
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unsupportedEncryptionVersion:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    .line 540
    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :pswitch_data_62
    .packed-switch 0x30
        :pswitch_3f
        :pswitch_31
        :pswitch_23
    .end packed-switch
.end method

.method static securityError(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/security/GeneralSecurityException;
    .registers 6

    .line 287
    new-instance v0, Ljava/security/GeneralSecurityException;

    .line 288
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->encryptionError:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 287
    invoke-direct {v0, p0}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 289
    invoke-virtual {v0, p1}, Ljava/security/GeneralSecurityException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    return-object v0
.end method


# virtual methods
.method abstract decrypt(Ljava/io/InputStream;)Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method abstract encrypt(Ljava/io/OutputStream;)Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method error(Ljava/lang/Throwable;)Ljava/io/IOException;
    .registers 7

    .line 99
    new-instance v0, Ljava/io/IOException;

    .line 100
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->encryptionError:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 101
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 100
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 99
    invoke-direct {v0, v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method abstract request(Ljava/net/HttpURLConnection;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method abstract validate(Ljava/net/HttpURLConnection;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected validateImpl(Ljava/net/HttpURLConnection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "jets3t-crypto-ver"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    if-nez v0, :cond_1c

    move-object v0, v1

    .line 86
    :cond_1c
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p3, :cond_5a

    .line 89
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p3, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, "jets3t-crypto-alg"

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_3e

    goto :goto_3f

    :cond_3e
    move-object v1, p1

    .line 94
    :goto_3f
    invoke-virtual {p4, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_46

    return-void

    .line 95
    :cond_46
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->unsupportedEncryptionAlgorithm:Ljava/lang/String;

    new-array p3, v3, [Ljava/lang/Object;

    aput-object v1, p3, v2

    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 87
    :cond_5a
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->unsupportedEncryptionVersion:Ljava/lang/String;

    new-array p3, v3, [Ljava/lang/Object;

    aput-object v0, p3, v2

    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class org.eclipse.jgit.transport.WalkEncryption.JGitV1 (org.eclipse.jgit.transport.WalkEncryption$JGitV1)
.class Lorg/eclipse/jgit/transport/WalkEncryption$JGitV1;
.super Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;
.source "WalkEncryption.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/WalkEncryption;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "JGitV1"
.end annotation


# static fields
.field static final VERSION:Ljava/lang/String; = "1"


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 491
    invoke-static {p1, p2}, Lorg/eclipse/jgit/transport/WalkEncryption$JGitV1;->wrap(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Properties;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;-><init>(Ljava/util/Properties;)V

    .line 492
    iget-object p1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$JGitV1;->cipherAlgo:Ljava/lang/String;

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "(PBE).*(WITH).+(AND).+"

    .line 493
    invoke-static {p2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 494
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result p1

    if-eqz p1, :cond_20

    return-void

    .line 495
    :cond_20
    new-instance p1, Ljava/security/GeneralSecurityException;

    .line 496
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->encryptionOnlyPBE:Ljava/lang/String;

    .line 495
    invoke-direct {p1, p2}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static wrap(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Properties;
    .registers 5

    .line 477
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    const-string v1, "crypto.algorithm"

    .line 478
    invoke-virtual {v0, v1, p0}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "crypto.version"

    const-string v2, "1"

    .line 479
    invoke-virtual {v0, v1, v2}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "password"

    .line 480
    invoke-virtual {v0, v1, p1}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 481
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".algo"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p0}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 482
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".key.algo"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p0}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 483
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".key.iter"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lorg/eclipse/jgit/transport/WalkEncryption$JGitV1;->DEFAULT_KEY_ITER:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 484
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".key.size"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lorg/eclipse/jgit/transport/WalkEncryption$JGitV1;->DEFAULT_KEY_SIZE:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 485
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, ".key.salt"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lorg/eclipse/jgit/transport/WalkEncryption$JGitV1;->DEFAULT_KEY_SALT:Ljava/lang/String;

    invoke-virtual {v0, p0, p1}, Ljava/util/Properties;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.WalkEncryption.JGitV2 (org.eclipse.jgit.transport.WalkEncryption$JGitV2)
.class Lorg/eclipse/jgit/transport/WalkEncryption$JGitV2;
.super Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;
.source "WalkEncryption.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/WalkEncryption;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "JGitV2"
.end annotation


# static fields
.field static final VERSION:Ljava/lang/String; = "2"


# direct methods
.method constructor <init>(Ljava/util/Properties;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 511
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;-><init>(Ljava/util/Properties;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.WalkEncryption.JetS3tV2 (org.eclipse.jgit.transport.WalkEncryption$JetS3tV2)
.class Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;
.super Lorg/eclipse/jgit/transport/WalkEncryption;
.source "WalkEncryption.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/WalkEncryption;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "JetS3tV2"
.end annotation


# static fields
.field static final ALGORITHM:Ljava/lang/String; = "PBEWithMD5AndDES"

.field private static final CRYPTO_VER:Ljava/lang/String; = "2"

.field static final ITERATIONS:I = 0x1388

.field static final KEY_SIZE:I = 0x20

.field static final SALT:[B

.field static final VERSION:Ljava/lang/String; = "2"

.field static final ZERO_AES_IV:[B


# instance fields
.field private final cryptoAlg:Ljava/lang/String;

.field private final paramSpec:Ljava/security/spec/AlgorithmParameterSpec;

.field private final secretKey:Ljavax/crypto/SecretKey;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x8

    new-array v0, v0, [B

    .line 151
    fill-array-data v0, :array_10

    sput-object v0, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->SALT:[B

    const/16 v0, 0x10

    new-array v0, v0, [B

    .line 157
    sput-object v0, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->ZERO_AES_IV:[B

    return-void

    :array_10
    .array-data 1
        -0x5ct
        0xbt
        -0x38t
        0x34t
        -0x2at
        -0x6bt
        -0xdt
        0x13t
    .end array-data
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 167
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/WalkEncryption;-><init>()V

    .line 169
    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->cryptoAlg:Ljava/lang/String;

    .line 172
    invoke-static {p1}, Lorg/eclipse/jgit/transport/InsecureCipherFactory;->create(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 176
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "PBE"

    .line 178
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_58

    .line 181
    new-instance v2, Ljavax/crypto/spec/PBEKeySpec;

    invoke-virtual {p2}, Ljava/lang/String;->toCharArray()[C

    move-result-object p2

    sget-object v3, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->SALT:[B

    const/16 v4, 0x20

    const/16 v5, 0x1388

    invoke-direct {v2, p2, v3, v5, v4}, Ljavax/crypto/spec/PBEKeySpec;-><init>([C[BII)V

    .line 182
    invoke-static {p1}, Ljavax/crypto/SecretKeyFactory;->getInstance(Ljava/lang/String;)Ljavax/crypto/SecretKeyFactory;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljavax/crypto/SecretKeyFactory;->generateSecret(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->secretKey:Ljavax/crypto/SecretKey;

    const-string p2, "AES"

    .line 185
    invoke-virtual {v1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_47

    .line 197
    new-instance p2, Ljavax/crypto/spec/IvParameterSpec;

    sget-object v1, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->ZERO_AES_IV:[B

    invoke-direct {p2, v1}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 198
    new-instance v1, Ljavax/crypto/spec/PBEParameterSpec;

    invoke-direct {v1, v3, v5, p2}, Ljavax/crypto/spec/PBEParameterSpec;-><init>([BILjava/security/spec/AlgorithmParameterSpec;)V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->paramSpec:Ljava/security/spec/AlgorithmParameterSpec;

    goto :goto_4e

    .line 201
    :cond_47
    new-instance p2, Ljavax/crypto/spec/PBEParameterSpec;

    invoke-direct {p2, v3, v5}, Ljavax/crypto/spec/PBEParameterSpec;-><init>([BI)V

    iput-object p2, p0, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->paramSpec:Ljava/security/spec/AlgorithmParameterSpec;

    :goto_4e
    const/4 p2, 0x1

    .line 205
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->paramSpec:Ljava/security/spec/AlgorithmParameterSpec;

    invoke-virtual {v0, p2, p1, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 206
    invoke-virtual {v0}, Ljavax/crypto/Cipher;->doFinal()[B

    return-void

    .line 179
    :cond_58
    new-instance p1, Ljava/security/GeneralSecurityException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->encryptionOnlyPBE:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method decrypt(Ljava/io/InputStream;)Ljava/io/InputStream;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 235
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->cryptoAlg:Ljava/lang/String;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/InsecureCipherFactory;->create(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 236
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->secretKey:Ljavax/crypto/SecretKey;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->paramSpec:Ljava/security/spec/AlgorithmParameterSpec;

    const/4 v3, 0x2

    invoke-virtual {v0, v3, v1, v2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 237
    new-instance v1, Ljavax/crypto/CipherInputStream;

    invoke-direct {v1, p1, v0}, Ljavax/crypto/CipherInputStream;-><init>(Ljava/io/InputStream;Ljavax/crypto/Cipher;)V
    :try_end_13
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_13} :catch_14

    return-object v1

    :catch_14
    move-exception p1

    .line 239
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->error(Ljava/lang/Throwable;)Ljava/io/IOException;

    move-result-object p1

    throw p1
.end method

.method encrypt(Ljava/io/OutputStream;)Ljava/io/OutputStream;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 224
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->cryptoAlg:Ljava/lang/String;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/InsecureCipherFactory;->create(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 225
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->secretKey:Ljavax/crypto/SecretKey;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->paramSpec:Ljava/security/spec/AlgorithmParameterSpec;

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v1, v2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 226
    new-instance v1, Ljavax/crypto/CipherOutputStream;

    invoke-direct {v1, p1, v0}, Ljavax/crypto/CipherOutputStream;-><init>(Ljava/io/OutputStream;Ljavax/crypto/Cipher;)V
    :try_end_13
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_13} :catch_14

    return-object v1

    :catch_14
    move-exception p1

    .line 228
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->error(Ljava/lang/Throwable;)Ljava/io/IOException;

    move-result-object p1

    throw p1
.end method

.method request(Ljava/net/HttpURLConnection;Ljava/lang/String;)V
    .registers 5

    .line 211
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "jets3t-crypto-ver"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "2"

    invoke-virtual {p1, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, "jets3t-crypto-alg"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->cryptoAlg:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method validate(Ljava/net/HttpURLConnection;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "2"

    .line 218
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->cryptoAlg:Ljava/lang/String;

    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->validateImpl(Ljava/net/HttpURLConnection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.WalkEncryption.Keys (org.eclipse.jgit.transport.WalkEncryption$Keys)
.class interface abstract Lorg/eclipse/jgit/transport/WalkEncryption$Keys;
.super Ljava/lang/Object;
.source "WalkEncryption.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/WalkEncryption;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Keys"
.end annotation


# static fields
.field public static final JGIT_CONTEXT:Ljava/lang/String; = "jgit-crypto-context"

.field public static final JGIT_PROFILE:Ljava/lang/String; = "jgit-crypto-profile"

.field public static final JGIT_VERSION:Ljava/lang/String; = "jgit-crypto-version"

.field public static final X_ALGO:Ljava/lang/String; = ".algo"

.field public static final X_KEY_ALGO:Ljava/lang/String; = ".key.algo"

.field public static final X_KEY_ITER:Ljava/lang/String; = ".key.iter"

.field public static final X_KEY_SALT:Ljava/lang/String; = ".key.salt"

.field public static final X_KEY_SIZE:Ljava/lang/String; = ".key.size"

###### Class org.eclipse.jgit.transport.WalkEncryption.NoEncryption (org.eclipse.jgit.transport.WalkEncryption$NoEncryption)
.class Lorg/eclipse/jgit/transport/WalkEncryption$NoEncryption;
.super Lorg/eclipse/jgit/transport/WalkEncryption;
.source "WalkEncryption.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/WalkEncryption;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NoEncryption"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 104
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/WalkEncryption;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/transport/WalkEncryption$NoEncryption;)V
    .registers 2

    .line 104
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/WalkEncryption$NoEncryption;-><init>()V

    return-void
.end method


# virtual methods
.method decrypt(Ljava/io/InputStream;)Ljava/io/InputStream;
    .registers 2

    return-object p1
.end method

.method encrypt(Ljava/io/OutputStream;)Ljava/io/OutputStream;
    .registers 2

    return-object p1
.end method

.method request(Ljava/net/HttpURLConnection;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method validate(Ljava/net/HttpURLConnection;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, ""

    .line 113
    invoke-virtual {p0, p1, p2, v0, v0}, Lorg/eclipse/jgit/transport/WalkEncryption$NoEncryption;->validateImpl(Ljava/net/HttpURLConnection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.WalkEncryption.SymmetricEncryption (org.eclipse.jgit.transport.WalkEncryption$SymmetricEncryption)
.class abstract Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;
.super Lorg/eclipse/jgit/transport/WalkEncryption;
.source "WalkEncryption.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/WalkEncryption$Keys;
.implements Lorg/eclipse/jgit/transport/WalkEncryption$Vals;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/WalkEncryption;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "SymmetricEncryption"
.end annotation


# instance fields
.field final cipherAlgo:Ljava/lang/String;

.field volatile context:Ljava/lang/String;

.field volatile decryptCipher:Ljavax/crypto/Cipher;

.field final paramsAlgo:Ljava/lang/String;

.field final profile:Ljava/lang/String;

.field final secretKey:Ljavax/crypto/SecretKey;

.field final version:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/util/Properties;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 315
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/WalkEncryption;-><init>()V

    const-string v0, "crypto.algorithm"

    .line 317
    invoke-virtual {p1, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->profile:Ljava/lang/String;

    const-string v1, "crypto.version"

    .line 318
    invoke-virtual {p1, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->version:Ljava/lang/String;

    const-string v1, "password"

    .line 319
    invoke-virtual {p1, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 321
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, ".algo"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PBEWithMD5AndDES"

    invoke-virtual {p1, v2, v3}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->cipherAlgo:Ljava/lang/String;

    .line 323
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, ".key.algo"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4, v3}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 324
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, ".key.size"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v6, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->DEFAULT_KEY_SIZE:Ljava/lang/String;

    invoke-virtual {p1, v4, v6}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 325
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, ".key.iter"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sget-object v8, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->DEFAULT_KEY_ITER:Ljava/lang/String;

    invoke-virtual {p1, v6, v8}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 326
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, ".key.salt"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->DEFAULT_KEY_SALT:Ljava/lang/String;

    invoke-virtual {p1, v8, v9}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 329
    invoke-static {v2}, Lorg/eclipse/jgit/transport/InsecureCipherFactory;->create(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v8

    .line 332
    invoke-static {v3}, Ljavax/crypto/SecretKeyFactory;->getInstance(Ljava/lang/String;)Ljavax/crypto/SecretKeyFactory;

    move-result-object v3

    .line 336
    :try_start_9e
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_a2
    .catch Ljava/lang/Exception; {:try_start_9e .. :try_end_a2} :catch_140

    .line 343
    :try_start_a2
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_a6
    .catch Ljava/lang/Exception; {:try_start_a2 .. :try_end_a6} :catch_12d

    :try_start_a6
    const-string v6, "\\s+"

    const-string v7, ""

    .line 350
    invoke-virtual {p1, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lorg/eclipse/jgit/util/Hex;->decode(Ljava/lang/String;)[B

    move-result-object p1
    :try_end_b2
    .catch Ljava/lang/Exception; {:try_start_a6 .. :try_end_b2} :catch_11a

    .line 355
    new-instance v0, Ljavax/crypto/spec/PBEKeySpec;

    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    invoke-direct {v0, v1, p1, v5, v4}, Ljavax/crypto/spec/PBEKeySpec;-><init>([C[BII)V

    .line 357
    invoke-virtual {v3, v0}, Ljavax/crypto/SecretKeyFactory;->generateSecret(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;

    move-result-object p1

    .line 359
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "(PBE).*(WITH).+(AND).+"

    .line 360
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    const-string v3, "(.+)/(.+)/(.+)"

    .line 361
    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 362
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_e5

    .line 363
    iput-object v2, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->paramsAlgo:Ljava/lang/String;

    .line 364
    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->secretKey:Ljavax/crypto/SecretKey;

    goto :goto_fc

    .line 365
    :cond_e5
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_105

    .line 366
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->paramsAlgo:Ljava/lang/String;

    .line 367
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    invoke-interface {p1}, Ljavax/crypto/SecretKey;->getEncoded()[B

    move-result-object p1

    invoke-direct {v1, p1, v0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->secretKey:Ljavax/crypto/SecretKey;

    .line 375
    :goto_fc
    iget-object p1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->secretKey:Ljavax/crypto/SecretKey;

    invoke-virtual {v8, v3, p1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 376
    invoke-virtual {v8}, Ljavax/crypto/Cipher;->doFinal()[B

    return-void

    .line 369
    :cond_105
    new-instance p1, Ljava/security/GeneralSecurityException;

    .line 370
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unsupportedEncryptionAlgorithm:Ljava/lang/String;

    new-array v1, v3, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 369
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_11a
    move-exception v1

    .line 352
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->securityError(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/security/GeneralSecurityException;

    move-result-object p1

    throw p1

    :catch_12d
    move-exception p1

    .line 345
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->securityError(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/security/GeneralSecurityException;

    move-result-object p1

    throw p1

    :catch_140
    move-exception p1

    .line 338
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->securityError(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/security/GeneralSecurityException;

    move-result-object p1

    throw p1
.end method


# virtual methods
.method decrypt(Ljava/io/InputStream;)Ljava/io/InputStream;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 460
    :try_start_1
    new-instance v1, Ljavax/crypto/CipherInputStream;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->decryptCipher:Ljavax/crypto/Cipher;

    invoke-direct {v1, p1, v2}, Ljavax/crypto/CipherInputStream;-><init>(Ljava/io/InputStream;Ljavax/crypto/Cipher;)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_b

    .line 462
    iput-object v0, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->decryptCipher:Ljavax/crypto/Cipher;

    return-object v1

    :catchall_b
    move-exception p1

    iput-object v0, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->decryptCipher:Ljavax/crypto/Cipher;

    .line 463
    throw p1
.end method

.method encrypt(Ljava/io/OutputStream;)Ljava/io/OutputStream;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 386
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->cipherAlgo:Ljava/lang/String;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/InsecureCipherFactory;->create(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 387
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->secretKey:Ljavax/crypto/SecretKey;

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 388
    invoke-virtual {v0}, Ljavax/crypto/Cipher;->getParameters()Ljava/security/AlgorithmParameters;

    move-result-object v1

    if-nez v1, :cond_17

    const-string v1, ""

    .line 390
    iput-object v1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->context:Ljava/lang/String;

    goto :goto_21

    .line 392
    :cond_17
    invoke-virtual {v1}, Ljava/security/AlgorithmParameters;->getEncoded()[B

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/util/Base64;->encodeBytes([B)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->context:Ljava/lang/String;

    .line 394
    :goto_21
    new-instance v1, Ljavax/crypto/CipherOutputStream;

    invoke-direct {v1, p1, v0}, Ljavax/crypto/CipherOutputStream;-><init>(Ljava/io/OutputStream;Ljavax/crypto/Cipher;)V
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_26} :catch_27

    return-object v1

    :catch_27
    move-exception p1

    .line 396
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->error(Ljava/lang/Throwable;)Ljava/io/IOException;

    move-result-object p1

    throw p1
.end method

.method request(Ljava/net/HttpURLConnection;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 402
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "jgit-crypto-profile"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->profile:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 403
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "jgit-crypto-version"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->version:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 404
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, "jgit-crypto-context"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->context:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method validate(Ljava/net/HttpURLConnection;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 418
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "jgit-crypto-profile"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 419
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "jgit-crypto-version"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 420
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v4, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, "jgit-crypto-context"

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v0, :cond_df

    if-eqz v2, :cond_cb

    if-eqz p1, :cond_b7

    .line 434
    iget-object p2, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->profile:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a3

    .line 438
    iget-object p2, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->version:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8f

    .line 443
    :try_start_5d
    iget-object p2, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->cipherAlgo:Ljava/lang/String;

    invoke-static {p2}, Lorg/eclipse/jgit/transport/InsecureCipherFactory;->create(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->decryptCipher:Ljavax/crypto/Cipher;

    .line 444
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    const/4 v0, 0x2

    if-eqz p2, :cond_74

    .line 445
    iget-object p1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->decryptCipher:Ljavax/crypto/Cipher;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->secretKey:Ljavax/crypto/SecretKey;

    invoke-virtual {p1, v0, p2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    goto :goto_88

    .line 448
    :cond_74
    iget-object p2, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->paramsAlgo:Ljava/lang/String;

    invoke-static {p2}, Ljava/security/AlgorithmParameters;->getInstance(Ljava/lang/String;)Ljava/security/AlgorithmParameters;

    move-result-object p2

    .line 449
    invoke-static {p1}, Lorg/eclipse/jgit/util/Base64;->decode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/security/AlgorithmParameters;->init([B)V

    .line 450
    iget-object p1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->decryptCipher:Ljavax/crypto/Cipher;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->secretKey:Ljavax/crypto/SecretKey;

    invoke-virtual {p1, v0, v1, p2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/AlgorithmParameters;)V
    :try_end_88
    .catch Ljava/lang/Exception; {:try_start_5d .. :try_end_88} :catch_89

    :goto_88
    return-void

    :catch_89
    move-exception p1

    .line 453
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/WalkEncryption$SymmetricEncryption;->error(Ljava/lang/Throwable;)Ljava/io/IOException;

    move-result-object p1

    throw p1

    .line 439
    :cond_8f
    new-instance p1, Ljava/io/IOException;

    .line 440
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->unsupportedEncryptionVersion:Ljava/lang/String;

    new-array v0, v5, [Ljava/lang/Object;

    aput-object v2, v0, v4

    .line 439
    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 435
    :cond_a3
    new-instance p1, Ljava/io/IOException;

    .line 436
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->unsupportedEncryptionAlgorithm:Ljava/lang/String;

    new-array v1, v5, [Ljava/lang/Object;

    aput-object v0, v1, v4

    .line 435
    invoke-static {p2, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 431
    :cond_b7
    new-instance p1, Ljava/io/IOException;

    .line 432
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->encryptionError:Ljava/lang/String;

    new-array v1, v5, [Ljava/lang/Object;

    aput-object p2, v1, v4

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 431
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 427
    :cond_cb
    new-instance p1, Ljava/io/IOException;

    .line 428
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->encryptionError:Ljava/lang/String;

    new-array v0, v5, [Ljava/lang/Object;

    aput-object v3, v0, v4

    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 427
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 423
    :cond_df
    new-instance p1, Ljava/io/IOException;

    .line 424
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->encryptionError:Ljava/lang/String;

    new-array v0, v5, [Ljava/lang/Object;

    aput-object v1, v0, v4

    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 423
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class org.eclipse.jgit.transport.WalkEncryption.Vals (org.eclipse.jgit.transport.WalkEncryption$Vals)
.class interface abstract Lorg/eclipse/jgit/transport/WalkEncryption$Vals;
.super Ljava/lang/Object;
.source "WalkEncryption.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/WalkEncryption;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Vals"
.end annotation


# static fields
.field public static final DEFAULT_ALGO:Ljava/lang/String; = "PBEWithMD5AndDES"

.field public static final DEFAULT_KEY_ALGO:Ljava/lang/String; = "PBEWithMD5AndDES"

.field public static final DEFAULT_KEY_ITER:Ljava/lang/String;

.field public static final DEFAULT_KEY_SALT:Ljava/lang/String;

.field public static final DEFAULT_KEY_SIZE:Ljava/lang/String;

.field public static final DEFAULT_VERS:Ljava/lang/String; = "0"

.field public static final EMPTY:Ljava/lang/String; = ""

.field public static final REGEX_PBE:Ljava/lang/String; = "(PBE).*(WITH).+(AND).+"

.field public static final REGEX_TRANS:Ljava/lang/String; = "(.+)/(.+)/(.+)"

.field public static final REGEX_WS:Ljava/lang/String; = "\\s+"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x20

    .line 269
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/transport/WalkEncryption$Vals;->DEFAULT_KEY_SIZE:Ljava/lang/String;

    const/16 v0, 0x1388

    .line 270
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/transport/WalkEncryption$Vals;->DEFAULT_KEY_ITER:Ljava/lang/String;

    .line 271
    sget-object v0, Lorg/eclipse/jgit/transport/WalkEncryption$JetS3tV2;->SALT:[B

    invoke-static {v0}, Lorg/eclipse/jgit/util/Hex;->toHexString([B)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/transport/WalkEncryption$Vals;->DEFAULT_KEY_SALT:Ljava/lang/String;

    return-void
.end method
