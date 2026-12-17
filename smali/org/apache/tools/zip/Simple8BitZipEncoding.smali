###### Class org.apache.tools.zip.Simple8BitZipEncoding (org.apache.tools.zip.Simple8BitZipEncoding)
.class Lorg/apache/tools/zip/Simple8BitZipEncoding;
.super Ljava/lang/Object;
.source "Simple8BitZipEncoding.java"

# interfaces
.implements Lorg/apache/tools/zip/ZipEncoding;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;
    }
.end annotation


# instance fields
.field private final highChars:[C

.field private final reverseMapping:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>([C)V
    .registers 8

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 104
    invoke-virtual {p1}, [C->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [C

    iput-object p1, p0, Lorg/apache/tools/zip/Simple8BitZipEncoding;->highChars:[C

    .line 105
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 110
    array-length v1, p1

    const/16 v2, 0x7f

    const/4 v3, 0x0

    :goto_15
    if-ge v3, v1, :cond_27

    aget-char v4, p1, v3

    .line 111
    new-instance v5, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;

    add-int/lit8 v2, v2, 0x1

    int-to-byte v2, v2

    invoke-direct {v5, v2, v4}, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;-><init>(BC)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 114
    :cond_27
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 115
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/zip/Simple8BitZipEncoding;->reverseMapping:Ljava/util/List;

    return-void
.end method

.method private encodeHighChar(C)Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;
    .registers 7

    .line 182
    iget-object v0, p0, Lorg/apache/tools/zip/Simple8BitZipEncoding;->reverseMapping:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_7
    if-le v0, v1, :cond_25

    sub-int v2, v0, v1

    .line 186
    div-int/lit8 v2, v2, 0x2

    add-int/2addr v2, v1

    .line 188
    iget-object v3, p0, Lorg/apache/tools/zip/Simple8BitZipEncoding;->reverseMapping:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;

    .line 190
    iget-char v4, v3, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;->unicode:C

    if-ne v4, p1, :cond_1b

    return-object v3

    .line 194
    :cond_1b
    iget-char v3, v3, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;->unicode:C

    if-ge v3, p1, :cond_23

    add-int/lit8 v2, v2, 0x1

    move v1, v2

    goto :goto_7

    :cond_23
    move v0, v2

    goto :goto_7

    .line 201
    :cond_25
    iget-object v0, p0, Lorg/apache/tools/zip/Simple8BitZipEncoding;->reverseMapping:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x0

    if-lt v1, v0, :cond_2f

    return-object v2

    .line 205
    :cond_2f
    iget-object v0, p0, Lorg/apache/tools/zip/Simple8BitZipEncoding;->reverseMapping:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;

    .line 207
    iget-char v1, v0, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;->unicode:C

    if-eq v1, p1, :cond_3c

    return-object v2

    :cond_3c
    return-object v0
.end method


# virtual methods
.method public canEncode(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 219
    :goto_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_16

    .line 221
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 223
    invoke-virtual {p0, v2}, Lorg/apache/tools/zip/Simple8BitZipEncoding;->canEncodeChar(C)Z

    move-result v2

    if-nez v2, :cond_13

    return v0

    :cond_13
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_16
    const/4 p1, 0x1

    return p1
.end method

.method public canEncodeChar(C)Z
    .registers 4

    const/4 v0, 0x1

    if-ltz p1, :cond_8

    const/16 v1, 0x80

    if-ge p1, v1, :cond_8

    return v0

    .line 144
    :cond_8
    invoke-direct {p0, p1}, Lorg/apache/tools/zip/Simple8BitZipEncoding;->encodeHighChar(C)Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;

    move-result-object p1

    if-eqz p1, :cond_f

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return v0
.end method

.method public decode([B)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 258
    array-length v0, p1

    new-array v0, v0, [C

    const/4 v1, 0x0

    .line 260
    :goto_4
    array-length v2, p1

    if-ge v1, v2, :cond_12

    .line 261
    aget-byte v2, p1, v1

    invoke-virtual {p0, v2}, Lorg/apache/tools/zip/Simple8BitZipEncoding;->decodeByte(B)C

    move-result v2

    aput-char v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 264
    :cond_12
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>([C)V

    return-object p1
.end method

.method public decodeByte(B)C
    .registers 3

    if-ltz p1, :cond_4

    int-to-char p1, p1

    return p1

    .line 131
    :cond_4
    iget-object v0, p0, Lorg/apache/tools/zip/Simple8BitZipEncoding;->highChars:[C

    add-int/lit16 p1, p1, 0x80

    aget-char p1, v0, p1

    return p1
.end method

.method public encode(Ljava/lang/String;)Ljava/nio/ByteBuffer;
    .registers 7

    .line 235
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x6

    add-int/2addr v0, v1

    .line 236
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v0, v2

    .line 235
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v2, 0x0

    .line 238
    :goto_14
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_39

    .line 239
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 241
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    if-ge v4, v1, :cond_2d

    .line 242
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    add-int/2addr v4, v1

    invoke-static {v0, v4}, Lorg/apache/tools/zip/ZipEncodingHelper;->growBuffer(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 245
    :cond_2d
    invoke-virtual {p0, v0, v3}, Lorg/apache/tools/zip/Simple8BitZipEncoding;->pushEncodedChar(Ljava/nio/ByteBuffer;C)Z

    move-result v4

    if-nez v4, :cond_36

    .line 246
    invoke-static {v0, v3}, Lorg/apache/tools/zip/ZipEncodingHelper;->appendSurrogate(Ljava/nio/ByteBuffer;C)V

    :cond_36
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 250
    :cond_39
    invoke-static {v0}, Lorg/apache/tools/zip/ZipEncodingHelper;->prepareBufferForRead(Ljava/nio/Buffer;)V

    return-object v0
.end method

.method public pushEncodedChar(Ljava/nio/ByteBuffer;C)Z
    .registers 5

    const/4 v0, 0x1

    if-ltz p2, :cond_c

    const/16 v1, 0x80

    if-ge p2, v1, :cond_c

    int-to-byte p2, p2

    .line 160
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return v0

    .line 164
    :cond_c
    invoke-direct {p0, p2}, Lorg/apache/tools/zip/Simple8BitZipEncoding;->encodeHighChar(C)Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;

    move-result-object p2

    if-nez p2, :cond_14

    const/4 p1, 0x0

    return p1

    .line 168
    :cond_14
    iget-byte p2, p2, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;->code:B

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return v0
.end method

###### Class org.apache.tools.zip.Simple8BitZipEncoding.Simple8BitChar (org.apache.tools.zip.Simple8BitZipEncoding$Simple8BitChar)
.class final Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;
.super Ljava/lang/Object;
.source "Simple8BitZipEncoding.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/zip/Simple8BitZipEncoding;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Simple8BitChar"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;",
        ">;"
    }
.end annotation


# instance fields
.field public final code:B

.field public final unicode:C


# direct methods
.method constructor <init>(BC)V
    .registers 3

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-byte p1, p0, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;->code:B

    .line 58
    iput-char p2, p0, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;->unicode:C

    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 52
    check-cast p1, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;

    invoke-virtual {p0, p1}, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;->compareTo(Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;)I

    move-result p1

    return p1
.end method

.method public compareTo(Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;)I
    .registers 3

    .line 62
    iget-char v0, p0, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;->unicode:C

    iget-char p1, p1, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;->unicode:C

    sub-int/2addr v0, p1

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 73
    instance-of v0, p1, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;

    const/4 v1, 0x0

    if-eqz v0, :cond_14

    .line 74
    check-cast p1, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;

    .line 75
    iget-char v0, p0, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;->unicode:C

    iget-char v2, p1, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;->unicode:C

    if-ne v0, v2, :cond_14

    iget-byte v0, p0, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;->code:B

    iget-byte p1, p1, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;->code:B

    if-ne v0, p1, :cond_14

    const/4 v1, 0x1

    :cond_14
    return v1
.end method

.method public hashCode()I
    .registers 2

    .line 82
    iget-char v0, p0, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;->unicode:C

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const v1, 0xffff

    iget-char v2, p0, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;->unicode:C

    and-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "->0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-byte v1, p0, Lorg/apache/tools/zip/Simple8BitZipEncoding$Simple8BitChar;->code:B

    and-int/lit16 v1, v1, 0xff

    .line 68
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
