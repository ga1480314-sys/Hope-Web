###### Class org.eclipse.jgit.diff.DiffFormatter (org.eclipse.jgit.diff.DiffFormatter)
.class public Lorg/eclipse/jgit/diff/DiffFormatter;
.super Ljava/lang/Object;
.source "DiffFormatter.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType:[I = null

.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$Side:[I = null

.field private static final DEFAULT_BINARY_FILE_THRESHOLD:I = 0x3200000

.field private static final EMPTY:[B

.field private static final noNewLine:[B


# instance fields
.field private abbreviationLength:I

.field private binaryFileThreshold:I

.field private closeReader:Z

.field private comparator:Lorg/eclipse/jgit/diff/RawTextComparator;

.field private context:I

.field private diffAlgorithm:Lorg/eclipse/jgit/diff/DiffAlgorithm;

.field private diffCfg:Lorg/eclipse/jgit/diff/DiffConfig;

.field private newPrefix:Ljava/lang/String;

.field private oldPrefix:Ljava/lang/String;

.field private final out:Ljava/io/OutputStream;

.field private pathFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

.field private progressMonitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private quotePaths:Ljava/lang/Boolean;

.field private reader:Lorg/eclipse/jgit/lib/ObjectReader;

.field private renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

.field private repository:Lorg/eclipse/jgit/lib/Repository;

.field private source:Lorg/eclipse/jgit/diff/ContentSource$Pair;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType()[I
    .registers 3

    .line 75
    sget-object v0, Lorg/eclipse/jgit/diff/DiffFormatter;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->values()[Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ADD:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->COPY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->MODIFY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    :try_start_30
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_39} :catch_39

    :catch_39
    sput-object v0, Lorg/eclipse/jgit/diff/DiffFormatter;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType:[I

    return-object v0
.end method

.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$Side()[I
    .registers 3

    .line 75
    sget-object v0, Lorg/eclipse/jgit/diff/DiffFormatter;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$Side:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/diff/DiffEntry$Side;->values()[Lorg/eclipse/jgit/diff/DiffEntry$Side;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$Side;->NEW:Lorg/eclipse/jgit/diff/DiffEntry$Side;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$Side;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$Side;->OLD:Lorg/eclipse/jgit/diff/DiffEntry$Side;

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$Side;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    sput-object v0, Lorg/eclipse/jgit/diff/DiffFormatter;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$Side:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    const-string v0, "\\ No newline at end of file\n"

    .line 78
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/diff/DiffFormatter;->noNewLine:[B

    const/4 v0, 0x0

    new-array v0, v0, [B

    .line 81
    sput-object v0, Lorg/eclipse/jgit/diff/DiffFormatter;->EMPTY:[B

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;)V
    .registers 3

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 91
    iput v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->context:I

    const/4 v0, 0x7

    .line 93
    iput v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->abbreviationLength:I

    .line 97
    sget-object v0, Lorg/eclipse/jgit/diff/RawTextComparator;->DEFAULT:Lorg/eclipse/jgit/diff/RawTextComparator;

    iput-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->comparator:Lorg/eclipse/jgit/diff/RawTextComparator;

    const/high16 v0, 0x3200000

    .line 99
    iput v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->binaryFileThreshold:I

    const-string v0, "a/"

    .line 101
    iput-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->oldPrefix:Ljava/lang/String;

    const-string v0, "b/"

    .line 103
    iput-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->newPrefix:Ljava/lang/String;

    .line 105
    sget-object v0, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ALL:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    iput-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->pathFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 126
    iput-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    return-void
.end method

.method private assertHaveReader()V
    .registers 3

    .line 1041
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    if-eqz v0, :cond_5

    return-void

    .line 1042
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->readerIsRequired:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private combineA(Ljava/util/List;I)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/Edit;",
            ">;I)Z"
        }
    .end annotation

    .line 1234
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/diff/Edit;

    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr p2, v1

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/diff/Edit;

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result p1

    sub-int/2addr v0, p1

    iget p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->context:I

    mul-int/lit8 p1, p1, 0x2

    if-gt v0, p1, :cond_1e

    return v1

    :cond_1e
    const/4 p1, 0x0

    return p1
.end method

.method private combineB(Ljava/util/List;I)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/Edit;",
            ">;I)Z"
        }
    .end annotation

    .line 1238
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/diff/Edit;

    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/Edit;->getBeginB()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr p2, v1

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/diff/Edit;

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/Edit;->getEndB()I

    move-result p1

    sub-int/2addr v0, p1

    iget p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->context:I

    mul-int/lit8 p1, p1, 0x2

    if-gt v0, p1, :cond_1e

    return v1

    :cond_1e
    const/4 p1, 0x0

    return p1
.end method

.method private createFormatResult(Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;
        }
    .end annotation

    .line 977
    new-instance v0, Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;-><init>(Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;)V

    .line 978
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 982
    invoke-direct {p0, v1, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->formatHeader(Ljava/io/ByteArrayOutputStream;Lorg/eclipse/jgit/diff/DiffEntry;)V

    .line 984
    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v2

    if-eqz v2, :cond_b1

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v2

    if-nez v2, :cond_1c

    goto/16 :goto_b1

    .line 992
    :cond_1c
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/DiffFormatter;->assertHaveReader()V

    .line 996
    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v2

    sget-object v3, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    if-eq v2, v3, :cond_5c

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v2

    sget-object v3, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v2, v3, :cond_30

    goto :goto_5c

    .line 1001
    :cond_30
    :try_start_30
    sget-object v2, Lorg/eclipse/jgit/diff/DiffEntry$Side;->OLD:Lorg/eclipse/jgit/diff/DiffEntry$Side;

    invoke-direct {p0, v2, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->open(Lorg/eclipse/jgit/diff/DiffEntry$Side;Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/diff/RawText;

    move-result-object v2

    .line 1002
    sget-object v3, Lorg/eclipse/jgit/diff/DiffEntry$Side;->NEW:Lorg/eclipse/jgit/diff/DiffEntry$Side;

    invoke-direct {p0, v3, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->open(Lorg/eclipse/jgit/diff/DiffEntry$Side;Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/diff/RawText;

    move-result-object v3
    :try_end_3c
    .catch Lorg/eclipse/jgit/errors/BinaryBlobException; {:try_start_30 .. :try_end_3c} :catch_3d

    goto :goto_76

    .line 1005
    :catch_3d
    invoke-direct {p0, v1, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->formatOldNewPaths(Ljava/io/ByteArrayOutputStream;Lorg/eclipse/jgit/diff/DiffEntry;)V

    const-string p1, "Binary files differ\n"

    .line 1006
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 1007
    new-instance p1, Lorg/eclipse/jgit/diff/EditList;

    invoke-direct {p1}, Lorg/eclipse/jgit/diff/EditList;-><init>()V

    .line 1008
    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->BINARY:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    .line 1009
    new-instance v3, Lorg/eclipse/jgit/patch/FileHeader;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-direct {v3, v1, p1, v2}, Lorg/eclipse/jgit/patch/FileHeader;-><init>([BLorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/patch/FileHeader$PatchType;)V

    iput-object v3, v0, Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;->header:Lorg/eclipse/jgit/patch/FileHeader;

    return-object v0

    .line 997
    :cond_5c
    :goto_5c
    new-instance v2, Lorg/eclipse/jgit/diff/RawText;

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v3

    invoke-static {v3}, Lorg/eclipse/jgit/diff/DiffFormatter;->writeGitLinkText(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)[B

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/diff/RawText;-><init>([B)V

    .line 998
    new-instance v3, Lorg/eclipse/jgit/diff/RawText;

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v4

    invoke-static {v4}, Lorg/eclipse/jgit/diff/DiffFormatter;->writeGitLinkText(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)[B

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/diff/RawText;-><init>([B)V

    .line 1014
    :goto_76
    iput-object v2, v0, Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;->a:Lorg/eclipse/jgit/diff/RawText;

    .line 1015
    iput-object v3, v0, Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;->b:Lorg/eclipse/jgit/diff/RawText;

    .line 1016
    iget-object v2, v0, Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;->a:Lorg/eclipse/jgit/diff/RawText;

    iget-object v3, v0, Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;->b:Lorg/eclipse/jgit/diff/RawText;

    invoke-direct {p0, v2, v3}, Lorg/eclipse/jgit/diff/DiffFormatter;->diff(Lorg/eclipse/jgit/diff/RawText;Lorg/eclipse/jgit/diff/RawText;)Lorg/eclipse/jgit/diff/EditList;

    move-result-object v2

    .line 1017
    sget-object v3, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->UNIFIED:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    .line 1019
    invoke-static {}, Lorg/eclipse/jgit/diff/DiffFormatter;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType()[I

    move-result-object v4

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/DiffEntry;->getChangeType()Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v5

    aget v4, v4, v5

    const/4 v5, 0x4

    if-eq v4, v5, :cond_9c

    const/4 v5, 0x5

    if-eq v4, v5, :cond_9c

    .line 1027
    invoke-direct {p0, v1, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->formatOldNewPaths(Ljava/io/ByteArrayOutputStream;Lorg/eclipse/jgit/diff/DiffEntry;)V

    goto :goto_a5

    .line 1022
    :cond_9c
    invoke-virtual {v2}, Lorg/eclipse/jgit/diff/EditList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a5

    .line 1023
    invoke-direct {p0, v1, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->formatOldNewPaths(Ljava/io/ByteArrayOutputStream;Lorg/eclipse/jgit/diff/DiffEntry;)V

    .line 1032
    :cond_a5
    :goto_a5
    new-instance p1, Lorg/eclipse/jgit/patch/FileHeader;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-direct {p1, v1, v2, v3}, Lorg/eclipse/jgit/patch/FileHeader;-><init>([BLorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/patch/FileHeader$PatchType;)V

    iput-object p1, v0, Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;->header:Lorg/eclipse/jgit/patch/FileHeader;

    return-object v0

    .line 986
    :cond_b1
    :goto_b1
    new-instance p1, Lorg/eclipse/jgit/diff/EditList;

    invoke-direct {p1}, Lorg/eclipse/jgit/diff/EditList;-><init>()V

    .line 987
    sget-object v2, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->UNIFIED:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    .line 988
    new-instance v3, Lorg/eclipse/jgit/patch/FileHeader;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-direct {v3, v1, p1, v2}, Lorg/eclipse/jgit/patch/FileHeader;-><init>([BLorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/patch/FileHeader$PatchType;)V

    iput-object v3, v0, Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;->header:Lorg/eclipse/jgit/patch/FileHeader;

    return-object v0
.end method

.method private detectRenames(Ljava/util/List;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 577
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/RenameDetector;->reset()V

    .line 578
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/diff/RenameDetector;->addAll(Ljava/util/Collection;)V

    .line 580
    :try_start_a
    iget-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    iget-object v1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->progressMonitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/diff/RenameDetector;->compute(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/ProgressMonitor;)Ljava/util/List;

    move-result-object p1
    :try_end_14
    .catch Lorg/eclipse/jgit/errors/CancelledException; {:try_start_a .. :try_end_14} :catch_15

    return-object p1

    .line 585
    :catch_15
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private diff(Lorg/eclipse/jgit/diff/RawText;Lorg/eclipse/jgit/diff/RawText;)Lorg/eclipse/jgit/diff/EditList;
    .registers 5

    .line 1037
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->diffAlgorithm:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    iget-object v1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->comparator:Lorg/eclipse/jgit/diff/RawTextComparator;

    invoke-virtual {v0, v1, p1, p2}, Lorg/eclipse/jgit/diff/DiffAlgorithm;->diff(Lorg/eclipse/jgit/diff/SequenceComparator;Lorg/eclipse/jgit/diff/Sequence;Lorg/eclipse/jgit/diff/Sequence;)Lorg/eclipse/jgit/diff/EditList;

    move-result-object p1

    return-object p1
.end method

.method private static end(Lorg/eclipse/jgit/diff/Edit;II)Z
    .registers 4

    .line 1242
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result v0

    if-gt v0, p1, :cond_e

    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/Edit;->getEndB()I

    move-result p0

    if-gt p0, p2, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private findCombinedEnd(Ljava/util/List;I)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/Edit;",
            ">;I)I"
        }
    .end annotation

    :cond_0
    add-int/lit8 p2, p2, 0x1

    .line 1227
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_14

    .line 1228
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->combineA(Ljava/util/List;I)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->combineB(Ljava/util/List;I)Z

    move-result v0

    if-nez v0, :cond_0

    :cond_14
    add-int/lit8 p2, p2, -0x1

    return p2
.end method

.method private format(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)Ljava/lang/String;
    .registers 5

    .line 717
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->isComplete()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    if-eqz v0, :cond_14

    .line 719
    :try_start_a
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    iget v2, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->abbreviationLength:I

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/lib/ObjectReader;->abbreviate(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p1
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_14} :catch_14

    .line 724
    :catch_14
    :cond_14
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private formatHeader(Ljava/io/ByteArrayOutputStream;Lorg/eclipse/jgit/diff/DiffEntry;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1105
    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getChangeType()Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object v0

    .line 1106
    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldPath()Ljava/lang/String;

    move-result-object v1

    .line 1107
    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewPath()Ljava/lang/String;

    move-result-object v2

    .line 1108
    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v3

    .line 1109
    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v4

    .line 1111
    invoke-virtual {p0, p1, v0, v1, v2}, Lorg/eclipse/jgit/diff/DiffFormatter;->formatGitDiffFirstHeaderLine(Ljava/io/ByteArrayOutputStream;Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;Ljava/lang/String;Ljava/lang/String;)V

    .line 1113
    sget-object v5, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->MODIFY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    const/16 v6, 0xa

    if-eq v0, v5, :cond_25

    sget-object v5, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->COPY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-eq v0, v5, :cond_25

    sget-object v5, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-ne v0, v5, :cond_49

    .line 1114
    :cond_25
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_49

    const-string v5, "old mode "

    .line 1115
    invoke-static {v5}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 1116
    invoke-virtual {v3, p1}, Lorg/eclipse/jgit/lib/FileMode;->copyTo(Ljava/io/OutputStream;)V

    .line 1117
    invoke-virtual {p1, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const-string v5, "new mode "

    .line 1119
    invoke-static {v5}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 1120
    invoke-virtual {v4, p1}, Lorg/eclipse/jgit/lib/FileMode;->copyTo(Ljava/io/OutputStream;)V

    .line 1121
    invoke-virtual {p1, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1124
    :cond_49
    invoke-static {}, Lorg/eclipse/jgit/diff/DiffFormatter;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType()[I

    move-result-object v5

    invoke-virtual {v0}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v0

    aget v0, v5, v0

    const/4 v5, 0x1

    if-eq v0, v5, :cond_157

    const/4 v4, 0x2

    const-string v5, "%"

    if-eq v0, v4, :cond_12d

    const/4 v4, 0x3

    if-eq v0, v4, :cond_11d

    const/4 v3, 0x4

    const-string v4, "similarity index "

    if-eq v0, v3, :cond_c3

    const/4 v3, 0x5

    if-eq v0, v3, :cond_68

    goto/16 :goto_166

    .line 1149
    :cond_68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getScore()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 1150
    invoke-virtual {p1, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1152
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "copy from "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/diff/DiffFormatter;->quotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 1153
    invoke-virtual {p1, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1155
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "copy to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v2}, Lorg/eclipse/jgit/diff/DiffFormatter;->quotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 1156
    invoke-virtual {p1, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto/16 :goto_166

    .line 1138
    :cond_c3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getScore()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 1139
    invoke-virtual {p1, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1141
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "rename from "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/diff/DiffFormatter;->quotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 1142
    invoke-virtual {p1, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1144
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "rename to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v2}, Lorg/eclipse/jgit/diff/DiffFormatter;->quotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 1145
    invoke-virtual {p1, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_166

    :cond_11d
    const-string v0, "deleted file mode "

    .line 1132
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 1133
    invoke-virtual {v3, p1}, Lorg/eclipse/jgit/lib/FileMode;->copyTo(Ljava/io/OutputStream;)V

    .line 1134
    invoke-virtual {p1, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_166

    .line 1160
    :cond_12d
    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getScore()I

    move-result v0

    if-lez v0, :cond_166

    .line 1161
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "dissimilarity index "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1162
    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getScore()I

    move-result v1

    rsub-int/lit8 v1, v1, 0x64

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1161
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 1163
    invoke-virtual {p1, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_166

    :cond_157
    const-string v0, "new file mode "

    .line 1126
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 1127
    invoke-virtual {v4, p1}, Lorg/eclipse/jgit/lib/FileMode;->copyTo(Ljava/io/OutputStream;)V

    .line 1128
    invoke-virtual {p1, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1168
    :cond_166
    :goto_166
    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v0

    if-eqz v0, :cond_17d

    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v0

    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17d

    .line 1169
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->formatIndexLine(Ljava/io/OutputStream;Lorg/eclipse/jgit/diff/DiffEntry;)V

    :cond_17d
    return-void
.end method

.method private formatOldNewPaths(Ljava/io/ByteArrayOutputStream;Lorg/eclipse/jgit/diff/DiffEntry;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1198
    iget-object v0, p2, Lorg/eclipse/jgit/diff/DiffEntry;->oldId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    iget-object v1, p2, Lorg/eclipse/jgit/diff/DiffEntry;->newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    .line 1204
    :cond_b
    invoke-static {}, Lorg/eclipse/jgit/diff/DiffFormatter;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$ChangeType()[I

    move-result-object v0

    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getChangeType()Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const-string v2, "/dev/null"

    if-eq v0, v1, :cond_77

    const/4 v1, 0x3

    if-eq v0, v1, :cond_58

    .line 1216
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->oldPrefix:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/diff/DiffFormatter;->quotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1217
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->newPrefix:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->quotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_92

    .line 1211
    :cond_58
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->oldPrefix:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->quotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    move-object v3, v2

    move-object v2, p2

    move-object p2, v3

    goto :goto_92

    .line 1207
    :cond_77
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->newPrefix:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->quotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1221
    :goto_92
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "--- "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 1222
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "+++ "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    return-void
.end method

.method private static getDiffTreeFilterFor(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 5

    .line 555
    instance-of v0, p0, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_10

    instance-of v0, p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    if-eqz v0, :cond_10

    .line 556
    new-instance p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;

    invoke-direct {p0, v2, v1}, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;-><init>(II)V

    return-object p0

    .line 558
    :cond_10
    instance-of p0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    if-eqz p0, :cond_1e

    instance-of v0, p1, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    if-eqz v0, :cond_1e

    .line 559
    new-instance p0, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;

    invoke-direct {p0, v1, v2}, Lorg/eclipse/jgit/treewalk/filter/IndexDiffFilter;-><init>(II)V

    return-object p0

    .line 561
    :cond_1e
    sget-object v0, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ANY_DIFF:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    if-eqz p0, :cond_2b

    .line 563
    new-instance p0, Lorg/eclipse/jgit/treewalk/filter/NotIgnoredFilter;

    invoke-direct {p0, v2}, Lorg/eclipse/jgit/treewalk/filter/NotIgnoredFilter;-><init>(I)V

    invoke-static {p0, v0}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;->create(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    .line 564
    :cond_2b
    instance-of p0, p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    if-eqz p0, :cond_38

    .line 565
    new-instance p0, Lorg/eclipse/jgit/treewalk/filter/NotIgnoredFilter;

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/treewalk/filter/NotIgnoredFilter;-><init>(I)V

    invoke-static {p0, v0}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;->create(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v0

    :cond_38
    return-object v0
.end method

.method private isAdd(Ljava/util/List;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;)Z"
        }
    .end annotation

    .line 590
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->pathFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    check-cast v0, Lorg/eclipse/jgit/revwalk/FollowFilter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/FollowFilter;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 591
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_14

    const/4 p1, 0x0

    return p1

    :cond_14
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 592
    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry;->getChangeType()Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object v2

    sget-object v3, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ADD:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-ne v2, v3, :cond_c

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 p1, 0x1

    return p1
.end method

.method private static isEndOfLineMissing(Lorg/eclipse/jgit/diff/RawText;I)Z
    .registers 4

    const/4 v0, 0x1

    add-int/2addr p1, v0

    .line 834
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result v1

    if-ne p1, v1, :cond_f

    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/RawText;->isMissingNewlineAtEnd()Z

    move-result p0

    if-eqz p0, :cond_f

    return v0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method private static isRename(Lorg/eclipse/jgit/diff/DiffEntry;)Z
    .registers 3

    .line 610
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffEntry;->getChangeType()Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->RENAME:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-eq v0, v1, :cond_12

    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffEntry;->getChangeType()Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    move-result-object p0

    sget-object v0, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->COPY:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-eq p0, v0, :cond_12

    const/4 p0, 0x0

    return p0

    :cond_12
    const/4 p0, 0x1

    return p0
.end method

.method private makeIteratorFromTreeOrNull(Lorg/eclipse/jgit/revwalk/RevTree;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_d

    .line 478
    new-instance v0, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;

    invoke-direct {v0}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;-><init>()V

    .line 479
    iget-object v1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0, v1, p1}, Lorg/eclipse/jgit/treewalk/CanonicalTreeParser;->reset(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-object v0

    .line 482
    :cond_d
    new-instance p1, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;

    invoke-direct {p1}, Lorg/eclipse/jgit/treewalk/EmptyTreeIterator;-><init>()V

    return-object p1
.end method

.method private open(Lorg/eclipse/jgit/diff/DiffEntry$Side;Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/diff/RawText;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/BinaryBlobException;
        }
    .end annotation

    .line 1048
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/diff/DiffEntry;->getMode(Lorg/eclipse/jgit/diff/DiffEntry$Side;)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v0, v1, :cond_b

    .line 1049
    sget-object p1, Lorg/eclipse/jgit/diff/RawText;->EMPTY_TEXT:Lorg/eclipse/jgit/diff/RawText;

    return-object p1

    .line 1051
    :cond_b
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/diff/DiffEntry;->getMode(Lorg/eclipse/jgit/diff/DiffEntry$Side;)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/FileMode;->getObjectType()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_19

    .line 1052
    sget-object p1, Lorg/eclipse/jgit/diff/RawText;->EMPTY_TEXT:Lorg/eclipse/jgit/diff/RawText;

    return-object p1

    .line 1054
    :cond_19
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/diff/DiffEntry;->getId(Lorg/eclipse/jgit/diff/DiffEntry$Side;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v0

    .line 1055
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->isComplete()Z

    move-result v2

    if-nez v2, :cond_66

    .line 1056
    iget-object v2, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/lib/ObjectReader;->resolve(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)Ljava/util/Collection;

    move-result-object v2

    .line 1057
    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_54

    .line 1058
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/AnyObjectId;

    invoke-static {v0}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v0

    .line 1059
    invoke-static {}, Lorg/eclipse/jgit/diff/DiffFormatter;->$SWITCH_TABLE$org$eclipse$jgit$diff$DiffEntry$Side()[I

    move-result-object v1

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/DiffEntry$Side;->ordinal()I

    move-result v2

    aget v1, v1, v2

    if-eq v1, v4, :cond_51

    const/4 v2, 0x2

    if-eq v1, v2, :cond_4e

    goto :goto_66

    .line 1064
    :cond_4e
    iput-object v0, p2, Lorg/eclipse/jgit/diff/DiffEntry;->newId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    goto :goto_66

    .line 1061
    :cond_51
    iput-object v0, p2, Lorg/eclipse/jgit/diff/DiffEntry;->oldId:Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    goto :goto_66

    .line 1067
    :cond_54
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_60

    .line 1068
    new-instance p1, Lorg/eclipse/jgit/errors/MissingObjectException;

    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/errors/MissingObjectException;-><init>(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;I)V

    throw p1

    .line 1070
    :cond_60
    new-instance p1, Lorg/eclipse/jgit/errors/AmbiguousObjectException;

    invoke-direct {p1, v0, v2}, Lorg/eclipse/jgit/errors/AmbiguousObjectException;-><init>(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Ljava/util/Collection;)V

    throw p1

    .line 1073
    :cond_66
    :goto_66
    invoke-static {}, Lorg/eclipse/jgit/util/LfsFactory;->getInstance()Lorg/eclipse/jgit/util/LfsFactory;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->repository:Lorg/eclipse/jgit/lib/Repository;

    .line 1074
    iget-object v2, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->source:Lorg/eclipse/jgit/diff/ContentSource$Pair;

    invoke-virtual {v2, p1, p2}, Lorg/eclipse/jgit/diff/ContentSource$Pair;->open(Lorg/eclipse/jgit/diff/DiffEntry$Side;Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getDiffAttribute()Lorg/eclipse/jgit/attributes/Attribute;

    move-result-object p2

    .line 1073
    invoke-virtual {v0, v1, p1, p2}, Lorg/eclipse/jgit/util/LfsFactory;->applySmudgeFilter(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectLoader;Lorg/eclipse/jgit/attributes/Attribute;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    .line 1075
    iget p2, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->binaryFileThreshold:I

    invoke-static {p1, p2}, Lorg/eclipse/jgit/diff/RawText;->load(Lorg/eclipse/jgit/lib/ObjectLoader;I)Lorg/eclipse/jgit/diff/RawText;

    move-result-object p1

    return-object p1
.end method

.method private quotePath(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 728
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->quotePaths:Ljava/lang/Boolean;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_12

    .line 731
    :cond_b
    sget-object v0, Lorg/eclipse/jgit/util/QuotedString;->GIT_PATH_MINIMAL:Lorg/eclipse/jgit/util/QuotedString;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/QuotedString;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 729
    :cond_12
    :goto_12
    sget-object v0, Lorg/eclipse/jgit/util/QuotedString;->GIT_PATH:Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/QuotedString$GitPathStyle;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private setReader(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/Config;Z)V
    .registers 6

    .line 167
    invoke-virtual {p0}, Lorg/eclipse/jgit/diff/DiffFormatter;->close()V

    .line 168
    iput-boolean p3, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->closeReader:Z

    .line 169
    iput-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 170
    sget-object p3, Lorg/eclipse/jgit/diff/DiffConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-virtual {p2, p3}, Lorg/eclipse/jgit/lib/Config;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/eclipse/jgit/diff/DiffConfig;

    iput-object p3, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->diffCfg:Lorg/eclipse/jgit/diff/DiffConfig;

    .line 171
    iget-object p3, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->quotePaths:Ljava/lang/Boolean;

    if-nez p3, :cond_24

    const-string p3, "quotePath"

    const/4 v0, 0x1

    const-string v1, "core"

    .line 173
    invoke-virtual {p2, v1, p3, v0}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p3

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    .line 172
    iput-object p3, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->quotePaths:Ljava/lang/Boolean;

    .line 177
    :cond_24
    invoke-static {p1}, Lorg/eclipse/jgit/diff/ContentSource;->create(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/diff/ContentSource;

    move-result-object p1

    .line 178
    new-instance p3, Lorg/eclipse/jgit/diff/ContentSource$Pair;

    invoke-direct {p3, p1, p1}, Lorg/eclipse/jgit/diff/ContentSource$Pair;-><init>(Lorg/eclipse/jgit/diff/ContentSource;Lorg/eclipse/jgit/diff/ContentSource;)V

    iput-object p3, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->source:Lorg/eclipse/jgit/diff/ContentSource$Pair;

    .line 180
    iget-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->diffCfg:Lorg/eclipse/jgit/diff/DiffConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/DiffConfig;->isNoPrefix()Z

    move-result p1

    if-eqz p1, :cond_3f

    const-string p1, ""

    .line 181
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->setOldPrefix(Ljava/lang/String;)V

    .line 182
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->setNewPrefix(Ljava/lang/String;)V

    .line 184
    :cond_3f
    iget-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->diffCfg:Lorg/eclipse/jgit/diff/DiffConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/diff/DiffConfig;->isRenameDetectionEnabled()Z

    move-result p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->setDetectRenames(Z)V

    const-string p1, "algorithm"

    .line 189
    sget-object p3, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;->HISTOGRAM:Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

    const-string v0, "diff"

    const/4 v1, 0x0

    .line 186
    invoke-virtual {p2, v0, v1, p1, p3}, Lorg/eclipse/jgit/lib/Config;->getEnum(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;

    invoke-static {p1}, Lorg/eclipse/jgit/diff/DiffAlgorithm;->getAlgorithm(Lorg/eclipse/jgit/diff/DiffAlgorithm$SupportedAlgorithm;)Lorg/eclipse/jgit/diff/DiffAlgorithm;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->diffAlgorithm:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    return-void
.end method

.method private source(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/diff/ContentSource;
    .registers 3

    .line 570
    instance-of v0, p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    if-eqz v0, :cond_b

    .line 571
    check-cast p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-static {p1}, Lorg/eclipse/jgit/diff/ContentSource;->create(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)Lorg/eclipse/jgit/diff/ContentSource;

    move-result-object p1

    return-object p1

    .line 572
    :cond_b
    iget-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-static {p1}, Lorg/eclipse/jgit/diff/ContentSource;->create(Lorg/eclipse/jgit/lib/ObjectReader;)Lorg/eclipse/jgit/diff/ContentSource;

    move-result-object p1

    return-object p1
.end method

.method private updateFollowFilter(Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .line 599
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->pathFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    check-cast v0, Lorg/eclipse/jgit/revwalk/FollowFilter;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/FollowFilter;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 600
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_17

    .line 606
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 600
    :cond_17
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 601
    invoke-static {v1}, Lorg/eclipse/jgit/diff/DiffFormatter;->isRename(Lorg/eclipse/jgit/diff/DiffEntry;)Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 602
    invoke-virtual {v1}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldPath()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->diffCfg:Lorg/eclipse/jgit/diff/DiffConfig;

    invoke-static {p1, v0}, Lorg/eclipse/jgit/revwalk/FollowFilter;->create(Ljava/lang/String;Lorg/eclipse/jgit/diff/DiffConfig;)Lorg/eclipse/jgit/revwalk/FollowFilter;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->pathFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 603
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private static writeGitLinkText(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)[B
    .registers 3

    .line 709
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 710
    sget-object p0, Lorg/eclipse/jgit/diff/DiffFormatter;->EMPTY:[B

    return-object p0

    .line 712
    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Subproject commit "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n"

    .line 713
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 712
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private writeRange(CII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 892
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 893
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    const/16 p1, 0x2c

    const/4 v0, 0x1

    if-eqz p3, :cond_38

    if-eq p3, v0, :cond_2d

    .line 913
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    int-to-long v1, p2

    invoke-static {v1, v2}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(J)[B

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/OutputStream;->write([B)V

    .line 914
    iget-object p2, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write(I)V

    .line 915
    iget-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    int-to-long p2, p3

    invoke-static {p2, p3}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(J)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    goto :goto_4f

    .line 909
    :cond_2d
    iget-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    int-to-long p2, p2

    invoke-static {p2, p3}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(J)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    goto :goto_4f

    .line 901
    :cond_38
    iget-object p3, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    sub-int/2addr p2, v0

    int-to-long v0, p2

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(J)[B

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/io/OutputStream;->write([B)V

    .line 902
    iget-object p2, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write(I)V

    .line 903
    iget-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    const/16 p2, 0x30

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write(I)V

    :goto_4f
    return-void
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 413
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    if-eqz v0, :cond_b

    iget-boolean v1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->closeReader:Z

    if-eqz v1, :cond_b

    .line 414
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    :cond_b
    return-void
.end method

.method public flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 401
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public format(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 690
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/diff/DiffEntry;

    .line 691
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/diff/DiffFormatter;->format(Lorg/eclipse/jgit/diff/DiffEntry;)V

    goto :goto_4
.end method

.method public format(Lorg/eclipse/jgit/diff/DiffEntry;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 704
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->createFormatResult(Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;

    move-result-object p1

    .line 705
    iget-object v0, p1, Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;->header:Lorg/eclipse/jgit/patch/FileHeader;

    iget-object v1, p1, Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;->a:Lorg/eclipse/jgit/diff/RawText;

    iget-object p1, p1, Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;->b:Lorg/eclipse/jgit/diff/RawText;

    invoke-virtual {p0, v0, v1, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->format(Lorg/eclipse/jgit/patch/FileHeader;Lorg/eclipse/jgit/diff/RawText;Lorg/eclipse/jgit/diff/RawText;)V

    return-void
.end method

.method public format(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/diff/RawText;Lorg/eclipse/jgit/diff/RawText;)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const/4 v4, 0x0

    .line 782
    :goto_9
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/diff/EditList;->size()I

    move-result v5

    if-lt v4, v5, :cond_10

    return-void

    .line 783
    :cond_10
    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/diff/EditList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/diff/Edit;

    .line 784
    invoke-direct {v0, v1, v4}, Lorg/eclipse/jgit/diff/DiffFormatter;->findCombinedEnd(Ljava/util/List;I)I

    move-result v6

    .line 785
    invoke-virtual {v1, v6}, Lorg/eclipse/jgit/diff/EditList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/diff/Edit;

    .line 787
    invoke-virtual {v5}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v8

    int-to-long v8, v8

    iget v10, v0, Lorg/eclipse/jgit/diff/DiffFormatter;->context:I

    int-to-long v10, v10

    sub-long/2addr v8, v10

    const-wide/16 v10, 0x0

    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    long-to-int v8, v8

    .line 788
    invoke-virtual {v5}, Lorg/eclipse/jgit/diff/Edit;->getBeginB()I

    move-result v9

    int-to-long v12, v9

    iget v9, v0, Lorg/eclipse/jgit/diff/DiffFormatter;->context:I

    int-to-long v14, v9

    sub-long/2addr v12, v14

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    long-to-int v9, v9

    .line 789
    invoke-virtual/range {p2 .. p2}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result v10

    int-to-long v10, v10

    invoke-virtual {v7}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result v12

    int-to-long v12, v12

    iget v14, v0, Lorg/eclipse/jgit/diff/DiffFormatter;->context:I

    int-to-long v14, v14

    add-long/2addr v12, v14

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v10, v10

    .line 790
    invoke-virtual/range {p3 .. p3}, Lorg/eclipse/jgit/diff/RawText;->size()I

    move-result v11

    int-to-long v11, v11

    invoke-virtual {v7}, Lorg/eclipse/jgit/diff/Edit;->getEndB()I

    move-result v7

    int-to-long v13, v7

    iget v7, v0, Lorg/eclipse/jgit/diff/DiffFormatter;->context:I

    move v15, v4

    move-object/from16 v16, v5

    int-to-long v4, v7

    add-long/2addr v13, v4

    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    .line 792
    invoke-virtual {v0, v8, v10, v9, v4}, Lorg/eclipse/jgit/diff/DiffFormatter;->writeHunkHeader(IIII)V

    move-object/from16 v5, v16

    :cond_6c
    :goto_6c
    if-lt v8, v10, :cond_72

    if-lt v9, v4, :cond_72

    move v4, v15

    goto :goto_9

    .line 795
    :cond_72
    invoke-virtual {v5}, Lorg/eclipse/jgit/diff/Edit;->getBeginA()I

    move-result v7

    if-lt v8, v7, :cond_ad

    add-int/lit8 v7, v6, 0x1

    if-ge v7, v15, :cond_7d

    goto :goto_ad

    .line 801
    :cond_7d
    invoke-virtual {v5}, Lorg/eclipse/jgit/diff/Edit;->getEndA()I

    move-result v7

    if-ge v8, v7, :cond_96

    .line 802
    invoke-virtual {v0, v2, v8}, Lorg/eclipse/jgit/diff/DiffFormatter;->writeRemovedLine(Lorg/eclipse/jgit/diff/RawText;I)V

    .line 803
    invoke-static {v2, v8}, Lorg/eclipse/jgit/diff/DiffFormatter;->isEndOfLineMissing(Lorg/eclipse/jgit/diff/RawText;I)Z

    move-result v7

    if-eqz v7, :cond_93

    .line 804
    iget-object v7, v0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    sget-object v11, Lorg/eclipse/jgit/diff/DiffFormatter;->noNewLine:[B

    invoke-virtual {v7, v11}, Ljava/io/OutputStream;->write([B)V

    :cond_93
    add-int/lit8 v8, v8, 0x1

    goto :goto_c1

    .line 806
    :cond_96
    invoke-virtual {v5}, Lorg/eclipse/jgit/diff/Edit;->getEndB()I

    move-result v7

    if-ge v9, v7, :cond_c1

    .line 807
    invoke-virtual {v0, v3, v9}, Lorg/eclipse/jgit/diff/DiffFormatter;->writeAddedLine(Lorg/eclipse/jgit/diff/RawText;I)V

    .line 808
    invoke-static {v3, v9}, Lorg/eclipse/jgit/diff/DiffFormatter;->isEndOfLineMissing(Lorg/eclipse/jgit/diff/RawText;I)Z

    move-result v7

    if-eqz v7, :cond_bf

    .line 809
    iget-object v7, v0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    sget-object v11, Lorg/eclipse/jgit/diff/DiffFormatter;->noNewLine:[B

    invoke-virtual {v7, v11}, Ljava/io/OutputStream;->write([B)V

    goto :goto_bf

    .line 796
    :cond_ad
    :goto_ad
    invoke-virtual {v0, v2, v8}, Lorg/eclipse/jgit/diff/DiffFormatter;->writeContextLine(Lorg/eclipse/jgit/diff/RawText;I)V

    .line 797
    invoke-static {v2, v8}, Lorg/eclipse/jgit/diff/DiffFormatter;->isEndOfLineMissing(Lorg/eclipse/jgit/diff/RawText;I)Z

    move-result v7

    if-eqz v7, :cond_bd

    .line 798
    iget-object v7, v0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    sget-object v11, Lorg/eclipse/jgit/diff/DiffFormatter;->noNewLine:[B

    invoke-virtual {v7, v11}, Ljava/io/OutputStream;->write([B)V

    :cond_bd
    add-int/lit8 v8, v8, 0x1

    :cond_bf
    :goto_bf
    add-int/lit8 v9, v9, 0x1

    .line 813
    :cond_c1
    :goto_c1
    invoke-static {v5, v8, v9}, Lorg/eclipse/jgit/diff/DiffFormatter;->end(Lorg/eclipse/jgit/diff/Edit;II)Z

    move-result v7

    if-eqz v7, :cond_6c

    add-int/lit8 v15, v15, 0x1

    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/diff/EditList;->size()I

    move-result v7

    if-ge v15, v7, :cond_6c

    .line 814
    invoke-virtual {v1, v15}, Lorg/eclipse/jgit/diff/EditList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/diff/Edit;

    goto :goto_6c
.end method

.method public format(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 631
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->scan(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->format(Ljava/util/List;)V

    return-void
.end method

.method public format(Lorg/eclipse/jgit/patch/FileHeader;Lorg/eclipse/jgit/diff/RawText;Lorg/eclipse/jgit/diff/RawText;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 760
    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/FileHeader;->getStartOffset()I

    move-result v0

    .line 761
    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/FileHeader;->getEndOffset()I

    move-result v1

    .line 762
    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/FileHeader;->getHunks()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_21

    .line 763
    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/FileHeader;->getHunks()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/patch/HunkHeader;

    invoke-virtual {v1}, Lorg/eclipse/jgit/patch/HunkHeader;->getStartOffset()I

    move-result v1

    .line 764
    :cond_21
    iget-object v2, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/FileHeader;->getBuffer()[B

    move-result-object v3

    sub-int/2addr v1, v0

    invoke-virtual {v2, v3, v0, v1}, Ljava/io/OutputStream;->write([BII)V

    .line 765
    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/FileHeader;->getPatchType()Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/patch/FileHeader$PatchType;->UNIFIED:Lorg/eclipse/jgit/patch/FileHeader$PatchType;

    if-ne v0, v1, :cond_3a

    .line 766
    invoke-virtual {p1}, Lorg/eclipse/jgit/patch/FileHeader;->toEditList()Lorg/eclipse/jgit/diff/EditList;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/diff/DiffFormatter;->format(Lorg/eclipse/jgit/diff/EditList;Lorg/eclipse/jgit/diff/RawText;Lorg/eclipse/jgit/diff/RawText;)V

    :cond_3a
    return-void
.end method

.method public format(Lorg/eclipse/jgit/revwalk/RevTree;Lorg/eclipse/jgit/revwalk/RevTree;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 653
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->scan(Lorg/eclipse/jgit/revwalk/RevTree;Lorg/eclipse/jgit/revwalk/RevTree;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->format(Ljava/util/List;)V

    return-void
.end method

.method public format(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 675
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->scan(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->format(Ljava/util/List;)V

    return-void
.end method

.method protected formatGitDiffFirstHeaderLine(Ljava/io/ByteArrayOutputStream;Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "diff --git "

    .line 1095
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 1096
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->oldPrefix:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->ADD:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-ne p2, v1, :cond_1a

    move-object v1, p4

    goto :goto_1b

    :cond_1a
    move-object v1, p3

    :goto_1b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/diff/DiffFormatter;->quotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    const/16 v0, 0x20

    .line 1097
    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 1098
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->newPrefix:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1099
    sget-object v1, Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;->DELETE:Lorg/eclipse/jgit/diff/DiffEntry$ChangeType;

    if-ne p2, v1, :cond_43

    goto :goto_44

    :cond_43
    move-object p3, p4

    :goto_44
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1098
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->quotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    const/16 p2, 0xa

    .line 1100
    invoke-virtual {p1, p2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void
.end method

.method protected formatIndexLine(Ljava/io/OutputStream;Lorg/eclipse/jgit/diff/DiffEntry;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1185
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "index "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1186
    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/diff/DiffFormatter;->format(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".."

    .line 1187
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1188
    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewId()Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/diff/DiffFormatter;->format(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1185
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 1189
    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getOldMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v0

    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    const/16 v0, 0x20

    .line 1190
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 1191
    invoke-virtual {p2}, Lorg/eclipse/jgit/diff/DiffEntry;->getNewMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/lib/FileMode;->copyTo(Ljava/io/OutputStream;)V

    :cond_4a
    const/16 p2, 0xa

    .line 1193
    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method public getNewPrefix()Ljava/lang/String;
    .registers 2

    .line 305
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->newPrefix:Ljava/lang/String;

    return-object v0
.end method

.method public getOldPrefix()Ljava/lang/String;
    .registers 2

    .line 282
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->oldPrefix:Ljava/lang/String;

    return-object v0
.end method

.method protected getOutputStream()Ljava/io/OutputStream;
    .registers 2

    .line 135
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    return-object v0
.end method

.method public getPathFilter()Lorg/eclipse/jgit/treewalk/filter/TreeFilter;
    .registers 2

    .line 391
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->pathFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    return-object v0
.end method

.method public getRenameDetector()Lorg/eclipse/jgit/diff/RenameDetector;
    .registers 2

    .line 342
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

    return-object v0
.end method

.method public isDetectRenames()Z
    .registers 2

    .line 314
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public scan(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 439
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/DiffFormatter;->assertHaveReader()V

    const/4 v0, 0x0

    .line 441
    :try_start_4
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_2a

    if-eqz p1, :cond_15

    .line 442
    :try_start_d
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p1

    goto :goto_16

    :catchall_12
    move-exception p1

    move-object v0, p1

    goto :goto_26

    :cond_15
    move-object p1, v0

    :goto_16
    if-eqz p2, :cond_1d

    .line 443
    invoke-virtual {v1, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p2

    goto :goto_1e

    :cond_1d
    move-object p2, v0

    .line 444
    :goto_1e
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->scan(Lorg/eclipse/jgit/revwalk/RevTree;Lorg/eclipse/jgit/revwalk/RevTree;)Ljava/util/List;

    move-result-object p1
    :try_end_22
    .catchall {:try_start_d .. :try_end_22} :catchall_12

    .line 445
    :try_start_22
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object p1

    :goto_26
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_2a
    .catchall {:try_start_22 .. :try_end_2a} :catchall_2a

    :catchall_2a
    move-exception p1

    if-eqz v0, :cond_33

    if-eq v0, p1, :cond_32

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_32
    move-object p1, v0

    :cond_33
    throw p1
.end method

.method public scan(Lorg/eclipse/jgit/revwalk/RevTree;Lorg/eclipse/jgit/revwalk/RevTree;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevTree;",
            "Lorg/eclipse/jgit/revwalk/RevTree;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 468
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/DiffFormatter;->assertHaveReader()V

    .line 470
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->makeIteratorFromTreeOrNull(Lorg/eclipse/jgit/revwalk/RevTree;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object p1

    .line 471
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->makeIteratorFromTreeOrNull(Lorg/eclipse/jgit/revwalk/RevTree;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object p2

    .line 472
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->scan(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public scan(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;",
            "Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/diff/DiffEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 503
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/DiffFormatter;->assertHaveReader()V

    .line 505
    new-instance v0, Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->repository:Lorg/eclipse/jgit/lib/Repository;

    iget-object v2, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/ObjectReader;)V

    .line 506
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    move-result v1

    .line 507
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    move-result v2

    .line 508
    iget-object v3, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->repository:Lorg/eclipse/jgit/lib/Repository;

    if-eqz v3, :cond_35

    .line 509
    instance-of v3, p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    if-eqz v3, :cond_27

    .line 510
    instance-of v3, p2, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    if-eqz v3, :cond_27

    .line 511
    move-object v1, p1

    check-cast v1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {v1, v0, v2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->setDirCacheIterator(Lorg/eclipse/jgit/treewalk/TreeWalk;I)V

    goto :goto_35

    .line 512
    :cond_27
    instance-of v2, p2, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    if-eqz v2, :cond_35

    .line 513
    instance-of v2, p1, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    if-eqz v2, :cond_35

    .line 514
    move-object v2, p2

    check-cast v2, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-virtual {v2, v0, v1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->setDirCacheIterator(Lorg/eclipse/jgit/treewalk/TreeWalk;I)V

    :cond_35
    :goto_35
    const/4 v1, 0x1

    .line 517
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 519
    invoke-static {p1, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->getDiffTreeFilterFor(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v2

    .line 520
    iget-object v3, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->pathFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    instance-of v4, v3, Lorg/eclipse/jgit/revwalk/FollowFilter;

    if-eqz v4, :cond_55

    .line 522
    check-cast v3, Lorg/eclipse/jgit/revwalk/FollowFilter;

    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/FollowFilter;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object v3

    .line 521
    invoke-static {v3, v2}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;->create(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    goto :goto_5c

    .line 525
    :cond_55
    invoke-static {v3, v2}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;->create(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 528
    :goto_5c
    new-instance v3, Lorg/eclipse/jgit/diff/ContentSource$Pair;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->source(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/diff/ContentSource;

    move-result-object v4

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->source(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)Lorg/eclipse/jgit/diff/ContentSource;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lorg/eclipse/jgit/diff/ContentSource$Pair;-><init>(Lorg/eclipse/jgit/diff/ContentSource;Lorg/eclipse/jgit/diff/ContentSource;)V

    iput-object v3, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->source:Lorg/eclipse/jgit/diff/ContentSource$Pair;

    .line 530
    invoke-static {v0}, Lorg/eclipse/jgit/diff/DiffEntry;->scan(Lorg/eclipse/jgit/treewalk/TreeWalk;)Ljava/util/List;

    move-result-object v3

    .line 531
    iget-object v4, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->pathFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    instance-of v4, v4, Lorg/eclipse/jgit/revwalk/FollowFilter;

    if-eqz v4, :cond_a1

    invoke-direct {p0, v3}, Lorg/eclipse/jgit/diff/DiffFormatter;->isAdd(Ljava/util/List;)Z

    move-result v4

    if-eqz v4, :cond_a1

    .line 536
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->reset()V

    .line 537
    invoke-virtual {p2}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;->reset()V

    .line 538
    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->reset()V

    .line 539
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 540
    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 541
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 543
    iget-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

    if-nez p1, :cond_94

    .line 544
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/diff/DiffFormatter;->setDetectRenames(Z)V

    .line 545
    :cond_94
    invoke-static {v0}, Lorg/eclipse/jgit/diff/DiffEntry;->scan(Lorg/eclipse/jgit/treewalk/TreeWalk;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->detectRenames(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->updateFollowFilter(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    goto :goto_a9

    .line 547
    :cond_a1
    iget-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

    if-eqz p1, :cond_a9

    .line 548
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/diff/DiffFormatter;->detectRenames(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    :cond_a9
    :goto_a9
    return-object v3
.end method

.method public setAbbreviationLength(I)V
    .registers 3

    if-ltz p1, :cond_5

    .line 217
    iput p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->abbreviationLength:I

    return-void

    .line 215
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 216
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->abbreviationLengthMustBeNonNegative:Ljava/lang/String;

    .line 215
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setBinaryFileThreshold(I)V
    .registers 2

    .line 259
    iput p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->binaryFileThreshold:I

    return-void
.end method

.method public setContext(I)V
    .registers 3

    if-ltz p1, :cond_5

    .line 204
    iput p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->context:I

    return-void

    .line 202
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 203
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->contextMustBeNonNegative:Ljava/lang/String;

    .line 202
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setDetectRenames(Z)V
    .registers 4

    if-eqz p1, :cond_15

    .line 329
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

    if-nez v0, :cond_15

    .line 330
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/DiffFormatter;->assertHaveReader()V

    .line 331
    new-instance p1, Lorg/eclipse/jgit/diff/RenameDetector;

    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    iget-object v1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->diffCfg:Lorg/eclipse/jgit/diff/DiffConfig;

    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/diff/RenameDetector;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/diff/DiffConfig;)V

    iput-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

    goto :goto_1a

    :cond_15
    if-nez p1, :cond_1a

    const/4 p1, 0x0

    .line 333
    iput-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->renameDetector:Lorg/eclipse/jgit/diff/RenameDetector;

    :cond_1a
    :goto_1a
    return-void
.end method

.method public setDiffAlgorithm(Lorg/eclipse/jgit/diff/DiffAlgorithm;)V
    .registers 2

    .line 228
    iput-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->diffAlgorithm:Lorg/eclipse/jgit/diff/DiffAlgorithm;

    return-void
.end method

.method public setDiffComparator(Lorg/eclipse/jgit/diff/RawTextComparator;)V
    .registers 2

    .line 245
    iput-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->comparator:Lorg/eclipse/jgit/diff/RawTextComparator;

    return-void
.end method

.method public setNewPrefix(Ljava/lang/String;)V
    .registers 2

    .line 295
    iput-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->newPrefix:Ljava/lang/String;

    return-void
.end method

.method public setOldPrefix(Ljava/lang/String;)V
    .registers 2

    .line 272
    iput-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->oldPrefix:Ljava/lang/String;

    return-void
.end method

.method public setPathFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V
    .registers 2

    if-eqz p1, :cond_3

    goto :goto_5

    .line 382
    :cond_3
    sget-object p1, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ALL:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    :goto_5
    iput-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->pathFilter:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    return-void
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 2

    .line 352
    iput-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->progressMonitor:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-void
.end method

.method public setQuotePaths(Z)V
    .registers 2

    .line 367
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->quotePaths:Ljava/lang/Boolean;

    return-void
.end method

.method public setReader(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/Config;)V
    .registers 4

    const/4 v0, 0x0

    .line 163
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/diff/DiffFormatter;->setReader(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/Config;Z)V

    return-void
.end method

.method public setRepository(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 4

    .line 148
    iput-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->repository:Lorg/eclipse/jgit/lib/Repository;

    .line 149
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object p1

    const/4 v1, 0x1

    invoke-direct {p0, v0, p1, v1}, Lorg/eclipse/jgit/diff/DiffFormatter;->setReader(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/Config;Z)V

    return-void
.end method

.method public toFileHeader(Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/patch/FileHeader;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;
        }
    .end annotation

    .line 964
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/diff/DiffFormatter;->createFormatResult(Lorg/eclipse/jgit/diff/DiffEntry;)Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;->header:Lorg/eclipse/jgit/patch/FileHeader;

    return-object p1
.end method

.method protected writeAddedLine(Lorg/eclipse/jgit/diff/RawText;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x2b

    .line 848
    invoke-virtual {p0, v0, p1, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->writeLine(CLorg/eclipse/jgit/diff/RawText;I)V

    return-void
.end method

.method protected writeContextLine(Lorg/eclipse/jgit/diff/RawText;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x20

    .line 830
    invoke-virtual {p0, v0, p1, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->writeLine(CLorg/eclipse/jgit/diff/RawText;I)V

    return-void
.end method

.method protected writeHunkHeader(IIII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 880
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 881
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    add-int/lit8 v0, p1, 0x1

    sub-int/2addr p2, p1

    const/16 p1, 0x2d

    .line 882
    invoke-direct {p0, p1, v0, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->writeRange(CII)V

    add-int/lit8 p1, p3, 0x1

    sub-int/2addr p4, p3

    const/16 p2, 0x2b

    .line 883
    invoke-direct {p0, p2, p1, p4}, Lorg/eclipse/jgit/diff/DiffFormatter;->writeRange(CII)V

    .line 884
    iget-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    const/16 p2, 0x20

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write(I)V

    .line 885
    iget-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    invoke-virtual {p1, v1}, Ljava/io/OutputStream;->write(I)V

    .line 886
    iget-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    invoke-virtual {p1, v1}, Ljava/io/OutputStream;->write(I)V

    .line 887
    iget-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    const/16 p2, 0xa

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method protected writeLine(CLorg/eclipse/jgit/diff/RawText;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 934
    iget-object v0, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 935
    iget-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    invoke-virtual {p2, p1, p3}, Lorg/eclipse/jgit/diff/RawText;->writeLine(Ljava/io/OutputStream;I)V

    .line 936
    iget-object p1, p0, Lorg/eclipse/jgit/diff/DiffFormatter;->out:Ljava/io/OutputStream;

    const/16 p2, 0xa

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method protected writeRemovedLine(Lorg/eclipse/jgit/diff/RawText;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x2d

    .line 862
    invoke-virtual {p0, v0, p1, p2}, Lorg/eclipse/jgit/diff/DiffFormatter;->writeLine(CLorg/eclipse/jgit/diff/RawText;I)V

    return-void
.end method

###### Class org.eclipse.jgit.diff.DiffFormatter.FormatResult (org.eclipse.jgit.diff.DiffFormatter$FormatResult)
.class Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;
.super Ljava/lang/Object;
.source "DiffFormatter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/diff/DiffFormatter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FormatResult"
.end annotation


# instance fields
.field a:Lorg/eclipse/jgit/diff/RawText;

.field b:Lorg/eclipse/jgit/diff/RawText;

.field header:Lorg/eclipse/jgit/patch/FileHeader;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 967
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;)V
    .registers 2

    .line 967
    invoke-direct {p0}, Lorg/eclipse/jgit/diff/DiffFormatter$FormatResult;-><init>()V

    return-void
.end method
