###### Class org.eclipse.jgit.treewalk.WorkingTreeIterator (org.eclipse.jgit.treewalk.WorkingTreeIterator)
.class public abstract Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;
.super Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;
.source "WorkingTreeIterator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;,
        Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;,
        Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;,
        Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryAttributesNode;,
        Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryIgnoreNode;,
        Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$RootIgnoreNode;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$AutoCRLF:[I = null

.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$treewalk$WorkingTreeIterator$MetadataDiff:[I = null

.field static final synthetic $assertionsDisabled:Z = false

.field static final BUFFER_SIZE:I = 0x800

.field private static final ENTRY_CMP:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;",
            ">;"
        }
    .end annotation
.end field

.field protected static final EOF:[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

.field private static final MAXIMUM_FILE_SIZE_TO_READ_FULLY:J = 0x10000L

.field private static final MAX_EXCEPTION_TEXT_SIZE:I = 0x2800

.field private static final digits:[B

.field private static final hblob:[B


# instance fields
.field private canonLen:J

.field private cleanFilterCommandHolder:Lorg/eclipse/jgit/util/Holder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/Holder<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private contentId:[B

.field private contentIdFromPtr:I

.field private contentIdOffset:I

.field private entries:[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

.field private entryCnt:I

.field private eolStreamTypeHolder:Lorg/eclipse/jgit/util/Holder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/Holder<",
            "Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;",
            ">;"
        }
    .end annotation
.end field

.field private ignoreNode:Lorg/eclipse/jgit/ignore/IgnoreNode;

.field private ptr:I

.field protected repository:Lorg/eclipse/jgit/lib/Repository;

.field private final state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

.field private final timestampComparator:Lorg/eclipse/jgit/treewalk/InstantComparator;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$AutoCRLF()[I
    .registers 3

    .line 89
    sget-object v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$AutoCRLF:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->values()[Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->FALSE:Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->INPUT:Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->TRUE:Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    sput-object v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$AutoCRLF:[I

    return-object v0
.end method

.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$treewalk$WorkingTreeIterator$MetadataDiff()[I
    .registers 3

    .line 89
    sget-object v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->$SWITCH_TABLE$org$eclipse$jgit$treewalk$WorkingTreeIterator$MetadataDiff:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->values()[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->DIFFER_BY_METADATA:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->DIFFER_BY_TIMESTAMP:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->EQUAL:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->SMUDGED:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    sput-object v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->$SWITCH_TABLE$org$eclipse$jgit$treewalk$WorkingTreeIterator$MetadataDiff:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    .line 93
    sput-object v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->EOF:[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    const/16 v0, 0xa

    new-array v0, v0, [B

    .line 375
    fill-array-data v0, :array_1e

    sput-object v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->digits:[B

    const/4 v0, 0x3

    .line 379
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodedTypeString(I)[B

    move-result-object v0

    .line 378
    sput-object v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->hblob:[B

    .line 771
    new-instance v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ENTRY_CMP:Ljava/util/Comparator;

    return-void

    nop

    :array_1e
    .array-data 1
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
    .end array-data
.end method

.method protected constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;)V
    .registers 5

    .line 179
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;-><init>(Ljava/lang/String;)V

    const-wide/16 v0, -0x1

    .line 141
    iput-wide v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->canonLen:J

    .line 147
    new-instance p1, Lorg/eclipse/jgit/treewalk/InstantComparator;

    invoke-direct {p1}, Lorg/eclipse/jgit/treewalk/InstantComparator;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->timestampComparator:Lorg/eclipse/jgit/treewalk/InstantComparator;

    .line 180
    new-instance p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;-><init>(Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;)V

    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;)V
    .registers 4

    .line 190
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;-><init>(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)V

    const-wide/16 v0, -0x1

    .line 141
    iput-wide v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->canonLen:J

    .line 147
    new-instance v0, Lorg/eclipse/jgit/treewalk/InstantComparator;

    invoke-direct {v0}, Lorg/eclipse/jgit/treewalk/InstantComparator;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->timestampComparator:Lorg/eclipse/jgit/treewalk/InstantComparator;

    .line 191
    iget-object v0, p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    .line 192
    iget-object p1, p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->repository:Lorg/eclipse/jgit/lib/Repository;

    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->repository:Lorg/eclipse/jgit/lib/Repository;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;)V
    .registers 4

    .line 156
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;-><init>()V

    const-wide/16 v0, -0x1

    .line 141
    iput-wide v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->canonLen:J

    .line 147
    new-instance v0, Lorg/eclipse/jgit/treewalk/InstantComparator;

    invoke-direct {v0}, Lorg/eclipse/jgit/treewalk/InstantComparator;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->timestampComparator:Lorg/eclipse/jgit/treewalk/InstantComparator;

    .line 157
    new-instance v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;-><init>(Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;)V

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    return-void
.end method

.method private computeHash(Ljava/io/InputStream;J)[B
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1129
    invoke-static {}, Lorg/eclipse/jgit/util/sha1/SHA1;->newInstance()Lorg/eclipse/jgit/util/sha1/SHA1;

    move-result-object v0

    move-object v1, p0

    .line 1130
    iget-object v2, v1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget-object v2, v2, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->contentReadBuffer:[B

    .line 1132
    sget-object v3, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->hblob:[B

    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([B)V

    const/16 v3, 0x20

    .line 1133
    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    const-wide/16 v3, 0x0

    cmp-long v5, p2, v3

    if-nez v5, :cond_21

    const/16 v3, 0x30

    .line 1137
    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    move-wide/from16 v7, p2

    goto :goto_3b

    .line 1139
    :cond_21
    array-length v5, v2

    move-wide/from16 v7, p2

    move v6, v5

    :goto_25
    add-int/lit8 v6, v6, -0x1

    .line 1142
    sget-object v9, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->digits:[B

    const-wide/16 v10, 0xa

    rem-long v12, v7, v10

    long-to-int v12, v12

    aget-byte v9, v9, v12

    aput-byte v9, v2, v6

    .line 1143
    div-long/2addr v7, v10

    cmp-long v9, v7, v3

    if-gtz v9, :cond_58

    sub-int/2addr v5, v6

    .line 1145
    invoke-virtual {v0, v2, v6, v5}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([BII)V

    :goto_3b
    const/4 v9, 0x0

    .line 1147
    invoke-virtual {v0, v9}, Lorg/eclipse/jgit/util/sha1/SHA1;->update(B)V

    move-object v10, p1

    .line 1150
    :goto_40
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-gtz v3, :cond_52

    cmp-long v2, v7, p2

    if-eqz v2, :cond_4d

    .line 1157
    sget-object v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->zeroid:[B

    return-object v0

    .line 1158
    :cond_4d
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/sha1/SHA1;->digest()[B

    move-result-object v0

    return-object v0

    .line 1153
    :cond_52
    invoke-virtual {v0, v2, v9, v3}, Lorg/eclipse/jgit/util/sha1/SHA1;->update([BII)V

    int-to-long v3, v3

    add-long/2addr v7, v3

    goto :goto_40

    :cond_58
    move-object v10, p1

    goto :goto_25
.end method

.method private static computeLength(Ljava/io/InputStream;)J
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    move-wide v2, v0

    :goto_3
    const-wide/32 v4, 0x100000

    .line 1120
    invoke-virtual {p0, v4, v5}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v4

    cmp-long v6, v4, v0

    if-gtz v6, :cond_f

    return-wide v2

    :cond_f
    add-long/2addr v2, v4

    goto :goto_3
.end method

.method private static concatPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1590
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_18

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_18

    const-string p0, "/"

    goto :goto_1a

    :cond_18
    const-string p0, ""

    :goto_1a
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private contentCheck(Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1058
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 1069
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryLength()J

    move-result-wide v0

    long-to-int p2, v0

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setLength(I)V

    const/4 p1, 0x0

    return p1

    .line 1073
    :cond_18
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->mode:I

    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->SYMLINK:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result v1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_3f

    .line 1074
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->current()Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->readSymlinkTarget(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1075
    new-instance v1, Ljava/io/File;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->readContentAsNormalizedString(Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1074
    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v2

    return p1

    :cond_3f
    return v2
.end method

.method private filterClean(Ljava/io/InputStream;)Ljava/io/InputStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 469
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->filterClean(Ljava/io/InputStream;Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method private filterClean(Ljava/io/InputStream;Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Ljava/io/InputStream;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 474
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->handleAutoCRLF(Ljava/io/InputStream;Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Ljava/io/InputStream;

    move-result-object p1

    .line 475
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getCleanFilterCommand()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_9a

    .line 477
    invoke-static {v2}, Lorg/eclipse/jgit/attributes/FilterCommandRegistry;->isRegistered(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_28

    .line 478
    new-instance p2, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;-><init>(Ljava/io/File;)V

    .line 480
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v2, v0, p1, p2}, Lorg/eclipse/jgit/attributes/FilterCommandRegistry;->createFilterCommand(Ljava/lang/String;Lorg/eclipse/jgit/lib/Repository;Ljava/io/InputStream;Ljava/io/OutputStream;)Lorg/eclipse/jgit/attributes/FilterCommand;

    move-result-object v0

    .line 482
    :cond_1c
    invoke-virtual {v0}, Lorg/eclipse/jgit/attributes/FilterCommand;->run()I

    move-result p1

    const/4 v1, -0x1

    if-ne p1, v1, :cond_1c

    .line 485
    invoke-virtual {p2}, Lorg/eclipse/jgit/util/TemporaryBuffer$LocalFile;->openInputStreamWithAutoDestroy()Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 487
    :cond_28
    iget-object p2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object p2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 488
    invoke-virtual {p2, v2, v0}, Lorg/eclipse/jgit/util/FS;->runInShell(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/ProcessBuilder;

    move-result-object v0

    .line 490
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 491
    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v1

    .line 492
    iget-object v3, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "GIT_DIR"

    .line 491
    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 495
    :try_start_51
    invoke-virtual {p2, v0, p1}, Lorg/eclipse/jgit/util/FS;->execute(Ljava/lang/ProcessBuilder;Ljava/io/InputStream;)Lorg/eclipse/jgit/util/FS$ExecutionResult;

    move-result-object p1
    :try_end_55
    .catch Ljava/io/IOException; {:try_start_51 .. :try_end_55} :catch_8a
    .catch Ljava/lang/InterruptedException; {:try_start_51 .. :try_end_55} :catch_88

    .line 500
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/FS$ExecutionResult;->getRc()I

    move-result v1

    if-nez v1, :cond_64

    .line 507
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/FS$ExecutionResult;->getStdout()Lorg/eclipse/jgit/util/TemporaryBuffer;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/util/TemporaryBuffer;->openInputStreamWithAutoDestroy()Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 502
    :cond_64
    new-instance p2, Ljava/io/IOException;

    new-instance v6, Lorg/eclipse/jgit/api/errors/FilterFailedException;

    .line 503
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryPathString()Ljava/lang/String;

    move-result-object v3

    .line 504
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/FS$ExecutionResult;->getStdout()Lorg/eclipse/jgit/util/TemporaryBuffer;

    move-result-object v0

    const/16 v4, 0x2800

    invoke-virtual {v0, v4}, Lorg/eclipse/jgit/util/TemporaryBuffer;->toByteArray(I)[B

    move-result-object v5

    .line 505
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/FS$ExecutionResult;->getStderr()Lorg/eclipse/jgit/util/TemporaryBuffer;

    move-result-object p1

    invoke-virtual {p1, v4}, Lorg/eclipse/jgit/util/TemporaryBuffer;->toString(I)Ljava/lang/String;

    move-result-object p1

    move-object v0, v6

    move-object v4, v5

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/api/errors/FilterFailedException;-><init>(ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;)V

    .line 502
    invoke-direct {p2, v6}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :catch_88
    move-exception p1

    goto :goto_8b

    :catch_8a
    move-exception p1

    .line 497
    :goto_8b
    new-instance p2, Ljava/io/IOException;

    new-instance v0, Lorg/eclipse/jgit/api/errors/FilterFailedException;

    .line 498
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryPathString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v2, v1}, Lorg/eclipse/jgit/api/errors/FilterFailedException;-><init>(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    .line 497
    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_9a
    return-object p1
.end method

.method private filterClean([BILorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Ljava/nio/ByteBuffer;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 460
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 462
    :try_start_5
    invoke-direct {p0, v0, p3}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->filterClean(Ljava/io/InputStream;Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/IO;->readWholeStream(Ljava/io/InputStream;I)Ljava/nio/ByteBuffer;

    move-result-object p1
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_11

    .line 464
    invoke-static {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->safeClose(Ljava/io/InputStream;)V

    return-object p1

    :catchall_11
    move-exception p1

    invoke-static {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->safeClose(Ljava/io/InputStream;)V

    .line 465
    throw p1
.end method

.method private getEolStreamType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1440
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->eolStreamTypeHolder:Lorg/eclipse/jgit/util/Holder;

    if-nez v0, :cond_63

    .line 1442
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget-object v0, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    if-eqz v0, :cond_3a

    .line 1443
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget-object v0, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getEolStreamType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object v0

    if-eqz p1, :cond_15

    goto :goto_1d

    .line 1445
    :cond_15
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget-object p1, p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getOperationType()Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    move-result-object p1

    .line 1446
    :goto_1d
    sget-object v1, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKIN_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5c

    .line 1447
    sget-object p1, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->AUTO_LF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5c

    .line 1448
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getDirCacheIterator()Lorg/eclipse/jgit/dircache/DirCacheIterator;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->hasCrLfInIndex(Lorg/eclipse/jgit/dircache/DirCacheIterator;)Z

    move-result p1

    if-eqz p1, :cond_5c

    .line 1451
    sget-object v0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    goto :goto_5c

    .line 1454
    :cond_3a
    invoke-static {}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->$SWITCH_TABLE$org$eclipse$jgit$lib$CoreConfig$AutoCRLF()[I

    move-result-object p1

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getOptions()Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->getAutoCRLF()Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/CoreConfig$AutoCRLF;->ordinal()I

    move-result v0

    aget p1, p1, v0

    const/4 v0, 0x1

    if-eq p1, v0, :cond_5a

    const/4 v0, 0x2

    if-eq p1, v0, :cond_57

    const/4 v0, 0x3

    if-eq p1, v0, :cond_57

    const/4 v0, 0x0

    goto :goto_5c

    .line 1460
    :cond_57
    sget-object v0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->AUTO_LF:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    goto :goto_5c

    .line 1456
    :cond_5a
    sget-object v0, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    .line 1464
    :cond_5c
    :goto_5c
    new-instance p1, Lorg/eclipse/jgit/util/Holder;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/util/Holder;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->eolStreamTypeHolder:Lorg/eclipse/jgit/util/Holder;

    .line 1466
    :cond_63
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->eolStreamTypeHolder:Lorg/eclipse/jgit/util/Holder;

    invoke-virtual {p1}, Lorg/eclipse/jgit/util/Holder;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    return-object p1
.end method

.method private getIgnoreNode()Lorg/eclipse/jgit/ignore/IgnoreNode;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 751
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ignoreNode:Lorg/eclipse/jgit/ignore/IgnoreNode;

    instance-of v1, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryIgnoreNode;

    if-eqz v1, :cond_e

    .line 752
    check-cast v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryIgnoreNode;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryIgnoreNode;->load()Lorg/eclipse/jgit/ignore/IgnoreNode;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ignoreNode:Lorg/eclipse/jgit/ignore/IgnoreNode;

    .line 753
    :cond_e
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ignoreNode:Lorg/eclipse/jgit/ignore/IgnoreNode;

    return-object v0
.end method

.method private static getParentPath(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1582
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    const/16 v1, 0x2f

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v0

    if-lez v0, :cond_1b

    const/4 v2, 0x0

    .line 1584
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, v1, :cond_16

    const/4 v2, 0x1

    :cond_16
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1586
    :cond_1b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_24

    const-string p0, ""

    goto :goto_25

    :cond_24
    const/4 p0, 0x0

    :goto_25
    return-object p0
.end method

.method private handleAutoCRLF(Ljava/io/InputStream;Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Ljava/io/InputStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 514
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEolStreamType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object p2

    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/io/EolStreamTypeUtil;->wrapInputStream(Ljava/io/InputStream;Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method private hasCrLfInIndex(Lorg/eclipse/jgit/dircache/DirCacheIterator;)Z
    .registers 11

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 1484
    :cond_4
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v1

    .line 1485
    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getRawMode()I

    move-result v2

    const v3, 0xf000

    and-int/2addr v2, v3

    const v4, 0x8000

    if-ne v2, v4, :cond_b1

    .line 1486
    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    .line 1487
    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v5

    const/4 v6, 0x0

    if-lez v5, :cond_60

    .line 1488
    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v5

    const/4 v7, 0x2

    if-eq v5, v7, :cond_60

    .line 1491
    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getRawPath()[B

    move-result-object v1

    move v2, v0

    .line 1493
    :cond_2c
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->eof()Z

    move-result v5

    if-eqz v5, :cond_34

    :cond_32
    :goto_32
    move-object v1, v6

    goto :goto_5c

    :cond_34
    const/4 v5, 0x1

    .line 1494
    invoke-virtual {p1, v5}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->next(I)V

    add-int/lit8 v2, v2, 0x1

    .line 1496
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v5

    if-eqz v5, :cond_32

    .line 1498
    invoke-virtual {v5}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getRawPath()[B

    move-result-object v8

    invoke-static {v1, v8}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v8

    if-nez v8, :cond_4b

    goto :goto_32

    .line 1501
    :cond_4b
    invoke-virtual {v5}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getStage()I

    move-result v8

    if-ne v8, v7, :cond_2c

    .line 1502
    invoke-virtual {v5}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getRawMode()I

    move-result v1

    and-int/2addr v1, v3

    if-ne v1, v4, :cond_32

    .line 1504
    invoke-virtual {v5}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    .line 1509
    :goto_5c
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->back(I)V

    move-object v2, v1

    :cond_60
    if-eqz v2, :cond_b1

    .line 1512
    :try_start_62
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p1
    :try_end_68
    .catchall {:try_start_62 .. :try_end_68} :catchall_a7

    const/4 v1, 0x3

    .line 1513
    :try_start_69
    invoke-virtual {p1, v2, v1}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v1
    :try_end_6d
    .catchall {:try_start_69 .. :try_end_6d} :catchall_9f

    .line 1516
    :try_start_6d
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes()[B

    move-result-object v2

    invoke-static {v2}, Lorg/eclipse/jgit/diff/RawText;->isCrLfText([B)Z

    move-result v1
    :try_end_75
    .catch Lorg/eclipse/jgit/errors/LargeObjectException; {:try_start_6d .. :try_end_75} :catch_7b
    .catchall {:try_start_6d .. :try_end_75} :catchall_9f

    if-eqz p1, :cond_7a

    .line 1522
    :try_start_77
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V
    :try_end_7a
    .catchall {:try_start_77 .. :try_end_7a} :catchall_a7

    :cond_7a
    return v1

    .line 1518
    :catch_7b
    :try_start_7b
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object v1
    :try_end_7f
    .catchall {:try_start_7b .. :try_end_7f} :catchall_95

    .line 1519
    :try_start_7f
    invoke-static {v1}, Lorg/eclipse/jgit/diff/RawText;->isCrLfText(Ljava/io/InputStream;)Z

    move-result v2
    :try_end_83
    .catchall {:try_start_7f .. :try_end_83} :catchall_8e

    if-eqz v1, :cond_88

    .line 1520
    :try_start_85
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_88
    .catchall {:try_start_85 .. :try_end_88} :catchall_95

    :cond_88
    if-eqz p1, :cond_8d

    .line 1522
    :try_start_8a
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V
    :try_end_8d
    .catchall {:try_start_8a .. :try_end_8d} :catchall_a7

    :cond_8d
    return v2

    :catchall_8e
    move-exception v6

    if-eqz v1, :cond_94

    .line 1520
    :try_start_91
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_94
    throw v6
    :try_end_95
    .catchall {:try_start_91 .. :try_end_95} :catchall_95

    :catchall_95
    move-exception v1

    if-eqz v6, :cond_9e

    if-eq v6, v1, :cond_9d

    :try_start_9a
    invoke-virtual {v6, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9d
    move-object v1, v6

    :cond_9e
    throw v1
    :try_end_9f
    .catchall {:try_start_9a .. :try_end_9f} :catchall_9f

    :catchall_9f
    move-exception v1

    move-object v6, v1

    if-eqz p1, :cond_a6

    .line 1522
    :try_start_a3
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    :cond_a6
    throw v6
    :try_end_a7
    .catchall {:try_start_a3 .. :try_end_a7} :catchall_a7

    :catchall_a7
    move-exception p1

    if-eqz v6, :cond_b0

    if-eq v6, p1, :cond_af

    :try_start_ac
    invoke-virtual {v6, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_af
    move-object p1, v6

    :cond_b0
    throw p1
    :try_end_b1
    .catch Ljava/io/IOException; {:try_start_ac .. :try_end_b1} :catch_b1

    :catch_b1
    :cond_b1
    return v0
.end method

.method private idBufferBlob(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)[B
    .registers 9

    .line 383
    :try_start_0
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->openInputStream()Ljava/io/InputStream;

    move-result-object v6

    if-nez v6, :cond_9

    .line 385
    sget-object p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->zeroid:[B
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_2a

    return-object p1

    .line 387
    :cond_9
    :try_start_9
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->initializeReadBuffer()V

    .line 389
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->getLength()J

    move-result-wide v3

    .line 391
    sget-object v5, Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;->CHECKIN_OP:Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;

    move-object v0, p0

    move-object v1, p1

    move-object v2, v6

    .line 390
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->possiblyFilteredInputStream(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;Ljava/io/InputStream;JLorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Ljava/io/InputStream;

    move-result-object p1

    .line 392
    iget-wide v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->canonLen:J

    invoke-direct {p0, p1, v0, v1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->computeHash(Ljava/io/InputStream;J)[B

    move-result-object p1
    :try_end_21
    .catchall {:try_start_9 .. :try_end_21} :catchall_25

    .line 394
    :try_start_21
    invoke-static {v6}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->safeClose(Ljava/io/InputStream;)V

    return-object p1

    :catchall_25
    move-exception p1

    invoke-static {v6}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->safeClose(Ljava/io/InputStream;)V

    .line 395
    throw p1
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_2a} :catch_2a

    .line 398
    :catch_2a
    sget-object p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->zeroid:[B

    return-object p1
.end method

.method private static isBinary(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 450
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->openInputStream()Ljava/io/InputStream;

    move-result-object p0

    .line 452
    :try_start_4
    invoke-static {p0}, Lorg/eclipse/jgit/diff/RawText;->isBinary(Ljava/io/InputStream;)Z

    move-result v0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_c

    .line 454
    invoke-static {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->safeClose(Ljava/io/InputStream;)V

    return v0

    :catchall_c
    move-exception v0

    invoke-static {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->safeClose(Ljava/io/InputStream;)V

    .line 455
    throw v0
.end method

.method private isDirectoryIgnored(Ljava/lang/String;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1531
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->pathOffset:I

    if-lez v0, :cond_9

    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->pathOffset:I

    add-int/lit8 v0, v0, -0x1

    goto :goto_b

    :cond_9
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->pathOffset:I

    .line 1532
    :goto_b
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->path:[B

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->pathOf([BII)Ljava/lang/String;

    move-result-object v0

    .line 1533
    invoke-static {v0, p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->concatPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1534
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isDirectoryIgnored(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private isDirectoryIgnored(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1545
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget-object v0, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->directoryToIgnored:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_11

    .line 1547
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    .line 1550
    :cond_11
    invoke-static {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getParentPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_28

    .line 1551
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isDirectoryIgnored(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 1552
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget-object p1, p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->directoryToIgnored:Ljava/util/Map;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v1

    .line 1556
    :cond_28
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getIgnoreNode()Lorg/eclipse/jgit/ignore/IgnoreNode;

    move-result-object v0

    move-object v2, p1

    :goto_2d
    if-eqz v0, :cond_4f

    const-string v3, ""

    .line 1558
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_38

    goto :goto_4f

    .line 1559
    :cond_38
    invoke-virtual {v0, v2, v1}, Lorg/eclipse/jgit/ignore/IgnoreNode;->checkIgnored(Ljava/lang/String;Z)Ljava/lang/Boolean;

    move-result-object v3

    if-eqz v3, :cond_4a

    .line 1561
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget-object p1, p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->directoryToIgnored:Ljava/util/Map;

    invoke-interface {p1, p2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1562
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    .line 1558
    :cond_4a
    invoke-static {v2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getParentPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2d

    .line 1566
    :cond_4f
    :goto_4f
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    instance-of v0, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    if-nez v0, :cond_60

    .line 1567
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget-object p1, p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->directoryToIgnored:Ljava/util/Map;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    return p1

    .line 1571
    :cond_60
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    check-cast v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    .line 1573
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->path:[B

    iget v3, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->pathOffset:I

    iget v4, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->pathOffset:I

    sub-int/2addr v4, v1

    invoke-static {v2, v3, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->pathOf([BII)Ljava/lang/String;

    move-result-object v1

    .line 1572
    invoke-static {v1, p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->concatPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1578
    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isDirectoryIgnored(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private isEntryIgnored(II)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 714
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->pathOffset:I

    const/4 v1, 0x1

    if-lez v0, :cond_9

    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->pathOffset:I

    sub-int/2addr v0, v1

    goto :goto_b

    :cond_9
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->pathOffset:I

    .line 715
    :goto_b
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->path:[B

    invoke-static {v2, v0, p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->pathOf([BII)Ljava/lang/String;

    move-result-object v0

    .line 716
    invoke-static {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getParentPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 734
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isDirectoryIgnored(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1c

    return v1

    .line 738
    :cond_1c
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getIgnoreNode()Lorg/eclipse/jgit/ignore/IgnoreNode;

    move-result-object v2

    if-eqz v2, :cond_2d

    .line 740
    sget-object v3, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v3, p2}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result v3

    invoke-virtual {v2, v0, v3}, Lorg/eclipse/jgit/ignore/IgnoreNode;->checkIgnored(Ljava/lang/String;Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_2e

    :cond_2d
    const/4 v0, 0x0

    :goto_2e
    if-eqz v0, :cond_35

    .line 743
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    .line 745
    :cond_35
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    instance-of v0, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    if-eqz v0, :cond_46

    .line 746
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->parent:Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    check-cast v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isEntryIgnored(II)Z

    move-result p1

    if-eqz p1, :cond_46

    return v1

    :cond_46
    const/4 p1, 0x0

    return p1
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)I
    .registers 10

    .line 772
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->encodedName:[B

    const/4 v1, 0x0

    iget v2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->encodedNameLen:I

    .line 773
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->getMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result v3

    iget-object v4, p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->encodedName:[B

    const/4 v5, 0x0

    iget v6, p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->encodedNameLen:I

    .line 774
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->getMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p0

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result v7

    .line 772
    invoke-static/range {v0 .. v7}, Lorg/eclipse/jgit/util/Paths;->compare([BIII[BIII)I

    move-result p0

    return p0
.end method

.method private parseEntry()V
    .registers 6

    .line 582
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->entries:[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    iget v1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ptr:I

    aget-object v0, v0, v1

    .line 583
    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->getMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result v1

    iput v1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->mode:I

    .line 585
    iget v1, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->encodedNameLen:I

    .line 586
    iget v2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->pathOffset:I

    add-int/2addr v2, v1

    iget v3, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->pathOffset:I

    invoke-virtual {p0, v2, v3}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ensurePathCapacity(II)V

    .line 587
    iget-object v0, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->encodedName:[B

    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->path:[B

    iget v3, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->pathOffset:I

    const/4 v4, 0x0

    invoke-static {v0, v4, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 588
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->pathOffset:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->pathLen:I

    const-wide/16 v0, -0x1

    .line 589
    iput-wide v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->canonLen:J

    const/4 v0, 0x0

    .line 590
    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->cleanFilterCommandHolder:Lorg/eclipse/jgit/util/Holder;

    .line 591
    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->eolStreamTypeHolder:Lorg/eclipse/jgit/util/Holder;

    return-void
.end method

.method private possiblyFilteredInputStream(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;Ljava/io/InputStream;J)Ljava/io/InputStream;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    .line 404
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->possiblyFilteredInputStream(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;Ljava/io/InputStream;JLorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method private possiblyFilteredInputStream(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;Ljava/io/InputStream;JLorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Ljava/io/InputStream;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 411
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getCleanFilterCommand()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_11

    .line 412
    invoke-direct {p0, p5}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEolStreamType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    if-ne v0, v1, :cond_11

    .line 413
    iput-wide p3, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->canonLen:J

    return-object p2

    :cond_11
    const-wide/32 v0, 0x10000

    cmp-long v0, p3, v0

    if-gtz v0, :cond_3e

    long-to-int p1, p3

    .line 418
    invoke-static {p2, p1}, Lorg/eclipse/jgit/util/IO;->readWholeStream(Ljava/io/InputStream;I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 419
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result p1

    invoke-direct {p0, p2, p1, p5}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->filterClean([BILorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 420
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result p2

    int-to-long p2, p2

    iput-wide p2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->canonLen:J

    .line 421
    new-instance p2, Ljava/io/ByteArrayInputStream;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    iget-wide p3, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->canonLen:J

    long-to-int p3, p3

    const/4 p4, 0x0

    invoke-direct {p2, p1, p4, p3}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    return-object p2

    .line 424
    :cond_3e
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getCleanFilterCommand()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4d

    invoke-static {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isBinary(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 425
    iput-wide p3, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->canonLen:J

    return-object p2

    .line 429
    :cond_4d
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->openInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {p0, p1, p5}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->filterClean(Ljava/io/InputStream;Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Ljava/io/InputStream;

    move-result-object p1

    .line 432
    :try_start_55
    invoke-static {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->computeLength(Ljava/io/InputStream;)J

    move-result-wide p3

    iput-wide p3, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->canonLen:J
    :try_end_5b
    .catchall {:try_start_55 .. :try_end_5b} :catchall_63

    .line 434
    invoke-static {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->safeClose(Ljava/io/InputStream;)V

    .line 436
    invoke-direct {p0, p2, p5}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->filterClean(Ljava/io/InputStream;Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    :catchall_63
    move-exception p2

    .line 434
    invoke-static {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->safeClose(Ljava/io/InputStream;)V

    .line 435
    throw p2
.end method

.method private static readContentAsNormalizedString(Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1083
    invoke-virtual {p0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p0

    .line 1084
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes()[B

    move-result-object p0

    .line 1085
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->detect()Lorg/eclipse/jgit/util/FS;

    move-result-object p1

    invoke-static {p0}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/util/FS;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static safeClose(Ljava/io/InputStream;)V
    .registers 1

    .line 441
    :try_start_0
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method


# virtual methods
.method public back(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 577
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ptr:I

    sub-int/2addr v0, p1

    iput v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ptr:I

    .line 578
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->parseEntry()V

    return-void
.end method

.method public compareMetadata(Lorg/eclipse/jgit/dircache/DirCacheEntry;)Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;
    .registers 7

    .line 902
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->isAssumeValid()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 903
    sget-object p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->EQUAL:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    return-object p1

    .line 905
    :cond_9
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->isUpdateNeeded()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 906
    sget-object p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->DIFFER_BY_METADATA:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    return-object p1

    .line 908
    :cond_12
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getRawMode()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isModeDifferent(I)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 909
    sget-object p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->DIFFER_BY_METADATA:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    return-object p1

    .line 912
    :cond_1f
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->mode:I

    const v1, 0xf000

    and-int/2addr v0, v1

    const/16 v1, 0x4000

    if-eq v0, v1, :cond_71

    const v1, 0xe000

    if-ne v0, v1, :cond_2f

    goto :goto_71

    .line 916
    :cond_2f
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->isSmudged()Z

    move-result v0

    if-nez v0, :cond_43

    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getLength()I

    move-result v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryLength()J

    move-result-wide v1

    long-to-int v1, v1

    if-eq v0, v1, :cond_43

    .line 917
    sget-object p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->DIFFER_BY_METADATA:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    return-object p1

    .line 924
    :cond_43
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getLastModifiedInstant()Ljava/time/Instant;

    move-result-object v0

    .line 925
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryLastModifiedInstant()Ljava/time/Instant;

    move-result-object v1

    .line 926
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->timestampComparator:Lorg/eclipse/jgit/treewalk/InstantComparator;

    .line 927
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getOptions()Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->getCheckStat()Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;->MINIMAL:Lorg/eclipse/jgit/lib/CoreConfig$CheckStat;

    if-ne v3, v4, :cond_5b

    const/4 v3, 0x1

    goto :goto_5c

    :cond_5b
    const/4 v3, 0x0

    .line 926
    :goto_5c
    invoke-virtual {v2, v0, v1, v3}, Lorg/eclipse/jgit/treewalk/InstantComparator;->compare(Ljava/time/Instant;Ljava/time/Instant;Z)I

    move-result v0

    if-eqz v0, :cond_65

    .line 928
    sget-object p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->DIFFER_BY_TIMESTAMP:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    return-object p1

    .line 931
    :cond_65
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->isSmudged()Z

    move-result p1

    if-eqz p1, :cond_6e

    .line 932
    sget-object p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->SMUDGED:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    return-object p1

    .line 935
    :cond_6e
    sget-object p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->EQUAL:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    return-object p1

    .line 914
    :cond_71
    :goto_71
    sget-object p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->EQUAL:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    return-object p1
.end method

.method protected current()Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;
    .registers 3

    .line 830
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->entries:[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    iget v1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ptr:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public eof()Z
    .registers 3

    .line 562
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ptr:I

    iget v1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->entryCnt:I

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public first()Z
    .registers 2

    .line 556
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ptr:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public getCleanFilterCommand()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1404
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->cleanFilterCommandHolder:Lorg/eclipse/jgit/util/Holder;

    if-nez v0, :cond_1d

    .line 1406
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget-object v0, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    if-eqz v0, :cond_15

    .line 1407
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget-object v0, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    const-string v1, "clean"

    .line 1408
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getFilterCommand(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    .line 1410
    :goto_16
    new-instance v1, Lorg/eclipse/jgit/util/Holder;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/util/Holder;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->cleanFilterCommandHolder:Lorg/eclipse/jgit/util/Holder;

    .line 1412
    :cond_1d
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->cleanFilterCommandHolder:Lorg/eclipse/jgit/util/Holder;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/Holder;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method protected getDirCacheIterator()Lorg/eclipse/jgit/dircache/DirCacheIterator;
    .registers 4

    .line 243
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget v0, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->dirCacheTree:I

    if-ltz v0, :cond_1d

    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget-object v0, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    if-eqz v0, :cond_1d

    .line 244
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget-object v0, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget v1, v1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->dirCacheTree:I

    .line 245
    const-class v2, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 244
    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    return-object v0

    :cond_1d
    const/4 v0, 0x0

    return-object v0
.end method

.method public getEntryAttributesNode()Lorg/eclipse/jgit/attributes/AttributesNode;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 765
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->attributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    instance-of v0, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryAttributesNode;

    if-eqz v0, :cond_10

    .line 766
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->attributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    check-cast v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryAttributesNode;

    .line 767
    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryAttributesNode;->load()Lorg/eclipse/jgit/attributes/AttributesNode;

    move-result-object v0

    .line 766
    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->attributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    .line 768
    :cond_10
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->attributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    return-object v0
.end method

.method public getEntryContentLength()J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 610
    iget-wide v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->canonLen:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_34

    .line 611
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryLength()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_14

    .line 613
    iput-wide v2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->canonLen:J

    .line 614
    :cond_14
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->current()Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->openInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 617
    :try_start_1c
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->current()Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    move-result-object v1

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->current()Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    move-result-object v2

    .line 618
    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->getLength()J

    move-result-wide v2

    .line 617
    invoke-direct {p0, v1, v0, v2, v3}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->possiblyFilteredInputStream(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;Ljava/io/InputStream;J)Ljava/io/InputStream;
    :try_end_2b
    .catchall {:try_start_1c .. :try_end_2b} :catchall_2f

    .line 620
    invoke-static {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->safeClose(Ljava/io/InputStream;)V

    goto :goto_34

    :catchall_2f
    move-exception v1

    invoke-static {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->safeClose(Ljava/io/InputStream;)V

    .line 621
    throw v1

    .line 623
    :cond_34
    :goto_34
    iget-wide v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->canonLen:J

    return-wide v0
.end method

.method public getEntryLastModified()J
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 635
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->current()Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->getLastModified()J

    move-result-wide v0

    return-wide v0
.end method

.method public getEntryLastModifiedInstant()Ljava/time/Instant;
    .registers 2

    .line 645
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->current()Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->getLastModifiedInstant()Ljava/time/Instant;

    move-result-object v0

    return-object v0
.end method

.method public getEntryLength()J
    .registers 3

    .line 600
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->current()Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->getLength()J

    move-result-wide v0

    return-wide v0
.end method

.method public getEolStreamType()Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1426
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEolStreamType(Lorg/eclipse/jgit/treewalk/TreeWalk$OperationType;)Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object v0

    return-object v0
.end method

.method public getIndexFileMode(Lorg/eclipse/jgit/dircache/DirCacheIterator;)Lorg/eclipse/jgit/lib/FileMode;
    .registers 4

    .line 1015
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v0

    if-nez p1, :cond_7

    return-object v0

    .line 1019
    :cond_7
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p1

    .line 1020
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getOptions()Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->isFileMode()Z

    move-result v1

    if-eqz v1, :cond_1e

    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    if-eq p1, v1, :cond_1e

    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    if-eq p1, v1, :cond_1e

    return-object v0

    .line 1023
    :cond_1e
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getOptions()Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->isFileMode()Z

    move-result v1

    if-nez v1, :cond_3a

    .line 1024
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v1, v0, :cond_31

    .line 1025
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->EXECUTABLE_FILE:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v1, p1, :cond_31

    return-object p1

    .line 1028
    :cond_31
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->EXECUTABLE_FILE:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v1, v0, :cond_3a

    .line 1029
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v1, p1, :cond_3a

    return-object p1

    .line 1033
    :cond_3a
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v1, p1, :cond_4d

    .line 1034
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v1, v0, :cond_4d

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getOptions()Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->isDirNoGitLinks()Z

    move-result v1

    if-nez v1, :cond_4d

    return-object p1

    .line 1037
    :cond_4d
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v1, p1, :cond_56

    .line 1038
    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    if-ne v1, v0, :cond_56

    return-object p1

    :cond_56
    return-object v0
.end method

.method public getOptions()Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;
    .registers 2

    .line 523
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget-object v0, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->options:Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    return-object v0
.end method

.method public getRepository()Lorg/eclipse/jgit/lib/Repository;
    .registers 2

    .line 534
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->repository:Lorg/eclipse/jgit/lib/Repository;

    return-object v0
.end method

.method public hasId()Z
    .registers 4

    .line 276
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->contentIdFromPtr:I

    iget v1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ptr:I

    const/4 v2, 0x1

    if-ne v0, v1, :cond_8

    return v2

    .line 278
    :cond_8
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->mode:I

    const v1, 0xf000

    and-int/2addr v0, v1

    const v1, 0x8000

    if-ne v0, v1, :cond_14

    return v2

    :cond_14
    const/4 v0, 0x0

    return v0
.end method

.method public idBuffer()[B
    .registers 8

    .line 284
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->contentIdFromPtr:I

    iget v1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ptr:I

    if-ne v0, v1, :cond_9

    .line 285
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->contentId:[B

    return-object v0

    .line 287
    :cond_9
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget-object v0, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    const v1, 0xe000

    const v2, 0xf000

    if-eqz v0, :cond_57

    .line 291
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget-object v0, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget v3, v3, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->dirCacheTree:I

    .line 292
    const-class v4, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    .line 291
    invoke-virtual {v0, v3, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getTree(ILjava/lang/Class;)Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    const/4 v3, 0x0

    if-eqz v0, :cond_55

    .line 294
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->getDirCacheEntry()Lorg/eclipse/jgit/dircache/DirCacheEntry;

    move-result-object v4

    if-eqz v4, :cond_52

    .line 295
    invoke-virtual {p0, v4}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->compareMetadata(Lorg/eclipse/jgit/dircache/DirCacheEntry;)Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    move-result-object v5

    sget-object v6, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->EQUAL:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    if-ne v5, v6, :cond_52

    .line 296
    invoke-virtual {v4}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v4

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result v4

    and-int/2addr v4, v2

    if-eq v4, v1, :cond_52

    .line 298
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->idOffset()I

    move-result v1

    iput v1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->contentIdOffset:I

    .line 299
    iget v1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ptr:I

    iput v1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->contentIdFromPtr:I

    .line 300
    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCacheIterator;->idBuffer()[B

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->contentId:[B

    return-object v0

    .line 302
    :cond_52
    iput v3, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->contentIdOffset:I

    goto :goto_57

    .line 304
    :cond_55
    iput v3, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->contentIdOffset:I

    .line 307
    :cond_57
    :goto_57
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->mode:I

    and-int/2addr v0, v2

    const v2, 0x8000

    if-eq v0, v2, :cond_78

    const v2, 0xa000

    if-eq v0, v2, :cond_78

    if-eq v0, v1, :cond_69

    .line 316
    sget-object v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->zeroid:[B

    return-object v0

    .line 313
    :cond_69
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ptr:I

    iput v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->contentIdFromPtr:I

    .line 314
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->entries:[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    aget-object v0, v1, v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->idSubmodule(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->contentId:[B

    return-object v0

    .line 310
    :cond_78
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ptr:I

    iput v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->contentIdFromPtr:I

    .line 311
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->entries:[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    aget-object v0, v1, v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->idBufferBlob(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->contentId:[B

    return-object v0
.end method

.method public idOffset()I
    .registers 2

    .line 540
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->contentIdOffset:I

    return v0
.end method

.method protected idSubmodule(Ljava/io/File;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)[B
    .registers 6

    const/4 v0, 0x0

    .line 358
    :try_start_1
    invoke-virtual {p2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->getName()Ljava/lang/String;

    move-result-object p2

    .line 359
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->repository:Lorg/eclipse/jgit/lib/Repository;

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v1

    goto :goto_10

    :cond_e
    sget-object v1, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    .line 357
    :goto_10
    invoke-static {p1, p2, v1}, Lorg/eclipse/jgit/submodule/SubmoduleWalk;->getSubmoduleRepository(Ljava/io/File;Ljava/lang/String;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/lib/Repository;

    move-result-object p1
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_44

    if-nez p1, :cond_1e

    .line 361
    :try_start_16
    sget-object p2, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->zeroid:[B
    :try_end_18
    .catchall {:try_start_16 .. :try_end_18} :catchall_3c

    if-eqz p1, :cond_1d

    .line 370
    :try_start_1a
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->close()V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_44

    :cond_1d
    return-object p2

    :cond_1e
    :try_start_1e
    const-string p2, "HEAD"

    .line 363
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/lib/Repository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    if-nez p2, :cond_2e

    .line 365
    sget-object p2, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->zeroid:[B
    :try_end_28
    .catchall {:try_start_1e .. :try_end_28} :catchall_3c

    if-eqz p1, :cond_2d

    .line 370
    :try_start_2a
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_44

    :cond_2d
    return-object p2

    :cond_2e
    const/16 v1, 0x14

    :try_start_30
    new-array v1, v1, [B

    const/4 v2, 0x0

    .line 368
    invoke-virtual {p2, v1, v2}, Lorg/eclipse/jgit/lib/ObjectId;->copyRawTo([BI)V
    :try_end_36
    .catchall {:try_start_30 .. :try_end_36} :catchall_3c

    if-eqz p1, :cond_3b

    .line 370
    :try_start_38
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->close()V

    :cond_3b
    return-object v1

    :catchall_3c
    move-exception p2

    move-object v0, p2

    if-eqz p1, :cond_43

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->close()V

    :cond_43
    throw v0
    :try_end_44
    .catchall {:try_start_38 .. :try_end_44} :catchall_44

    :catchall_44
    move-exception p1

    if-eqz v0, :cond_4d

    if-eq v0, p1, :cond_4c

    :try_start_49
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4c
    move-object p1, v0

    :cond_4d
    throw p1
    :try_end_4e
    .catch Ljava/io/IOException; {:try_start_49 .. :try_end_4e} :catch_4e

    .line 371
    :catch_4e
    sget-object p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->zeroid:[B

    return-object p1
.end method

.method protected idSubmodule(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)[B
    .registers 3

    .line 334
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->repository:Lorg/eclipse/jgit/lib/Repository;

    if-nez v0, :cond_7

    .line 335
    sget-object p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->zeroid:[B

    return-object p1

    .line 338
    :cond_7
    :try_start_7
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v0
    :try_end_b
    .catch Lorg/eclipse/jgit/errors/NoWorkTreeException; {:try_start_7 .. :try_end_b} :catch_10

    .line 342
    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->idSubmodule(Ljava/io/File;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)[B

    move-result-object p1

    return-object p1

    .line 340
    :catch_10
    sget-object p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->zeroid:[B

    return-object p1
.end method

.method protected init([Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)V
    .registers 12

    .line 788
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->entries:[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    .line 791
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget-object p1, p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->nameEncoder:Ljava/nio/charset/CharsetEncoder;

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 792
    :goto_9
    iget-object v3, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->entries:[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    array-length v4, v3

    if-lt v1, v4, :cond_2d

    .line 813
    iput v2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->entryCnt:I

    .line 814
    sget-object p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ENTRY_CMP:Ljava/util/Comparator;

    invoke-static {v3, v0, v2, p1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;IILjava/util/Comparator;)V

    const/4 p1, -0x1

    .line 816
    iput p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->contentIdFromPtr:I

    .line 817
    iput v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ptr:I

    .line 818
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->eof()Z

    move-result p1

    if-nez p1, :cond_24

    .line 819
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->parseEntry()V

    goto :goto_2c

    .line 820
    :cond_24
    iget p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->pathLen:I

    if-nez p1, :cond_2c

    .line 821
    iget p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->pathOffset:I

    iput p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->pathLen:I

    :cond_2c
    :goto_2c
    return-void

    .line 793
    :cond_2d
    aget-object v3, v3, v1

    if-nez v3, :cond_32

    goto :goto_92

    .line 796
    :cond_32
    invoke-virtual {v3}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "."

    .line 797
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_92

    const-string v5, ".."

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_47

    goto :goto_92

    :cond_47
    const-string v5, ".git"

    .line 799
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_50

    goto :goto_92

    :cond_50
    const-string v5, ".gitignore"

    .line 801
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_78

    .line 802
    new-instance v6, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryIgnoreNode;

    .line 803
    new-instance v7, Ljava/lang/StringBuilder;

    iget-object v8, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->path:[B

    iget v9, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->pathOffset:I

    invoke-static {v8, v0, v9}, Lorg/eclipse/jgit/treewalk/TreeWalk;->pathOf([BII)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 804
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 803
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 805
    invoke-direct {v6, v5, v3}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryIgnoreNode;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)V

    .line 802
    iput-object v6, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ignoreNode:Lorg/eclipse/jgit/ignore/IgnoreNode;

    :cond_78
    const-string v5, ".gitattributes"

    .line 806
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_87

    .line 807
    new-instance v4, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryAttributesNode;

    invoke-direct {v4, v3}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryAttributesNode;-><init>(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)V

    iput-object v4, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->attributesNode:Lorg/eclipse/jgit/attributes/AttributesNode;

    :cond_87
    if-eq v1, v2, :cond_8d

    .line 809
    iget-object v4, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->entries:[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    aput-object v3, v4, v2

    .line 810
    :cond_8d
    invoke-virtual {v3, p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->encodeName(Ljava/nio/charset/CharsetEncoder;)V

    add-int/lit8 v2, v2, 0x1

    :cond_92
    :goto_92
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_9
.end method

.method protected initRootIterator(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 4

    .line 205
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->repository:Lorg/eclipse/jgit/lib/Repository;

    .line 207
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ignoreNode:Lorg/eclipse/jgit/ignore/IgnoreNode;

    instance-of v1, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryIgnoreNode;

    if-eqz v1, :cond_d

    .line 208
    check-cast v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryIgnoreNode;

    iget-object v0, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryIgnoreNode;->entry:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    .line 211
    :goto_e
    new-instance v1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$RootIgnoreNode;

    invoke-direct {v1, v0, p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$RootIgnoreNode;-><init>(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ignoreNode:Lorg/eclipse/jgit/ignore/IgnoreNode;

    return-void
.end method

.method public isEntryIgnored()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 681
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->pathLen:I

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isEntryIgnored(I)Z

    move-result v0

    return v0
.end method

.method protected isEntryIgnored(I)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 694
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->mode:I

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->isEntryIgnored(II)Z

    move-result p1

    return p1
.end method

.method public isModeDifferent(I)Z
    .registers 6

    .line 872
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryRawMode()I

    move-result v0

    xor-int/2addr v0, p1

    const/4 v1, 0x0

    if-nez v0, :cond_9

    return v1

    .line 878
    :cond_9
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getOptions()Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->getSymLinks()Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    move-result-object v2

    sget-object v3, Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;->FALSE:Lorg/eclipse/jgit/lib/CoreConfig$SymLinks;

    if-ne v2, v3, :cond_1e

    .line 879
    sget-object v2, Lorg/eclipse/jgit/lib/FileMode;->SYMLINK:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v2, p1}, Lorg/eclipse/jgit/lib/FileMode;->equals(I)Z

    move-result p1

    if-eqz p1, :cond_1e

    return v1

    .line 885
    :cond_1e
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget-object p1, p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->options:Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;->isFileMode()Z

    move-result p1

    if-nez p1, :cond_30

    .line 886
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->EXECUTABLE_FILE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result p1

    not-int p1, p1

    and-int/2addr v0, p1

    :cond_30
    if-eqz v0, :cond_34

    const/4 p1, 0x1

    return p1

    :cond_34
    return v1
.end method

.method public isModified(Lorg/eclipse/jgit/dircache/DirCacheEntry;ZLorg/eclipse/jgit/lib/ObjectReader;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    if-nez p1, :cond_f

    .line 960
    sget-object p1, Lorg/eclipse/jgit/lib/FileMode;->MISSING:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEntryFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v0

    return p1

    .line 961
    :cond_f
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->compareMetadata(Lorg/eclipse/jgit/dircache/DirCacheEntry;)Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    move-result-object v1

    .line 962
    invoke-static {}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->$SWITCH_TABLE$org$eclipse$jgit$treewalk$WorkingTreeIterator$MetadataDiff()[I

    move-result-object v2

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/4 v3, 0x0

    if-eq v2, v0, :cond_a9

    const/4 v4, 0x2

    if-eq v2, v4, :cond_4e

    const/4 v4, 0x3

    if-eq v2, v4, :cond_49

    const/4 v4, 0x4

    if-ne v2, v4, :cond_31

    if-eqz p2, :cond_30

    .line 967
    invoke-direct {p0, p1, p3}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->contentCheck(Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;)Z

    move-result p1

    return p1

    :cond_30
    return v0

    .line 998
    :cond_31
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 999
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->unexpectedCompareResult:Ljava/lang/String;

    new-array p3, v0, [Ljava/lang/Object;

    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->name()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p3, v3

    .line 998
    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 974
    :cond_49
    invoke-direct {p0, p1, p3}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->contentCheck(Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;)Z

    move-result p1

    return p1

    .line 981
    :cond_4e
    iget p2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->mode:I

    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->TREE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result v1

    if-ne p2, v1, :cond_99

    .line 982
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getFileMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object p2

    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->GITLINK:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_99

    .line 983
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->idBuffer()[B

    move-result-object p2

    .line 984
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->idOffset()I

    move-result p3

    .line 985
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Lorg/eclipse/jgit/lib/ObjectId;->compareTo([BI)I

    move-result v1

    if-nez v1, :cond_77

    return v0

    .line 987
    :cond_77
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Lorg/eclipse/jgit/lib/ObjectId;->compareTo([BI)I

    move-result p2

    if-nez p2, :cond_98

    .line 989
    iget-object p2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p2

    .line 990
    invoke-virtual {p1}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->getPathString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p1

    .line 991
    invoke-static {p1}, Lorg/eclipse/jgit/util/FileUtils;->hasFiles(Ljava/nio/file/Path;)Z

    move-result p1

    return p1

    :cond_98
    return v3

    .line 994
    :cond_99
    iget p2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->mode:I

    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->SYMLINK:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result v1

    if-ne p2, v1, :cond_a8

    .line 995
    invoke-direct {p0, p1, p3}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->contentCheck(Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;)Z

    move-result p1

    return p1

    :cond_a8
    return v0

    .line 976
    :cond_a9
    iget p2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->mode:I

    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->SYMLINK:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/FileMode;->getBits()I

    move-result v0

    if-ne p2, v0, :cond_b8

    .line 977
    invoke-direct {p0, p1, p3}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->contentCheck(Lorg/eclipse/jgit/dircache/DirCacheEntry;Lorg/eclipse/jgit/lib/ObjectReader;)Z

    move-result p1

    return p1

    :cond_b8
    return v3
.end method

.method public isWorkTree()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public next(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 568
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ptr:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ptr:I

    .line 569
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->eof()Z

    move-result p1

    if-nez p1, :cond_e

    .line 570
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->parseEntry()V

    :cond_e
    return-void
.end method

.method public openEntryStream()Ljava/io/InputStream;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 665
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->current()Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->openInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 666
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getCleanFilterCommand()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_17

    .line 667
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->getEolStreamType()Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    move-result-object v1

    sget-object v2, Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;->DIRECT:Lorg/eclipse/jgit/lib/CoreConfig$EolStreamType;

    if-ne v1, v2, :cond_17

    return-object v0

    .line 670
    :cond_17
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->filterClean(Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method protected readSymlinkTarget(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1102
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->getMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/lib/FileMode;->SYMLINK:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 1105
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->getLength()J

    move-result-wide v0

    long-to-int v0, v0

    .line 1106
    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 1107
    :try_start_14
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->openInputStream()Ljava/io/InputStream;

    move-result-object p1
    :try_end_18
    .catchall {:try_start_14 .. :try_end_18} :catchall_37

    const/4 v2, 0x0

    .line 1108
    :try_start_19
    invoke-static {p1, v0, v2}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BI)I

    move-result v3

    .line 1109
    invoke-static {}, Lorg/eclipse/jgit/util/FS;->detect()Lorg/eclipse/jgit/util/FS;

    move-result-object v4

    .line 1110
    invoke-static {v0, v2, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Lorg/eclipse/jgit/util/FS;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_29
    .catchall {:try_start_19 .. :try_end_29} :catchall_2f

    if-eqz p1, :cond_2e

    .line 1111
    :try_start_2b
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_2e
    return-object v0

    :catchall_2f
    move-exception v0

    move-object v1, v0

    if-eqz p1, :cond_36

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_36
    throw v1
    :try_end_37
    .catchall {:try_start_2b .. :try_end_37} :catchall_37

    :catchall_37
    move-exception p1

    if-eqz v1, :cond_40

    if-eq v1, p1, :cond_3f

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3f
    move-object p1, v1

    :cond_40
    throw p1

    .line 1103
    :cond_41
    new-instance v0, Ljava/nio/file/NotLinkException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/nio/file/NotLinkException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public reset()V
    .registers 2

    .line 546
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->first()Z

    move-result v0

    if-nez v0, :cond_12

    const/4 v0, 0x0

    .line 547
    iput v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->ptr:I

    .line 548
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->eof()Z

    move-result v0

    if-nez v0, :cond_12

    .line 549
    invoke-direct {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->parseEntry()V

    :cond_12
    return-void
.end method

.method public setDirCacheIterator(Lorg/eclipse/jgit/treewalk/TreeWalk;I)V
    .registers 4

    .line 230
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iput-object p1, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

    .line 231
    iget-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iput p2, p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->dirCacheTree:I

    return-void
.end method

.method public setWalkIgnoredDirectories(Z)V
    .registers 3

    .line 260
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iput-boolean p1, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->walkIgnored:Z

    return-void
.end method

.method public walksIgnoredDirectories()Z
    .registers 2

    .line 270
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->state:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;

    iget-boolean v0, v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->walkIgnored:Z

    return v0
.end method

###### Class org.eclipse.jgit.treewalk.WorkingTreeIterator.Entry (org.eclipse.jgit.treewalk.WorkingTreeIterator$Entry)
.class public abstract Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;
.super Ljava/lang/Object;
.source "WorkingTreeIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Entry"
.end annotation


# instance fields
.field encodedName:[B

.field encodedNameLen:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1166
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method encodeName(Ljava/nio/charset/CharsetEncoder;)V
    .registers 7

    .line 1174
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/CharBuffer;->wrap(Ljava/lang/CharSequence;)Ljava/nio/CharBuffer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/charset/CharsetEncoder;->encode(Ljava/nio/CharBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p1
    :try_end_c
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_0 .. :try_end_c} :catch_2f

    .line 1181
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    iput v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->encodedNameLen:I

    .line 1182
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    if-nez v0, :cond_25

    .line 1183
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->encodedName:[B

    goto :goto_2e

    .line 1185
    :cond_25
    iget v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->encodedNameLen:I

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->encodedName:[B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    :goto_2e
    return-void

    :catch_2f
    move-exception p1

    .line 1177
    new-instance v0, Ljava/lang/RuntimeException;

    .line 1178
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->unencodeableFile:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->getName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 1177
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public abstract getLastModified()J
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract getLastModifiedInstant()Ljava/time/Instant;
.end method

.method public abstract getLength()J
.end method

.method public abstract getMode()Lorg/eclipse/jgit/lib/FileMode;
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract openInputStream()Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1190
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->getMode()Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/FileMode;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.treewalk.WorkingTreeIterator.IteratorState (org.eclipse.jgit.treewalk.WorkingTreeIterator$IteratorState)
.class final Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;
.super Ljava/lang/Object;
.source "WorkingTreeIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "IteratorState"
.end annotation


# instance fields
.field contentReadBuffer:[B

.field dirCacheTree:I

.field final directoryToIgnored:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final nameEncoder:Ljava/nio/charset/CharsetEncoder;

.field final options:Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

.field walk:Lorg/eclipse/jgit/treewalk/TreeWalk;

.field walkIgnored:Z


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;)V
    .registers 3

    .line 1383
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 1376
    iput v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->dirCacheTree:I

    const/4 v0, 0x0

    .line 1379
    iput-boolean v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->walkIgnored:Z

    .line 1381
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->directoryToIgnored:Ljava/util/Map;

    .line 1384
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->options:Lorg/eclipse/jgit/treewalk/WorkingTreeOptions;

    .line 1385
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->nameEncoder:Ljava/nio/charset/CharsetEncoder;

    return-void
.end method


# virtual methods
.method initializeReadBuffer()V
    .registers 2

    .line 1389
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->contentReadBuffer:[B

    if-nez v0, :cond_a

    const/16 v0, 0x800

    new-array v0, v0, [B

    .line 1390
    iput-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$IteratorState;->contentReadBuffer:[B

    :cond_a
    return-void
.end method

###### Class org.eclipse.jgit.treewalk.WorkingTreeIterator.MetadataDiff (org.eclipse.jgit.treewalk.WorkingTreeIterator$MetadataDiff)
.class public final enum Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;
.super Ljava/lang/Enum;
.source "WorkingTreeIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "MetadataDiff"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DIFFER_BY_METADATA:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

.field public static final enum DIFFER_BY_TIMESTAMP:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

.field public static final enum EQUAL:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

.field public static final enum SMUDGED:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 838
    new-instance v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    const-string v1, "EQUAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;-><init>(Ljava/lang/String;I)V

    .line 843
    sput-object v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->EQUAL:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    .line 845
    new-instance v1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    const-string v3, "DIFFER_BY_METADATA"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;-><init>(Ljava/lang/String;I)V

    .line 849
    sput-object v1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->DIFFER_BY_METADATA:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    .line 851
    new-instance v3, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    const-string v5, "SMUDGED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;-><init>(Ljava/lang/String;I)V

    .line 852
    sput-object v3, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->SMUDGED:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    .line 854
    new-instance v5, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    const-string v7, "DIFFER_BY_TIMESTAMP"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;-><init>(Ljava/lang/String;I)V

    .line 858
    sput-object v5, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->DIFFER_BY_TIMESTAMP:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    const/4 v7, 0x4

    new-array v7, v7, [Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    .line 837
    sput-object v7, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->ENUM$VALUES:[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 837
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;->ENUM$VALUES:[Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$MetadataDiff;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.treewalk.WorkingTreeIterator.PerDirectoryAttributesNode (org.eclipse.jgit.treewalk.WorkingTreeIterator$PerDirectoryAttributesNode)
.class Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryAttributesNode;
.super Lorg/eclipse/jgit/attributes/AttributesNode;
.source "WorkingTreeIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PerDirectoryAttributesNode"
.end annotation


# instance fields
.field final entry:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)V
    .registers 3

    .line 1348
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/attributes/AttributesNode;-><init>(Ljava/util/List;)V

    .line 1349
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryAttributesNode;->entry:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    return-void
.end method


# virtual methods
.method load()Lorg/eclipse/jgit/attributes/AttributesNode;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1353
    new-instance v0, Lorg/eclipse/jgit/attributes/AttributesNode;

    invoke-direct {v0}, Lorg/eclipse/jgit/attributes/AttributesNode;-><init>()V

    const/4 v1, 0x0

    .line 1354
    :try_start_6
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryAttributesNode;->entry:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->openInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_27

    .line 1355
    :try_start_c
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/attributes/AttributesNode;->parse(Ljava/io/InputStream;)V
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_20

    if-eqz v2, :cond_14

    .line 1356
    :try_start_11
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_27

    .line 1357
    :cond_14
    invoke-virtual {v0}, Lorg/eclipse/jgit/attributes/AttributesNode;->getRules()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1f

    move-object v0, v1

    :cond_1f
    return-object v0

    :catchall_20
    move-exception v1

    if-eqz v2, :cond_26

    .line 1356
    :try_start_23
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    :cond_26
    throw v1
    :try_end_27
    .catchall {:try_start_23 .. :try_end_27} :catchall_27

    :catchall_27
    move-exception v0

    if-eqz v1, :cond_30

    if-eq v1, v0, :cond_2f

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2f
    move-object v0, v1

    :cond_30
    throw v0
.end method

###### Class org.eclipse.jgit.treewalk.WorkingTreeIterator.PerDirectoryIgnoreNode (org.eclipse.jgit.treewalk.WorkingTreeIterator$PerDirectoryIgnoreNode)
.class Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryIgnoreNode;
.super Lorg/eclipse/jgit/ignore/IgnoreNode;
.source "WorkingTreeIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PerDirectoryIgnoreNode"
.end annotation


# instance fields
.field protected final entry:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

.field private final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)V
    .registers 4

    .line 1284
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/ignore/IgnoreNode;-><init>(Ljava/util/List;)V

    .line 1285
    iput-object p1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryIgnoreNode;->name:Ljava/lang/String;

    .line 1286
    iput-object p2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryIgnoreNode;->entry:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    return-void
.end method


# virtual methods
.method load()Lorg/eclipse/jgit/ignore/IgnoreNode;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1290
    new-instance v0, Lorg/eclipse/jgit/ignore/IgnoreNode;

    invoke-direct {v0}, Lorg/eclipse/jgit/ignore/IgnoreNode;-><init>()V

    const/4 v1, 0x0

    .line 1291
    :try_start_6
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryIgnoreNode;->entry:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    invoke-virtual {v2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->openInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_2a

    .line 1292
    :try_start_c
    iget-object v3, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryIgnoreNode;->name:Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Lorg/eclipse/jgit/ignore/IgnoreNode;->parse(Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_11
    .catchall {:try_start_c .. :try_end_11} :catchall_22

    if-eqz v2, :cond_16

    .line 1293
    :try_start_13
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_16
    .catchall {:try_start_13 .. :try_end_16} :catchall_2a

    .line 1294
    :cond_16
    invoke-virtual {v0}, Lorg/eclipse/jgit/ignore/IgnoreNode;->getRules()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_21

    move-object v0, v1

    :cond_21
    return-object v0

    :catchall_22
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_29

    .line 1293
    :try_start_26
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    :cond_29
    throw v1
    :try_end_2a
    .catchall {:try_start_26 .. :try_end_2a} :catchall_2a

    :catchall_2a
    move-exception v0

    if-eqz v1, :cond_33

    if-eq v1, v0, :cond_32

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_32
    move-object v0, v1

    :cond_33
    throw v0
.end method

###### Class org.eclipse.jgit.treewalk.WorkingTreeIterator.RootIgnoreNode (org.eclipse.jgit.treewalk.WorkingTreeIterator$RootIgnoreNode)
.class Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$RootIgnoreNode;
.super Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryIgnoreNode;
.source "WorkingTreeIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RootIgnoreNode"
.end annotation


# instance fields
.field final repository:Lorg/eclipse/jgit/lib/Repository;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;Lorg/eclipse/jgit/lib/Repository;)V
    .registers 4

    if-eqz p1, :cond_7

    .line 1303
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryIgnoreNode;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)V

    .line 1304
    iput-object p2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$RootIgnoreNode;->repository:Lorg/eclipse/jgit/lib/Repository;

    return-void
.end method

.method private static loadRulesFromFile(Lorg/eclipse/jgit/ignore/IgnoreNode;Ljava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1335
    sget-object v0, Lorg/eclipse/jgit/util/FS;->DETECTED:Lorg/eclipse/jgit/util/FS;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/FS;->exists(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_29

    const/4 v0, 0x0

    .line 1336
    :try_start_9
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_e
    .catchall {:try_start_9 .. :try_end_e} :catchall_1f

    .line 1337
    :try_start_e
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Lorg/eclipse/jgit/ignore/IgnoreNode;->parse(Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_15
    .catchall {:try_start_e .. :try_end_15} :catchall_19

    .line 1338
    :try_start_15
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    goto :goto_29

    :catchall_19
    move-exception p0

    move-object v0, p0

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    throw v0
    :try_end_1f
    .catchall {:try_start_15 .. :try_end_1f} :catchall_1f

    :catchall_1f
    move-exception p0

    if-eqz v0, :cond_28

    if-eq v0, p0, :cond_27

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_27
    move-object p0, v0

    :cond_28
    throw p0

    :cond_29
    :goto_29
    return-void
.end method


# virtual methods
.method load()Lorg/eclipse/jgit/ignore/IgnoreNode;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1310
    iget-object v0, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$RootIgnoreNode;->entry:Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    if-eqz v0, :cond_10

    .line 1311
    invoke-super {p0}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$PerDirectoryIgnoreNode;->load()Lorg/eclipse/jgit/ignore/IgnoreNode;

    move-result-object v0

    if-nez v0, :cond_15

    .line 1313
    new-instance v0, Lorg/eclipse/jgit/ignore/IgnoreNode;

    invoke-direct {v0}, Lorg/eclipse/jgit/ignore/IgnoreNode;-><init>()V

    goto :goto_15

    .line 1315
    :cond_10
    new-instance v0, Lorg/eclipse/jgit/ignore/IgnoreNode;

    invoke-direct {v0}, Lorg/eclipse/jgit/ignore/IgnoreNode;-><init>()V

    .line 1318
    :cond_15
    :goto_15
    iget-object v1, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$RootIgnoreNode;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v1

    .line 1319
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$RootIgnoreNode;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v2

    const-string v3, "core"

    const/4 v4, 0x0

    const-string v5, "excludesfile"

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v6, v1

    invoke-virtual/range {v2 .. v8}, Lorg/eclipse/jgit/lib/StoredConfig;->getPath(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/util/FS;Ljava/io/File;Ljava/nio/file/Path;)Ljava/nio/file/Path;

    move-result-object v2

    if-eqz v2, :cond_36

    .line 1323
    invoke-interface {v2}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v2

    invoke-static {v0, v2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$RootIgnoreNode;->loadRulesFromFile(Lorg/eclipse/jgit/ignore/IgnoreNode;Ljava/io/File;)V

    .line 1326
    :cond_36
    iget-object v2, p0, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$RootIgnoreNode;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "info/exclude"

    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 1328
    invoke-static {v0, v1}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$RootIgnoreNode;->loadRulesFromFile(Lorg/eclipse/jgit/ignore/IgnoreNode;Ljava/io/File;)V

    .line 1330
    invoke-virtual {v0}, Lorg/eclipse/jgit/ignore/IgnoreNode;->getRules()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_50

    const/4 v0, 0x0

    :cond_50
    return-object v0
.end method

###### Class org.eclipse.jgit.treewalk.WorkingTreeIterator$$ExternalSyntheticLambda0 (org.eclipse.jgit.treewalk.WorkingTreeIterator$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    check-cast p2, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/treewalk/WorkingTreeIterator;->lambda$0(Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;Lorg/eclipse/jgit/treewalk/WorkingTreeIterator$Entry;)I

    move-result p1

    return p1
.end method
