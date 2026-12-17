###### Class org.apache.commons.text.TextStringBuilder (org.apache.commons.text.TextStringBuilder)
.class public Lorg/apache/commons/text/TextStringBuilder;
.super Ljava/lang/Object;
.source "TextStringBuilder.java"

# interfaces
.implements Ljava/lang/CharSequence;
.implements Ljava/lang/Appendable;
.implements Ljava/io/Serializable;
.implements Lorg/apache/commons/text/Builder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderWriter;,
        Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderTokenizer;,
        Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/CharSequence;",
        "Ljava/lang/Appendable;",
        "Ljava/io/Serializable;",
        "Lorg/apache/commons/text/Builder<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# static fields
.field static final CAPACITY:I = 0x20

.field private static final EOS:I = -0x1

.field private static final FALSE_STRING_SIZE:I

.field private static final SPACE:C = ' '

.field private static final TRUE_STRING_SIZE:I

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private buffer:[C

.field private newLine:Ljava/lang/String;

.field private nullText:Ljava/lang/String;

.field private reallocations:I

.field private size:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 270
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sput v0, Lorg/apache/commons/text/TextStringBuilder;->FALSE_STRING_SIZE:I

    .line 282
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sput v0, Lorg/apache/commons/text/TextStringBuilder;->TRUE_STRING_SIZE:I

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const/16 v0, 0x20

    .line 332
    invoke-direct {p0, v0}, Lorg/apache/commons/text/TextStringBuilder;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    .line 370
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-gtz p1, :cond_7

    const/16 p1, 0x20

    .line 371
    :cond_7
    new-array p1, p1, [C

    iput-object p1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;)V
    .registers 3

    .line 359
    invoke-static {p1}, Lorg/apache/commons/lang3/StringUtils;->length(Ljava/lang/CharSequence;)I

    move-result v0

    add-int/lit8 v0, v0, 0x20

    invoke-direct {p0, v0}, Lorg/apache/commons/text/TextStringBuilder;-><init>(I)V

    if-eqz p1, :cond_e

    .line 361
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/CharSequence;)Lorg/apache/commons/text/TextStringBuilder;

    :cond_e
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 380
    invoke-static {p1}, Lorg/apache/commons/lang3/StringUtils;->length(Ljava/lang/CharSequence;)I

    move-result v0

    add-int/lit8 v0, v0, 0x20

    invoke-direct {p0, v0}, Lorg/apache/commons/text/TextStringBuilder;-><init>(I)V

    if-eqz p1, :cond_e

    .line 382
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    :cond_e
    return-void
.end method

