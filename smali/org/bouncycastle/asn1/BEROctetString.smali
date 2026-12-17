###### Class org.bouncycastle.asn1.BEROctetString (org.bouncycastle.asn1.BEROctetString)
.class public Lorg/bouncycastle/asn1/BEROctetString;
.super Lorg/bouncycastle/asn1/ASN1OctetString;


# static fields
.field private static final DEFAULT_SEGMENT_LIMIT:I = 0x3e8


# instance fields
.field private final elements:[Lorg/bouncycastle/asn1/ASN1OctetString;

.field private final segmentLimit:I


# direct methods
.method public constructor <init>([B)V
    .registers 3

    const/16 v0, 0x3e8

    invoke-direct {p0, p1, v0}, Lorg/bouncycastle/asn1/BEROctetString;-><init>([BI)V

    return-void
.end method

.method public constructor <init>([BI)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lorg/bouncycastle/asn1/BEROctetString;-><init>([B[Lorg/bouncycastle/asn1/ASN1OctetString;I)V

    return-void
.end method

.method private constructor <init>([B[Lorg/bouncycastle/asn1/ASN1OctetString;I)V
    .registers 4

    invoke-direct {p0, p1}, Lorg/bouncycastle/asn1/ASN1OctetString;-><init>([B)V

    iput-object p2, p0, Lorg/bouncycastle/asn1/BEROctetString;->elements:[Lorg/bouncycastle/asn1/ASN1OctetString;

    iput p3, p0, Lorg/bouncycastle/asn1/BEROctetString;->segmentLimit:I

    return-void
.end method

.method public constructor <init>([Lorg/bouncycastle/asn1/ASN1OctetString;)V
    .registers 3

    const/16 v0, 0x3e8

    invoke-direct {p0, p1, v0}, Lorg/bouncycastle/asn1/BEROctetString;-><init>([Lorg/bouncycastle/asn1/ASN1OctetString;I)V

    return-void
.end method

.method public constructor <init>([Lorg/bouncycastle/asn1/ASN1OctetString;I)V
    .registers 4

    invoke-static {p1}, Lorg/bouncycastle/asn1/BEROctetString;->flattenOctetStrings([Lorg/bouncycastle/asn1/ASN1OctetString;)[B

    move-result-object v0

    invoke-direct {p0, v0, p1, p2}, Lorg/bouncycastle/asn1/BEROctetString;-><init>([B[Lorg/bouncycastle/asn1/ASN1OctetString;I)V

    return-void
.end method

.method static synthetic access$000(Lorg/bouncycastle/asn1/BEROctetString;)I
    .registers 1

    iget p0, p0, Lorg/bouncycastle/asn1/BEROctetString;->segmentLimit:I

    return p0
.end method

.method static synthetic access$100(Lorg/bouncycastle/asn1/BEROctetString;)[Lorg/bouncycastle/asn1/ASN1OctetString;
    .registers 1

    iget-object p0, p0, Lorg/bouncycastle/asn1/BEROctetString;->elements:[Lorg/bouncycastle/asn1/ASN1OctetString;

    return-object p0
.end method

.method static flattenOctetStrings([Lorg/bouncycastle/asn1/ASN1OctetString;)[B
    .registers 8

    array-length v0, p0

    if-eqz v0, :cond_2d

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_28

    move v1, v2

    move v3, v1

    :goto_9
    if-ge v1, v0, :cond_14

    aget-object v4, p0, v1

    iget-object v4, v4, Lorg/bouncycastle/asn1/ASN1OctetString;->string:[B

    array-length v4, v4

    add-int/2addr v3, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_14
    new-array v1, v3, [B

    move v3, v2

    move v4, v3

    :goto_18
    if-ge v3, v0, :cond_27

    aget-object v5, p0, v3

    iget-object v5, v5, Lorg/bouncycastle/asn1/ASN1OctetString;->string:[B

    array-length v6, v5

    invoke-static {v5, v2, v1, v4, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v5, v5

    add-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    :cond_27
    return-object v1

    :cond_28
    aget-object p0, p0, v2

    iget-object p0, p0, Lorg/bouncycastle/asn1/ASN1OctetString;->string:[B

    return-object p0

    :cond_2d
    sget-object p0, Lorg/bouncycastle/asn1/BEROctetString;->EMPTY_OCTETS:[B

    return-object p0
.end method


# virtual methods
.method encode(Lorg/bouncycastle/asn1/ASN1OutputStream;Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/bouncycastle/asn1/BEROctetString;->encodeConstructed()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_10

    iget-object v0, p0, Lorg/bouncycastle/asn1/BEROctetString;->string:[B

    iget-object v2, p0, Lorg/bouncycastle/asn1/BEROctetString;->string:[B

    array-length v2, v2

    invoke-static {p1, p2, v0, v1, v2}, Lorg/bouncycastle/asn1/DEROctetString;->encode(Lorg/bouncycastle/asn1/ASN1OutputStream;Z[BII)V

    return-void

    :cond_10
    const/16 v0, 0x24

    invoke-virtual {p1, p2, v0}, Lorg/bouncycastle/asn1/ASN1OutputStream;->writeIdentifier(ZI)V

    const/16 p2, 0x80

    invoke-virtual {p1, p2}, Lorg/bouncycastle/asn1/ASN1OutputStream;->write(I)V

    iget-object p2, p0, Lorg/bouncycastle/asn1/BEROctetString;->elements:[Lorg/bouncycastle/asn1/ASN1OctetString;

    if-eqz p2, :cond_22

    invoke-virtual {p1, p2}, Lorg/bouncycastle/asn1/ASN1OutputStream;->writePrimitives([Lorg/bouncycastle/asn1/ASN1Primitive;)V

    goto :goto_3a

    :cond_22
    move p2, v1

    :goto_23
    iget-object v0, p0, Lorg/bouncycastle/asn1/BEROctetString;->string:[B

    array-length v0, v0

    if-ge p2, v0, :cond_3a

    iget-object v0, p0, Lorg/bouncycastle/asn1/BEROctetString;->string:[B

    array-length v0, v0

    sub-int/2addr v0, p2

    iget v2, p0, Lorg/bouncycastle/asn1/BEROctetString;->segmentLimit:I

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v2, 0x1

    iget-object v3, p0, Lorg/bouncycastle/asn1/BEROctetString;->string:[B

    invoke-static {p1, v2, v3, p2, v0}, Lorg/bouncycastle/asn1/DEROctetString;->encode(Lorg/bouncycastle/asn1/ASN1OutputStream;Z[BII)V

    add-int/2addr p2, v0

    goto :goto_23

    :cond_3a
    :goto_3a
    invoke-virtual {p1, v1}, Lorg/bouncycastle/asn1/ASN1OutputStream;->write(I)V

    invoke-virtual {p1, v1}, Lorg/bouncycastle/asn1/ASN1OutputStream;->write(I)V

    return-void
.end method

.method encodeConstructed()Z
    .registers 3

    iget-object v0, p0, Lorg/bouncycastle/asn1/BEROctetString;->elements:[Lorg/bouncycastle/asn1/ASN1OctetString;

    if-nez v0, :cond_e

    iget-object v0, p0, Lorg/bouncycastle/asn1/BEROctetString;->string:[B

    array-length v0, v0

    iget v1, p0, Lorg/bouncycastle/asn1/BEROctetString;->segmentLimit:I

    if-le v0, v1, :cond_c

    goto :goto_e

    :cond_c
    const/4 v0, 0x0

    goto :goto_f

    :cond_e
    :goto_e
    const/4 v0, 0x1

    :goto_f
    return v0
.end method

.method encodedLength(Z)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/bouncycastle/asn1/BEROctetString;->encodeConstructed()Z

    move-result v0

    if-nez v0, :cond_e

    iget-object v0, p0, Lorg/bouncycastle/asn1/BEROctetString;->string:[B

    array-length v0, v0

    invoke-static {p1, v0}, Lorg/bouncycastle/asn1/DEROctetString;->encodedLength(ZI)I

    move-result p1

    return p1

    :cond_e
    if-eqz p1, :cond_12

    const/4 p1, 0x4

    goto :goto_13

    :cond_12
    const/4 p1, 0x3

    :goto_13
    iget-object v0, p0, Lorg/bouncycastle/asn1/BEROctetString;->elements:[Lorg/bouncycastle/asn1/ASN1OctetString;

    const/4 v1, 0x1

    if-eqz v0, :cond_28

    const/4 v0, 0x0

    :goto_19
    iget-object v2, p0, Lorg/bouncycastle/asn1/BEROctetString;->elements:[Lorg/bouncycastle/asn1/ASN1OctetString;

    array-length v3, v2

    if-ge v0, v3, :cond_42

    aget-object v2, v2, v0

    invoke-virtual {v2, v1}, Lorg/bouncycastle/asn1/ASN1OctetString;->encodedLength(Z)I

    move-result v2

    add-int/2addr p1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    :cond_28
    iget-object v0, p0, Lorg/bouncycastle/asn1/BEROctetString;->string:[B

    array-length v0, v0

    iget v2, p0, Lorg/bouncycastle/asn1/BEROctetString;->segmentLimit:I

    div-int/2addr v0, v2

    invoke-static {v1, v2}, Lorg/bouncycastle/asn1/DEROctetString;->encodedLength(ZI)I

    move-result v2

    mul-int/2addr v2, v0

    add-int/2addr p1, v2

    iget-object v2, p0, Lorg/bouncycastle/asn1/BEROctetString;->string:[B

    array-length v2, v2

    iget v3, p0, Lorg/bouncycastle/asn1/BEROctetString;->segmentLimit:I

    mul-int/2addr v0, v3

    sub-int/2addr v2, v0

    if-lez v2, :cond_42

    invoke-static {v1, v2}, Lorg/bouncycastle/asn1/DEROctetString;->encodedLength(ZI)I

    move-result v0

    add-int/2addr p1, v0

    :cond_42
    return p1
.end method

.method public getObjects()Ljava/util/Enumeration;
    .registers 2

    iget-object v0, p0, Lorg/bouncycastle/asn1/BEROctetString;->elements:[Lorg/bouncycastle/asn1/ASN1OctetString;

    if-nez v0, :cond_a

    new-instance v0, Lorg/bouncycastle/asn1/BEROctetString$1;

    invoke-direct {v0, p0}, Lorg/bouncycastle/asn1/BEROctetString$1;-><init>(Lorg/bouncycastle/asn1/BEROctetString;)V

    return-object v0

    :cond_a
    new-instance v0, Lorg/bouncycastle/asn1/BEROctetString$2;

    invoke-direct {v0, p0}, Lorg/bouncycastle/asn1/BEROctetString$2;-><init>(Lorg/bouncycastle/asn1/BEROctetString;)V

    return-object v0
.end method

###### Class org.bouncycastle.asn1.BEROctetString.AnonymousClass1 (org.bouncycastle.asn1.BEROctetString$1)
.class Lorg/bouncycastle/asn1/BEROctetString$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Enumeration;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/bouncycastle/asn1/BEROctetString;->getObjects()Ljava/util/Enumeration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field pos:I

.field final synthetic this$0:Lorg/bouncycastle/asn1/BEROctetString;


# direct methods
.method constructor <init>(Lorg/bouncycastle/asn1/BEROctetString;)V
    .registers 2

    iput-object p1, p0, Lorg/bouncycastle/asn1/BEROctetString$1;->this$0:Lorg/bouncycastle/asn1/BEROctetString;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Lorg/bouncycastle/asn1/BEROctetString$1;->pos:I

    return-void
.end method


# virtual methods
.method public hasMoreElements()Z
    .registers 3

    iget v0, p0, Lorg/bouncycastle/asn1/BEROctetString$1;->pos:I

    iget-object v1, p0, Lorg/bouncycastle/asn1/BEROctetString$1;->this$0:Lorg/bouncycastle/asn1/BEROctetString;

    iget-object v1, v1, Lorg/bouncycastle/asn1/BEROctetString;->string:[B

    array-length v1, v1

    if-ge v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method public nextElement()Ljava/lang/Object;
    .registers 6

    iget v0, p0, Lorg/bouncycastle/asn1/BEROctetString$1;->pos:I

    iget-object v1, p0, Lorg/bouncycastle/asn1/BEROctetString$1;->this$0:Lorg/bouncycastle/asn1/BEROctetString;

    iget-object v1, v1, Lorg/bouncycastle/asn1/BEROctetString;->string:[B

    array-length v1, v1

    if-ge v0, v1, :cond_32

    iget-object v0, p0, Lorg/bouncycastle/asn1/BEROctetString$1;->this$0:Lorg/bouncycastle/asn1/BEROctetString;

    iget-object v0, v0, Lorg/bouncycastle/asn1/BEROctetString;->string:[B

    array-length v0, v0

    iget v1, p0, Lorg/bouncycastle/asn1/BEROctetString$1;->pos:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Lorg/bouncycastle/asn1/BEROctetString$1;->this$0:Lorg/bouncycastle/asn1/BEROctetString;

    invoke-static {v1}, Lorg/bouncycastle/asn1/BEROctetString;->access$000(Lorg/bouncycastle/asn1/BEROctetString;)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    new-array v1, v0, [B

    iget-object v2, p0, Lorg/bouncycastle/asn1/BEROctetString$1;->this$0:Lorg/bouncycastle/asn1/BEROctetString;

    iget-object v2, v2, Lorg/bouncycastle/asn1/BEROctetString;->string:[B

    iget v3, p0, Lorg/bouncycastle/asn1/BEROctetString$1;->pos:I

    const/4 v4, 0x0

    invoke-static {v2, v3, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v2, p0, Lorg/bouncycastle/asn1/BEROctetString$1;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Lorg/bouncycastle/asn1/BEROctetString$1;->pos:I

    new-instance v0, Lorg/bouncycastle/asn1/DEROctetString;

    invoke-direct {v0, v1}, Lorg/bouncycastle/asn1/DEROctetString;-><init>([B)V

    return-object v0

    :cond_32
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

###### Class org.bouncycastle.asn1.BEROctetString.AnonymousClass2 (org.bouncycastle.asn1.BEROctetString$2)
.class Lorg/bouncycastle/asn1/BEROctetString$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Enumeration;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/bouncycastle/asn1/BEROctetString;->getObjects()Ljava/util/Enumeration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field counter:I

.field final synthetic this$0:Lorg/bouncycastle/asn1/BEROctetString;


# direct methods
.method constructor <init>(Lorg/bouncycastle/asn1/BEROctetString;)V
    .registers 2

    iput-object p1, p0, Lorg/bouncycastle/asn1/BEROctetString$2;->this$0:Lorg/bouncycastle/asn1/BEROctetString;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Lorg/bouncycastle/asn1/BEROctetString$2;->counter:I

    return-void
.end method


# virtual methods
.method public hasMoreElements()Z
    .registers 3

    iget v0, p0, Lorg/bouncycastle/asn1/BEROctetString$2;->counter:I

    iget-object v1, p0, Lorg/bouncycastle/asn1/BEROctetString$2;->this$0:Lorg/bouncycastle/asn1/BEROctetString;

    invoke-static {v1}, Lorg/bouncycastle/asn1/BEROctetString;->access$100(Lorg/bouncycastle/asn1/BEROctetString;)[Lorg/bouncycastle/asn1/ASN1OctetString;

    move-result-object v1

    array-length v1, v1

    if-ge v0, v1, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return v0
.end method

.method public nextElement()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lorg/bouncycastle/asn1/BEROctetString$2;->counter:I

    iget-object v1, p0, Lorg/bouncycastle/asn1/BEROctetString$2;->this$0:Lorg/bouncycastle/asn1/BEROctetString;

    invoke-static {v1}, Lorg/bouncycastle/asn1/BEROctetString;->access$100(Lorg/bouncycastle/asn1/BEROctetString;)[Lorg/bouncycastle/asn1/ASN1OctetString;

    move-result-object v1

    array-length v1, v1

    if-ge v0, v1, :cond_1a

    iget-object v0, p0, Lorg/bouncycastle/asn1/BEROctetString$2;->this$0:Lorg/bouncycastle/asn1/BEROctetString;

    invoke-static {v0}, Lorg/bouncycastle/asn1/BEROctetString;->access$100(Lorg/bouncycastle/asn1/BEROctetString;)[Lorg/bouncycastle/asn1/ASN1OctetString;

    move-result-object v0

    iget v1, p0, Lorg/bouncycastle/asn1/BEROctetString$2;->counter:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/bouncycastle/asn1/BEROctetString$2;->counter:I

    aget-object v0, v0, v1

    return-object v0

    :cond_1a
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
