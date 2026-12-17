###### Class org.eclipse.jgit.revwalk.RevCommit (org.eclipse.jgit.revwalk.RevCommit)
.class public Lorg/eclipse/jgit/revwalk/RevCommit;
.super Lorg/eclipse/jgit/revwalk/RevObject;
.source "RevCommit.java"


# static fields
.field static final NO_PARENTS:[Lorg/eclipse/jgit/revwalk/RevCommit;

.field private static final STACK_DEPTH:I = 0x1f4


# instance fields
.field private buffer:[B

.field commitTime:I

.field inDegree:I

.field parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

.field private tree:Lorg/eclipse/jgit/revwalk/RevTree;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 101
    sput-object v0, Lorg/eclipse/jgit/revwalk/RevCommit;->NO_PARENTS:[Lorg/eclipse/jgit/revwalk/RevCommit;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 120
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/revwalk/RevObject;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method

.method static carryFlags(Lorg/eclipse/jgit/revwalk/RevCommit;I)V
    .registers 3

    const/4 v0, 0x0

    .line 207
    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->carryFlags1(Lorg/eclipse/jgit/revwalk/RevCommit;II)Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    move-result-object p0

    if-eqz p0, :cond_a

    .line 209
    invoke-static {p0, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->slowCarryFlags(Lorg/eclipse/jgit/revwalk/FIFORevQueue;I)V

    :cond_a
    return-void
.end method

.method private static carryFlags1(Lorg/eclipse/jgit/revwalk/RevCommit;II)Lorg/eclipse/jgit/revwalk/FIFORevQueue;
    .registers 8

    .line 214
    :goto_0
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    const/4 v1, 0x0

    if-eqz v0, :cond_48

    .line 215
    array-length v2, v0

    if-nez v2, :cond_9

    goto :goto_48

    .line 217
    :cond_9
    array-length v2, v0

    const/4 v3, 0x1

    if-eq v2, v3, :cond_39

    const/16 v2, 0x1f4

    if-ne p2, v2, :cond_16

    .line 219
    invoke-static {p0}, Lorg/eclipse/jgit/revwalk/RevCommit;->defer(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    move-result-object p0

    return-object p0

    :cond_16
    move p0, v3

    .line 220
    :goto_17
    array-length v2, v0

    if-lt p0, v2, :cond_1b

    goto :goto_39

    .line 221
    :cond_1b
    aget-object v2, v0, p0

    .line 222
    iget v4, v2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v4, p1

    if-ne v4, p1, :cond_23

    goto :goto_36

    .line 224
    :cond_23
    iget v4, v2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    or-int/2addr v4, p1

    iput v4, v2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    add-int/lit8 v4, p2, 0x1

    .line 225
    invoke-static {v2, p1, v4}, Lorg/eclipse/jgit/revwalk/RevCommit;->carryFlags1(Lorg/eclipse/jgit/revwalk/RevCommit;II)Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    move-result-object v2

    if-eqz v2, :cond_36

    add-int/2addr p0, v3

    .line 227
    invoke-static {v2, p1, v0, p0}, Lorg/eclipse/jgit/revwalk/RevCommit;->defer(Lorg/eclipse/jgit/revwalk/FIFORevQueue;I[Lorg/eclipse/jgit/revwalk/RevCommit;I)Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    move-result-object p0

    return-object p0

    :cond_36
    :goto_36
    add-int/lit8 p0, p0, 0x1

    goto :goto_17

    :cond_39
    :goto_39
    const/4 p0, 0x0

    .line 231
    aget-object p0, v0, p0

    .line 232
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v0, p1

    if-ne v0, p1, :cond_42

    return-object v1

    .line 234
    :cond_42
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    or-int/2addr v0, p1

    iput v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    goto :goto_0

    :cond_48
    :goto_48
    return-object v1
.end method

.method private static carryOneStep(Lorg/eclipse/jgit/revwalk/FIFORevQueue;ILorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 4

    .line 268
    iget v0, p2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/2addr v0, p1

    if-eq v0, p1, :cond_11

    .line 269
    iget v0, p2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    or-int/2addr p1, v0

    iput p1, p2, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    .line 270
    iget-object p1, p2, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz p1, :cond_11

    .line 271
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    :cond_11
    return-void
.end method

.method private static defer(Lorg/eclipse/jgit/revwalk/FIFORevQueue;I[Lorg/eclipse/jgit/revwalk/RevCommit;I)Lorg/eclipse/jgit/revwalk/FIFORevQueue;
    .registers 5

    const/4 v0, 0x0

    .line 249
    aget-object v0, p2, v0

    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->carryOneStep(Lorg/eclipse/jgit/revwalk/FIFORevQueue;ILorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 253
    :goto_6
    array-length v0, p2

    if-lt p3, v0, :cond_a

    return-object p0

    .line 254
    :cond_a
    aget-object v0, p2, p3

    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->carryOneStep(Lorg/eclipse/jgit/revwalk/FIFORevQueue;ILorg/eclipse/jgit/revwalk/RevCommit;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_6
.end method

.method private static defer(Lorg/eclipse/jgit/revwalk/RevCommit;)Lorg/eclipse/jgit/revwalk/FIFORevQueue;
    .registers 2

    .line 239
    new-instance v0, Lorg/eclipse/jgit/revwalk/FIFORevQueue;

    invoke-direct {v0}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;-><init>()V

    .line 240
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->add(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    return-object v0
.end method

.method private guessEncoding()Ljava/nio/charset/Charset;
    .registers 2

    .line 542
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getEncoding()Ljava/nio/charset/Charset;

    move-result-object v0
    :try_end_4
    .catch Ljava/nio/charset/IllegalCharsetNameException; {:try_start_0 .. :try_end_4} :catch_5
    .catch Ljava/nio/charset/UnsupportedCharsetException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    .line 544
    :catch_5
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    return-object v0
.end method

.method static hasLF([BII)Z
    .registers 5

    :goto_0
    if-lt p1, p2, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    add-int/lit8 v0, p1, 0x1

    .line 497
    aget-byte p1, p0, p1

    const/16 v1, 0xa

    if-ne p1, v1, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    move p1, v0

    goto :goto_0
.end method

.method public static parse(Lorg/eclipse/jgit/revwalk/RevWalk;[B)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 93
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;

    invoke-direct {v1}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;-><init>()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_1e

    const/4 v2, 0x1

    .line 94
    :try_start_7
    invoke-virtual {v1, v2, p1}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;->idFor(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v2

    .line 95
    invoke-virtual {v2, p0, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->parseCanonical(Lorg/eclipse/jgit/revwalk/RevWalk;[B)V

    .line 96
    iput-object p1, v2, Lorg/eclipse/jgit/revwalk/RevCommit;->buffer:[B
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

.method public static parse([B)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 3

    .line 63
    :try_start_0
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevWalk;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    invoke-static {v0, p0}, Lorg/eclipse/jgit/revwalk/RevCommit;->parse(Lorg/eclipse/jgit/revwalk/RevWalk;[B)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_a} :catch_b

    return-object p0

    :catch_b
    move-exception p0

    .line 65
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static slowCarryFlags(Lorg/eclipse/jgit/revwalk/FIFORevQueue;I)V
    .registers 6

    .line 261
    :goto_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/FIFORevQueue;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 262
    :cond_7
    iget-object v0, v0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_b
    if-lt v2, v1, :cond_e

    goto :goto_0

    :cond_e
    aget-object v3, v0, v2

    .line 263
    invoke-static {p0, p1, v3}, Lorg/eclipse/jgit/revwalk/RevCommit;->carryOneStep(Lorg/eclipse/jgit/revwalk/FIFORevQueue;ILorg/eclipse/jgit/revwalk/RevCommit;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_b
.end method


# virtual methods
.method public carry(Lorg/eclipse/jgit/revwalk/RevFlag;)V
    .registers 3

    .line 288
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    iget p1, p1, Lorg/eclipse/jgit/revwalk/RevFlag;->mask:I

    and-int/2addr p1, v0

    if-eqz p1, :cond_a

    .line 290
    invoke-static {p0, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->carryFlags(Lorg/eclipse/jgit/revwalk/RevCommit;I)V

    :cond_a
    return-void
.end method

.method public final disposeBody()V
    .registers 2

    const/4 v0, 0x0

    .line 670
    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->buffer:[B

    return-void
.end method

.method public final getAuthorIdent()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 3

    .line 412
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->buffer:[B

    const/4 v1, 0x0

    .line 413
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->author([BI)I

    move-result v1

    if-gez v1, :cond_b

    const/4 v0, 0x0

    return-object v0

    .line 416
    :cond_b
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->parsePersonIdent([BI)Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v0

    return-object v0
.end method

.method public final getCommitTime()I
    .registers 2

    .line 299
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->commitTime:I

    return v0
.end method

.method public final getCommitterIdent()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 3

    .line 439
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->buffer:[B

    const/4 v1, 0x0

    .line 440
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->committer([BI)I

    move-result v1

    if-gez v1, :cond_b

    const/4 v0, 0x0

    return-object v0

    .line 443
    :cond_b
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->parsePersonIdent([BI)Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v0

    return-object v0
.end method

.method public final getEncoding()Ljava/nio/charset/Charset;
    .registers 2

    .line 537
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->buffer:[B

    invoke-static {v0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseEncoding([B)Ljava/nio/charset/Charset;

    move-result-object v0

    return-object v0
.end method

.method public final getEncodingName()Ljava/lang/String;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 516
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->buffer:[B

    invoke-static {v0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseEncodingName([B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getFooterLines()Ljava/util/List;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/revwalk/FooterLine;",
            ">;"
        }
    .end annotation

    .line 570
    iget-object v7, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->buffer:[B

    .line 571
    array-length v0, v7

    add-int/lit8 v0, v0, -0x1

    .line 572
    :goto_5
    aget-byte v1, v7, v0

    const/16 v8, 0xa

    if-eq v1, v8, :cond_5c

    const/4 v1, 0x0

    .line 575
    invoke-static {v7, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->commitMessage([BI)I

    move-result v9

    .line 576
    new-instance v10, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v10, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 577
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/RevCommit;->guessEncoding()Ljava/nio/charset/Charset;

    move-result-object v11

    .line 579
    :goto_1a
    invoke-static {v7, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->prevLF([BI)I

    move-result v12

    if-gt v12, v9, :cond_21

    goto :goto_27

    :cond_21
    add-int/lit8 v3, v12, 0x2

    .line 584
    aget-byte v0, v7, v3

    if-ne v0, v8, :cond_2b

    .line 605
    :goto_27
    invoke-static {v10}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    return-object v10

    .line 587
    :cond_2b
    invoke-static {v7, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->endOfFooterLineKey([BI)I

    move-result v4

    if-gez v4, :cond_32

    goto :goto_5a

    :cond_32
    add-int/lit8 v0, v4, 0x1

    move v5, v0

    .line 594
    :goto_35
    array-length v0, v7

    if-ge v5, v0, :cond_42

    aget-byte v0, v7, v5

    const/16 v1, 0x20

    if-eq v0, v1, :cond_3f

    goto :goto_42

    :cond_3f
    add-int/lit8 v5, v5, 0x1

    goto :goto_35

    .line 599
    :cond_42
    :goto_42
    invoke-static {v7, v5}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v0

    add-int/lit8 v1, v0, -0x1

    .line 600
    aget-byte v1, v7, v1

    if-ne v1, v8, :cond_4e

    add-int/lit8 v0, v0, -0x1

    :cond_4e
    move v6, v0

    .line 603
    new-instance v13, Lorg/eclipse/jgit/revwalk/FooterLine;

    move-object v0, v13

    move-object v1, v7

    move-object v2, v11

    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/revwalk/FooterLine;-><init>([BLjava/nio/charset/Charset;IIII)V

    invoke-virtual {v10, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_5a
    move v0, v12

    goto :goto_1a

    :cond_5c
    add-int/lit8 v0, v0, -0x1

    goto :goto_5
.end method

.method public final getFooterLines(Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 621
    new-instance v0, Lorg/eclipse/jgit/revwalk/FooterKey;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/revwalk/FooterKey;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getFooterLines(Lorg/eclipse/jgit/revwalk/FooterKey;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final getFooterLines(Lorg/eclipse/jgit/revwalk/FooterKey;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/FooterKey;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 636
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getFooterLines()Ljava/util/List;

    move-result-object v0

    .line 637
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 638
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 639
    :cond_f
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 640
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1c
    :goto_1c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_23

    return-object v1

    :cond_23
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/revwalk/FooterLine;

    .line 641
    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/revwalk/FooterLine;->matches(Lorg/eclipse/jgit/revwalk/FooterKey;)Z

    move-result v3

    if-eqz v3, :cond_1c

    .line 642
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/FooterLine;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1c
.end method

.method public final getFullMessage()Ljava/lang/String;
    .registers 5

    .line 457
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->buffer:[B

    const/4 v1, 0x0

    .line 458
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->commitMessage([BI)I

    move-result v1

    if-gez v1, :cond_c

    const-string v0, ""

    return-object v0

    .line 462
    :cond_c
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/RevCommit;->guessEncoding()Ljava/nio/charset/Charset;

    move-result-object v2

    array-length v3, v0

    invoke-static {v2, v0, v1, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 3

    .line 331
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final getParentCount()I
    .registers 2

    .line 317
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    array-length v0, v0

    return v0
.end method

.method public final getParents()[Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 2

    .line 345
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    return-object v0
.end method

.method public final getRawBuffer()[B
    .registers 2

    .line 361
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->buffer:[B

    return-object v0
.end method

.method public final getRawGpgSignature()[B
    .registers 4

    .line 382
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->buffer:[B

    const/4 v1, 0x6

    new-array v1, v1, [B

    .line 383
    fill-array-data v1, :array_1a

    const/4 v2, 0x0

    .line 384
    invoke-static {v1, v0, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->headerStart([B[BI)I

    move-result v1

    if-gez v1, :cond_11

    const/4 v0, 0x0

    return-object v0

    .line 388
    :cond_11
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->headerEnd([BI)I

    move-result v2

    .line 389
    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    return-object v0

    :array_1a
    .array-data 1
        0x67t
        0x70t
        0x67t
        0x73t
        0x69t
        0x67t
    .end array-data
.end method

.method public final getShortMessage()Ljava/lang/String;
    .registers 5

    .line 481
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->buffer:[B

    const/4 v1, 0x0

    .line 482
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->commitMessage([BI)I

    move-result v1

    if-gez v1, :cond_c

    const-string v0, ""

    return-object v0

    .line 487
    :cond_c
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->endOfParagraph([BI)I

    move-result v2

    .line 488
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/RevCommit;->guessEncoding()Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-static {v3, v0, v1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v3

    .line 489
    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->hasLF([BII)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 490
    invoke-static {v3}, Lorg/eclipse/jgit/util/StringUtils;->replaceLineBreaksWithSpace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_22
    return-object v3
.end method

.method public final getTree()Lorg/eclipse/jgit/revwalk/RevTree;
    .registers 2

    .line 308
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->tree:Lorg/eclipse/jgit/revwalk/RevTree;

    return-object v0
.end method

.method public final getType()I
    .registers 2

    const/4 v0, 0x1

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

    .line 132
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->buffer:[B

    if-nez v0, :cond_15

    .line 133
    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->getCachedBytes(Lorg/eclipse/jgit/revwalk/RevObject;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->buffer:[B

    .line 134
    iget v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_15

    .line 135
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->buffer:[B

    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->parseCanonical(Lorg/eclipse/jgit/revwalk/RevWalk;[B)V

    :cond_15
    return-void
.end method

.method parseCanonical(Lorg/eclipse/jgit/revwalk/RevWalk;[B)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    iget-boolean v0, p1, Lorg/eclipse/jgit/revwalk/RevWalk;->shallowCommitsInitialized:Z

    if-nez v0, :cond_7

    .line 141
    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->initializeShallowCommits(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 144
    :cond_7
    iget-object v0, p1, Lorg/eclipse/jgit/revwalk/RevWalk;->idBuffer:Lorg/eclipse/jgit/lib/MutableObjectId;

    const/4 v1, 0x5

    .line 145
    invoke-virtual {v0, p2, v1}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromString([BI)V

    .line 146
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->tree:Lorg/eclipse/jgit/revwalk/RevTree;

    .line 149
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    const/4 v2, 0x1

    const/16 v3, 0x2e

    if-nez v1, :cond_61

    new-array v1, v2, [Lorg/eclipse/jgit/revwalk/RevCommit;

    const/4 v4, 0x0

    move v5, v4

    .line 153
    :goto_1e
    aget-byte v6, p2, v3

    const/16 v7, 0x70

    if-eq v6, v7, :cond_30

    .line 177
    array-length v0, v1

    if-eq v5, v0, :cond_2d

    .line 179
    new-array v0, v5, [Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 180
    invoke-static {v1, v4, v0, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v1, v0

    .line 182
    :cond_2d
    iput-object v1, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->parents:[Lorg/eclipse/jgit/revwalk/RevCommit;

    goto :goto_61

    :cond_30
    add-int/lit8 v6, v3, 0x7

    .line 156
    invoke-virtual {v0, p2, v6}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromString([BI)V

    .line 157
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v6

    if-eqz v5, :cond_59

    if-eq v5, v2, :cond_4e

    .line 167
    array-length v7, v1

    if-gt v7, v5, :cond_49

    .line 169
    array-length v7, v1

    add-int/lit8 v7, v7, 0x20

    new-array v7, v7, [Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 170
    invoke-static {v1, v4, v7, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v1, v7

    :cond_49
    add-int/lit8 v7, v5, 0x1

    .line 172
    aput-object v6, v1, v5

    goto :goto_5d

    :cond_4e
    const/4 v5, 0x2

    new-array v7, v5, [Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 163
    aget-object v1, v1, v4

    aput-object v1, v7, v4

    aput-object v6, v7, v2

    move-object v1, v7

    goto :goto_5e

    :cond_59
    add-int/lit8 v7, v5, 0x1

    .line 160
    aput-object v6, v1, v5

    :goto_5d
    move v5, v7

    :goto_5e
    add-int/lit8 v3, v3, 0x30

    goto :goto_1e

    .line 186
    :cond_61
    :goto_61
    invoke-static {p2, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->committer([BI)I

    move-result v0

    if-lez v0, :cond_74

    const/16 v1, 0x3e

    .line 188
    invoke-static {p2, v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v0

    const/4 v1, 0x0

    .line 191
    invoke-static {p2, v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->commitTime:I

    .line 194
    :cond_74
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->isRetainBody()Z

    move-result p1

    if-eqz p1, :cond_7c

    .line 195
    iput-object p2, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->buffer:[B

    .line 197
    :cond_7c
    iget p1, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

    or-int/2addr p1, v2

    iput p1, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->flags:I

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

    .line 126
    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/revwalk/RevWalk;->getCachedBytes(Lorg/eclipse/jgit/revwalk/RevObject;)[B

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->parseCanonical(Lorg/eclipse/jgit/revwalk/RevWalk;[B)V

    return-void
.end method

.method public reset()V
    .registers 2

    const/4 v0, 0x0

    .line 654
    iput v0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->inDegree:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 676
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 677
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getType()I

    move-result v1

    invoke-static {v1}, Lorg/eclipse/jgit/lib/Constants;->typeString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    .line 678
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 679
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevCommit;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 680
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 681
    iget v2, p0, Lorg/eclipse/jgit/revwalk/RevCommit;->commitTime:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 682
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 683
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->appendCoreFlags(Ljava/lang/StringBuilder;)V

    .line 684
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