.method private constructor <init>([CI)V
    .registers 6

    .line 344
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "initialBuffer"

    .line 345
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [C

    iput-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    if-ltz p2, :cond_15

    .line 346
    array-length v0, p1

    if-gt p2, v0, :cond_15

    .line 349
    iput p2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    return-void

    .line 347
    :cond_15
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "initialBuffer.length="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", length="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private appendFalse(I)V
    .registers 5

    .line 828
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    add-int/lit8 v1, p1, 0x1

    const/16 v2, 0x66

    aput-char v2, v0, p1

    add-int/lit8 p1, v1, 0x1

    const/16 v2, 0x61

    .line 829
    aput-char v2, v0, v1

    add-int/lit8 v1, p1, 0x1

    const/16 v2, 0x6c

    .line 830
    aput-char v2, v0, p1

    add-int/lit8 p1, v1, 0x1

    const/16 v2, 0x73

    .line 831
    aput-char v2, v0, v1

    const/16 v1, 0x65

    .line 832
    aput-char v1, v0, p1

    .line 833
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sget v0, Lorg/apache/commons/text/TextStringBuilder;->FALSE_STRING_SIZE:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    return-void
.end method

.method private appendTrue(I)V
    .registers 5

    .line 1363
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    add-int/lit8 v1, p1, 0x1

    const/16 v2, 0x74

    aput-char v2, v0, p1

    add-int/lit8 p1, v1, 0x1

    const/16 v2, 0x72

    .line 1364
    aput-char v2, v0, v1

    add-int/lit8 v1, p1, 0x1

    const/16 v2, 0x75

    .line 1365
    aput-char v2, v0, p1

    const/16 p1, 0x65

    .line 1366
    aput-char p1, v0, v1

    .line 1367
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sget v0, Lorg/apache/commons/text/TextStringBuilder;->TRUE_STRING_SIZE:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    return-void
.end method

.method private deleteImpl(III)V
    .registers 6

    .line 1748
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sub-int/2addr v1, p2

    invoke-static {v0, p2, v0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1749
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sub-int/2addr p1, p3

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    return-void
.end method

.method private reallocate(I)V
    .registers 3

    .line 2610
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([CI)[C

    move-result-object p1

    iput-object p1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    .line 2611
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->reallocations:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->reallocations:I

    return-void
.end method

.method private replaceImpl(Lorg/apache/commons/text/matcher/StringMatcher;Ljava/lang/String;III)Lorg/apache/commons/text/TextStringBuilder;
    .registers 15

    if-eqz p1, :cond_32

    .line 2798
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-nez v0, :cond_7

    goto :goto_32

    :cond_7
    if-nez p2, :cond_b

    const/4 v0, 0x0

    goto :goto_f

    .line 2801
    :cond_b
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    :goto_f
    move v7, p3

    :goto_10
    if-ge v7, p4, :cond_32

    if-eqz p5, :cond_32

    .line 2803
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    .line 2804
    invoke-interface {p1, v1, v7, p3, p4}, Lorg/apache/commons/text/matcher/StringMatcher;->isMatch([CIII)I

    move-result v8

    if-lez v8, :cond_2f

    add-int v3, v7, v8

    move-object v1, p0

    move v2, v7

    move v4, v8

    move-object v5, p2

    move v6, v0

    .line 2806
    invoke-direct/range {v1 .. v6}, Lorg/apache/commons/text/TextStringBuilder;->replaceImpl(IIILjava/lang/String;I)V

    sub-int/2addr p4, v8

    add-int/2addr p4, v0

    add-int/2addr v7, v0

    add-int/lit8 v7, v7, -0x1

    if-lez p5, :cond_2f

    add-int/lit8 p5, p5, -0x1

    :cond_2f
    add-int/lit8 v7, v7, 0x1

    goto :goto_10

    :cond_32
    :goto_32
    return-object p0
.end method

.method private replaceImpl(IIILjava/lang/String;I)V
    .registers 9

    .line 2770
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sub-int/2addr v0, p3

    add-int/2addr v0, p5

    if-eq p5, p3, :cond_15

    .line 2772
    invoke-virtual {p0, v0}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 2773
    iget-object p3, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    add-int v1, p1, p5

    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sub-int/2addr v2, p2

    invoke-static {p3, p2, p3, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2774
    iput v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    :cond_15
    if-lez p5, :cond_1d

    const/4 p2, 0x0

    .line 2777
    iget-object p3, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    invoke-virtual {p4, p2, p5, p3, p1}, Ljava/lang/String;->getChars(II[CI)V

    :cond_1d
    return-void
.end method

.method public static wrap([C)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    const-string v0, "initialBuffer"

    .line 294
    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 295
    new-instance v0, Lorg/apache/commons/text/TextStringBuilder;

    array-length v1, p0

    invoke-direct {v0, p0, v1}, Lorg/apache/commons/text/TextStringBuilder;-><init>([CI)V

    return-object v0
.end method

.method public static wrap([CI)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    .line 310
    new-instance v0, Lorg/apache/commons/text/TextStringBuilder;

    invoke-direct {v0, p0, p1}, Lorg/apache/commons/text/TextStringBuilder;-><init>([CI)V

    return-object v0
.end method


# virtual methods
.method public bridge synthetic append(C)Ljava/lang/Appendable;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(C)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/CharSequence;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/CharSequence;II)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public append(C)Lorg/apache/commons/text/TextStringBuilder;
    .registers 5

    .line 411
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 412
    invoke-virtual {p0, v0}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 413
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    aput-char p1, v0, v1

    return-object p0
.end method

.method public append(D)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    .line 563
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public append(F)Lorg/apache/commons/text/TextStringBuilder;
    .registers 2

    .line 573
    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public append(I)Lorg/apache/commons/text/TextStringBuilder;
    .registers 2

    .line 583
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public append(J)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    .line 593
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public append(Ljava/lang/CharSequence;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    if-nez p1, :cond_7

    .line 517
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->appendNull()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    .line 519
    :cond_7
    instance-of v0, p1, Lorg/apache/commons/text/TextStringBuilder;

    if-eqz v0, :cond_12

    .line 520
    check-cast p1, Lorg/apache/commons/text/TextStringBuilder;

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Lorg/apache/commons/text/TextStringBuilder;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    .line 522
    :cond_12
    instance-of v0, p1, Ljava/lang/StringBuilder;

    if-eqz v0, :cond_1d

    .line 523
    check-cast p1, Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/StringBuilder;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    .line 525
    :cond_1d
    instance-of v0, p1, Ljava/lang/StringBuffer;

    if-eqz v0, :cond_28

    .line 526
    check-cast p1, Ljava/lang/StringBuffer;

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/StringBuffer;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    .line 528
    :cond_28
    instance-of v0, p1, Ljava/nio/CharBuffer;

    if-eqz v0, :cond_33

    .line 529
    check-cast p1, Ljava/nio/CharBuffer;

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/nio/CharBuffer;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    .line 531
    :cond_33
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public append(Ljava/lang/CharSequence;II)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    if-nez p1, :cond_7

    .line 545
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->appendNull()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    :cond_7
    if-lez p3, :cond_1d

    if-ge p2, p3, :cond_15

    .line 553
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    sub-int/2addr p3, p2

    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;II)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    .line 551
    :cond_15
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    const-string p2, "endIndex must be greater than startIndex"

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 548
    :cond_1d
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    const-string p2, "endIndex must be valid"

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public append(Ljava/lang/Object;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    if-nez p1, :cond_7

    .line 604
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->appendNull()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    .line 606
    :cond_7
    instance-of v0, p1, Ljava/lang/CharSequence;

    if-eqz v0, :cond_12

    .line 607
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/CharSequence;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    .line 609
    :cond_12
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public append(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    const/4 v0, 0x0

    .line 619
    invoke-static {p1}, Lorg/apache/commons/lang3/StringUtils;->length(Ljava/lang/CharSequence;)I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;II)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public append(Ljava/lang/String;II)Lorg/apache/commons/text/TextStringBuilder;
    .registers 7

    if-nez p1, :cond_7

    .line 636
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->appendNull()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    :cond_7
    if-ltz p2, :cond_37

    .line 638
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gt p2, v0, :cond_37

    if-ltz p3, :cond_2f

    add-int v0, p2, p3

    .line 641
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-gt v0, v1, :cond_2f

    if-lez p3, :cond_2e

    .line 645
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->length()I

    move-result v1

    add-int v2, v1, p3

    .line 646
    invoke-virtual {p0, v2}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 647
    iget-object v2, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    invoke-virtual {p1, p2, v0, v2, v1}, Ljava/lang/String;->getChars(II[CI)V

    .line 648
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    :cond_2e
    return-object p0

    .line 642
    :cond_2f
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    const-string p2, "length must be valid"

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 639
    :cond_37
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    const-string p2, "startIndex must be valid"

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public varargs append(Ljava/lang/String;[Ljava/lang/Object;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    .line 662
    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public append(Ljava/lang/StringBuffer;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    const/4 v0, 0x0

    .line 672
    invoke-static {p1}, Lorg/apache/commons/lang3/StringUtils;->length(Ljava/lang/CharSequence;)I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/StringBuffer;II)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public append(Ljava/lang/StringBuffer;II)Lorg/apache/commons/text/TextStringBuilder;
    .registers 7

    if-nez p1, :cond_7

    .line 685
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->appendNull()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    :cond_7
    if-ltz p2, :cond_37

    .line 687
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-gt p2, v0, :cond_37

    if-ltz p3, :cond_2f

    add-int v0, p2, p3

    .line 690
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    if-gt v0, v1, :cond_2f

    if-lez p3, :cond_2e

    .line 694
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->length()I

    move-result v1

    add-int v2, v1, p3

    .line 695
    invoke-virtual {p0, v2}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 696
    iget-object v2, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    invoke-virtual {p1, p2, v0, v2, v1}, Ljava/lang/StringBuffer;->getChars(II[CI)V

    .line 697
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    :cond_2e
    return-object p0

    .line 691
    :cond_2f
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    const-string p2, "length must be valid"

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 688
    :cond_37
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    const-string p2, "startIndex must be valid"

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public append(Ljava/lang/StringBuilder;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    const/4 v0, 0x0

    .line 709
    invoke-static {p1}, Lorg/apache/commons/lang3/StringUtils;->length(Ljava/lang/CharSequence;)I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/StringBuilder;II)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public append(Ljava/lang/StringBuilder;II)Lorg/apache/commons/text/TextStringBuilder;
    .registers 7

    if-nez p1, :cond_7

    .line 722
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->appendNull()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    :cond_7
    if-ltz p2, :cond_37

    .line 724
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-gt p2, v0, :cond_37

    if-ltz p3, :cond_2f

    add-int v0, p2, p3

    .line 727
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-gt v0, v1, :cond_2f

    if-lez p3, :cond_2e

    .line 731
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->length()I

    move-result v1

    add-int v2, v1, p3

    .line 732
    invoke-virtual {p0, v2}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 733
    iget-object v2, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    invoke-virtual {p1, p2, v0, v2, v1}, Ljava/lang/StringBuilder;->getChars(II[CI)V

    .line 734
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    :cond_2e
    return-object p0

    .line 728
    :cond_2f
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    const-string p2, "length must be valid"

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 725
    :cond_37
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    const-string p2, "startIndex must be valid"

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public append(Ljava/nio/CharBuffer;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    const/4 v0, 0x0

    .line 475
    invoke-static {p1}, Lorg/apache/commons/lang3/StringUtils;->length(Ljava/lang/CharSequence;)I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/nio/CharBuffer;II)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public append(Ljava/nio/CharBuffer;II)Lorg/apache/commons/text/TextStringBuilder;
    .registers 7

    if-nez p1, :cond_7

    .line 488
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->appendNull()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    .line 490
    :cond_7
    invoke-virtual {p1}, Ljava/nio/CharBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 491
    invoke-virtual {p1}, Ljava/nio/CharBuffer;->remaining()I

    move-result v0

    if-ltz p2, :cond_45

    if-gt p2, v0, :cond_45

    if-ltz p3, :cond_3d

    add-int v1, p2, p3

    if-gt v1, v0, :cond_3d

    .line 498
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->length()I

    move-result v0

    add-int v1, v0, p3

    .line 499
    invoke-virtual {p0, v1}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 500
    invoke-virtual {p1}, Ljava/nio/CharBuffer;->array()[C

    move-result-object v1

    invoke-virtual {p1}, Ljava/nio/CharBuffer;->arrayOffset()I

    move-result v2

    invoke-virtual {p1}, Ljava/nio/CharBuffer;->position()I

    move-result p1

    add-int/2addr v2, p1

    add-int/2addr v2, p2

    iget-object p1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    invoke-static {v1, v2, p1, v0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 501
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    goto :goto_54

    .line 496
    :cond_3d
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    const-string p2, "length must be valid"

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 493
    :cond_45
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    const-string p2, "startIndex must be valid"

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 503
    :cond_4d
    invoke-virtual {p1}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;II)Lorg/apache/commons/text/TextStringBuilder;

    :goto_54
    return-object p0
.end method

.method public append(Lorg/apache/commons/text/TextStringBuilder;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    const/4 v0, 0x0

    .line 746
    invoke-static {p1}, Lorg/apache/commons/lang3/StringUtils;->length(Ljava/lang/CharSequence;)I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/commons/text/TextStringBuilder;->append(Lorg/apache/commons/text/TextStringBuilder;II)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public append(Lorg/apache/commons/text/TextStringBuilder;II)Lorg/apache/commons/text/TextStringBuilder;
    .registers 7

    if-nez p1, :cond_7

    .line 759
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->appendNull()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    :cond_7
    if-ltz p2, :cond_37

    .line 761
    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->length()I

    move-result v0

    if-gt p2, v0, :cond_37

    if-ltz p3, :cond_2f

    add-int v0, p2, p3

    .line 764
    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->length()I

    move-result v1

    if-gt v0, v1, :cond_2f

    if-lez p3, :cond_2e

    .line 768
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->length()I

    move-result v1

    add-int v2, v1, p3

    .line 769
    invoke-virtual {p0, v2}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 770
    iget-object v2, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    invoke-virtual {p1, p2, v0, v2, v1}, Lorg/apache/commons/text/TextStringBuilder;->getChars(II[CI)V

    .line 771
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    :cond_2e
    return-object p0

    .line 765
    :cond_2f
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    const-string p2, "length must be valid"

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 762
    :cond_37
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    const-string p2, "startIndex must be valid"

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public append(Z)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    if-eqz p1, :cond_10

    .line 394
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sget v0, Lorg/apache/commons/text/TextStringBuilder;->TRUE_STRING_SIZE:I

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 395
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-direct {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->appendTrue(I)V

    goto :goto_1d

    .line 397
    :cond_10
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sget v0, Lorg/apache/commons/text/TextStringBuilder;->FALSE_STRING_SIZE:I

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 398
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-direct {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->appendFalse(I)V

    :goto_1d
    return-object p0
.end method

.method public append([C)Lorg/apache/commons/text/TextStringBuilder;
    .registers 6

    if-nez p1, :cond_7

    .line 425
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->appendNull()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    .line 427
    :cond_7
    array-length v0, p1

    if-lez v0, :cond_1e

    .line 429
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->length()I

    move-result v1

    add-int v2, v1, v0

    .line 430
    invoke-virtual {p0, v2}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    const/4 v2, 0x0

    .line 431
    iget-object v3, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    invoke-static {p1, v2, v3, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 432
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    :cond_1e
    return-object p0
.end method

.method public append([CII)Lorg/apache/commons/text/TextStringBuilder;
    .registers 6

    if-nez p1, :cond_7

    .line 451
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->appendNull()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    :cond_7
    if-ltz p2, :cond_3e

    .line 453
    array-length v0, p1

    if-gt p2, v0, :cond_3e

    if-ltz p3, :cond_29

    add-int v0, p2, p3

    .line 456
    array-length v1, p1

    if-gt v0, v1, :cond_29

    if-lez p3, :cond_28

    .line 460
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->length()I

    move-result v0

    add-int v1, v0, p3

    .line 461
    invoke-virtual {p0, v1}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 462
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    invoke-static {p1, p2, v1, v0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 463
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    :cond_28
    return-object p0

    .line 457
    :cond_29
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Invalid length: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 454
    :cond_3e
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Invalid startIndex: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public appendAll(Ljava/lang/Iterable;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "*>;)",
            "Lorg/apache/commons/text/TextStringBuilder;"
        }
    .end annotation

    if-eqz p1, :cond_a

    .line 785
    new-instance v0, Lorg/apache/commons/text/TextStringBuilder$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/apache/commons/text/TextStringBuilder$$ExternalSyntheticLambda0;-><init>(Lorg/apache/commons/text/TextStringBuilder;)V

    invoke-interface {p1, v0}, Ljava/lang/Iterable;->forEach(Ljava/util/function/Consumer;)V

    :cond_a
    return-object p0
.end method

.method public appendAll(Ljava/util/Iterator;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "*>;)",
            "Lorg/apache/commons/text/TextStringBuilder;"
        }
    .end annotation

    if-eqz p1, :cond_a

    .line 799
    new-instance v0, Lorg/apache/commons/text/TextStringBuilder$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/apache/commons/text/TextStringBuilder$$ExternalSyntheticLambda0;-><init>(Lorg/apache/commons/text/TextStringBuilder;)V

    invoke-interface {p1, v0}, Ljava/util/Iterator;->forEachRemaining(Ljava/util/function/Consumer;)V

    :cond_a
    return-object p0
.end method

.method public varargs appendAll([Ljava/lang/Object;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)",
            "Lorg/apache/commons/text/TextStringBuilder;"
        }
    .end annotation

    if-eqz p1, :cond_11

    .line 818
    array-length v0, p1

    if-lez v0, :cond_11

    .line 819
    array-length v0, p1

    const/4 v1, 0x0

    :goto_7
    if-ge v1, v0, :cond_11

    aget-object v2, p1, v1

    .line 820
    invoke-virtual {p0, v2}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/Object;)Lorg/apache/commons/text/TextStringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_11
    return-object p0
.end method

.method public appendFixedWidthPadLeft(IIC)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    .line 846
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/text/TextStringBuilder;->appendFixedWidthPadLeft(Ljava/lang/Object;IC)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendFixedWidthPadLeft(Ljava/lang/Object;IC)Lorg/apache/commons/text/TextStringBuilder;
    .registers 10

    if-lez p2, :cond_44

    .line 861
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr v0, p2

    invoke-virtual {p0, v0}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    if-nez p1, :cond_f

    .line 862
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->getNullText()Ljava/lang/String;

    move-result-object p1

    goto :goto_13

    :cond_f
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_13
    if-nez p1, :cond_17

    const-string p1, ""

    .line 866
    :cond_17
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lt v0, p2, :cond_27

    sub-int p3, v0, p2

    .line 868
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-virtual {p1, p3, v0, v1, v2}, Ljava/lang/String;->getChars(II[CI)V

    goto :goto_3f

    :cond_27
    sub-int v1, p2, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_2b
    if-ge v3, v1, :cond_37

    .line 872
    iget-object v4, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v5, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr v5, v3

    aput-char p3, v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_2b

    .line 874
    :cond_37
    iget-object p3, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v3, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr v3, v1

    invoke-virtual {p1, v2, v0, p3, v3}, Ljava/lang/String;->getChars(II[CI)V

    .line 876
    :goto_3f
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr p1, p2

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    :cond_44
    return-object p0
.end method

.method public appendFixedWidthPadRight(IIC)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    .line 891
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/text/TextStringBuilder;->appendFixedWidthPadRight(Ljava/lang/Object;IC)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendFixedWidthPadRight(Ljava/lang/Object;IC)Lorg/apache/commons/text/TextStringBuilder;
    .registers 9

    if-lez p2, :cond_41

    .line 906
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr v0, p2

    invoke-virtual {p0, v0}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    if-nez p1, :cond_f

    .line 907
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->getNullText()Ljava/lang/String;

    move-result-object p1

    goto :goto_13

    :cond_f
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_13
    if-nez p1, :cond_17

    const-string p1, ""

    .line 911
    :cond_17
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-lt v0, p2, :cond_26

    .line 913
    iget-object p3, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-virtual {p1, v1, p2, p3, v0}, Ljava/lang/String;->getChars(II[CI)V

    goto :goto_3c

    :cond_26
    sub-int v2, p2, v0

    .line 916
    iget-object v3, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v4, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-virtual {p1, v1, v0, v3, v4}, Ljava/lang/String;->getChars(II[CI)V

    :goto_2f
    if-ge v1, v2, :cond_3c

    .line 918
    iget-object p1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v3, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr v3, v0

    add-int/2addr v3, v1

    aput-char p3, p1, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_2f

    .line 921
    :cond_3c
    :goto_3c
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr p1, p2

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    :cond_41
    return-object p0
.end method

.method public appendNewLine()Lorg/apache/commons/text/TextStringBuilder;
    .registers 2

    .line 1137
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->newLine:Ljava/lang/String;

    if-nez v0, :cond_c

    .line 1138
    invoke-static {}, Ljava/lang/System;->lineSeparator()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    return-object p0

    .line 1141
    :cond_c
    invoke-virtual {p0, v0}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object v0

    return-object v0
.end method

.method public appendNull()Lorg/apache/commons/text/TextStringBuilder;
    .registers 2

    .line 1150
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->nullText:Ljava/lang/String;

    if-nez v0, :cond_5

    return-object p0

    .line 1153
    :cond_5
    invoke-virtual {p0, v0}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object v0

    return-object v0
.end method

.method public appendPadding(IC)Lorg/apache/commons/text/TextStringBuilder;
    .registers 7

    if-ltz p1, :cond_18

    .line 1165
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    const/4 v0, 0x0

    :goto_9
    if-ge v0, p1, :cond_18

    .line 1167
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    aput-char p2, v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_18
    return-object p0
.end method

.method public appendSeparator(C)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    .line 1194
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->isNotEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1195
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(C)Lorg/apache/commons/text/TextStringBuilder;

    :cond_9
    return-object p0
.end method

.method public appendSeparator(CC)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    .line 1211
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1212
    invoke-virtual {p0, p2}, Lorg/apache/commons/text/TextStringBuilder;->append(C)Lorg/apache/commons/text/TextStringBuilder;

    goto :goto_d

    .line 1214
    :cond_a
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(C)Lorg/apache/commons/text/TextStringBuilder;

    :goto_d
    return-object p0
.end method

.method public appendSeparator(CI)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    if-lez p2, :cond_5

    .line 1243
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(C)Lorg/apache/commons/text/TextStringBuilder;

    :cond_5
    return-object p0
.end method

.method public appendSeparator(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    const/4 v0, 0x0

    .line 1270
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/text/TextStringBuilder;->appendSeparator(Ljava/lang/String;Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendSeparator(Ljava/lang/String;I)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    if-eqz p1, :cond_7

    if-lez p2, :cond_7

    .line 1297
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    :cond_7
    return-object p0
.end method

.method public appendSeparator(Ljava/lang/String;Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    .line 1329
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    move-object p1, p2

    :cond_7
    if-eqz p1, :cond_c

    .line 1331
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    :cond_c
    return-object p0
.end method

.method public appendTo(Ljava/lang/Appendable;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1348
    instance-of v0, p1, Ljava/io/Writer;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 1349
    check-cast p1, Ljava/io/Writer;

    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-virtual {p1, v0, v1, v2}, Ljava/io/Writer;->write([CII)V

    goto :goto_3c

    .line 1350
    :cond_f
    instance-of v0, p1, Ljava/lang/StringBuilder;

    if-eqz v0, :cond_1d

    .line 1351
    check-cast p1, Ljava/lang/StringBuilder;

    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-virtual {p1, v0, v1, v2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    goto :goto_3c

    .line 1352
    :cond_1d
    instance-of v0, p1, Ljava/lang/StringBuffer;

    if-eqz v0, :cond_2b

    .line 1353
    check-cast p1, Ljava/lang/StringBuffer;

    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-virtual {p1, v0, v1, v2}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    goto :goto_3c

    .line 1354
    :cond_2b
    instance-of v0, p1, Ljava/nio/CharBuffer;

    if-eqz v0, :cond_39

    .line 1355
    check-cast p1, Ljava/nio/CharBuffer;

    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-virtual {p1, v0, v1, v2}, Ljava/nio/CharBuffer;->put([CII)Ljava/nio/CharBuffer;

    goto :goto_3c

    .line 1357
    :cond_39
    invoke-interface {p1, p0}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    :goto_3c
    return-void
.end method

.method public appendWithSeparators(Ljava/lang/Iterable;Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Lorg/apache/commons/text/TextStringBuilder;"
        }
    .end annotation

    if-eqz p1, :cond_9

    .line 1380
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->appendWithSeparators(Ljava/util/Iterator;Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    :cond_9
    return-object p0
.end method

.method public appendWithSeparators(Ljava/util/Iterator;Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Lorg/apache/commons/text/TextStringBuilder;"
        }
    .end annotation

    if-eqz p1, :cond_1f

    const-string v0, ""

    .line 1395
    invoke-static {p2, v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1396
    :cond_8
    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 1397
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/Object;)Lorg/apache/commons/text/TextStringBuilder;

    .line 1398
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1399
    invoke-virtual {p0, p2}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    goto :goto_8

    :cond_1f
    return-object p0
.end method

.method public appendWithSeparators([Ljava/lang/Object;Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 5

    if-eqz p1, :cond_20

    .line 1415
    array-length v0, p1

    if-lez v0, :cond_20

    const-string v0, ""

    .line 1416
    invoke-static {p2, v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    .line 1417
    aget-object v0, p1, v0

    invoke-virtual {p0, v0}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/Object;)Lorg/apache/commons/text/TextStringBuilder;

    const/4 v0, 0x1

    .line 1418
    :goto_12
    array-length v1, p1

    if-ge v0, v1, :cond_20

    .line 1419
    invoke-virtual {p0, p2}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    .line 1420
    aget-object v1, p1, v0

    invoke-virtual {p0, v1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/Object;)Lorg/apache/commons/text/TextStringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    :cond_20
    return-object p0
.end method

.method public appendln(C)Lorg/apache/commons/text/TextStringBuilder;
    .registers 2

    .line 943
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(C)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->appendNewLine()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendln(D)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    .line 977
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->append(D)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->appendNewLine()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendln(F)Lorg/apache/commons/text/TextStringBuilder;
    .registers 2

    .line 987
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(F)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->appendNewLine()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendln(I)Lorg/apache/commons/text/TextStringBuilder;
    .registers 2

    .line 997
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(I)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->appendNewLine()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendln(J)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    .line 1007
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->append(J)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->appendNewLine()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendln(Ljava/lang/Object;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 2

    .line 1017
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/Object;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->appendNewLine()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendln(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 2

    .line 1027
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->appendNewLine()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendln(Ljava/lang/String;II)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    .line 1040
    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;II)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->appendNewLine()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public varargs appendln(Ljava/lang/String;[Ljava/lang/Object;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    .line 1052
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;[Ljava/lang/Object;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->appendNewLine()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendln(Ljava/lang/StringBuffer;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 2

    .line 1063
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/StringBuffer;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->appendNewLine()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendln(Ljava/lang/StringBuffer;II)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    .line 1076
    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/StringBuffer;II)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->appendNewLine()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendln(Ljava/lang/StringBuilder;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 2

    .line 1087
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/StringBuilder;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->appendNewLine()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendln(Ljava/lang/StringBuilder;II)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    .line 1100
    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/StringBuilder;II)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->appendNewLine()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendln(Lorg/apache/commons/text/TextStringBuilder;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 2

    .line 1111
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Lorg/apache/commons/text/TextStringBuilder;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->appendNewLine()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendln(Lorg/apache/commons/text/TextStringBuilder;II)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    .line 1124
    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/text/TextStringBuilder;->append(Lorg/apache/commons/text/TextStringBuilder;II)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->appendNewLine()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendln(Z)Lorg/apache/commons/text/TextStringBuilder;
    .registers 2

    .line 933
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Z)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->appendNewLine()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendln([C)Lorg/apache/commons/text/TextStringBuilder;
    .registers 2

    .line 954
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append([C)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->appendNewLine()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public appendln([CII)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    .line 967
    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/text/TextStringBuilder;->append([CII)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->appendNewLine()Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public asReader()Ljava/io/Reader;
    .registers 2

    .line 1446
    new-instance v0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;

    invoke-direct {v0, p0}, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;-><init>(Lorg/apache/commons/text/TextStringBuilder;)V

    return-object v0
.end method

.method public asTokenizer()Lorg/apache/commons/text/StringTokenizer;
    .registers 2

    .line 1485
    new-instance v0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderTokenizer;

    invoke-direct {v0, p0}, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderTokenizer;-><init>(Lorg/apache/commons/text/TextStringBuilder;)V

    return-object v0
.end method

.method public asWriter()Ljava/io/Writer;
    .registers 2

    .line 1509
    new-instance v0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderWriter;

    invoke-direct {v0, p0}, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderWriter;-><init>(Lorg/apache/commons/text/TextStringBuilder;)V

    return-object v0
.end method

.method public bridge synthetic build()Ljava/lang/Object;
    .registers 2

    .line 77
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->build()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public build()Ljava/lang/String;
    .registers 2

    .line 1520
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public capacity()I
    .registers 2

    .line 1529
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    array-length v0, v0

    return v0
.end method

.method public charAt(I)C
    .registers 3

    .line 1543
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->validateIndex(I)V

    .line 1544
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    aget-char p1, v0, p1

    return p1
.end method

.method public clear()Lorg/apache/commons/text/TextStringBuilder;
    .registers 2

    const/4 v0, 0x0

    .line 1561
    iput v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    return-object p0
.end method

.method public contains(C)Z
    .registers 6

    .line 1572
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    const/4 v1, 0x0

    move v2, v1

    .line 1573
    :goto_4
    iget v3, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-ge v2, v3, :cond_11

    .line 1574
    aget-char v3, v0, v2

    if-ne v3, p1, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_11
    return v1
.end method

.method public contains(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    .line 1588
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/text/TextStringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result p1

    if-ltz p1, :cond_8

    const/4 v0, 0x1

    :cond_8
    return v0
.end method

.method public contains(Lorg/apache/commons/text/matcher/StringMatcher;)Z
    .registers 3

    const/4 v0, 0x0

    .line 1602
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/text/TextStringBuilder;->indexOf(Lorg/apache/commons/text/matcher/StringMatcher;I)I

    move-result p1

    if-ltz p1, :cond_8

    const/4 v0, 0x1

    :cond_8
    return v0
.end method

.method public delete(II)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    .line 1614
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->validateRange(II)I

    move-result p2

    sub-int v0, p2, p1

    if-lez v0, :cond_b

    .line 1617
    invoke-direct {p0, p1, p2, v0}, Lorg/apache/commons/text/TextStringBuilder;->deleteImpl(III)V

    :cond_b
    return-object p0
.end method

.method public deleteAll(C)Lorg/apache/commons/text/TextStringBuilder;
    .registers 5

    const/4 v0, 0x0

    .line 1629
    :goto_1
    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-ge v0, v1, :cond_22

    .line 1630
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    aget-char v1, v1, v0

    if-ne v1, p1, :cond_1f

    move v1, v0

    :cond_c
    add-int/lit8 v1, v1, 0x1

    .line 1632
    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-ge v1, v2, :cond_18

    .line 1633
    iget-object v2, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    aget-char v2, v2, v1

    if-eq v2, p1, :cond_c

    :cond_18
    sub-int v2, v1, v0

    .line 1638
    invoke-direct {p0, v0, v1, v2}, Lorg/apache/commons/text/TextStringBuilder;->deleteImpl(III)V

    sub-int v0, v1, v2

    :cond_1f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_22
    return-object p0
.end method

.method public deleteAll(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_5

    move v1, v0

    goto :goto_9

    .line 1652
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    :goto_9
    if-lez v1, :cond_1b

    .line 1654
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/text/TextStringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v0

    :goto_f
    if-ltz v0, :cond_1b

    add-int v2, v0, v1

    .line 1656
    invoke-direct {p0, v0, v2, v1}, Lorg/apache/commons/text/TextStringBuilder;->deleteImpl(III)V

    .line 1657
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/text/TextStringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v0

    goto :goto_f

    :cond_1b
    return-object p0
.end method

.method public deleteAll(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 8

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 1674
    iget v4, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    const/4 v5, -0x1

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lorg/apache/commons/text/TextStringBuilder;->replace(Lorg/apache/commons/text/matcher/StringMatcher;Ljava/lang/String;III)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public deleteCharAt(I)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    .line 1687
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->validateIndex(I)V

    add-int/lit8 v0, p1, 0x1

    const/4 v1, 0x1

    .line 1688
    invoke-direct {p0, p1, v0, v1}, Lorg/apache/commons/text/TextStringBuilder;->deleteImpl(III)V

    return-object p0
.end method

.method public deleteFirst(C)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    const/4 v0, 0x0

    .line 1699
    :goto_1
    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-ge v0, v1, :cond_15

    .line 1700
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    aget-char v1, v1, v0

    if-ne v1, p1, :cond_12

    add-int/lit8 p1, v0, 0x1

    const/4 v1, 0x1

    .line 1701
    invoke-direct {p0, v0, p1, v1}, Lorg/apache/commons/text/TextStringBuilder;->deleteImpl(III)V

    goto :goto_15

    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_15
    :goto_15
    return-object p0
.end method

.method public deleteFirst(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_5

    move v1, v0

    goto :goto_9

    .line 1715
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    :goto_9
    if-lez v1, :cond_16

    .line 1717
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/text/TextStringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result p1

    if-ltz p1, :cond_16

    add-int v0, p1, v1

    .line 1719
    invoke-direct {p0, p1, v0, v1}, Lorg/apache/commons/text/TextStringBuilder;->deleteImpl(III)V

    :cond_16
    return-object p0
.end method

.method public deleteFirst(Lorg/apache/commons/text/matcher/StringMatcher;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 8

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 1736
    iget v4, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lorg/apache/commons/text/TextStringBuilder;->replace(Lorg/apache/commons/text/matcher/StringMatcher;Ljava/lang/String;III)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public drainChar(I)C
    .registers 3

    .line 1763
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->validateIndex(I)V

    .line 1764
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    aget-char v0, v0, p1

    .line 1765
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->deleteCharAt(I)Lorg/apache/commons/text/TextStringBuilder;

    return v0
.end method

.method public drainChars(II[CI)I
    .registers 6

    sub-int/2addr p2, p1

    .line 1782
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_20

    if-eqz p2, :cond_20

    array-length v0, p3

    if-nez v0, :cond_d

    goto :goto_20

    .line 1785
    :cond_d
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    array-length v0, p3

    sub-int/2addr v0, p4

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 1786
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/apache/commons/text/TextStringBuilder;->getChars(II[CI)V

    .line 1787
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->delete(II)Lorg/apache/commons/text/TextStringBuilder;

    return p2

    :cond_20
    :goto_20
    const/4 p1, 0x0

    return p1
.end method

.method public endsWith(Ljava/lang/String;)Z
    .registers 9

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 1804
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_c

    return v2

    .line 1808
    :cond_c
    iget v3, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-le v1, v3, :cond_11

    return v0

    :cond_11
    sub-int/2addr v3, v1

    move v4, v0

    :goto_13
    if-ge v4, v1, :cond_25

    .line 1813
    iget-object v5, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    aget-char v5, v5, v3

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-eq v5, v6, :cond_20

    return v0

    :cond_20
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_25
    return v2
.end method

.method public ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    if-lez p1, :cond_c

    .line 1828
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    array-length v0, v0

    sub-int v0, p1, v0

    if-lez v0, :cond_c

    .line 1829
    invoke-direct {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->reallocate(I)V

    :cond_c
    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 1842
    instance-of v0, p1, Lorg/apache/commons/text/TextStringBuilder;

    if-eqz v0, :cond_e

    check-cast p1, Lorg/apache/commons/text/TextStringBuilder;

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->equals(Lorg/apache/commons/text/TextStringBuilder;)Z

    move-result p1

    if-eqz p1, :cond_e

    const/4 p1, 0x1

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :goto_f
    return p1
.end method

.method public equals(Lorg/apache/commons/text/TextStringBuilder;)Z
    .registers 8

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    .line 1858
    :cond_8
    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    iget v3, p1, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-eq v2, v3, :cond_f

    return v1

    .line 1863
    :cond_f
    iget-object v3, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    .line 1864
    iget-object p1, p1, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    sub-int/2addr v2, v0

    :goto_14
    if-ltz v2, :cond_20

    .line 1866
    aget-char v4, v3, v2

    aget-char v5, p1, v2

    if-eq v4, v5, :cond_1d

    return v1

    :cond_1d
    add-int/lit8 v2, v2, -0x1

    goto :goto_14

    :cond_20
    return v0
.end method

.method public equalsIgnoreCase(Lorg/apache/commons/text/TextStringBuilder;)Z
    .registers 8

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 1884
    :cond_4
    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    iget v2, p1, Lorg/apache/commons/text/TextStringBuilder;->size:I

    const/4 v3, 0x0

    if-eq v1, v2, :cond_c

    return v3

    .line 1887
    :cond_c
    iget-object v2, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    .line 1888
    iget-object p1, p1, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    sub-int/2addr v1, v0

    :goto_11
    if-ltz v1, :cond_27

    .line 1890
    aget-char v4, v2, v1

    .line 1891
    aget-char v5, p1, v1

    if-eq v4, v5, :cond_24

    .line 1892
    invoke-static {v4}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v4

    invoke-static {v5}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v5

    if-eq v4, v5, :cond_24

    return v3

    :cond_24
    add-int/lit8 v1, v1, -0x1

    goto :goto_11

    :cond_27
    return v0
.end method

.method getBuffer()[C
    .registers 2

    .line 1901
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    return-object v0
.end method

.method public getChars(II[CI)V
    .registers 6

    if-ltz p1, :cond_21

    if-ltz p2, :cond_1b

    .line 1933
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->length()I

    move-result v0

    if-gt p2, v0, :cond_1b

    if-gt p1, p2, :cond_13

    .line 1939
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    sub-int/2addr p2, p1

    invoke-static {v0, p1, p3, p4, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    .line 1937
    :cond_13
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    const-string p2, "end < start"

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1934
    :cond_1b
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(I)V

    throw p1

    .line 1931
    :cond_21
    new-instance p2, Ljava/lang/StringIndexOutOfBoundsException;

    invoke-direct {p2, p1}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(I)V

    throw p2
.end method

.method public getChars([C)[C
    .registers 5

    .line 1911
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->length()I

    move-result v0

    if-eqz p1, :cond_9

    .line 1912
    array-length v1, p1

    if-ge v1, v0, :cond_b

    .line 1913
    :cond_9
    new-array p1, v0, [C

    .line 1915
    :cond_b
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    const/4 v2, 0x0

    invoke-static {v1, v2, p1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p1
.end method

.method public getNewLineText()Ljava/lang/String;
    .registers 2

    .line 1948
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->newLine:Ljava/lang/String;

    return-object v0
.end method

.method public getNullText()Ljava/lang/String;
    .registers 2

    .line 1957
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->nullText:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    .line 1967
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public indexOf(C)I
    .registers 3

    const/4 v0, 0x0

    .line 1977
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/text/TextStringBuilder;->indexOf(CI)I

    move-result p1

    return p1
.end method

.method public indexOf(CI)I
    .registers 6

    const/4 v0, 0x0

    .line 1988
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 1989
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    const/4 v1, -0x1

    if-lt p2, v0, :cond_b

    return v1

    .line 1992
    :cond_b
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    .line 1993
    :goto_d
    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-ge p2, v2, :cond_19

    .line 1994
    aget-char v2, v0, p2

    if-ne v2, p1, :cond_16

    return p2

    :cond_16
    add-int/lit8 p2, p2, 0x1

    goto :goto_d

    :cond_19
    return v1
.end method

.method public indexOf(Ljava/lang/String;)I
    .registers 3

    const/4 v0, 0x0

    .line 2011
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/text/TextStringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public indexOf(Ljava/lang/String;I)I
    .registers 11

    const/4 v0, 0x0

    .line 2026
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/4 v1, -0x1

    if-eqz p1, :cond_3f

    .line 2027
    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-lt p2, v2, :cond_d

    goto :goto_3f

    .line 2030
    :cond_d
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1d

    .line 2032
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->indexOf(CI)I

    move-result p1

    return p1

    :cond_1d
    if-nez v2, :cond_20

    return p2

    .line 2037
    :cond_20
    iget v4, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-le v2, v4, :cond_25

    return v1

    .line 2040
    :cond_25
    iget-object v5, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    sub-int/2addr v4, v2

    add-int/2addr v4, v3

    :goto_29
    if-ge p2, v4, :cond_3f

    move v3, v0

    :goto_2c
    if-ge v3, v2, :cond_3e

    .line 2044
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    add-int v7, p2, v3

    aget-char v7, v5, v7

    if-eq v6, v7, :cond_3b

    add-int/lit8 p2, p2, 0x1

    goto :goto_29

    :cond_3b
    add-int/lit8 v3, v3, 0x1

    goto :goto_2c

    :cond_3e
    return p2

    :cond_3f
    :goto_3f
    return v1
.end method

.method public indexOf(Lorg/apache/commons/text/matcher/StringMatcher;)I
    .registers 3

    const/4 v0, 0x0

    .line 2064
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/text/TextStringBuilder;->indexOf(Lorg/apache/commons/text/matcher/StringMatcher;I)I

    move-result p1

    return p1
.end method

.method public indexOf(Lorg/apache/commons/text/matcher/StringMatcher;I)I
    .registers 8

    const/4 v0, 0x0

    .line 2079
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/4 v0, -0x1

    if-eqz p1, :cond_1c

    .line 2080
    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-lt p2, v1, :cond_d

    goto :goto_1c

    .line 2084
    :cond_d
    iget-object v2, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    move v3, p2

    :goto_10
    if-ge v3, v1, :cond_1c

    .line 2086
    invoke-interface {p1, v2, v3, p2, v1}, Lorg/apache/commons/text/matcher/StringMatcher;->isMatch([CIII)I

    move-result v4

    if-lez v4, :cond_19

    return v3

    :cond_19
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    :cond_1c
    :goto_1c
    return v0
.end method

.method public insert(IC)Lorg/apache/commons/text/TextStringBuilder;
    .registers 6

    .line 2124
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->validateIndex(I)V

    .line 2125
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 2126
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    add-int/lit8 v1, p1, 0x1

    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sub-int/2addr v2, p1

    invoke-static {v0, p1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2127
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    aput-char p2, v0, p1

    .line 2128
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    return-object p0
.end method

.method public insert(ID)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    .line 2194
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->insert(ILjava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public insert(IF)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    .line 2206
    invoke-static {p2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->insert(ILjava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public insert(II)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    .line 2218
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->insert(ILjava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public insert(IJ)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    .line 2230
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->insert(ILjava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public insert(ILjava/lang/Object;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    if-nez p2, :cond_9

    .line 2244
    iget-object p2, p0, Lorg/apache/commons/text/TextStringBuilder;->nullText:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->insert(ILjava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    .line 2246
    :cond_9
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->insert(ILjava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public insert(ILjava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 8

    .line 2258
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->validateIndex(I)V

    if-nez p2, :cond_7

    .line 2260
    iget-object p2, p0, Lorg/apache/commons/text/TextStringBuilder;->nullText:Ljava/lang/String;

    :cond_7
    if-eqz p2, :cond_27

    .line 2263
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_27

    .line 2265
    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr v1, v0

    .line 2266
    invoke-virtual {p0, v1}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 2267
    iget-object v2, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    add-int v3, p1, v0

    iget v4, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sub-int/2addr v4, p1

    invoke-static {v2, p1, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2268
    iput v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    const/4 v1, 0x0

    .line 2269
    iget-object v2, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    invoke-virtual {p2, v1, v0, v2, p1}, Ljava/lang/String;->getChars(II[CI)V

    :cond_27
    return-object p0
.end method

.method public insert(IZ)Lorg/apache/commons/text/TextStringBuilder;
    .registers 5

    .line 2102
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->validateIndex(I)V

    if-eqz p2, :cond_1a

    .line 2104
    iget p2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sget v0, Lorg/apache/commons/text/TextStringBuilder;->TRUE_STRING_SIZE:I

    add-int/2addr p2, v0

    invoke-virtual {p0, p2}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 2105
    iget-object p2, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    add-int/2addr v0, p1

    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sub-int/2addr v1, p1

    invoke-static {p2, p1, p2, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2106
    invoke-direct {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->appendTrue(I)V

    goto :goto_2e

    .line 2108
    :cond_1a
    iget p2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sget v0, Lorg/apache/commons/text/TextStringBuilder;->FALSE_STRING_SIZE:I

    add-int/2addr p2, v0

    invoke-virtual {p0, p2}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 2109
    iget-object p2, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    add-int/2addr v0, p1

    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sub-int/2addr v1, p1

    invoke-static {p2, p1, p2, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2110
    invoke-direct {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->appendFalse(I)V

    :goto_2e
    return-object p0
.end method

.method public insert(I[C)Lorg/apache/commons/text/TextStringBuilder;
    .registers 7

    .line 2141
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->validateIndex(I)V

    if-nez p2, :cond_c

    .line 2143
    iget-object p2, p0, Lorg/apache/commons/text/TextStringBuilder;->nullText:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->insert(ILjava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    .line 2145
    :cond_c
    array-length v0, p2

    if-lez v0, :cond_2a

    .line 2147
    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 2148
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    add-int v2, p1, v0

    iget v3, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sub-int/2addr v3, p1

    invoke-static {v1, p1, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v1, 0x0

    .line 2149
    iget-object v2, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    invoke-static {p2, v1, v2, p1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2150
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    :cond_2a
    return-object p0
.end method

.method public insert(I[CII)Lorg/apache/commons/text/TextStringBuilder;
    .registers 8

    .line 2166
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->validateIndex(I)V

    if-nez p2, :cond_c

    .line 2168
    iget-object p2, p0, Lorg/apache/commons/text/TextStringBuilder;->nullText:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->insert(ILjava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1

    :cond_c
    if-ltz p3, :cond_4a

    .line 2170
    array-length v0, p2

    if-gt p3, v0, :cond_4a

    if-ltz p4, :cond_35

    add-int v0, p3, p4

    .line 2173
    array-length v1, p2

    if-gt v0, v1, :cond_35

    if-lez p4, :cond_34

    .line 2177
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr v0, p4

    invoke-virtual {p0, v0}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 2178
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    add-int v1, p1, p4

    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sub-int/2addr v2, p1

    invoke-static {v0, p1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2179
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    invoke-static {p2, p3, v0, p1, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2180
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr p1, p4

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    :cond_34
    return-object p0

    .line 2174
    :cond_35
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Invalid length: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2171
    :cond_4a
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "Invalid offset: "

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public isEmpty()Z
    .registers 2

    .line 2284
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public isNotEmpty()Z
    .registers 2

    .line 2297
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public isReallocated()Z
    .registers 2

    .line 2307
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->reallocations:I

    if-lez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public lastIndexOf(C)I
    .registers 3

    .line 2317
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/text/TextStringBuilder;->lastIndexOf(CI)I

    move-result p1

    return p1
.end method

.method public lastIndexOf(CI)I
    .registers 5

    .line 2328
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-lt p2, v0, :cond_6

    add-int/lit8 p2, v0, -0x1

    :cond_6
    const/4 v0, -0x1

    if-gez p2, :cond_a

    return v0

    :cond_a
    :goto_a
    if-ltz p2, :cond_16

    .line 2333
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    aget-char v1, v1, p2

    if-ne v1, p1, :cond_13

    return p2

    :cond_13
    add-int/lit8 p2, p2, -0x1

    goto :goto_a

    :cond_16
    return v0
.end method

.method public lastIndexOf(Ljava/lang/String;)I
    .registers 3

    .line 2350
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/text/TextStringBuilder;->lastIndexOf(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public lastIndexOf(Ljava/lang/String;I)I
    .registers 10

    .line 2365
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    const/4 v1, 0x1

    if-lt p2, v0, :cond_7

    add-int/lit8 p2, v0, -0x1

    :cond_7
    const/4 v0, -0x1

    if-eqz p1, :cond_40

    if-gez p2, :cond_d

    goto :goto_40

    .line 2369
    :cond_d
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3d

    .line 2370
    iget v3, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-gt v2, v3, :cond_3d

    const/4 v3, 0x0

    if-ne v2, v1, :cond_23

    .line 2372
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->lastIndexOf(CI)I

    move-result p1

    return p1

    :cond_23
    sub-int/2addr p2, v2

    add-int/2addr p2, v1

    :goto_25
    if-ltz p2, :cond_40

    move v1, v3

    :goto_28
    if-ge v1, v2, :cond_3c

    .line 2377
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    iget-object v5, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    add-int v6, p2, v1

    aget-char v5, v5, v6

    if-eq v4, v5, :cond_39

    add-int/lit8 p2, p2, -0x1

    goto :goto_25

    :cond_39
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    :cond_3c
    return p2

    :cond_3d
    if-nez v2, :cond_40

    return p2

    :cond_40
    :goto_40
    return v0
.end method

.method public lastIndexOf(Lorg/apache/commons/text/matcher/StringMatcher;)I
    .registers 3

    .line 2401
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/text/TextStringBuilder;->lastIndexOf(Lorg/apache/commons/text/matcher/StringMatcher;I)I

    move-result p1

    return p1
.end method

.method public lastIndexOf(Lorg/apache/commons/text/matcher/StringMatcher;I)I
    .registers 7

    .line 2416
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-lt p2, v0, :cond_6

    add-int/lit8 p2, v0, -0x1

    :cond_6
    const/4 v0, -0x1

    if-eqz p1, :cond_1d

    if-gez p2, :cond_c

    goto :goto_1d

    .line 2420
    :cond_c
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    add-int/lit8 v2, p2, 0x1

    :goto_10
    if-ltz p2, :cond_1d

    const/4 v3, 0x0

    .line 2423
    invoke-interface {p1, v1, p2, v3, v2}, Lorg/apache/commons/text/matcher/StringMatcher;->isMatch([CIII)I

    move-result v3

    if-lez v3, :cond_1a

    return p2

    :cond_1a
    add-int/lit8 p2, p2, -0x1

    goto :goto_10

    :cond_1d
    :goto_1d
    return v0
.end method

.method public leftString(I)Ljava/lang/String;
    .registers 5

    if-gtz p1, :cond_5

    const-string p1, ""

    return-object p1

    .line 2444
    :cond_5
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    const/4 v1, 0x0

    if-lt p1, v0, :cond_14

    .line 2445
    new-instance p1, Ljava/lang/String;

    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-direct {p1, v0, v1, v2}, Ljava/lang/String;-><init>([CII)V

    return-object p1

    .line 2447
    :cond_14
    new-instance v0, Ljava/lang/String;

    iget-object v2, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    invoke-direct {v0, v2, v1, p1}, Ljava/lang/String;-><init>([CII)V

    return-object v0
.end method

.method public length()I
    .registers 2

    .line 2457
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    return v0
.end method

.method public midString(II)Ljava/lang/String;
    .registers 5

    if-gez p1, :cond_3

    const/4 p1, 0x0

    :cond_3
    if-lez p2, :cond_21

    .line 2477
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-lt p1, v0, :cond_a

    goto :goto_21

    :cond_a
    add-int v1, p1, p2

    if-gt v0, v1, :cond_19

    .line 2481
    new-instance p2, Ljava/lang/String;

    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sub-int/2addr v1, p1

    invoke-direct {p2, v0, p1, v1}, Ljava/lang/String;-><init>([CII)V

    return-object p2

    .line 2483
    :cond_19
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    invoke-direct {v0, v1, p1, p2}, Ljava/lang/String;-><init>([CII)V

    return-object v0

    :cond_21
    :goto_21
    const-string p1, ""

    return-object p1
.end method

.method public minimizeCapacity()Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    .line 2492
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    array-length v0, v0

    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-le v0, v1, :cond_a

    .line 2493
    invoke-direct {p0, v1}, Lorg/apache/commons/text/TextStringBuilder;->reallocate(I)V

    :cond_a
    return-object p0
.end method

.method public readFrom(Ljava/io/Reader;)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2559
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/lit8 v1, v0, 0x1

    .line 2560
    invoke-virtual {p0, v1}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 2561
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    array-length v3, v1

    sub-int/2addr v3, v2

    invoke-virtual {p1, v1, v2, v3}, Ljava/io/Reader;->read([CII)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_15

    return v2

    .line 2566
    :cond_15
    iget v3, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr v3, v1

    iput v3, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/lit8 v3, v3, 0x1

    .line 2567
    invoke-virtual {p0, v3}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 2568
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v3, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    array-length v4, v1

    sub-int/2addr v4, v3

    invoke-virtual {p1, v1, v3, v4}, Ljava/io/Reader;->read([CII)I

    move-result v1

    if-ne v1, v2, :cond_15

    .line 2570
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sub-int/2addr p1, v0

    return p1
.end method

.method public readFrom(Ljava/io/Reader;I)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-gtz p2, :cond_4

    const/4 p1, 0x0

    return p1

    .line 2589
    :cond_4
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int v1, v0, p2

    .line 2590
    invoke-virtual {p0, v1}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 2592
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-virtual {p1, v1, v2, p2}, Ljava/io/Reader;->read([CII)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_17

    return v2

    :cond_17
    sub-int/2addr p2, v1

    .line 2598
    iget v3, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr v3, v1

    iput v3, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    .line 2599
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    invoke-virtual {p1, v1, v3, p2}, Ljava/io/Reader;->read([CII)I

    move-result v1

    if-lez p2, :cond_27

    if-ne v1, v2, :cond_17

    .line 2601
    :cond_27
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sub-int/2addr p1, v0

    return p1
.end method

.method public readFrom(Ljava/lang/Readable;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2528
    instance-of v0, p1, Ljava/io/Reader;

    if-eqz v0, :cond_b

    .line 2529
    check-cast p1, Ljava/io/Reader;

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->readFrom(Ljava/io/Reader;)I

    move-result p1

    return p1

    .line 2531
    :cond_b
    instance-of v0, p1, Ljava/nio/CharBuffer;

    if-eqz v0, :cond_16

    .line 2532
    check-cast p1, Ljava/nio/CharBuffer;

    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->readFrom(Ljava/nio/CharBuffer;)I

    move-result p1

    return p1

    .line 2534
    :cond_16
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    .line 2536
    :goto_18
    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 2537
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    array-length v3, v1

    sub-int/2addr v3, v2

    invoke-static {v1, v2, v3}, Ljava/nio/CharBuffer;->wrap([CII)Ljava/nio/CharBuffer;

    move-result-object v1

    .line 2538
    invoke-interface {p1, v1}, Ljava/lang/Readable;->read(Ljava/nio/CharBuffer;)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_34

    .line 2544
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sub-int/2addr p1, v0

    return p1

    .line 2542
    :cond_34
    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr v2, v1

    iput v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    goto :goto_18
.end method

.method public readFrom(Ljava/nio/CharBuffer;)I
    .registers 6

    .line 2509
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    .line 2510
    invoke-virtual {p1}, Ljava/nio/CharBuffer;->remaining()I

    move-result v1

    .line 2511
    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr v2, v1

    invoke-virtual {p0, v2}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 2512
    iget-object v2, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v3, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-virtual {p1, v2, v3, v1}, Ljava/nio/CharBuffer;->get([CII)Ljava/nio/CharBuffer;

    .line 2513
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    add-int/2addr p1, v1

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sub-int/2addr p1, v0

    return p1
.end method

.method public replace(IILjava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 10

    .line 2625
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->validateRange(II)I

    move-result v2

    if-nez p3, :cond_8

    const/4 p2, 0x0

    goto :goto_c

    .line 2626
    :cond_8
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p2

    :goto_c
    move v5, p2

    sub-int v3, v2, p1

    move-object v0, p0

    move v1, p1

    move-object v4, p3

    .line 2627
    invoke-direct/range {v0 .. v5}, Lorg/apache/commons/text/TextStringBuilder;->replaceImpl(IIILjava/lang/String;I)V

    return-object p0
.end method

.method public replace(Lorg/apache/commons/text/matcher/StringMatcher;Ljava/lang/String;III)Lorg/apache/commons/text/TextStringBuilder;
    .registers 12

    .line 2648
    invoke-virtual {p0, p3, p4}, Lorg/apache/commons/text/TextStringBuilder;->validateRange(II)I

    move-result v4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v5, p5

    .line 2649
    invoke-direct/range {v0 .. v5}, Lorg/apache/commons/text/TextStringBuilder;->replaceImpl(Lorg/apache/commons/text/matcher/StringMatcher;Ljava/lang/String;III)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public replaceAll(CC)Lorg/apache/commons/text/TextStringBuilder;
    .registers 6

    if-eq p1, p2, :cond_12

    const/4 v0, 0x0

    .line 2661
    :goto_3
    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-ge v0, v1, :cond_12

    .line 2662
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    aget-char v2, v1, v0

    if-ne v2, p1, :cond_f

    .line 2663
    aput-char p2, v1, v0

    :cond_f
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_12
    return-object p0
.end method

.method public replaceAll(Ljava/lang/String;Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 12

    const/4 v0, 0x0

    if-nez p1, :cond_5

    move v1, v0

    goto :goto_9

    .line 2678
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    :goto_9
    if-lez v1, :cond_2a

    if-nez p2, :cond_f

    move v8, v0

    goto :goto_14

    .line 2680
    :cond_f
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    move v8, v2

    .line 2681
    :goto_14
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/text/TextStringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v0

    :goto_18
    if-ltz v0, :cond_2a

    add-int v4, v0, v1

    move-object v2, p0

    move v3, v0

    move v5, v1

    move-object v6, p2

    move v7, v8

    .line 2683
    invoke-direct/range {v2 .. v7}, Lorg/apache/commons/text/TextStringBuilder;->replaceImpl(IIILjava/lang/String;I)V

    add-int/2addr v0, v8

    .line 2684
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/text/TextStringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v0

    goto :goto_18

    :cond_2a
    return-object p0
.end method

.method public replaceAll(Lorg/apache/commons/text/matcher/StringMatcher;Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 9

    const/4 v3, 0x0

    .line 2702
    iget v4, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    const/4 v5, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lorg/apache/commons/text/TextStringBuilder;->replace(Lorg/apache/commons/text/matcher/StringMatcher;Ljava/lang/String;III)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public replaceFirst(CC)Lorg/apache/commons/text/TextStringBuilder;
    .registers 6

    if-eq p1, p2, :cond_13

    const/4 v0, 0x0

    .line 2714
    :goto_3
    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-ge v0, v1, :cond_13

    .line 2715
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    aget-char v2, v1, v0

    if-ne v2, p1, :cond_10

    .line 2716
    aput-char p2, v1, v0

    goto :goto_13

    :cond_10
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_13
    :goto_13
    return-object p0
.end method

.method public replaceFirst(Ljava/lang/String;Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 11

    const/4 v0, 0x0

    if-nez p1, :cond_5

    move v5, v0

    goto :goto_a

    .line 2732
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    move v5, v1

    :goto_a
    if-lez v5, :cond_21

    .line 2734
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/text/TextStringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v3

    if-ltz v3, :cond_21

    if-nez p2, :cond_15

    goto :goto_19

    .line 2736
    :cond_15
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    :goto_19
    move v7, v0

    add-int v4, v3, v5

    move-object v2, p0

    move-object v6, p2

    .line 2737
    invoke-direct/range {v2 .. v7}, Lorg/apache/commons/text/TextStringBuilder;->replaceImpl(IIILjava/lang/String;I)V

    :cond_21
    return-object p0
.end method

.method public replaceFirst(Lorg/apache/commons/text/matcher/StringMatcher;Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 9

    const/4 v3, 0x0

    .line 2755
    iget v4, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lorg/apache/commons/text/TextStringBuilder;->replace(Lorg/apache/commons/text/matcher/StringMatcher;Ljava/lang/String;III)Lorg/apache/commons/text/TextStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public reverse()Lorg/apache/commons/text/TextStringBuilder;
    .registers 7

    .line 2823
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-nez v0, :cond_5

    return-object p0

    .line 2827
    :cond_5
    div-int/lit8 v1, v0, 0x2

    .line 2828
    iget-object v2, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    add-int/lit8 v0, v0, -0x1

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v1, :cond_1b

    .line 2830
    aget-char v4, v2, v3

    .line 2831
    aget-char v5, v2, v0

    aput-char v5, v2, v3

    .line 2832
    aput-char v4, v2, v0

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_c

    :cond_1b
    return-object p0
.end method

.method public rightString(I)Ljava/lang/String;
    .registers 5

    if-gtz p1, :cond_5

    const-string p1, ""

    return-object p1

    .line 2851
    :cond_5
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-lt p1, v0, :cond_14

    .line 2852
    new-instance p1, Ljava/lang/String;

    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    const/4 v1, 0x0

    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-direct {p1, v0, v1, v2}, Ljava/lang/String;-><init>([CII)V

    return-object p1

    .line 2854
    :cond_14
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    iget v2, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    sub-int/2addr v2, p1

    invoke-direct {v0, v1, v2, p1}, Ljava/lang/String;-><init>([CII)V

    return-object v0
.end method

.method public set(Ljava/lang/CharSequence;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 2

    .line 2867
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder;->clear()Lorg/apache/commons/text/TextStringBuilder;

    .line 2868
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/CharSequence;)Lorg/apache/commons/text/TextStringBuilder;

    return-object p0
.end method

.method public setCharAt(IC)Lorg/apache/commons/text/TextStringBuilder;
    .registers 4

    .line 2883
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->validateIndex(I)V

    .line 2884
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    aput-char p2, v0, p1

    return-object p0
.end method

.method public setLength(I)Lorg/apache/commons/text/TextStringBuilder;
    .registers 5

    if-ltz p1, :cond_19

    .line 2899
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-ge p1, v0, :cond_9

    .line 2900
    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    goto :goto_18

    :cond_9
    if-le p1, v0, :cond_18

    .line 2902
    invoke-virtual {p0, p1}, Lorg/apache/commons/text/TextStringBuilder;->ensureCapacity(I)Lorg/apache/commons/text/TextStringBuilder;

    .line 2903
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    .line 2904
    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    .line 2905
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    const/4 v2, 0x0

    invoke-static {v1, v0, p1, v2}, Ljava/util/Arrays;->fill([CIIC)V

    :cond_18
    :goto_18
    return-object p0

    .line 2897
    :cond_19
    new-instance v0, Ljava/lang/StringIndexOutOfBoundsException;

    invoke-direct {v0, p1}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(I)V

    throw v0
.end method

.method public setNewLineText(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 2

    .line 2917
    iput-object p1, p0, Lorg/apache/commons/text/TextStringBuilder;->newLine:Ljava/lang/String;

    return-object p0
.end method

.method public setNullText(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;
    .registers 3

    if-eqz p1, :cond_9

    .line 2928
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    const/4 p1, 0x0

    .line 2931
    :cond_9
    iput-object p1, p0, Lorg/apache/commons/text/TextStringBuilder;->nullText:Ljava/lang/String;

    return-object p0
.end method

.method public size()I
    .registers 2

    .line 2944
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    return v0
.end method

.method public startsWith(Ljava/lang/String;)Z
    .registers 8

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 2960
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_c

    return v2

    .line 2964
    :cond_c
    iget v3, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-le v1, v3, :cond_11

    return v0

    :cond_11
    move v3, v0

    :goto_12
    if-ge v3, v1, :cond_22

    .line 2968
    iget-object v4, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    aget-char v4, v4, v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-eq v4, v5, :cond_1f

    return v0

    :cond_1f
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_22
    return v2
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .registers 4

    if-ltz p1, :cond_1a

    .line 2983
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-gt p2, v0, :cond_14

    if-gt p1, p2, :cond_d

    .line 2989
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2987
    :cond_d
    new-instance v0, Ljava/lang/StringIndexOutOfBoundsException;

    sub-int/2addr p2, p1

    invoke-direct {v0, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(I)V

    throw v0

    .line 2984
    :cond_14
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(I)V

    throw p1

    .line 2981
    :cond_1a
    new-instance p2, Ljava/lang/StringIndexOutOfBoundsException;

    invoke-direct {p2, p1}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(I)V

    throw p2
.end method

.method public substring(I)Ljava/lang/String;
    .registers 3

    .line 3000
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/text/TextStringBuilder;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public substring(II)Ljava/lang/String;
    .registers 5

    .line 3016
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->validateRange(II)I

    move-result p2

    .line 3017
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    sub-int/2addr p2, p1

    invoke-direct {v0, v1, p1, p2}, Ljava/lang/String;-><init>([CII)V

    return-object v0
.end method

.method public toCharArray()[C
    .registers 3

    .line 3026
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-nez v0, :cond_7

    sget-object v0, Lorg/apache/commons/lang3/ArrayUtils;->EMPTY_CHAR_ARRAY:[C

    goto :goto_d

    :cond_7
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([CI)[C

    move-result-object v0

    :goto_d
    return-object v0
.end method

.method public toCharArray(II)[C
    .registers 4

    .line 3039
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->validateRange(II)I

    move-result p2

    sub-int v0, p2, p1

    if-nez v0, :cond_b

    .line 3041
    sget-object p1, Lorg/apache/commons/lang3/ArrayUtils;->EMPTY_CHAR_ARRAY:[C

    goto :goto_11

    :cond_b
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    invoke-static {v0, p1, p2}, Ljava/util/Arrays;->copyOfRange([CII)[C

    move-result-object p1

    :goto_11
    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 3054
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    const/4 v2, 0x0

    iget v3, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-direct {v0, v1, v2, v3}, Ljava/lang/String;-><init>([CII)V

    return-object v0
.end method

.method public toStringBuffer()Ljava/lang/StringBuffer;
    .registers 5

    .line 3063
    new-instance v0, Ljava/lang/StringBuffer;

    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    const/4 v2, 0x0

    iget v3, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-virtual {v0, v1, v2, v3}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    move-result-object v0

    return-object v0
.end method

.method public toStringBuilder()Ljava/lang/StringBuilder;
    .registers 5

    .line 3072
    new-instance v0, Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    const/4 v2, 0x0

    iget v3, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    invoke-virtual {v0, v1, v2, v3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    move-result-object v0

    return-object v0
.end method

.method public trim()Lorg/apache/commons/text/TextStringBuilder;
    .registers 7

    .line 3081
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-nez v0, :cond_5

    return-object p0

    .line 3085
    :cond_5
    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder;->buffer:[C

    const/4 v2, 0x0

    move v3, v2

    :goto_9
    const/16 v4, 0x20

    if-ge v3, v0, :cond_14

    .line 3087
    aget-char v5, v1, v3

    if-gt v5, v4, :cond_14

    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_14
    :goto_14
    if-ge v3, v0, :cond_1f

    add-int/lit8 v5, v0, -0x1

    .line 3090
    aget-char v5, v1, v5

    if-gt v5, v4, :cond_1f

    add-int/lit8 v0, v0, -0x1

    goto :goto_14

    .line 3093
    :cond_1f
    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-ge v0, v1, :cond_26

    .line 3094
    invoke-virtual {p0, v0, v1}, Lorg/apache/commons/text/TextStringBuilder;->delete(II)Lorg/apache/commons/text/TextStringBuilder;

    :cond_26
    if-lez v3, :cond_2b

    .line 3097
    invoke-virtual {p0, v2, v3}, Lorg/apache/commons/text/TextStringBuilder;->delete(II)Lorg/apache/commons/text/TextStringBuilder;

    :cond_2b
    return-object p0
.end method

.method protected validateIndex(I)V
    .registers 3

    if-ltz p1, :cond_7

    .line 3109
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-ge p1, v0, :cond_7

    return-void

    .line 3110
    :cond_7
    new-instance v0, Ljava/lang/StringIndexOutOfBoundsException;

    invoke-direct {v0, p1}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(I)V

    throw v0
.end method

.method protected validateRange(II)I
    .registers 4

    if-ltz p1, :cond_12

    .line 3126
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder;->size:I

    if-le p2, v0, :cond_7

    move p2, v0

    :cond_7
    if-gt p1, p2, :cond_a

    return p2

    .line 3130
    :cond_a
    new-instance p1, Ljava/lang/StringIndexOutOfBoundsException;

    const-string p2, "end < start"

    invoke-direct {p1, p2}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 3124
    :cond_12
    new-instance p2, Ljava/lang/StringIndexOutOfBoundsException;

    invoke-direct {p2, p1}, Ljava/lang/StringIndexOutOfBoundsException;-><init>(I)V

    throw p2
.end method

###### Class org.apache.commons.text.TextStringBuilder.TextStringBuilderReader (org.apache.commons.text.TextStringBuilder$TextStringBuilderReader)
.class Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;
.super Ljava/io/Reader;
.source "TextStringBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/TextStringBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TextStringBuilderReader"
.end annotation


# instance fields
.field private mark:I

.field private pos:I

.field final synthetic this$0:Lorg/apache/commons/text/TextStringBuilder;


# direct methods
.method constructor <init>(Lorg/apache/commons/text/TextStringBuilder;)V
    .registers 2

    .line 93
    iput-object p1, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method public mark(I)V
    .registers 2

    .line 105
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->pos:I

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->mark:I

    return-void
.end method

.method public markSupported()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public read()I
    .registers 4

    .line 117
    invoke-virtual {p0}, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->ready()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, -0x1

    return v0

    .line 120
    :cond_8
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->pos:I

    invoke-virtual {v0, v1}, Lorg/apache/commons/text/TextStringBuilder;->charAt(I)C

    move-result v0

    return v0
.end method

.method public read([CII)I
    .registers 7

    if-ltz p2, :cond_41

    if-ltz p3, :cond_41

    .line 126
    array-length v0, p1

    if-gt p2, v0, :cond_41

    add-int v0, p2, p3

    array-length v1, p1

    if-gt v0, v1, :cond_41

    if-ltz v0, :cond_41

    if-nez p3, :cond_12

    const/4 p1, 0x0

    return p1

    .line 132
    :cond_12
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->pos:I

    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    invoke-virtual {v1}, Lorg/apache/commons/text/TextStringBuilder;->size()I

    move-result v1

    if-lt v0, v1, :cond_1e

    const/4 p1, -0x1

    return p1

    .line 135
    :cond_1e
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->pos:I

    add-int/2addr v0, p3

    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    invoke-virtual {v1}, Lorg/apache/commons/text/TextStringBuilder;->size()I

    move-result v1

    if-le v0, v1, :cond_32

    .line 136
    iget-object p3, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    invoke-virtual {p3}, Lorg/apache/commons/text/TextStringBuilder;->size()I

    move-result p3

    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->pos:I

    sub-int/2addr p3, v0

    .line 138
    :cond_32
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    iget v1, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->pos:I

    add-int v2, v1, p3

    invoke-virtual {v0, v1, v2, p1, p2}, Lorg/apache/commons/text/TextStringBuilder;->getChars(II[CI)V

    .line 139
    iget p1, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->pos:I

    add-int/2addr p1, p3

    iput p1, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->pos:I

    return p3

    .line 127
    :cond_41
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public ready()Z
    .registers 3

    .line 146
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->pos:I

    iget-object v1, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    invoke-virtual {v1}, Lorg/apache/commons/text/TextStringBuilder;->size()I

    move-result v1

    if-ge v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public reset()V
    .registers 2

    .line 152
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->mark:I

    iput v0, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->pos:I

    return-void
.end method

.method public skip(J)J
    .registers 7

    .line 158
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->pos:I

    int-to-long v0, v0

    add-long/2addr v0, p1

    iget-object v2, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    invoke-virtual {v2}, Lorg/apache/commons/text/TextStringBuilder;->size()I

    move-result v2

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_19

    .line 159
    iget-object p1, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->size()I

    move-result p1

    iget p2, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->pos:I

    sub-int/2addr p1, p2

    int-to-long p1, p1

    :cond_19
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_20

    return-wide v0

    .line 164
    :cond_20
    iget v0, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->pos:I

    invoke-static {p1, p2}, Ljava/lang/Math;->toIntExact(J)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->addExact(II)I

    move-result v0

    iput v0, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderReader;->pos:I

    return-wide p1
.end method

###### Class org.apache.commons.text.TextStringBuilder.TextStringBuilderTokenizer (org.apache.commons.text.TextStringBuilder$TextStringBuilderTokenizer)
.class Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderTokenizer;
.super Lorg/apache/commons/text/StringTokenizer;
.source "TextStringBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/TextStringBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TextStringBuilderTokenizer"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/commons/text/TextStringBuilder;


# direct methods
.method constructor <init>(Lorg/apache/commons/text/TextStringBuilder;)V
    .registers 2

    .line 177
    iput-object p1, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderTokenizer;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    invoke-direct {p0}, Lorg/apache/commons/text/StringTokenizer;-><init>()V

    return-void
.end method


# virtual methods
.method public getContent()Ljava/lang/String;
    .registers 2

    .line 183
    invoke-super {p0}, Lorg/apache/commons/text/StringTokenizer;->getContent()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_c

    .line 185
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderTokenizer;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    invoke-virtual {v0}, Lorg/apache/commons/text/TextStringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_c
    return-object v0
.end method

.method protected tokenize([CII)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([CII)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_14

    .line 194
    iget-object p1, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderTokenizer;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    invoke-virtual {p1}, Lorg/apache/commons/text/TextStringBuilder;->getBuffer()[C

    move-result-object p1

    iget-object p2, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderTokenizer;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    invoke-virtual {p2}, Lorg/apache/commons/text/TextStringBuilder;->size()I

    move-result p2

    const/4 p3, 0x0

    invoke-super {p0, p1, p3, p2}, Lorg/apache/commons/text/StringTokenizer;->tokenize([CII)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 196
    :cond_14
    invoke-super {p0, p1, p2, p3}, Lorg/apache/commons/text/StringTokenizer;->tokenize([CII)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.commons.text.TextStringBuilder.TextStringBuilderWriter (org.apache.commons.text.TextStringBuilder$TextStringBuilderWriter)
.class Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderWriter;
.super Ljava/io/Writer;
.source "TextStringBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/TextStringBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TextStringBuilderWriter"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/commons/text/TextStringBuilder;


# direct methods
.method constructor <init>(Lorg/apache/commons/text/TextStringBuilder;)V
    .registers 2

    .line 208
    iput-object p1, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderWriter;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    invoke-direct {p0}, Ljava/io/Writer;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method public flush()V
    .registers 1

    return-void
.end method

.method public write(I)V
    .registers 3

    .line 238
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderWriter;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    int-to-char p1, p1

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(C)Lorg/apache/commons/text/TextStringBuilder;

    return-void
.end method

.method public write(Ljava/lang/String;)V
    .registers 3

    .line 244
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderWriter;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;)Lorg/apache/commons/text/TextStringBuilder;

    return-void
.end method

.method public write(Ljava/lang/String;II)V
    .registers 5

    .line 250
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderWriter;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    invoke-virtual {v0, p1, p2, p3}, Lorg/apache/commons/text/TextStringBuilder;->append(Ljava/lang/String;II)Lorg/apache/commons/text/TextStringBuilder;

    return-void
.end method

.method public write([C)V
    .registers 3

    .line 226
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderWriter;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    invoke-virtual {v0, p1}, Lorg/apache/commons/text/TextStringBuilder;->append([C)Lorg/apache/commons/text/TextStringBuilder;

    return-void
.end method

.method public write([CII)V
    .registers 5

    .line 232
    iget-object v0, p0, Lorg/apache/commons/text/TextStringBuilder$TextStringBuilderWriter;->this$0:Lorg/apache/commons/text/TextStringBuilder;

    invoke-virtual {v0, p1, p2, p3}, Lorg/apache/commons/text/TextStringBuilder;->append([CII)Lorg/apache/commons/text/TextStringBuilder;

    return-void
.end method
