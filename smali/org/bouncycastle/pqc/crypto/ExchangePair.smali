###### Class org.bouncycastle.pqc.crypto.ExchangePair (org.bouncycastle.pqc.crypto.ExchangePair)
.class public Lorg/bouncycastle/pqc/crypto/ExchangePair;
.super Ljava/lang/Object;


# instance fields
.field private final publicKey:Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;

.field private final shared:[B


# direct methods
.method public constructor <init>(Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;[B)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/ExchangePair;->publicKey:Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;

    invoke-static {p2}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object p1

    iput-object p1, p0, Lorg/bouncycastle/pqc/crypto/ExchangePair;->shared:[B

    return-void
.end method


# virtual methods
.method public getPublicKey()Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;
    .registers 2

    iget-object v0, p0, Lorg/bouncycastle/pqc/crypto/ExchangePair;->publicKey:Lorg/bouncycastle/crypto/params/AsymmetricKeyParameter;

    return-object v0
.end method

.method public getSharedValue()[B
    .registers 2

    iget-object v0, p0, Lorg/bouncycastle/pqc/crypto/ExchangePair;->shared:[B

    invoke-static {v0}, Lorg/bouncycastle/util/Arrays;->clone([B)[B

    move-result-object v0

    return-object v0
.end method
