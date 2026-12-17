###### Class org.eclipse.jgit.util.io.AutoLFInputStream (org.eclipse.jgit.util.io.AutoLFInputStream)
.class public Lorg/eclipse/jgit/util/io/AutoLFInputStream;
.super Ljava/io/InputStream;
.source "AutoLFInputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/io/AutoLFInputStream$IsBinaryException;,
        Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;
    }
.end annotation


# instance fields
.field private final abortIfBinary:Z

.field private final buf:[B

.field private cnt:I

.field private detectBinary:Z

.field private final forCheckout:Z

.field private final in:Ljava/io/InputStream;

.field private isBinary:Z

.field private passAsIs:Z

.field private ptr:I

.field private final single:[B


# direct methods
.method public constructor <init>(Ljava/io/InputStream;Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;",
            ">;)V"
        }
    .end annotation

    .line 139
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 v0, 0x1

    new-array v1, v0, [B

    .line 65
    iput-object v1, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->single:[B

    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 67
    iput-object v1, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->buf:[B

    .line 140
    iput-object p1, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->in:Ljava/io/InputStream;

    const/4 p1, 0x0

    if-eqz p2, :cond_1d

    .line 142
    sget-object v1, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;->DETECT_BINARY:Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    invoke-interface {p2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    move v1, v0

    goto :goto_1e

    :cond_1d
    move v1, p1

    .line 141
    :goto_1e
    iput-boolean v1, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->detectBinary:Z

    if-eqz p2, :cond_2c

    .line 144
    sget-object v1, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;->ABORT_IF_BINARY:Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    invoke-interface {p2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    move v1, v0

    goto :goto_2d

    :cond_2c
    move v1, p1

    .line 143
    :goto_2d
    iput-boolean v1, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->abortIfBinary:Z

    if-eqz p2, :cond_3a

    .line 146
    sget-object v1, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;->FOR_CHECKOUT:Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    invoke-interface {p2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3a

    goto :goto_3b

    :cond_3a
    move v0, p1

    .line 145
    :goto_3b
    iput-boolean v0, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->forCheckout:Z

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Z)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 162
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/util/io/AutoLFInputStream;-><init>(Ljava/io/InputStream;ZZ)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;ZZ)V
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 179
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 v0, 0x1

    new-array v0, v0, [B

    .line 65
    iput-object v0, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->single:[B

    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 67
    iput-object v0, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->buf:[B

    .line 181
    iput-object p1, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->in:Ljava/io/InputStream;

    .line 182
    iput-boolean p2, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->detectBinary:Z

    .line 183
    iput-boolean p3, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->abortIfBinary:Z

    const/4 p1, 0x0

    .line 184
    iput-boolean p1, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->forCheckout:Z

    return-void
.end method

.method public static varargs create(Ljava/io/InputStream;[Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;)Lorg/eclipse/jgit/util/io/AutoLFInputStream;
    .registers 3

    if-nez p1, :cond_9

    .line 122
    new-instance p1, Lorg/eclipse/jgit/util/io/AutoLFInputStream;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lorg/eclipse/jgit/util/io/AutoLFInputStream;-><init>(Ljava/io/InputStream;Ljava/util/Set;)V

    return-object p1

    .line 124
    :cond_9
    const-class v0, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    .line 125
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/EnumSet;->addAll(Ljava/util/Collection;)Z

    .line 126
    new-instance p1, Lorg/eclipse/jgit/util/io/AutoLFInputStream;

    invoke-direct {p1, p0, v0}, Lorg/eclipse/jgit/util/io/AutoLFInputStream;-><init>(Ljava/io/InputStream;Ljava/util/Set;)V

    return-object p1
.end method

.method private fillBuffer()Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 251
    iput v0, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->cnt:I

    .line 252
    :goto_3
    iget v1, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->cnt:I

    iget-object v2, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->buf:[B

    array-length v3, v2

    if-lt v1, v3, :cond_b

    goto :goto_15

    .line 253
    :cond_b
    iget-object v3, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->in:Ljava/io/InputStream;

    array-length v4, v2

    sub-int/2addr v4, v1

    invoke-virtual {v3, v2, v1, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    if-gez v1, :cond_4e

    .line 259
    :goto_15
    iget v1, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->cnt:I

    const/4 v2, 0x1

    if-ge v1, v2, :cond_1e

    const/4 v1, -0x1

    .line 260
    iput v1, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->cnt:I

    return v0

    .line 263
    :cond_1e
    iget-boolean v3, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->detectBinary:Z

    if-eqz v3, :cond_4b

    .line 264
    iget-object v3, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->buf:[B

    invoke-static {v3, v1}, Lorg/eclipse/jgit/diff/RawText;->isBinary([BI)Z

    move-result v1

    iput-boolean v1, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->isBinary:Z

    .line 265
    iput-boolean v1, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->passAsIs:Z

    .line 266
    iput-boolean v0, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->detectBinary:Z

    if-eqz v1, :cond_3b

    .line 267
    iget-boolean v3, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->abortIfBinary:Z

    if-nez v3, :cond_35

    goto :goto_3b

    .line 268
    :cond_35
    new-instance v0, Lorg/eclipse/jgit/util/io/AutoLFInputStream$IsBinaryException;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/io/AutoLFInputStream$IsBinaryException;-><init>()V

    throw v0

    :cond_3b
    :goto_3b
    if-nez v1, :cond_4b

    .line 270
    iget-boolean v1, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->forCheckout:Z

    if-eqz v1, :cond_4b

    .line 271
    iget-object v1, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->buf:[B

    iget v3, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->cnt:I

    invoke-static {v1, v3}, Lorg/eclipse/jgit/diff/RawText;->isCrLfText([BI)Z

    move-result v1

    iput-boolean v1, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->passAsIs:Z

    .line 274
    :cond_4b
    iput v0, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->ptr:I

    return v2

    .line 257
    :cond_4e
    iget v2, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->cnt:I

    add-int/2addr v2, v1

    iput v2, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->cnt:I

    goto :goto_3
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 247
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public isBinary()Z
    .registers 2

    .line 241
    iget-boolean v0, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->isBinary:Z

    return v0
.end method

.method public read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 190
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->single:[B

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->read([BII)I

    move-result v0

    if-ne v0, v2, :cond_11

    .line 191
    iget-object v0, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->single:[B

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_12

    :cond_11
    const/4 v0, -0x1

    :goto_12
    return v0
.end method

.method public read([BII)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p3, :cond_4

    const/4 p1, 0x0

    return p1

    .line 201
    :cond_4
    iget v0, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->cnt:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_a

    return v1

    :cond_a
    add-int/2addr p3, p2

    move v0, p2

    :goto_c
    if-lt v0, p3, :cond_f

    goto :goto_3e

    .line 208
    :cond_f
    iget v2, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->ptr:I

    iget v3, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->cnt:I

    if-ne v2, v3, :cond_1c

    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->fillBuffer()Z

    move-result v2

    if-nez v2, :cond_1c

    goto :goto_3e

    .line 212
    :cond_1c
    iget-object v2, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->buf:[B

    iget v3, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->ptr:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->ptr:I

    aget-byte v2, v2, v3

    .line 213
    iget-boolean v3, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->passAsIs:Z

    if-nez v3, :cond_5d

    const/16 v3, 0xd

    if-eq v2, v3, :cond_2f

    goto :goto_5d

    .line 219
    :cond_2f
    iget v2, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->cnt:I

    if-ne v4, v2, :cond_44

    invoke-direct {p0}, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->fillBuffer()Z

    move-result v2

    if-nez v2, :cond_44

    add-int/lit8 p3, v0, 0x1

    .line 220
    aput-byte v3, p1, v0

    move v0, p3

    :goto_3e
    if-ne v0, p2, :cond_41

    goto :goto_43

    :cond_41
    sub-int v1, v0, p2

    :goto_43
    return v1

    .line 224
    :cond_44
    iget-object v2, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->buf:[B

    iget v4, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->ptr:I

    aget-byte v2, v2, v4

    const/16 v5, 0xa

    if-ne v2, v5, :cond_57

    add-int/lit8 v2, v0, 0x1

    .line 225
    aput-byte v5, p1, v0

    add-int/lit8 v4, v4, 0x1

    .line 226
    iput v4, p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream;->ptr:I

    goto :goto_5b

    :cond_57
    add-int/lit8 v2, v0, 0x1

    .line 228
    aput-byte v3, p1, v0

    :goto_5b
    move v0, v2

    goto :goto_c

    :cond_5d
    :goto_5d
    add-int/lit8 v3, v0, 0x1

    .line 215
    aput-byte v2, p1, v0

    move v0, v3

    goto :goto_c
.end method

###### Class org.eclipse.jgit.util.io.AutoLFInputStream.IsBinaryException (org.eclipse.jgit.util.io.AutoLFInputStream$IsBinaryException)
.class public Lorg/eclipse/jgit/util/io/AutoLFInputStream$IsBinaryException;
.super Ljava/io/IOException;
.source "AutoLFInputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/io/AutoLFInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IsBinaryException"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method constructor <init>()V
    .registers 1

    .line 104
    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    return-void
.end method

###### Class org.eclipse.jgit.util.io.AutoLFInputStream.StreamFlag (org.eclipse.jgit.util.io.AutoLFInputStream$StreamFlag)
.class public final enum Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;
.super Ljava/lang/Enum;
.source "AutoLFInputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/io/AutoLFInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "StreamFlag"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ABORT_IF_BINARY:Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

.field public static final enum DETECT_BINARY:Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

.field public static final enum FOR_CHECKOUT:Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 48
    new-instance v0, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    const-string v1, "DETECT_BINARY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;-><init>(Ljava/lang/String;I)V

    .line 52
    sput-object v0, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;->DETECT_BINARY:Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    .line 53
    new-instance v1, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    const-string v3, "ABORT_IF_BINARY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;-><init>(Ljava/lang/String;I)V

    .line 57
    sput-object v1, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;->ABORT_IF_BINARY:Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    .line 58
    new-instance v3, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    const-string v5, "FOR_CHECKOUT"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;-><init>(Ljava/lang/String;I)V

    .line 62
    sput-object v3, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;->FOR_CHECKOUT:Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 47
    sput-object v5, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;->ENUM$VALUES:[Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 47
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;->ENUM$VALUES:[Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/util/io/AutoLFInputStream$StreamFlag;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
