###### Class org.eclipse.jgit.diff.RawTextComparator (org.eclipse.jgit.diff.RawTextComparator)
.class public abstract Lorg/eclipse/jgit/diff/RawTextComparator;
.super Lorg/eclipse/jgit/diff/SequenceComparator;
.source "RawTextComparator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/diff/SequenceComparator<",
        "Lorg/eclipse/jgit/diff/RawText;",
        ">;"
    }
.end annotation


# static fields
.field public static final DEFAULT:Lorg/eclipse/jgit/diff/RawTextComparator;

.field public static final WS_IGNORE_ALL:Lorg/eclipse/jgit/diff/RawTextComparator;

.field public static final WS_IGNORE_CHANGE:Lorg/eclipse/jgit/diff/RawTextComparator;

.field public static final WS_IGNORE_LEADING:Lorg/eclipse/jgit/diff/RawTextComparator;

.field public static final WS_IGNORE_TRAILING:Lorg/eclipse/jgit/diff/RawTextComparator;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 25
    new-instance v0, Lorg/eclipse/jgit/diff/RawTextComparator$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/RawTextComparator$1;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/diff/RawTextComparator;->DEFAULT:Lorg/eclipse/jgit/diff/RawTextComparator;

    .line 56
    new-instance v0, Lorg/eclipse/jgit/diff/RawTextComparator$2;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/RawTextComparator$2;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/diff/RawTextComparator;->WS_IGNORE_ALL:Lorg/eclipse/jgit/diff/RawTextComparator;

    .line 109
    new-instance v0, Lorg/eclipse/jgit/diff/RawTextComparator$3;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/RawTextComparator$3;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/diff/RawTextComparator;->WS_IGNORE_LEADING:Lorg/eclipse/jgit/diff/RawTextComparator;

    .line 144
    new-instance v0, Lorg/eclipse/jgit/diff/RawTextComparator$4;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/RawTextComparator$4;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/diff/RawTextComparator;->WS_IGNORE_TRAILING:Lorg/eclipse/jgit/diff/RawTextComparator;

    .line 179
    new-instance v0, Lorg/eclipse/jgit/diff/RawTextComparator$5;

    invoke-direct {v0}, Lorg/eclipse/jgit/diff/RawTextComparator$5;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/diff/RawTextComparator;->WS_IGNORE_CHANGE:Lorg/eclipse/jgit/diff/RawTextComparator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/SequenceComparator;-><init>()V

    return-void
.end method

.method private static findForwardLine(Lorg/eclipse/jgit/util/IntList;II)I
    .registers 5

    .line 286
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/IntList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    :goto_6
    if-ge p1, v0, :cond_14

    add-int/lit8 v1, p1, 0x2

    .line 287
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v1

    if-lt v1, p2, :cond_11

    goto :goto_14

    :cond_11
    add-int/lit8 p1, p1, 0x1

    goto :goto_6

    :cond_14
    :goto_14
    return p1
.end method

.method private static findReverseLine(Lorg/eclipse/jgit/util/IntList;II)I
    .registers 4

    :goto_0
    if-lez p1, :cond_c

    .line 293
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v0

    if-le p2, v0, :cond_9

    goto :goto_c

    :cond_9
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_c
    :goto_c
    return p1
.end method


