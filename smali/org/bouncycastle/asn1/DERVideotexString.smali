###### Class org.bouncycastle.asn1.DERVideotexString (org.bouncycastle.asn1.DERVideotexString)
.class public Lorg/bouncycastle/asn1/DERVideotexString;
.super Lorg/bouncycastle/asn1/ASN1VideotexString;


# direct methods
.method public constructor <init>([B)V
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lorg/bouncycastle/asn1/DERVideotexString;-><init>([BZ)V

    return-void
.end method

.method constructor <init>([BZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/bouncycastle/asn1/ASN1VideotexString;-><init>([BZ)V

    return-void
.end method

.method public static getInstance(Ljava/lang/Object;)Lorg/bouncycastle/asn1/DERVideotexString;
    .registers 4

    if-eqz p0, :cond_5c

    instance-of v0, p0, Lorg/bouncycastle/asn1/DERVideotexString;

    if-eqz v0, :cond_7

    goto :goto_5c

    :cond_7
    instance-of v0, p0, Lorg/bouncycastle/asn1/ASN1VideotexString;

    if-eqz v0, :cond_16

    new-instance v0, Lorg/bouncycastle/asn1/DERVideotexString;

    check-cast p0, Lorg/bouncycastle/asn1/ASN1VideotexString;

    iget-object p0, p0, Lorg/bouncycastle/asn1/ASN1VideotexString;->contents:[B

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/bouncycastle/asn1/DERVideotexString;-><init>([BZ)V

    return-object v0

    :cond_16
    instance-of v0, p0, [B

    if-eqz v0, :cond_3f

    :try_start_1a
    check-cast p0, [B

    check-cast p0, [B

    invoke-static {p0}, Lorg/bouncycastle/asn1/DERVideotexString;->fromByteArray([B)Lorg/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    check-cast p0, Lorg/bouncycastle/asn1/DERVideotexString;
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_24} :catch_25

    return-object p0

    :catch_25
    move-exception p0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "encoding error in getInstance: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "illegal object in getInstance: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5c
    :goto_5c
    check-cast p0, Lorg/bouncycastle/asn1/DERVideotexString;

    return-object p0
.end method

.method public static getInstance(Lorg/bouncycastle/asn1/ASN1TaggedObject;Z)Lorg/bouncycastle/asn1/DERVideotexString;
    .registers 2

    invoke-virtual {p0}, Lorg/bouncycastle/asn1/ASN1TaggedObject;->getObject()Lorg/bouncycastle/asn1/ASN1Primitive;

    move-result-object p0

    if-nez p1, :cond_19

    instance-of p1, p0, Lorg/bouncycastle/asn1/DERVideotexString;

    if-eqz p1, :cond_b

    goto :goto_19

    :cond_b
    new-instance p1, Lorg/bouncycastle/asn1/DERVideotexString;

    invoke-static {p0}, Lorg/bouncycastle/asn1/ASN1OctetString;->getInstance(Ljava/lang/Object;)Lorg/bouncycastle/asn1/ASN1OctetString;

    move-result-object p0

    invoke-virtual {p0}, Lorg/bouncycastle/asn1/ASN1OctetString;->getOctets()[B

    move-result-object p0

    invoke-direct {p1, p0}, Lorg/bouncycastle/asn1/DERVideotexString;-><init>([B)V

    return-object p1

    :cond_19
    :goto_19
    invoke-static {p0}, Lorg/bouncycastle/asn1/DERVideotexString;->getInstance(Ljava/lang/Object;)Lorg/bouncycastle/asn1/DERVideotexString;

    move-result-object p0

    return-object p0
.end method
