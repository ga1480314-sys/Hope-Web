###### Class com.android.apksig.internal.jar.ManifestParser (com.android.apksig.internal.jar.ManifestParser)
.class public Lcom/android/apksig/internal/jar/ManifestParser;
.super Ljava/lang/Object;
.source "ManifestParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/apksig/internal/jar/ManifestParser$Section;,
        Lcom/android/apksig/internal/jar/ManifestParser$Attribute;
    }
.end annotation


# static fields
.field private static final EMPTY_BYTE_ARRAY:[B


# instance fields
.field private mBufferedLine:[B

.field private mEndOffset:I

.field private final mManifest:[B

.field private mOffset:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    .line 205
    sput-object v0, Lcom/android/apksig/internal/jar/ManifestParser;->EMPTY_BYTE_ARRAY:[B

    return-void
.end method

.method public constructor <init>([B)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "data"
        }
    .end annotation

    const/4 v0, 0x0

    .line 46
    array-length v1, p1

    invoke-direct {p0, p1, v0, v1}, Lcom/android/apksig/internal/jar/ManifestParser;-><init>([BII)V

    return-void
.end method

.method public constructor <init>([BII)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "data",
            "offset",
            "length"
        }
    .end annotation

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mManifest:[B

    .line 54
    iput p2, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mOffset:I

    add-int/2addr p2, p3

    .line 55
    iput p2, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mEndOffset:I

    return-void
.end method

.method private static concat([B[BII)[B
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "arr1",
            "arr2",
            "offset2",
            "length2"
        }
    .end annotation

    .line 208
    array-length v0, p0

    add-int/2addr v0, p3

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 209
    array-length v2, p0

    invoke-static {p0, v1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 210
    array-length p0, p0

    invoke-static {p1, p2, v0, p0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private static parseAttr(Ljava/lang/String;)Lcom/android/apksig/internal/jar/ManifestParser$Attribute;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "attr"
        }
    .end annotation

    const-string v0, ": "

    .line 108
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_11

    .line 110
    new-instance v0, Lcom/android/apksig/internal/jar/ManifestParser$Attribute;

    const-string v1, ""

    invoke-direct {v0, p0, v1}, Lcom/android/apksig/internal/jar/ManifestParser$Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 112
    :cond_11
    new-instance v1, Lcom/android/apksig/internal/jar/ManifestParser$Attribute;

    const/4 v2, 0x0

    .line 113
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v0, v0, 0x2

    .line 114
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, p0}, Lcom/android/apksig/internal/jar/ManifestParser$Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method private readAttribute()Ljava/lang/String;
    .registers 4

    .line 123
    invoke-direct {p0}, Lcom/android/apksig/internal/jar/ManifestParser;->readAttributeBytes()[B

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return-object v0

    .line 126
    :cond_8
    array-length v1, v0

    if-nez v1, :cond_e

    const-string v0, ""

    return-object v0

    .line 129
    :cond_e
    new-instance v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v1
.end method

.method private readAttributeBytes()[B
    .registers 8

    .line 139
    iget-object v0, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mBufferedLine:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    array-length v0, v0

    if-nez v0, :cond_d

    .line 140
    iput-object v1, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mBufferedLine:[B

    .line 141
    sget-object v0, Lcom/android/apksig/internal/jar/ManifestParser;->EMPTY_BYTE_ARRAY:[B

    return-object v0

    .line 145
    :cond_d
    invoke-direct {p0}, Lcom/android/apksig/internal/jar/ManifestParser;->readLine()[B

    move-result-object v0

    if-nez v0, :cond_1b

    .line 148
    iget-object v0, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mBufferedLine:[B

    if-eqz v0, :cond_1a

    .line 150
    iput-object v1, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mBufferedLine:[B

    return-object v0

    :cond_1a
    return-object v1

    .line 157
    :cond_1b
    array-length v2, v0

    if-nez v2, :cond_2a

    .line 159
    iget-object v0, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mBufferedLine:[B

    if-eqz v0, :cond_27

    .line 161
    sget-object v1, Lcom/android/apksig/internal/jar/ManifestParser;->EMPTY_BYTE_ARRAY:[B

    iput-object v1, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mBufferedLine:[B

    return-object v0

    .line 164
    :cond_27
    sget-object v0, Lcom/android/apksig/internal/jar/ManifestParser;->EMPTY_BYTE_ARRAY:[B

    return-object v0

    .line 167
    :cond_2a
    iget-object v2, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mBufferedLine:[B

    const/16 v3, 0x20

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v2, :cond_33

    goto :goto_43

    .line 170
    :cond_33
    array-length v6, v0

    if-eqz v6, :cond_60

    aget-byte v6, v0, v4

    if-eq v6, v3, :cond_3b

    goto :goto_60

    .line 177
    :cond_3b
    iput-object v1, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mBufferedLine:[B

    .line 178
    array-length v1, v0

    sub-int/2addr v1, v5

    invoke-static {v2, v0, v5, v1}, Lcom/android/apksig/internal/jar/ManifestParser;->concat([B[BII)[B

    move-result-object v0

    .line 185
    :goto_43
    invoke-direct {p0}, Lcom/android/apksig/internal/jar/ManifestParser;->readLine()[B

    move-result-object v1

    if-nez v1, :cond_4a

    return-object v0

    .line 189
    :cond_4a
    array-length v2, v1

    if-nez v2, :cond_52

    .line 191
    sget-object v1, Lcom/android/apksig/internal/jar/ManifestParser;->EMPTY_BYTE_ARRAY:[B

    iput-object v1, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mBufferedLine:[B

    return-object v0

    .line 194
    :cond_52
    aget-byte v2, v1, v4

    if-ne v2, v3, :cond_5d

    .line 196
    array-length v2, v1

    sub-int/2addr v2, v5

    invoke-static {v0, v1, v5, v2}, Lcom/android/apksig/internal/jar/ManifestParser;->concat([B[BII)[B

    move-result-object v0

    goto :goto_43

    .line 199
    :cond_5d
    iput-object v1, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mBufferedLine:[B

    return-object v0

    .line 173
    :cond_60
    :goto_60
    iput-object v0, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mBufferedLine:[B

    return-object v2
.end method

.method private readLine()[B
    .registers 9

    .line 219
    iget v0, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mOffset:I

    iget v1, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mEndOffset:I

    if-lt v0, v1, :cond_8

    const/4 v0, 0x0

    return-object v0

    :cond_8
    move v1, v0

    .line 225
    :goto_9
    iget v2, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mEndOffset:I

    const/4 v3, -0x1

    if-ge v1, v2, :cond_2b

    .line 226
    iget-object v4, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mManifest:[B

    aget-byte v5, v4, v1

    const/16 v6, 0xd

    const/16 v7, 0xa

    if-ne v5, v6, :cond_23

    add-int/lit8 v5, v1, 0x1

    if-ge v5, v2, :cond_2d

    .line 230
    aget-byte v4, v4, v5

    if-ne v4, v7, :cond_2d

    add-int/lit8 v5, v5, 0x1

    goto :goto_2d

    :cond_23
    if-ne v5, v7, :cond_28

    add-int/lit8 v5, v1, 0x1

    goto :goto_2d

    :cond_28
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_2b
    move v1, v3

    move v5, v1

    :cond_2d
    :goto_2d
    if-ne v1, v3, :cond_31

    move v1, v2

    goto :goto_32

    :cond_31
    move v2, v5

    .line 246
    :goto_32
    iput v2, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mOffset:I

    if-ne v1, v0, :cond_39

    .line 249
    sget-object v0, Lcom/android/apksig/internal/jar/ManifestParser;->EMPTY_BYTE_ARRAY:[B

    return-object v0

    .line 251
    :cond_39
    iget-object v2, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mManifest:[B

    invoke-static {v2, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public readAllSections()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/apksig/internal/jar/ManifestParser$Section;",
            ">;"
        }
    .end annotation

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 64
    :goto_5
    invoke-virtual {p0}, Lcom/android/apksig/internal/jar/ManifestParser;->readSection()Lcom/android/apksig/internal/jar/ManifestParser$Section;

    move-result-object v1

    if-eqz v1, :cond_f

    .line 65
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_f
    return-object v0
.end method

.method public readSection()Lcom/android/apksig/internal/jar/ManifestParser$Section;
    .registers 5

    .line 78
    :cond_0
    iget v0, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mOffset:I

    .line 79
    invoke-direct {p0}, Lcom/android/apksig/internal/jar/ManifestParser;->readAttribute()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_a

    const/4 v0, 0x0

    return-object v0

    .line 83
    :cond_a
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_0

    .line 84
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 85
    invoke-static {v1}, Lcom/android/apksig/internal/jar/ManifestParser;->parseAttr(Ljava/lang/String;)Lcom/android/apksig/internal/jar/ManifestParser$Attribute;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    :goto_1c
    invoke-direct {p0}, Lcom/android/apksig/internal/jar/ManifestParser;->readAttribute()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_31

    .line 90
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_29

    goto :goto_31

    .line 94
    :cond_29
    invoke-static {v1}, Lcom/android/apksig/internal/jar/ManifestParser;->parseAttr(Ljava/lang/String;)Lcom/android/apksig/internal/jar/ManifestParser$Attribute;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    .line 97
    :cond_31
    :goto_31
    iget v1, p0, Lcom/android/apksig/internal/jar/ManifestParser;->mOffset:I

    sub-int/2addr v1, v0

    .line 100
    new-instance v3, Lcom/android/apksig/internal/jar/ManifestParser$Section;

    invoke-direct {v3, v0, v1, v2}, Lcom/android/apksig/internal/jar/ManifestParser$Section;-><init>(IILjava/util/List;)V

    return-object v3
.end method

###### Class com.android.apksig.internal.jar.ManifestParser.Attribute (com.android.apksig.internal.jar.ManifestParser$Attribute)
.class public Lcom/android/apksig/internal/jar/ManifestParser$Attribute;
.super Ljava/lang/Object;
.source "ManifestParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/internal/jar/ManifestParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Attribute"
.end annotation


# instance fields
.field private final mName:Ljava/lang/String;

.field private final mValue:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "name",
            "value"
        }
    .end annotation

    .line 265
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 266
    iput-object p1, p0, Lcom/android/apksig/internal/jar/ManifestParser$Attribute;->mName:Ljava/lang/String;

    .line 267
    iput-object p2, p0, Lcom/android/apksig/internal/jar/ManifestParser$Attribute;->mValue:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    .line 274
    iget-object v0, p0, Lcom/android/apksig/internal/jar/ManifestParser$Attribute;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .registers 2

    .line 281
    iget-object v0, p0, Lcom/android/apksig/internal/jar/ManifestParser$Attribute;->mValue:Ljava/lang/String;

    return-object v0
.end method

###### Class com.android.apksig.internal.jar.ManifestParser.Section (com.android.apksig.internal.jar.ManifestParser$Section)
.class public Lcom/android/apksig/internal/jar/ManifestParser$Section;
.super Ljava/lang/Object;
.source "ManifestParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/internal/jar/ManifestParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Section"
.end annotation


# instance fields
.field private final mAttributes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/apksig/internal/jar/ManifestParser$Attribute;",
            ">;"
        }
    .end annotation
.end field

.field private final mName:Ljava/lang/String;

.field private final mSizeBytes:I

.field private final mStartOffset:I


# direct methods
.method public constructor <init>(IILjava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "startOffset",
            "sizeBytes",
            "attrs"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Lcom/android/apksig/internal/jar/ManifestParser$Attribute;",
            ">;)V"
        }
    .end annotation

    .line 301
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 302
    iput p1, p0, Lcom/android/apksig/internal/jar/ManifestParser$Section;->mStartOffset:I

    .line 303
    iput p2, p0, Lcom/android/apksig/internal/jar/ManifestParser$Section;->mSizeBytes:I

    .line 305
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_25

    const/4 p1, 0x0

    .line 306
    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/apksig/internal/jar/ManifestParser$Attribute;

    const-string p2, "Name"

    .line 307
    invoke-virtual {p1}, Lcom/android/apksig/internal/jar/ManifestParser$Attribute;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_25

    .line 308
    invoke-virtual {p1}, Lcom/android/apksig/internal/jar/ManifestParser$Attribute;->getValue()Ljava/lang/String;

    move-result-object p1

    goto :goto_26

    :cond_25
    const/4 p1, 0x0

    .line 311
    :goto_26
    iput-object p1, p0, Lcom/android/apksig/internal/jar/ManifestParser$Section;->mName:Ljava/lang/String;

    .line 312
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/apksig/internal/jar/ManifestParser$Section;->mAttributes:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getAttributeValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    .line 355
    iget-object v0, p0, Lcom/android/apksig/internal/jar/ManifestParser$Section;->mAttributes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/apksig/internal/jar/ManifestParser$Attribute;

    .line 356
    invoke-virtual {v1}, Lcom/android/apksig/internal/jar/ManifestParser$Attribute;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 357
    invoke-virtual {v1}, Lcom/android/apksig/internal/jar/ManifestParser$Attribute;->getValue()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_21
    const/4 p1, 0x0

    return-object p1
.end method

.method public getAttributeValue(Ljava/util/jar/Attributes$Name;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "name"
        }
    .end annotation

    .line 345
    invoke-virtual {p1}, Ljava/util/jar/Attributes$Name;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/apksig/internal/jar/ManifestParser$Section;->getAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getAttributes()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/apksig/internal/jar/ManifestParser$Attribute;",
            ">;"
        }
    .end annotation

    .line 337
    iget-object v0, p0, Lcom/android/apksig/internal/jar/ManifestParser$Section;->mAttributes:Ljava/util/List;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 316
    iget-object v0, p0, Lcom/android/apksig/internal/jar/ManifestParser$Section;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public getSizeBytes()I
    .registers 2

    .line 330
    iget v0, p0, Lcom/android/apksig/internal/jar/ManifestParser$Section;->mSizeBytes:I

    return v0
.end method

.method public getStartOffset()I
    .registers 2

    .line 323
    iget v0, p0, Lcom/android/apksig/internal/jar/ManifestParser$Section;->mStartOffset:I

    return v0
.end method