# virtual methods
.method public hash(Lorg/eclipse/jgit/diff/RawText;I)I
    .registers 5

    .line 225
    iget-object v0, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    add-int/lit8 v1, p2, 0x1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v0

    .line 226
    iget-object v1, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    add-int/lit8 p2, p2, 0x2

    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result p2

    .line 227
    iget-object p1, p1, Lorg/eclipse/jgit/diff/RawText;->content:[B

    invoke-virtual {p0, p1, v0, p2}, Lorg/eclipse/jgit/diff/RawTextComparator;->hashRegion([BII)I

    move-result p1

    return p1
.end method

.method public bridge synthetic hash(Lorg/eclipse/jgit/diff/Sequence;I)I
    .registers 3

    .line 1
    check-cast p1, Lorg/eclipse/jgit/diff/RawText;

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/diff/RawTextComparator;->hash(Lorg/eclipse/jgit/diff/RawText;I)I

    move-result p1

    return p1
.end method

.method protected abstract hashRegion([BII)I
.end method

.method public reduceCommonStartEnd(Lorg/eclipse/jgit/diff/RawText;Lorg/eclipse/jgit/diff/RawText;Lorg/eclipse/jgit/diff/Edit;)Lorg/eclipse/jgit/diff/Edit;
    .registers 13

    .line 239
    iget v0, p3, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    iget v1, p3, Lorg/eclipse/jgit/diff/Edit;->endA:I

    if-eq v0, v1, :cond_c5

    iget v0, p3, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    iget v1, p3, Lorg/eclipse/jgit/diff/Edit;->endB:I

    if-ne v0, v1, :cond_e

    goto/16 :goto_c5

    .line 242
    :cond_e
    iget-object v0, p1, Lorg/eclipse/jgit/diff/RawText;->content:[B

    .line 243
    iget-object v1, p2, Lorg/eclipse/jgit/diff/RawText;->content:[B

    .line 245
    iget-object v2, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    iget v3, p3, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v2

    .line 246
    iget-object v3, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    iget v5, p3, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    add-int/2addr v5, v4

    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v3

    .line 248
    iget-object v5, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    iget v6, p3, Lorg/eclipse/jgit/diff/Edit;->endA:I

    add-int/2addr v6, v4

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v5

    .line 249
    iget-object v6, p2, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    iget v7, p3, Lorg/eclipse/jgit/diff/Edit;->endB:I

    add-int/2addr v7, v4

    invoke-virtual {v6, v7}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v6

    if-ltz v2, :cond_bf

    if-ltz v3, :cond_bf

    .line 255
    array-length v7, v0

    if-gt v5, v7, :cond_bf

    array-length v7, v1

    if-gt v6, v7, :cond_bf

    :goto_41
    if-ge v2, v5, :cond_51

    if-ge v3, v6, :cond_51

    .line 258
    aget-byte v7, v0, v2

    aget-byte v8, v1, v3

    if-eq v7, v8, :cond_4c

    goto :goto_51

    :cond_4c
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_41

    :cond_51
    :goto_51
    if-ge v2, v5, :cond_65

    if-ge v3, v6, :cond_65

    add-int/lit8 v7, v5, -0x1

    .line 263
    aget-byte v7, v0, v7

    add-int/lit8 v8, v6, -0x1

    aget-byte v8, v1, v8

    if-eq v7, v8, :cond_60

    goto :goto_65

    :cond_60
    add-int/lit8 v5, v5, -0x1

    add-int/lit8 v6, v6, -0x1

    goto :goto_51

    .line 268
    :cond_65
    :goto_65
    iget-object v0, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    iget v1, p3, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/diff/RawTextComparator;->findForwardLine(Lorg/eclipse/jgit/util/IntList;II)I

    move-result v0

    iput v0, p3, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    .line 269
    iget-object v0, p2, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    iget v1, p3, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    invoke-static {v0, v1, v3}, Lorg/eclipse/jgit/diff/RawTextComparator;->findForwardLine(Lorg/eclipse/jgit/util/IntList;II)I

    move-result v0

    iput v0, p3, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    .line 271
    iget-object v0, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    iget v1, p3, Lorg/eclipse/jgit/diff/Edit;->endA:I

    invoke-static {v0, v1, v5}, Lorg/eclipse/jgit/diff/RawTextComparator;->findReverseLine(Lorg/eclipse/jgit/util/IntList;II)I

    move-result v0

    iput v0, p3, Lorg/eclipse/jgit/diff/Edit;->endA:I

    .line 273
    iget-object v0, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    iget v1, p3, Lorg/eclipse/jgit/diff/Edit;->endA:I

    add-int/2addr v1, v4

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v0

    if-ge v5, v0, :cond_90

    move v0, v4

    goto :goto_91

    :cond_90
    const/4 v0, 0x0

    :goto_91
    if-eqz v0, :cond_9e

    .line 275
    iget-object v1, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    iget v2, p3, Lorg/eclipse/jgit/diff/Edit;->endA:I

    add-int/2addr v2, v4

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v1

    sub-int/2addr v1, v5

    add-int/2addr v6, v1

    .line 277
    :cond_9e
    iget-object v1, p2, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    iget v2, p3, Lorg/eclipse/jgit/diff/Edit;->endB:I

    invoke-static {v1, v2, v6}, Lorg/eclipse/jgit/diff/RawTextComparator;->findReverseLine(Lorg/eclipse/jgit/util/IntList;II)I

    move-result v1

    iput v1, p3, Lorg/eclipse/jgit/diff/Edit;->endB:I

    if-nez v0, :cond_ba

    .line 279
    iget-object v0, p2, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    iget v1, p3, Lorg/eclipse/jgit/diff/Edit;->endB:I

    add-int/2addr v1, v4

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v0

    if-ge v6, v0, :cond_ba

    .line 280
    iget v0, p3, Lorg/eclipse/jgit/diff/Edit;->endA:I

    add-int/2addr v0, v4

    iput v0, p3, Lorg/eclipse/jgit/diff/Edit;->endA:I

    .line 282
    :cond_ba
    invoke-super {p0, p1, p2, p3}, Lorg/eclipse/jgit/diff/SequenceComparator;->reduceCommonStartEnd(Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Edit;)Lorg/eclipse/jgit/diff/Edit;

    move-result-object p1

    return-object p1

    .line 256
    :cond_bf
    new-instance p1, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>()V

    throw p1

    :cond_c5
    :goto_c5
    return-object p3
.end method

.method public bridge synthetic reduceCommonStartEnd(Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Edit;)Lorg/eclipse/jgit/diff/Edit;
    .registers 4

    .line 1
    check-cast p1, Lorg/eclipse/jgit/diff/RawText;

    check-cast p2, Lorg/eclipse/jgit/diff/RawText;

    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/diff/RawTextComparator;->reduceCommonStartEnd(Lorg/eclipse/jgit/diff/RawText;Lorg/eclipse/jgit/diff/RawText;Lorg/eclipse/jgit/diff/Edit;)Lorg/eclipse/jgit/diff/Edit;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.diff.RawTextComparator.AnonymousClass1 (org.eclipse.jgit.diff.RawTextComparator$1)
.class Lorg/eclipse/jgit/diff/RawTextComparator$1;
.super Lorg/eclipse/jgit/diff/RawTextComparator;
.source "RawTextComparator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/RawTextComparator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/RawTextComparator;-><init>()V

    return-void
.end method


# virtual methods
.method public equals(Lorg/eclipse/jgit/diff/RawText;ILorg/eclipse/jgit/diff/RawText;I)Z
    .registers 11

    const/4 v0, 0x1

    add-int/2addr p2, v0

    add-int/2addr p4, v0

    .line 31
    iget-object v1, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v1

    .line 32
    iget-object v2, p3, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {v2, p4}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v2

    .line 33
    iget-object v3, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    add-int/2addr p2, v0

    invoke-virtual {v3, p2}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result p2

    .line 34
    iget-object v3, p3, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    add-int/2addr p4, v0

    invoke-virtual {v3, p4}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result p4

    sub-int v3, p2, v1

    sub-int/2addr p4, v2

    const/4 v4, 0x0

    if-eq v3, p4, :cond_24

    return v4

    :cond_24
    :goto_24
    if-lt v1, p2, :cond_27

    return v0

    .line 40
    :cond_27
    iget-object p4, p1, Lorg/eclipse/jgit/diff/RawText;->content:[B

    add-int/lit8 v3, v1, 0x1

    aget-byte p4, p4, v1

    iget-object v1, p3, Lorg/eclipse/jgit/diff/RawText;->content:[B

    add-int/lit8 v5, v2, 0x1

    aget-byte v1, v1, v2

    if-eq p4, v1, :cond_36

    return v4

    :cond_36
    move v1, v3

    move v2, v5

    goto :goto_24
.end method

.method public bridge synthetic equals(Lorg/eclipse/jgit/diff/Sequence;ILorg/eclipse/jgit/diff/Sequence;I)Z
    .registers 5

    .line 1
    check-cast p1, Lorg/eclipse/jgit/diff/RawText;

    check-cast p3, Lorg/eclipse/jgit/diff/RawText;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/diff/RawTextComparator$1;->equals(Lorg/eclipse/jgit/diff/RawText;ILorg/eclipse/jgit/diff/RawText;I)Z

    move-result p1

    return p1
.end method

.method protected hashRegion([BII)I
    .registers 6

    const/16 v0, 0x1505

    :goto_2
    if-lt p2, p3, :cond_5

    return v0

    :cond_5
    shl-int/lit8 v1, v0, 0x5

    add-int/2addr v1, v0

    .line 50
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/2addr v0, v1

    add-int/lit8 p2, p2, 0x1

    goto :goto_2
.end method

###### Class org.eclipse.jgit.diff.RawTextComparator.AnonymousClass2 (org.eclipse.jgit.diff.RawTextComparator$2)
.class Lorg/eclipse/jgit/diff/RawTextComparator$2;
.super Lorg/eclipse/jgit/diff/RawTextComparator;
.source "RawTextComparator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/RawTextComparator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 56
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/RawTextComparator;-><init>()V

    return-void
.end method


# virtual methods
.method public equals(Lorg/eclipse/jgit/diff/RawText;ILorg/eclipse/jgit/diff/RawText;I)Z
    .registers 12

    const/4 v0, 0x1

    add-int/2addr p2, v0

    add-int/2addr p4, v0

    .line 62
    iget-object v1, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v1

    .line 63
    iget-object v2, p3, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {v2, p4}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v2

    .line 64
    iget-object v3, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    add-int/2addr p2, v0

    invoke-virtual {v3, p2}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result p2

    .line 65
    iget-object v3, p3, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    add-int/2addr p4, v0

    invoke-virtual {v3, p4}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result p4

    .line 67
    iget-object v3, p1, Lorg/eclipse/jgit/diff/RawText;->content:[B

    invoke-static {v3, v1, p2}, Lorg/eclipse/jgit/util/RawCharUtil;->trimTrailingWhitespace([BII)I

    move-result p2

    .line 68
    iget-object v3, p3, Lorg/eclipse/jgit/diff/RawText;->content:[B

    invoke-static {v3, v2, p4}, Lorg/eclipse/jgit/util/RawCharUtil;->trimTrailingWhitespace([BII)I

    move-result p4

    :goto_29
    const/4 v3, 0x0

    if-ge v1, p2, :cond_63

    if-lt v2, p4, :cond_2f

    goto :goto_63

    .line 71
    :cond_2f
    iget-object v4, p1, Lorg/eclipse/jgit/diff/RawText;->content:[B

    aget-byte v4, v4, v1

    .line 72
    iget-object v5, p3, Lorg/eclipse/jgit/diff/RawText;->content:[B

    aget-byte v5, v5, v2

    :goto_37
    add-int/lit8 v6, p2, -0x1

    if-ge v1, v6, :cond_49

    .line 74
    invoke-static {v4}, Lorg/eclipse/jgit/util/RawCharUtil;->isWhitespace(B)Z

    move-result v6

    if-nez v6, :cond_42

    goto :goto_49

    :cond_42
    add-int/lit8 v1, v1, 0x1

    .line 76
    iget-object v4, p1, Lorg/eclipse/jgit/diff/RawText;->content:[B

    aget-byte v4, v4, v1

    goto :goto_37

    :cond_49
    :goto_49
    add-int/lit8 v6, p4, -0x1

    if-ge v2, v6, :cond_5b

    .line 79
    invoke-static {v5}, Lorg/eclipse/jgit/util/RawCharUtil;->isWhitespace(B)Z

    move-result v6

    if-nez v6, :cond_54

    goto :goto_5b

    :cond_54
    add-int/lit8 v2, v2, 0x1

    .line 81
    iget-object v5, p3, Lorg/eclipse/jgit/diff/RawText;->content:[B

    aget-byte v5, v5, v2

    goto :goto_49

    :cond_5b
    :goto_5b
    if-eq v4, v5, :cond_5e

    return v3

    :cond_5e
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    :cond_63
    :goto_63
    if-ne v1, p2, :cond_68

    if-ne v2, p4, :cond_68

    return v0

    :cond_68
    return v3
.end method

.method public bridge synthetic equals(Lorg/eclipse/jgit/diff/Sequence;ILorg/eclipse/jgit/diff/Sequence;I)Z
    .registers 5

    .line 1
    check-cast p1, Lorg/eclipse/jgit/diff/RawText;

    check-cast p3, Lorg/eclipse/jgit/diff/RawText;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/diff/RawTextComparator$2;->equals(Lorg/eclipse/jgit/diff/RawText;ILorg/eclipse/jgit/diff/RawText;I)Z

    move-result p1

    return p1
.end method

.method protected hashRegion([BII)I
    .registers 7

    const/16 v0, 0x1505

    :goto_2
    if-lt p2, p3, :cond_5

    return v0

    .line 98
    :cond_5
    aget-byte v1, p1, p2

    .line 99
    invoke-static {v1}, Lorg/eclipse/jgit/util/RawCharUtil;->isWhitespace(B)Z

    move-result v2

    if-nez v2, :cond_14

    shl-int/lit8 v2, v0, 0x5

    add-int/2addr v2, v0

    and-int/lit16 v0, v1, 0xff

    add-int/2addr v2, v0

    move v0, v2

    :cond_14
    add-int/lit8 p2, p2, 0x1

    goto :goto_2
.end method

###### Class org.eclipse.jgit.diff.RawTextComparator.AnonymousClass3 (org.eclipse.jgit.diff.RawTextComparator$3)
.class Lorg/eclipse/jgit/diff/RawTextComparator$3;
.super Lorg/eclipse/jgit/diff/RawTextComparator;
.source "RawTextComparator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/RawTextComparator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 109
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/RawTextComparator;-><init>()V

    return-void
.end method


# virtual methods
.method public equals(Lorg/eclipse/jgit/diff/RawText;ILorg/eclipse/jgit/diff/RawText;I)Z
    .registers 11

    const/4 v0, 0x1

    add-int/2addr p2, v0

    add-int/2addr p4, v0

    .line 115
    iget-object v1, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v1

    .line 116
    iget-object v2, p3, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {v2, p4}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v2

    .line 117
    iget-object v3, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    add-int/2addr p2, v0

    invoke-virtual {v3, p2}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result p2

    .line 118
    iget-object v3, p3, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    add-int/2addr p4, v0

    invoke-virtual {v3, p4}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result p4

    .line 120
    iget-object v3, p1, Lorg/eclipse/jgit/diff/RawText;->content:[B

    invoke-static {v3, v1, p2}, Lorg/eclipse/jgit/util/RawCharUtil;->trimLeadingWhitespace([BII)I

    move-result v1

    .line 121
    iget-object v3, p3, Lorg/eclipse/jgit/diff/RawText;->content:[B

    invoke-static {v3, v2, p4}, Lorg/eclipse/jgit/util/RawCharUtil;->trimLeadingWhitespace([BII)I

    move-result v2

    sub-int v3, p2, v1

    sub-int/2addr p4, v2

    const/4 v4, 0x0

    if-eq v3, p4, :cond_30

    return v4

    :cond_30
    :goto_30
    if-lt v1, p2, :cond_33

    return v0

    .line 127
    :cond_33
    iget-object p4, p1, Lorg/eclipse/jgit/diff/RawText;->content:[B

    add-int/lit8 v3, v1, 0x1

    aget-byte p4, p4, v1

    iget-object v1, p3, Lorg/eclipse/jgit/diff/RawText;->content:[B

    add-int/lit8 v5, v2, 0x1

    aget-byte v1, v1, v2

    if-eq p4, v1, :cond_42

    return v4

    :cond_42
    move v1, v3

    move v2, v5

    goto :goto_30
.end method

.method public bridge synthetic equals(Lorg/eclipse/jgit/diff/Sequence;ILorg/eclipse/jgit/diff/Sequence;I)Z
    .registers 5

    .line 1
    check-cast p1, Lorg/eclipse/jgit/diff/RawText;

    check-cast p3, Lorg/eclipse/jgit/diff/RawText;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/diff/RawTextComparator$3;->equals(Lorg/eclipse/jgit/diff/RawText;ILorg/eclipse/jgit/diff/RawText;I)Z

    move-result p1

    return p1
.end method

.method protected hashRegion([BII)I
    .registers 6

    .line 136
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/util/RawCharUtil;->trimLeadingWhitespace([BII)I

    move-result p2

    const/16 v0, 0x1505

    :goto_6
    if-lt p2, p3, :cond_9

    return v0

    :cond_9
    shl-int/lit8 v1, v0, 0x5

    add-int/2addr v1, v0

    .line 138
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/2addr v0, v1

    add-int/lit8 p2, p2, 0x1

    goto :goto_6
.end method

###### Class org.eclipse.jgit.diff.RawTextComparator.AnonymousClass4 (org.eclipse.jgit.diff.RawTextComparator$4)
.class Lorg/eclipse/jgit/diff/RawTextComparator$4;
.super Lorg/eclipse/jgit/diff/RawTextComparator;
.source "RawTextComparator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/RawTextComparator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 144
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/RawTextComparator;-><init>()V

    return-void
.end method


# virtual methods
.method public equals(Lorg/eclipse/jgit/diff/RawText;ILorg/eclipse/jgit/diff/RawText;I)Z
    .registers 11

    const/4 v0, 0x1

    add-int/2addr p2, v0

    add-int/2addr p4, v0

    .line 150
    iget-object v1, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v1

    .line 151
    iget-object v2, p3, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {v2, p4}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v2

    .line 152
    iget-object v3, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    add-int/2addr p2, v0

    invoke-virtual {v3, p2}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result p2

    .line 153
    iget-object v3, p3, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    add-int/2addr p4, v0

    invoke-virtual {v3, p4}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result p4

    .line 155
    iget-object v3, p1, Lorg/eclipse/jgit/diff/RawText;->content:[B

    invoke-static {v3, v1, p2}, Lorg/eclipse/jgit/util/RawCharUtil;->trimTrailingWhitespace([BII)I

    move-result p2

    .line 156
    iget-object v3, p3, Lorg/eclipse/jgit/diff/RawText;->content:[B

    invoke-static {v3, v2, p4}, Lorg/eclipse/jgit/util/RawCharUtil;->trimTrailingWhitespace([BII)I

    move-result p4

    sub-int v3, p2, v1

    sub-int/2addr p4, v2

    const/4 v4, 0x0

    if-eq v3, p4, :cond_30

    return v4

    :cond_30
    :goto_30
    if-lt v1, p2, :cond_33

    return v0

    .line 162
    :cond_33
    iget-object p4, p1, Lorg/eclipse/jgit/diff/RawText;->content:[B

    add-int/lit8 v3, v1, 0x1

    aget-byte p4, p4, v1

    iget-object v1, p3, Lorg/eclipse/jgit/diff/RawText;->content:[B

    add-int/lit8 v5, v2, 0x1

    aget-byte v1, v1, v2

    if-eq p4, v1, :cond_42

    return v4

    :cond_42
    move v1, v3

    move v2, v5

    goto :goto_30
.end method

.method public bridge synthetic equals(Lorg/eclipse/jgit/diff/Sequence;ILorg/eclipse/jgit/diff/Sequence;I)Z
    .registers 5

    .line 1
    check-cast p1, Lorg/eclipse/jgit/diff/RawText;

    check-cast p3, Lorg/eclipse/jgit/diff/RawText;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/diff/RawTextComparator$4;->equals(Lorg/eclipse/jgit/diff/RawText;ILorg/eclipse/jgit/diff/RawText;I)Z

    move-result p1

    return p1
.end method

.method protected hashRegion([BII)I
    .registers 6

    .line 171
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/util/RawCharUtil;->trimTrailingWhitespace([BII)I

    move-result p3

    const/16 v0, 0x1505

    :goto_6
    if-lt p2, p3, :cond_9

    return v0

    :cond_9
    shl-int/lit8 v1, v0, 0x5

    add-int/2addr v1, v0

    .line 173
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/2addr v0, v1

    add-int/lit8 p2, p2, 0x1

    goto :goto_6
.end method

###### Class org.eclipse.jgit.diff.RawTextComparator.AnonymousClass5 (org.eclipse.jgit.diff.RawTextComparator$5)
.class Lorg/eclipse/jgit/diff/RawTextComparator$5;
.super Lorg/eclipse/jgit/diff/RawTextComparator;
.source "RawTextComparator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/RawTextComparator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 179
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/RawTextComparator;-><init>()V

    return-void
.end method


# virtual methods
.method public equals(Lorg/eclipse/jgit/diff/RawText;ILorg/eclipse/jgit/diff/RawText;I)Z
    .registers 12

    const/4 v0, 0x1

    add-int/2addr p2, v0

    add-int/2addr p4, v0

    .line 185
    iget-object v1, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v1

    .line 186
    iget-object v2, p3, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    invoke-virtual {v2, p4}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result v2

    .line 187
    iget-object v3, p1, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    add-int/2addr p2, v0

    invoke-virtual {v3, p2}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result p2

    .line 188
    iget-object v3, p3, Lorg/eclipse/jgit/diff/RawText;->lines:Lorg/eclipse/jgit/util/IntList;

    add-int/2addr p4, v0

    invoke-virtual {v3, p4}, Lorg/eclipse/jgit/util/IntList;->get(I)I

    move-result p4

    .line 190
    iget-object v3, p1, Lorg/eclipse/jgit/diff/RawText;->content:[B

    invoke-static {v3, v1, p2}, Lorg/eclipse/jgit/util/RawCharUtil;->trimTrailingWhitespace([BII)I

    move-result p2

    .line 191
    iget-object v3, p3, Lorg/eclipse/jgit/diff/RawText;->content:[B

    invoke-static {v3, v2, p4}, Lorg/eclipse/jgit/util/RawCharUtil;->trimTrailingWhitespace([BII)I

    move-result p4

    :goto_29
    const/4 v3, 0x0

    if-ge v1, p2, :cond_5a

    if-lt v2, p4, :cond_2f

    goto :goto_5a

    .line 194
    :cond_2f
    iget-object v4, p1, Lorg/eclipse/jgit/diff/RawText;->content:[B

    add-int/lit8 v5, v1, 0x1

    aget-byte v1, v4, v1

    .line 195
    iget-object v4, p3, Lorg/eclipse/jgit/diff/RawText;->content:[B

    add-int/lit8 v6, v2, 0x1

    aget-byte v2, v4, v2

    .line 197
    invoke-static {v1}, Lorg/eclipse/jgit/util/RawCharUtil;->isWhitespace(B)Z

    move-result v4

    if-eqz v4, :cond_54

    invoke-static {v2}, Lorg/eclipse/jgit/util/RawCharUtil;->isWhitespace(B)Z

    move-result v4

    if-eqz v4, :cond_54

    .line 198
    iget-object v1, p1, Lorg/eclipse/jgit/diff/RawText;->content:[B

    invoke-static {v1, v5, p2}, Lorg/eclipse/jgit/util/RawCharUtil;->trimLeadingWhitespace([BII)I

    move-result v1

    .line 199
    iget-object v2, p3, Lorg/eclipse/jgit/diff/RawText;->content:[B

    invoke-static {v2, v6, p4}, Lorg/eclipse/jgit/util/RawCharUtil;->trimLeadingWhitespace([BII)I

    move-result v2

    goto :goto_29

    :cond_54
    if-eq v1, v2, :cond_57

    return v3

    :cond_57
    move v1, v5

    move v2, v6

    goto :goto_29

    :cond_5a
    :goto_5a
    if-ne v1, p2, :cond_5f

    if-ne v2, p4, :cond_5f

    return v0

    :cond_5f
    return v3
.end method

.method public bridge synthetic equals(Lorg/eclipse/jgit/diff/Sequence;ILorg/eclipse/jgit/diff/Sequence;I)Z
    .registers 5

    .line 1
    check-cast p1, Lorg/eclipse/jgit/diff/RawText;

    check-cast p3, Lorg/eclipse/jgit/diff/RawText;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/diff/RawTextComparator$5;->equals(Lorg/eclipse/jgit/diff/RawText;ILorg/eclipse/jgit/diff/RawText;I)Z

    move-result p1

    return p1
.end method

.method protected hashRegion([BII)I
    .registers 8

    .line 210
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/util/RawCharUtil;->trimTrailingWhitespace([BII)I

    move-result p3

    const/16 v0, 0x1505

    :goto_6
    if-lt p2, p3, :cond_9

    return v0

    :cond_9
    add-int/lit8 v1, p2, 0x1

    .line 212
    aget-byte p2, p1, p2

    .line 213
    invoke-static {p2}, Lorg/eclipse/jgit/util/RawCharUtil;->isWhitespace(B)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 214
    invoke-static {p1, v1, p3}, Lorg/eclipse/jgit/util/RawCharUtil;->trimLeadingWhitespace([BII)I

    move-result p2

    const/16 v1, 0x20

    move v3, v1

    move v1, p2

    move p2, v3

    :cond_1c
    shl-int/lit8 v2, v0, 0x5

    add-int/2addr v2, v0

    and-int/lit16 p2, p2, 0xff

    add-int v0, v2, p2

    move p2, v1

    goto :goto_6
.end method
