###### Class org.eclipse.jgit.transport.HttpAuthMethod (org.eclipse.jgit.transport.HttpAuthMethod)
.class abstract Lorg/eclipse/jgit/transport/HttpAuthMethod;
.super Ljava/lang/Object;
.source "HttpAuthMethod.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/HttpAuthMethod$Basic;,
        Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;,
        Lorg/eclipse/jgit/transport/HttpAuthMethod$Negotiate;,
        Lorg/eclipse/jgit/transport/HttpAuthMethod$None;,
        Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;
    }
.end annotation


# static fields
.field static final EMPTY_STRING:Ljava/lang/String; = ""

.field static final SCHEMA_NAME_SEPARATOR:Ljava/lang/String; = " "


# instance fields
.field protected final type:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;)V
    .registers 2

    .line 180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 181
    iput-object p1, p0, Lorg/eclipse/jgit/transport/HttpAuthMethod;->type:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    return-void
.end method

.method static scanResponse(Lorg/eclipse/jgit/transport/http/HttpConnection;Ljava/util/Collection;)Lorg/eclipse/jgit/transport/HttpAuthMethod;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/http/HttpConnection;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;",
            ">;)",
            "Lorg/eclipse/jgit/transport/HttpAuthMethod;"
        }
    .end annotation

    .line 127
    invoke-interface {p0}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object p0

    .line 128
    sget-object v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NONE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->method(Ljava/lang/String;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object v0

    .line 130
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_14
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1c

    goto/16 :goto_8a

    :cond_1c
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 131
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "WWW-Authenticate"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_14

    .line 132
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_8a

    .line 133
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catch_40
    :cond_40
    :goto_40
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_47

    goto :goto_8a

    :cond_47
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_40

    .line 134
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_40

    const-string v3, " "

    const/4 v4, 0x2

    .line 135
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 140
    :try_start_5d
    aget-object v3, v2, v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 139
    invoke-static {v3}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    move-result-object v3

    if-eqz p1, :cond_72

    .line 143
    invoke-interface {p1, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_72

    goto :goto_40

    .line 147
    :cond_72
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->getType()Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    move-result-object v4

    invoke-virtual {v4, v3}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->compareTo(Ljava/lang/Enum;)I

    move-result v4

    if-ltz v4, :cond_7d

    goto :goto_40

    .line 152
    :cond_7d
    array-length v4, v2

    const/4 v5, 0x1

    if-ne v4, v5, :cond_83

    move-object v2, v1

    goto :goto_85

    .line 155
    :cond_83
    aget-object v2, v2, v5

    .line 158
    :goto_85
    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->method(Ljava/lang/String;)Lorg/eclipse/jgit/transport/HttpAuthMethod;

    move-result-object v0
    :try_end_89
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5d .. :try_end_89} :catch_40

    goto :goto_40

    :cond_8a
    :goto_8a
    return-object v0
.end method


# virtual methods
.method abstract authorize(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method authorize(Lorg/eclipse/jgit/transport/URIish;Lorg/eclipse/jgit/transport/CredentialsProvider;)Z
    .registers 10

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_41

    .line 201
    new-instance v2, Lorg/eclipse/jgit/transport/CredentialItem$Username;

    invoke-direct {v2}, Lorg/eclipse/jgit/transport/CredentialItem$Username;-><init>()V

    .line 202
    new-instance v3, Lorg/eclipse/jgit/transport/CredentialItem$Password;

    invoke-direct {v3}, Lorg/eclipse/jgit/transport/CredentialItem$Password;-><init>()V

    const/4 v4, 0x2

    new-array v5, v4, [Lorg/eclipse/jgit/transport/CredentialItem;

    aput-object v2, v5, v1

    aput-object v3, v5, v0

    .line 204
    invoke-virtual {p2, v5}, Lorg/eclipse/jgit/transport/CredentialsProvider;->supports([Lorg/eclipse/jgit/transport/CredentialItem;)Z

    move-result v5

    if-eqz v5, :cond_40

    new-array v4, v4, [Lorg/eclipse/jgit/transport/CredentialItem;

    aput-object v2, v4, v1

    aput-object v3, v4, v0

    .line 205
    invoke-virtual {p2, p1, v4}, Lorg/eclipse/jgit/transport/CredentialsProvider;->get(Lorg/eclipse/jgit/transport/URIish;[Lorg/eclipse/jgit/transport/CredentialItem;)Z

    move-result p1

    if-eqz p1, :cond_40

    .line 206
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/CredentialItem$Username;->getValue()Ljava/lang/String;

    move-result-object p1

    .line 207
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/CredentialItem$Password;->getValue()[C

    move-result-object p2

    if-nez p2, :cond_33

    const/4 p2, 0x0

    goto :goto_3c

    .line 208
    :cond_33
    new-instance p2, Ljava/lang/String;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/CredentialItem$Password;->getValue()[C

    move-result-object v2

    invoke-direct {p2, v2}, Ljava/lang/String;-><init>([C)V

    .line 209
    :goto_3c
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/CredentialItem$Password;->clear()V

    goto :goto_4c

    :cond_40
    return v1

    .line 213
    :cond_41
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getUser()Ljava/lang/String;

    move-result-object p2

    .line 214
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/URIish;->getPass()Ljava/lang/String;

    move-result-object p1

    move-object v6, p2

    move-object p2, p1

    move-object p1, v6

    :goto_4c
    if-eqz p1, :cond_52

    .line 217
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/transport/HttpAuthMethod;->authorize(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_52
    return v1
.end method

.method abstract configureRequest(Lorg/eclipse/jgit/transport/http/HttpConnection;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public getType()Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;
    .registers 2

    .line 245
    iget-object v0, p0, Lorg/eclipse/jgit/transport/HttpAuthMethod;->type:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.HttpAuthMethod.Basic (org.eclipse.jgit.transport.HttpAuthMethod$Basic)
.class Lorg/eclipse/jgit/transport/HttpAuthMethod$Basic;
.super Lorg/eclipse/jgit/transport/HttpAuthMethod;
.source "HttpAuthMethod.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/HttpAuthMethod;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Basic"
.end annotation


# instance fields
.field private pass:Ljava/lang/String;

.field private user:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 273
    sget-object v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->BASIC:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/HttpAuthMethod;-><init>(Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;)V

    return-void
.end method


# virtual methods
.method authorize(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 278
    iput-object p1, p0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Basic;->user:Ljava/lang/String;

    .line 279
    iput-object p2, p0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Basic;->pass:Ljava/lang/String;

    return-void
.end method

.method configureRequest(Lorg/eclipse/jgit/transport/http/HttpConnection;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 284
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Basic;->user:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Basic;->pass:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 285
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/util/Base64;->encodeBytes([B)Ljava/lang/String;

    move-result-object v0

    .line 286
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Basic;->type:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->getSchemeName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " "

    .line 287
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Authorization"

    .line 286
    invoke-interface {p1, v1, v0}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.HttpAuthMethod.Digest (org.eclipse.jgit.transport.HttpAuthMethod$Digest)
.class Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;
.super Lorg/eclipse/jgit/transport/HttpAuthMethod;
.source "HttpAuthMethod.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/HttpAuthMethod;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Digest"
.end annotation


# static fields
.field private static final LHEX:[C

.field private static final PRNG:Ljava/security/SecureRandom;


# instance fields
.field private final params:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private pass:Ljava/lang/String;

.field private requestCount:I

.field private user:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 293
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->PRNG:Ljava/security/SecureRandom;

    const/16 v0, 0x10

    new-array v0, v0, [C

    .line 420
    fill-array-data v0, :array_12

    sput-object v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->LHEX:[C

    return-void

    nop

    :array_12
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
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
    .end array-data
.end method

.method constructor <init>(Ljava/lang/String;)V
    .registers 4

    .line 304
    sget-object v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->DIGEST:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/HttpAuthMethod;-><init>(Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;)V

    .line 305
    invoke-static {p1}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->parse(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->params:Ljava/util/Map;

    const-string v0, "qop"

    .line 307
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "auth"

    .line 308
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    const/16 v0, 0x8

    new-array v0, v0, [B

    .line 310
    sget-object v1, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->PRNG:Ljava/security/SecureRandom;

    invoke-virtual {v1, v0}, Ljava/security/SecureRandom;->nextBytes([B)V

    const-string v1, "cnonce"

    .line 311
    invoke-static {v0}, Lorg/eclipse/jgit/util/Base64;->encodeBytes([B)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2d
    return-void
.end method

.method private static H(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 399
    invoke-static {}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->newMD5()Ljava/security/MessageDigest;

    move-result-object v0

    .line 400
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 401
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    invoke-static {p0}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->LHEX([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static KD(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 405
    invoke-static {}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->newMD5()Ljava/security/MessageDigest;

    move-result-object v0

    .line 406
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->update([B)V

    const/16 p0, 0x3a

    .line 407
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->update(B)V

    .line 408
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 409
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    invoke-static {p0}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->LHEX([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static LHEX([B)Ljava/lang/String;
    .registers 7

    .line 425
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 426
    array-length v1, p0

    const/4 v2, 0x0

    :goto_a
    if-lt v2, v1, :cond_11

    .line 430
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 426
    :cond_11
    aget-byte v3, p0, v2

    .line 427
    sget-object v4, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->LHEX:[C

    ushr-int/lit8 v5, v3, 0x4

    and-int/lit8 v5, v5, 0xf

    aget-char v5, v4, v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v3, v3, 0xf

    .line 428
    aget-char v3, v4, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_a
.end method

.method private static newMD5()Ljava/security/MessageDigest;
    .registers 3

    :try_start_0
    const-string v0, "MD5"

    .line 414
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0
    :try_end_6
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    :catch_7
    move-exception v0

    .line 416
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "No MD5 available"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static parse(Ljava/lang/String;)Ljava/util/Map;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 434
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    .line 436
    :goto_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v1, v2, :cond_d

    return-object v0

    .line 437
    :cond_d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x2c

    if-ge v1, v2, :cond_1d

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v3, :cond_1d

    :cond_1b
    add-int/lit8 v1, v1, 0x1

    .line 440
    :cond_1d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2d

    .line 441
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-nez v2, :cond_1b

    :cond_2d
    const/16 v2, 0x3d

    .line 445
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    if-ltz v2, :cond_86

    add-int/lit8 v4, v2, 0x1

    .line 446
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ne v4, v5, :cond_3e

    goto :goto_86

    .line 450
    :cond_3e
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 452
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x22

    if-ne v5, v6, :cond_61

    add-int/lit8 v2, v2, 0x2

    .line 453
    invoke-virtual {p0, v6, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    if-gez v3, :cond_57

    .line 455
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p0

    return-object p0

    .line 457
    :cond_57
    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v3, v3, 0x1

    move v7, v3

    move-object v3, v2

    move v2, v7

    goto :goto_81

    :cond_61
    const/16 v2, 0x20

    .line 461
    invoke-virtual {p0, v2, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    .line 462
    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    if-gez v2, :cond_71

    .line 464
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    :cond_71
    if-gez v3, :cond_77

    .line 466
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    .line 468
    :cond_77
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 469
    invoke-virtual {p0, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    .line 472
    :goto_81
    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v1, v2

    goto :goto_6

    .line 447
    :cond_86
    :goto_86
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private static uri(Ljava/net/URL;)Ljava/lang/String;
    .registers 4

    .line 378
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 379
    invoke-virtual {p0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "://"

    .line 380
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 381
    invoke-virtual {p0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 382
    invoke-virtual {p0}, Ljava/net/URL;->getPort()I

    move-result v1

    if-lez v1, :cond_53

    .line 383
    invoke-virtual {p0}, Ljava/net/URL;->getPort()I

    move-result v1

    const/16 v2, 0x50

    if-ne v1, v2, :cond_32

    const-string v1, "http"

    invoke-virtual {p0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_53

    .line 385
    :cond_32
    invoke-virtual {p0}, Ljava/net/URL;->getPort()I

    move-result v1

    const/16 v2, 0x1bb

    if-ne v1, v2, :cond_46

    const-string v1, "https"

    .line 386
    invoke-virtual {p0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_53

    :cond_46
    const/16 v1, 0x3a

    .line 389
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/net/URL;->getPort()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 392
    :cond_53
    invoke-virtual {p0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 393
    invoke-virtual {p0}, Ljava/net/URL;->getQuery()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6d

    const/16 v1, 0x3f

    .line 394
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/net/URL;->getQuery()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 395
    :cond_6d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method authorize(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 317
    iput-object p1, p0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->user:Ljava/lang/String;

    .line 318
    iput-object p2, p0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->pass:Ljava/lang/String;

    return-void
.end method

.method configureRequest(Lorg/eclipse/jgit/transport/http/HttpConnection;)V
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 324
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 326
    iget-object v2, v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->params:Ljava/util/Map;

    const-string v3, "realm"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 327
    iget-object v4, v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->params:Ljava/util/Map;

    const-string v5, "nonce"

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 328
    iget-object v6, v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->params:Ljava/util/Map;

    const-string v7, "cnonce"

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 329
    invoke-interface/range {p1 .. p1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getURL()Ljava/net/URL;

    move-result-object v8

    invoke-static {v8}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->uri(Ljava/net/URL;)Ljava/lang/String;

    move-result-object v8

    .line 330
    iget-object v9, v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->params:Ljava/util/Map;

    const-string v10, "qop"

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 331
    invoke-interface/range {p1 .. p1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getRequestMethod()Ljava/lang/String;

    move-result-object v11

    .line 333
    new-instance v12, Ljava/lang/StringBuilder;

    iget-object v13, v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->user:Ljava/lang/String;

    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v13, ":"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget-object v14, v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->pass:Ljava/lang/String;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 334
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v14, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v14, "username"

    .line 336
    iget-object v15, v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->user:Ljava/lang/String;

    invoke-interface {v1, v14, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 337
    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 338
    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "uri"

    .line 339
    invoke-interface {v1, v2, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "auth"

    .line 342
    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_dc

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    .line 343
    iget v5, v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->requestCount:I

    add-int/2addr v5, v2

    iput v5, v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->requestCount:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v5, 0x0

    aput-object v2, v3, v5

    const-string v2, "%08x"

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 344
    invoke-static {v12}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->H(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 345
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 346
    invoke-static {v11}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->H(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 344
    invoke-static {v3, v4}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->KD(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_fe

    .line 349
    :cond_dc
    invoke-static {v12}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->H(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v11}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->H(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->KD(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v2, 0x0

    :goto_fe
    const-string v4, "response"

    .line 351
    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 352
    iget-object v3, v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->params:Ljava/util/Map;

    const-string v4, "algorithm"

    invoke-interface {v3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_112

    const-string v3, "MD5"

    .line 353
    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_112
    if-eqz v6, :cond_119

    if-eqz v9, :cond_119

    .line 355
    invoke-interface {v1, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 356
    :cond_119
    iget-object v3, v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->params:Ljava/util/Map;

    const-string v4, "opaque"

    invoke-interface {v3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12e

    .line 357
    iget-object v3, v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->params:Ljava/util/Map;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_12e
    if-eqz v9, :cond_133

    .line 359
    invoke-interface {v1, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_133
    if-eqz v2, :cond_13a

    const-string v3, "nc"

    .line 361
    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 363
    :cond_13a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 364
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_147
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_172

    .line 373
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v3, v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;->type:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->getSchemeName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, " "

    .line 374
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Authorization"

    move-object/from16 v3, p1

    .line 373
    invoke-interface {v3, v2, v1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_172
    move-object/from16 v3, p1

    .line 364
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 365
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_185

    const-string v5, ", "

    .line 366
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 367
    :cond_185
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x3d

    .line 368
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v5, 0x22

    .line 369
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 370
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 371
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_147
.end method

###### Class org.eclipse.jgit.transport.HttpAuthMethod.Negotiate (org.eclipse.jgit.transport.HttpAuthMethod$Negotiate)
.class Lorg/eclipse/jgit/transport/HttpAuthMethod$Negotiate;
.super Lorg/eclipse/jgit/transport/HttpAuthMethod;
.source "HttpAuthMethod.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/HttpAuthMethod;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Negotiate"
.end annotation


# static fields
.field private static final GSS_MANAGER_FACTORY:Lorg/eclipse/jgit/util/GSSManagerFactory;

.field private static final OID:Lorg/ietf/jgss/Oid;


# instance fields
.field private final prevToken:[B


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 480
    invoke-static {}, Lorg/eclipse/jgit/util/GSSManagerFactory;->detect()Lorg/eclipse/jgit/util/GSSManagerFactory;

    move-result-object v0

    .line 479
    sput-object v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Negotiate;->GSS_MANAGER_FACTORY:Lorg/eclipse/jgit/util/GSSManagerFactory;

    .line 486
    :try_start_6
    new-instance v0, Lorg/ietf/jgss/Oid;

    const-string v1, "1.3.6.1.5.5.2"

    invoke-direct {v0, v1}, Lorg/ietf/jgss/Oid;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Negotiate;->OID:Lorg/ietf/jgss/Oid;
    :try_end_f
    .catch Lorg/ietf/jgss/GSSException; {:try_start_6 .. :try_end_f} :catch_10

    return-void

    :catch_10
    move-exception v0

    .line 488
    new-instance v1, Ljava/lang/Error;

    const-string v2, "Cannot create NEGOTIATE oid."

    invoke-direct {v1, v2, v0}, Ljava/lang/Error;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 495
    sget-object v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NEGOTIATE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/HttpAuthMethod;-><init>(Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;)V

    .line 496
    invoke-static {p1}, Lorg/eclipse/jgit/util/Base64;->decode(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Negotiate;->prevToken:[B

    return-void
.end method


# virtual methods
.method authorize(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method configureRequest(Lorg/eclipse/jgit/transport/http/HttpConnection;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 506
    sget-object v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Negotiate;->GSS_MANAGER_FACTORY:Lorg/eclipse/jgit/util/GSSManagerFactory;

    .line 507
    invoke-interface {p1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getURL()Ljava/net/URL;

    move-result-object v1

    .line 506
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/GSSManagerFactory;->newInstance(Ljava/net/URL;)Lorg/ietf/jgss/GSSManager;

    move-result-object v0

    .line 508
    invoke-interface {p1}, Lorg/eclipse/jgit/transport/http/HttpConnection;->getURL()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    .line 509
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "HTTP@"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 512
    :try_start_27
    sget-object v2, Lorg/ietf/jgss/GSSName;->NT_HOSTBASED_SERVICE:Lorg/ietf/jgss/Oid;

    .line 511
    invoke-virtual {v0, v1, v2}, Lorg/ietf/jgss/GSSManager;->createName(Ljava/lang/String;Lorg/ietf/jgss/Oid;)Lorg/ietf/jgss/GSSName;

    move-result-object v1

    .line 513
    sget-object v2, Lorg/eclipse/jgit/transport/HttpAuthMethod$Negotiate;->OID:Lorg/ietf/jgss/Oid;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lorg/ietf/jgss/GSSManager;->createContext(Lorg/ietf/jgss/GSSName;Lorg/ietf/jgss/Oid;Lorg/ietf/jgss/GSSCredential;I)Lorg/ietf/jgss/GSSContext;

    move-result-object v0

    const/4 v1, 0x1

    .line 516
    invoke-interface {v0, v1}, Lorg/ietf/jgss/GSSContext;->requestCredDeleg(Z)V

    .line 518
    iget-object v1, p0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Negotiate;->prevToken:[B

    .line 519
    array-length v2, v1

    .line 518
    invoke-interface {v0, v1, v4, v2}, Lorg/ietf/jgss/GSSContext;->initSecContext([BII)[B

    move-result-object v0

    const-string v1, "Authorization"

    .line 521
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Negotiate;->getType()Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->getSchemeName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, " "

    .line 522
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lorg/eclipse/jgit/util/Base64;->encodeBytes([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 521
    invoke-interface {p1, v1, v0}, Lorg/eclipse/jgit/transport/http/HttpConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_68
    .catch Lorg/ietf/jgss/GSSException; {:try_start_27 .. :try_end_68} :catch_69

    return-void

    :catch_69
    move-exception p1

    .line 524
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

###### Class org.eclipse.jgit.transport.HttpAuthMethod.None (org.eclipse.jgit.transport.HttpAuthMethod$None)
.class Lorg/eclipse/jgit/transport/HttpAuthMethod$None;
.super Lorg/eclipse/jgit/transport/HttpAuthMethod;
.source "HttpAuthMethod.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/HttpAuthMethod;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "None"
.end annotation


# static fields
.field static final INSTANCE:Lorg/eclipse/jgit/transport/HttpAuthMethod$None;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 250
    new-instance v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$None;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/HttpAuthMethod$None;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$None;->INSTANCE:Lorg/eclipse/jgit/transport/HttpAuthMethod$None;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 252
    sget-object v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NONE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/HttpAuthMethod;-><init>(Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;)V

    return-void
.end method


# virtual methods
.method authorize(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method configureRequest(Lorg/eclipse/jgit/transport/http/HttpConnection;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

###### Class org.eclipse.jgit.transport.HttpAuthMethod.Type (org.eclipse.jgit.transport.HttpAuthMethod$Type)
.class public abstract enum Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;
.super Ljava/lang/Enum;
.source "HttpAuthMethod.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/HttpAuthMethod;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4409
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum BASIC:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

.field public static final enum DIGEST:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

.field public static final enum NEGOTIATE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

.field public static final enum NONE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 52
    new-instance v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type$1;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type$1;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NONE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    .line 63
    new-instance v1, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type$2;

    const-string v3, "BASIC"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type$2;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->BASIC:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    .line 74
    new-instance v3, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type$3;

    const-string v5, "DIGEST"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type$3;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->DIGEST:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    .line 85
    new-instance v5, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type$4;

    const-string v7, "NEGOTIATE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type$4;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->NEGOTIATE:Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    const/4 v7, 0x4

    new-array v7, v7, [Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    .line 51
    sput-object v7, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 51
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILorg/eclipse/jgit/transport/HttpAuthMethod$Type;)V
    .registers 4

    .line 51
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public abstract getSchemeName()Ljava/lang/String;
.end method

.method public abstract method(Ljava/lang/String;)Lorg/eclipse/jgit/transport/HttpAuthMethod;
.end method

###### Class org.eclipse.jgit.transport.HttpAuthMethod.Type.AnonymousClass1 (org.eclipse.jgit.transport.HttpAuthMethod$Type$1)
.class enum Lorg/eclipse/jgit/transport/HttpAuthMethod$Type$1;
.super Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;
.source "HttpAuthMethod.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 52
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/transport/HttpAuthMethod$Type;)V

    return-void
.end method


# virtual methods
.method public getSchemeName()Ljava/lang/String;
    .registers 2

    const-string v0, "None"

    return-object v0
.end method

.method public method(Ljava/lang/String;)Lorg/eclipse/jgit/transport/HttpAuthMethod;
    .registers 2

    .line 55
    sget-object p1, Lorg/eclipse/jgit/transport/HttpAuthMethod$None;->INSTANCE:Lorg/eclipse/jgit/transport/HttpAuthMethod$None;

    return-object p1
.end method

###### Class org.eclipse.jgit.transport.HttpAuthMethod.Type.AnonymousClass2 (org.eclipse.jgit.transport.HttpAuthMethod$Type$2)
.class enum Lorg/eclipse/jgit/transport/HttpAuthMethod$Type$2;
.super Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;
.source "HttpAuthMethod.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 63
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/transport/HttpAuthMethod$Type;)V

    return-void
.end method


# virtual methods
.method public getSchemeName()Ljava/lang/String;
    .registers 2

    const-string v0, "Basic"

    return-object v0
.end method

.method public method(Ljava/lang/String;)Lorg/eclipse/jgit/transport/HttpAuthMethod;
    .registers 2

    .line 66
    new-instance p1, Lorg/eclipse/jgit/transport/HttpAuthMethod$Basic;

    invoke-direct {p1}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Basic;-><init>()V

    return-object p1
.end method

###### Class org.eclipse.jgit.transport.HttpAuthMethod.Type.AnonymousClass3 (org.eclipse.jgit.transport.HttpAuthMethod$Type$3)
.class enum Lorg/eclipse/jgit/transport/HttpAuthMethod$Type$3;
.super Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;
.source "HttpAuthMethod.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 74
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/transport/HttpAuthMethod$Type;)V

    return-void
.end method


# virtual methods
.method public getSchemeName()Ljava/lang/String;
    .registers 2

    const-string v0, "Digest"

    return-object v0
.end method

.method public method(Ljava/lang/String;)Lorg/eclipse/jgit/transport/HttpAuthMethod;
    .registers 3

    .line 77
    new-instance v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Digest;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.HttpAuthMethod.Type.AnonymousClass4 (org.eclipse.jgit.transport.HttpAuthMethod$Type$4)
.class enum Lorg/eclipse/jgit/transport/HttpAuthMethod$Type$4;
.super Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;
.source "HttpAuthMethod.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4000
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 85
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Type;-><init>(Ljava/lang/String;ILorg/eclipse/jgit/transport/HttpAuthMethod$Type;)V

    return-void
.end method


# virtual methods
.method public getSchemeName()Ljava/lang/String;
    .registers 2

    const-string v0, "Negotiate"

    return-object v0
.end method

.method public method(Ljava/lang/String;)Lorg/eclipse/jgit/transport/HttpAuthMethod;
    .registers 3

    .line 88
    new-instance v0, Lorg/eclipse/jgit/transport/HttpAuthMethod$Negotiate;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/HttpAuthMethod$Negotiate;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
