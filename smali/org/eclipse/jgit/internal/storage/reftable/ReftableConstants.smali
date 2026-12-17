###### Class org.eclipse.jgit.internal.storage.reftable.ReftableConstants (org.eclipse.jgit.internal.storage.reftable.ReftableConstants)
.class Lorg/eclipse/jgit/internal/storage/reftable/ReftableConstants;
.super Ljava/lang/Object;
.source "ReftableConstants.java"


# static fields
.field static final FILE_BLOCK_TYPE:B = 0x52t

.field static final FILE_FOOTER_LEN:I = 0x44

.field static final FILE_HEADER_LEN:I = 0x18

.field static final FILE_HEADER_MAGIC:[B

.field static final INDEX_BLOCK_TYPE:B = 0x69t

.field static final LOG_BLOCK_TYPE:B = 0x67t

.field static final LOG_DATA:I = 0x1

.field static final LOG_NONE:I = 0x0

.field static final MAX_BLOCK_SIZE:I = 0xffffff

.field static final MAX_RESTARTS:I = 0xffff

.field static final OBJ_BLOCK_TYPE:B = 0x6ft

.field static final REF_BLOCK_TYPE:B = 0x72t

.field static final VALUE_1ID:I = 0x1

.field static final VALUE_2ID:I = 0x2

.field static final VALUE_NONE:I = 0x0

.field static final VALUE_SYMREF:I = 0x3

.field static final VALUE_TYPE_MASK:I = 0x7

.field static final VERSION_1:B = 0x1t


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 14
    fill-array-data v0, :array_a

    sput-object v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConstants;->FILE_HEADER_MAGIC:[B

    return-void

    nop

    :array_a
    .array-data 1
        0x52t
        0x45t
        0x46t
        0x54t
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static isFileHeaderMagic([BII)Z
    .registers 7

    sub-int/2addr p2, p1

    .line 39
    sget-object v0, Lorg/eclipse/jgit/internal/storage/reftable/ReftableConstants;->FILE_HEADER_MAGIC:[B

    array-length v1, v0

    const/4 v2, 0x0

    if-lt p2, v1, :cond_2a

    add-int/lit8 p2, p1, 0x0

    .line 40
    aget-byte p2, p0, p2

    aget-byte v1, v0, v2

    if-ne p2, v1, :cond_2a

    add-int/lit8 p2, p1, 0x1

    .line 41
    aget-byte p2, p0, p2

    const/4 v1, 0x1

    aget-byte v3, v0, v1

    if-ne p2, v3, :cond_2a

    add-int/lit8 p2, p1, 0x2

    .line 42
    aget-byte p2, p0, p2

    const/4 v3, 0x2

    aget-byte v3, v0, v3

    if-ne p2, v3, :cond_2a

    const/4 p2, 0x3

    add-int/2addr p1, p2

    .line 43
    aget-byte p0, p0, p1

    aget-byte p1, v0, p2

    if-ne p0, p1, :cond_2a

    return v1

    :cond_2a
    return v2
.end method

.method static reverseUpdateIndex(J)J
    .registers 4

    const-wide/16 v0, -0x1

    sub-long/2addr v0, p0

    return-wide v0
.end method
