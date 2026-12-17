###### Class org.eclipse.jgit.diff.DiffAlgorithm (org.eclipse.jgit.diff.DiffAlgorithm)
.class public abstract Lorg/eclipse/jgit/diff/DiffAlgorithm;
.super Ljava/lang/Object;
.source "DiffAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$DiffAlgorithm$SupportedAlgorithm:[I

.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$Edit$Type:[I


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$DiffAlgorithm$SupportedAlgorithm()[I
    .registers 3

    .line 23
    sget-object v0, Lorg/eclipse/jgit/diff/DiffAlgorithm;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffAlgorithm$SupportedAlgorithm:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;->values()[Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;->HISTOGRAM:Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;->MYERS:Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    sput-object v0, Lorg/eclipse/jgit/diff/DiffAlgorithm;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffAlgorithm$SupportedAlgorithm:[I

    return-object v0
.end method

.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$Edit$Type()[I
    .registers 3

    .line 23
    sget-object v0, Lorg/eclipse/jgit/diff/DiffAlgorithm;->$SWITCH_TABLE$org$eclipse$jgit$diff$Edit$Type:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/diff/Edit$Type;->values()[Lorg/eclipse/jgit/diff/Edit$Type;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/diff/Edit$Type;->DELETE:Lorg/eclipse/jgit/diff/Edit$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/Edit$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/diff/Edit$Type;->EMPTY:Lorg/eclipse/jgit/diff/Edit$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/Edit$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/diff/Edit$Type;->INSERT:Lorg/eclipse/jgit/diff/Edit$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/Edit$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/diff/Edit$Type;->REPLACE:Lorg/eclipse/jgit/diff/Edit$Type;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/Edit$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    sput-object v0, Lorg/eclipse/jgit/diff/DiffAlgorithm;->$SWITCH_TABLE$org$eclipse$jgit$diff$Edit$Type:[I

    return-object v0
.end method

.method public constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static coverEdit(Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/Edit;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Lorg/eclipse/jgit/diff/Sequence;",
            ">(TS;TS;)",
            "Lorg/eclipse/jgit/diff/Edit;"
        }
    .end annotation

    .line 106
    new-instance v0, Lorg/eclipse/jgit/diff/Edit;

    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/Sequence;->size()I

    move-result p0

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/Sequence;->size()I

    move-result p1

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0, v1, p1}, Lorg/eclipse/jgit/diff/Edit;-><init>(IIII)V

    return-object v0
.end method

.method public static getAlgorithm(Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;)Lorg/eclipse/jgit/diff/DiffAlgorithm;
    .registers 2

    .line 48
    invoke-static {}, Lorg/eclipse/jgit/diff/DiffAlgorithm;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffAlgorithm$SupportedAlgorithm()[I

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1c

    const/4 v0, 0x2

    if-ne p0, v0, :cond_16

    .line 52
    new-instance p0, Lorg/eclipse/jgit/diff/HistogramDiff;

    invoke-direct {p0}, Lorg/eclipse/jgit/diff/HistogramDiff;-><init>()V

    return-object p0

    .line 54
    :cond_16
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    .line 50
    :cond_1c
    sget-object p0, Lorg/eclipse/jgit/diff/MyersDiff;->INSTANCE:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    return-object p0
.end method

.method private static normalize(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/EditList;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Lorg/eclipse/jgit/diff/Sequence;",
            ">(",
            "Lorg/eclipse/jgit/diff/SequenceComparator<",
            "-TS;>;",
            "Lorg/eclipse/jgit/diff/EditList;",
            "TS;TS;)",
            "Lorg/eclipse/jgit/diff/EditList;"
        }
    .end annotation

    .line 187
    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/EditList;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    :goto_7
    if-gez v0, :cond_a

    return-object p1

    .line 188
    :cond_a
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/diff/EditList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/diff/Edit;

    .line 189
    invoke-virtual {v3}, Lorg/eclipse/jgit/diff/Edit;->getType()Lorg/eclipse/jgit/diff/Edit$Type;

    move-result-object v4

    if-nez v2, :cond_1b

    .line 191
    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/Sequence;->size()I

    move-result v5

    goto :goto_1d

    :cond_1b
    iget v5, v2, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    :goto_1d
    if-nez v2, :cond_24

    .line 192
    invoke-virtual {p3}, Lorg/eclipse/jgit/diff/Sequence;->size()I

    move-result v2

    goto :goto_26

    :cond_24
    iget v2, v2, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    .line 194
    :goto_26
    sget-object v6, Lorg/eclipse/jgit/diff/Edit$Type;->INSERT:Lorg/eclipse/jgit/diff/Edit$Type;

    if-ne v4, v6, :cond_41

    .line 195
    :goto_2a
    iget v4, v3, Lorg/eclipse/jgit/diff/Edit;->endA:I

    if-ge v4, v5, :cond_5c

    iget v4, v3, Lorg/eclipse/jgit/diff/Edit;->endB:I

    if-ge v4, v2, :cond_5c

    .line 196
    iget v4, v3, Lorg/eclipse/jgit/diff/Edit;->beginB:I

    iget v6, v3, Lorg/eclipse/jgit/diff/Edit;->endB:I

    invoke-virtual {p0, p3, v4, p3, v6}, Lorg/eclipse/jgit/diff/SequenceComparator;->equals(Lorg/eclipse/jgit/diff/Sequence;ILorg/eclipse/jgit/diff/Sequence;I)Z

    move-result v4

    if-nez v4, :cond_3d

    goto :goto_5c

    .line 197
    :cond_3d
    invoke-virtual {v3, v1}, Lorg/eclipse/jgit/diff/Edit;->shift(I)V

    goto :goto_2a

    .line 199
    :cond_41
    sget-object v6, Lorg/eclipse/jgit/diff/Edit$Type;->DELETE:Lorg/eclipse/jgit/diff/Edit$Type;

    if-ne v4, v6, :cond_5c

    .line 200
    :goto_45
    iget v4, v3, Lorg/eclipse/jgit/diff/Edit;->endA:I

    if-ge v4, v5, :cond_5c

    iget v4, v3, Lorg/eclipse/jgit/diff/Edit;->endB:I

    if-ge v4, v2, :cond_5c

    .line 201
    iget v4, v3, Lorg/eclipse/jgit/diff/Edit;->beginA:I

    iget v6, v3, Lorg/eclipse/jgit/diff/Edit;->endA:I

    invoke-virtual {p0, p2, v4, p2, v6}, Lorg/eclipse/jgit/diff/SequenceComparator;->equals(Lorg/eclipse/jgit/diff/Sequence;ILorg/eclipse/jgit/diff/Sequence;I)Z

    move-result v4

    if-nez v4, :cond_58

    goto :goto_5c

    .line 202
    :cond_58
    invoke-virtual {v3, v1}, Lorg/eclipse/jgit/diff/Edit;->shift(I)V

    goto :goto_45

    :cond_5c
    :goto_5c
    add-int/lit8 v0, v0, -0x1

    move-object v2, v3

    goto :goto_7
.end method


# virtual methods
.method public diff(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/EditList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Lorg/eclipse/jgit/diff/Sequence;",
            ">(",
            "Lorg/eclipse/jgit/diff/SequenceComparator<",
            "-TS;>;TS;TS;)",
            "Lorg/eclipse/jgit/diff/EditList;"
        }
    .end annotation

    .line 79
    invoke-static {p2, p3}, Lorg/eclipse/jgit/diff/DiffAlgorithm;->coverEdit(Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/Edit;

    move-result-object v0

    invoke-virtual {p1, p2, p3, v0}, Lorg/eclipse/jgit/diff/SequenceComparator;->reduceCommonStartEnd(Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Edit;)Lorg/eclipse/jgit/diff/Edit;

    move-result-object v0

    .line 81
    invoke-static {}, Lorg/eclipse/jgit/diff/DiffAlgorithm;->$SWITCH_TABLE$org$eclipse$jgit$diff$Edit$Type()[I

    move-result-object v1

    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/Edit;->getType()Lorg/eclipse/jgit/diff/Edit$Type;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/diff/Edit$Type;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_5a

    const/4 v3, 0x2

    if-eq v1, v3, :cond_5a

    const/4 v3, 0x3

    if-eq v1, v3, :cond_2f

    const/4 p1, 0x4

    if-ne v1, p1, :cond_29

    .line 98
    new-instance p1, Lorg/eclipse/jgit/diff/EditList;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/diff/EditList;-><init>(I)V

    return-object p1

    .line 101
    :cond_29
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    .line 87
    :cond_2f
    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/Edit;->getLengthA()I

    move-result v1

    if-ne v1, v2, :cond_40

    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/Edit;->getLengthB()I

    move-result v1

    if-ne v1, v2, :cond_40

    .line 88
    invoke-static {v0}, Lorg/eclipse/jgit/diff/EditList;->singleton(Lorg/eclipse/jgit/diff/Edit;)Lorg/eclipse/jgit/diff/EditList;

    move-result-object p1

    return-object p1

    .line 90
    :cond_40
    new-instance v1, Lorg/eclipse/jgit/diff/SubsequenceComparator;

    invoke-direct {v1, p1}, Lorg/eclipse/jgit/diff/SubsequenceComparator;-><init>(Lorg/eclipse/jgit/diff/SequenceComparator;)V

    .line 91
    invoke-static {p2, v0}, Lorg/eclipse/jgit/diff/Subsequence;->a(Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Edit;)Lorg/eclipse/jgit/diff/Subsequence;

    move-result-object v2

    .line 92
    invoke-static {p3, v0}, Lorg/eclipse/jgit/diff/Subsequence;->b(Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Edit;)Lorg/eclipse/jgit/diff/Subsequence;

    move-result-object v0

    .line 93
    invoke-virtual {p0, v1, v2, v0}, Lorg/eclipse/jgit/diff/DiffAlgorithm;->diffNonCommon(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/EditList;

    move-result-object v1

    invoke-static {v1, v2, v0}, Lorg/eclipse/jgit/diff/Subsequence;->toBase(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/diff/Subsequence;Lorg/eclipse/jgit/diff/Subsequence;)Lorg/eclipse/jgit/diff/EditList;

    move-result-object v0

    .line 94
    invoke-static {p1, v0, p2, p3}, Lorg/eclipse/jgit/diff/DiffAlgorithm;->normalize(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/EditList;

    move-result-object p1

    return-object p1

    .line 84
    :cond_5a
    invoke-static {v0}, Lorg/eclipse/jgit/diff/EditList;->singleton(Lorg/eclipse/jgit/diff/Edit;)Lorg/eclipse/jgit/diff/EditList;

    move-result-object p1

    return-object p1
.end method

.method public abstract diffNonCommon(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/EditList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Lorg/eclipse/jgit/diff/Sequence;",
            ">(",
            "Lorg/eclipse/jgit/diff/SequenceComparator<",
            "-TS;>;TS;TS;)",
            "Lorg/eclipse/jgit/diff/EditList;"
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.diff.DiffAlgorithm.SupportedAlgorithm (org.eclipse.jgit.diff.DiffAlgorithm$SupportedAlgorithm)
.class public final enum Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;
.super Ljava/lang/Enum;
.source "DiffAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/DiffAlgorithm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SupportedAlgorithm"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

.field public static final enum HISTOGRAM:Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

.field public static final enum MYERS:Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 28
    new-instance v0, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

    const-string v1, "MYERS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;-><init>(Ljava/lang/String;I)V

    .line 31
    sput-object v0, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;->MYERS:Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

    .line 33
    new-instance v1, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

    const-string v3, "HISTOGRAM"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;-><init>(Ljava/lang/String;I)V

    .line 36
    sput-object v1, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;->HISTOGRAM:Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 27
    sput-object v3, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;->ENUM$VALUES:[Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;->ENUM$VALUES:[Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
