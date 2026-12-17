###### Class org.eclipse.jgit.revwalk.RevTag (org.eclipse.jgit.revwalk.RevTag)
.class public Lorg/eclipse/jgit/revwalk/RevTag;
.super Lorg/eclipse/jgit/revwalk/RevObject;
.source "RevTag.java"


# static fields
.field private static final hSignature:[B


# instance fields
.field private buffer:[B

.field private object:Lorg/eclipse/jgit/revwalk/RevObject;

.field private tagName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "-----BEGIN PGP SIGNATURE-----"

    .line 42
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    .line 41
    sput-object v0, Lorg/eclipse/jgit/revwalk/RevTag;->hSignature:[B

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 114
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/RevObject;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method

.method private getSignatureStart()I
    .registers 6

    .line 206
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevTag;->buffer:[B

    const/4 v1, 0x0

    .line 207
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->tagMessage([BI)I

    move-result v1

    if-gez v1, :cond_a

    return v1

    .line 212
    :cond_a
    sget-object v2, Lorg/eclipse/jgit/revwalk/RevTag;->hSignature:[B

    invoke-static {v2, v0, v1}, Lorg/eclipse/jgit/revwalk/RevTag;->nextStart([B[BI)I

    move-result v1

    if-gez v1, :cond_13

    return v1

    .line 216
    :cond_13
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v2

    .line 217
    :goto_17
    array-length v3, v0

    if-lt v2, v3, :cond_1b

    goto :goto_23

    .line 218
    :cond_1b
    sget-object v3, Lorg/eclipse/jgit/revwalk/RevTag;->hSignature:[B

    invoke-static {v3, v0, v2}, Lorg/eclipse/jgit/revwalk/RevTag;->nextStart([B[BI)I

    move-result v2

    if-gez v2, :cond_24

    :goto_23
    return v1

    .line 223
    :cond_24
    invoke-static {v0, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v1

    move v4, v2

    move v2, v1

    move v1, v4

    goto :goto_17
.end method

.method private guessEncoding()Ljava/nio/charset/Charset;
    .registers 2

    .line 311
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevTag;->buffer:[B

    invoke-static {v0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseEncoding([B)Ljava/nio/charset/Charset;

    move-result-object v0
    :try_end_6
    .catch Ljava/nio/charset/IllegalCharsetNameException; {:try_start_0 .. :try_end_6} :catch_7
    .catch Ljava/nio/charset/UnsupportedCharsetException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 313
    :catch_7
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    return-object v0
.end method

.method private static nextStart([B[BI)I
    .registers 11

    .line 181
    array-length v0, p1

    array-length v1, p0

    sub-int/2addr v0, v1

    const/4 v1, 0x1

    add-int/2addr v0, v1

    if-lez p2, :cond_d

    add-int/lit8 p2, p2, -0x1

    .line 184
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p2

    :cond_d
    :goto_d
    if-lt p2, v0, :cond_11

    const/4 p0, -0x1

    return p0

    .line 189
    :cond_11
    array-length v2, p0

    const/4 v3, 0x0

    move v5, p2

    move v4, v3

    :goto_15
    if-lt v4, v2, :cond_19

    move v3, v1

    goto :goto_22

    :cond_19
    aget-byte v6, p0, v4

    add-int/lit8 v7, v5, 0x1

    .line 190
    aget-byte v5, p1, v5

    if-eq v6, v5, :cond_33

    move v5, v7

    :goto_22
    if-eqz v3, :cond_25

    return p2

    .line 199
    :cond_25
    invoke-static {p1, v5}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v5

    if-ge v5, v0, :cond_31

    .line 200
    aget-byte p2, p1, v5

    const/16 v2, 0xa

    if-eq p2, v2, :cond_25

    :cond_31
    move p2, v5

    goto :goto_d

    :cond_33
    add-int/lit8 v4, v4, 0x1

    move v5, v7

    goto :goto_15
.end method

.method public static parse(Lorg/eclipse/jgit/revwalk/RevWalk;[B)Lorg/eclipse/jgit/revwalk/RevTag;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 93
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;

    invoke-direct {v1}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;-><init>()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_1e

    const/4 v2, 0x4

    .line 94
    :try_start_7
    invoke-virtual {v1, v2, p1}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;->idFor(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupTag(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTag;

    move-result-object v2

    .line 95
    invoke-virtual {v2, p0, p1}, Lorg/eclipse/jgit/revwalk/RevTag;->parseCanonical(Lorg/eclipse/jgit/revwalk/RevWalk;[B)V

    .line 96
    iput-object p1, v2, Lorg/eclipse/jgit/revwalk/RevTag;->buffer:[B
    :try_end_14
    .catchall {:try_start_7 .. :try_end_14} :catchall_18

    .line 98
    :try_start_14
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;->close()V

    return-object v2

    :catchall_18
    move-exception p0

    move-object v0, p0

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;->close()V

    throw v0
    :try_end_1e
    .catchall {:try_start_14 .. :try_end_1e} :catchall_1e

    :catchall_1e
    move-exception p0

    if-eqz v0, :cond_27

    if-eq v0, p0, :cond_26

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_26
    move-object p0, v0

    :cond_27
    throw p0
.end method

.method public static parse([B)Lorg/eclipse/jgit/revwalk/RevTag;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 65
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevWalk;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    invoke-static {v0, p0}, Lorg/eclipse/jgit/revwalk/RevTag;->parse(Lorg/eclipse/jgit/revwalk/RevWalk;[B)Lorg/eclipse/jgit/revwalk/RevTag;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final disposeBody()V
    .registers 2

    const/4 v0, 0x0

    .line 374
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/RevTag;->buffer:[B

    return-void
.end method

.method public final getFullMessage()Ljava/lang/String;
    .registers 5

    .line 256
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevTag;->buffer:[B

    const/4 v1, 0x0

    .line 257
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->tagMessage([BI)I

    move-result v1

    const-string v2, ""

    if-gez v1, :cond_c

    return-object v2

    .line 261
    :cond_c
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/RevTag;->getSignatureStart()I

    move-result v3

    if-gez v3, :cond_13

    .line 262
    array-length v3, v0

    :cond_13
    if-ne v3, v1, :cond_16

    return-object v2

    .line 266
    :cond_16
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/RevTag;->guessEncoding()Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-static {v2, v0, v1, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getObject()Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 2

    .line 334
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevTag;->object:Lorg/eclipse/jgit/revwalk/RevObject;

    return-object v0
.end method

.method public final getRawBuffer()[B
    .registers 2

    .line 359
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevTag;->buffer:[B

    return-object v0
.end method

.method public final getRawGpgSignature()[B
    .registers 4
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 237
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevTag;->buffer:[B

    .line 238
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/RevTag;->getSignatureStart()I

    move-result v1

    if-gez v1, :cond_a

    const/4 v0, 0x0

    return-object v0

    .line 242
    :cond_a
    array-length v2, v0

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    return-object v0
.end method

.method public final getShortMessage()Ljava/lang/String;
    .registers 6

    .line 285
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevTag;->buffer:[B

    const/4 v1, 0x0

    .line 286
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->tagMessage([BI)I

    move-result v1

    const-string v2, ""

    if-gez v1, :cond_c

    return-object v2

    .line 291
    :cond_c
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->endOfParagraph([BI)I

    move-result v3

    .line 292
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/RevTag;->getSignatureStart()I

    move-result v4

    if-lt v4, v1, :cond_20

    if-le v3, v4, :cond_20

    if-le v4, v1, :cond_1c

    add-int/lit8 v4, v4, -0x1

    :cond_1c
    move v3, v4

    if-ne v1, v3, :cond_20

    return-object v2

    .line 302
    :cond_20
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/RevTag;->guessEncoding()Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-static {v2, v0, v1, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v2

    .line 303
    invoke-static {v0, v1, v3}, Lorg/eclipse/jgit/revwalk/RevCommit;->hasLF([BII)Z

    move-result v0

    if-eqz v0, :cond_32

    .line 304
    invoke-static {v2}, Lorg/eclipse/jgit/util/StringUtils;->replaceLineBreaksWithSpace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_32
    return-object v2
.end method

.method public final getTagName()Ljava/lang/String;
    .registers 2

    .line 343
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevTag;->tagName:Ljava/lang/String;

    return-object v0
.end method

.method public final getTaggerIdent()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 3

    .line 173
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevTag;->buffer:[B

    const/4 v1, 0x0

    .line 174
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->tagger([BI)I

    move-result v1

    if-gez v1, :cond_b

    const/4 v0, 0x0

    return-object v0

    .line 177
    :cond_b
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->parsePersonIdent([BI)Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v0

    return-object v0
.end method

.method public final getType()I
    .registers 2

    const/4 v0, 0x4

    return v0
.end method

.method parseBody(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevTag;->buffer:[B

    if-nez v0, :cond_15

    .line 127
    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->getCachedBytes(Lorg/eclipse/jgit/revwalk/RevObject;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/RevTag;->buffer:[B

    .line 128
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevTag;->flags:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_15

    .line 129
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevTag;->buffer:[B

    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/revwalk/RevTag;->parseCanonical(Lorg/eclipse/jgit/revwalk/RevWalk;[B)V

    :cond_15
    return-void
.end method

.method parseCanonical(Lorg/eclipse/jgit/revwalk/RevWalk;[B)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 135
    new-instance v0, Lorg/eclipse/jgit/util/MutableInteger;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/MutableInteger;-><init>()V

    const/16 v1, 0x35

    .line 138
    iput v1, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    const/16 v1, 0xa

    .line 139
    invoke-static {p0, p2, v1, v0}, Lorg/eclipse/jgit/lib/Constants;->decodeTypeString(Lorg/eclipse/jgit/lib/AnyObjectId;[BBLorg/eclipse/jgit/util/MutableInteger;)I

    move-result v1

    .line 140
    iget-object v2, p1, Lorg/eclipse/jgit/revwalk/RevWalk;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    const/4 v3, 0x7

    invoke-virtual {v2, p2, v3}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromString([BI)V

    .line 141
    iget-object v2, p1, Lorg/eclipse/jgit/revwalk/RevWalk;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {p1, v2, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupAny(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/RevTag;->object:Lorg/eclipse/jgit/revwalk/RevObject;

    .line 143
    iget v1, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    add-int/lit8 v1, v1, 0x4

    iput v1, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    .line 144
    invoke-static {p2, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 145
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v2, p2, v1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/RevTag;->tagName:Ljava/lang/String;

    .line 147
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->isRetainBody()Z

    move-result p1

    if-eqz p1, :cond_39

    .line 148
    iput-object p2, p0, Lorg/eclipse/jgit/revwalk/RevTag;->buffer:[B

    .line 149
    :cond_39
    iget p1, p0, Lorg/eclipse/jgit/revwalk/RevTag;->flags:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/eclipse/jgit/revwalk/RevTag;->flags:I

    return-void
.end method

.method parseHeaders(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 120
    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->getCachedBytes(Lorg/eclipse/jgit/revwalk/RevObject;)[B

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/revwalk/RevTag;->parseCanonical(Lorg/eclipse/jgit/revwalk/RevWalk;[B)V

    return-void
.end method
