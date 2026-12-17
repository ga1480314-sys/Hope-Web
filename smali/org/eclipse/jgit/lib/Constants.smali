###### Class org.eclipse.jgit.lib.Constants (org.eclipse.jgit.lib.Constants)
.class public final Lorg/eclipse/jgit/lib/Constants;
.super Ljava/lang/Object;
.source "Constants.java"


# static fields
.field public static final ATTR_BUILTIN_BINARY_MERGER:Ljava/lang/String; = "binary"

.field public static final ATTR_DIFF:Ljava/lang/String; = "diff"

.field public static final ATTR_FILTER:Ljava/lang/String; = "filter"

.field public static final ATTR_FILTER_TYPE_CLEAN:Ljava/lang/String; = "clean"

.field public static final ATTR_FILTER_TYPE_SMUDGE:Ljava/lang/String; = "smudge"

.field public static final ATTR_MERGE:Ljava/lang/String; = "merge"

.field public static final BUILTIN_FILTER_PREFIX:Ljava/lang/String; = "jgit://builtin/"

.field public static final CHARACTER_ENCODING:Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CHARSET:Ljava/nio/charset/Charset;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CHERRY_PICK_HEAD:Ljava/lang/String; = "CHERRY_PICK_HEAD"

.field public static final COMMIT_EDITMSG:Ljava/lang/String; = "COMMIT_EDITMSG"

.field public static final CONFIG:Ljava/lang/String; = "config"

.field public static final DEFAULT_REMOTE_NAME:Ljava/lang/String; = "origin"

.field public static final DOT_BUNDLE_EXT:Ljava/lang/String; = ".bundle"

.field public static final DOT_GIT:Ljava/lang/String; = ".git"

.field public static final DOT_GIT_ATTRIBUTES:Ljava/lang/String; = ".gitattributes"

.field public static final DOT_GIT_EXT:Ljava/lang/String; = ".git"

.field public static final DOT_GIT_IGNORE:Ljava/lang/String; = ".gitignore"

.field public static final DOT_GIT_MODULES:Ljava/lang/String; = ".gitmodules"

.field public static final EMPTY_BLOB_ID:Lorg/eclipse/jgit/lib/ObjectId;

.field public static final EMPTY_TREE_ID:Lorg/eclipse/jgit/lib/ObjectId;

.field private static final ENCODED_TYPE_BLOB:[B

.field private static final ENCODED_TYPE_COMMIT:[B

.field private static final ENCODED_TYPE_TAG:[B

.field private static final ENCODED_TYPE_TREE:[B

.field public static final FETCH_HEAD:Ljava/lang/String; = "FETCH_HEAD"

.field public static final GITDIR:Ljava/lang/String; = "gitdir: "

.field public static final GITIGNORE_FILENAME:Ljava/lang/String; = ".gitignore"

.field public static final GIT_ALTERNATE_OBJECT_DIRECTORIES_KEY:Ljava/lang/String; = "GIT_ALTERNATE_OBJECT_DIRECTORIES"

.field public static final GIT_AUTHOR_EMAIL_KEY:Ljava/lang/String; = "GIT_AUTHOR_EMAIL"

.field public static final GIT_AUTHOR_NAME_KEY:Ljava/lang/String; = "GIT_AUTHOR_NAME"

.field public static final GIT_CEILING_DIRECTORIES_KEY:Ljava/lang/String; = "GIT_CEILING_DIRECTORIES"

.field public static final GIT_COMMITTER_EMAIL_KEY:Ljava/lang/String; = "GIT_COMMITTER_EMAIL"

.field public static final GIT_COMMITTER_NAME_KEY:Ljava/lang/String; = "GIT_COMMITTER_NAME"

.field public static final GIT_CONFIG_NOSYSTEM_KEY:Ljava/lang/String; = "GIT_CONFIG_NOSYSTEM"

.field public static final GIT_DIR_KEY:Ljava/lang/String; = "GIT_DIR"

.field public static final GIT_INDEX_FILE_KEY:Ljava/lang/String; = "GIT_INDEX_FILE"

.field public static final GIT_OBJECT_DIRECTORY_KEY:Ljava/lang/String; = "GIT_OBJECT_DIRECTORY"

.field public static final GIT_WORK_TREE_KEY:Ljava/lang/String; = "GIT_WORK_TREE"

.field private static final HASH_FUNCTION:Ljava/lang/String; = "SHA-1"

.field public static final HEAD:Ljava/lang/String; = "HEAD"

.field public static final HOOKS:Ljava/lang/String; = "hooks"

.field public static final INFO_ALTERNATES:Ljava/lang/String; = "info/alternates"

.field public static final INFO_ATTRIBUTES:Ljava/lang/String; = "info/attributes"

.field public static final INFO_EXCLUDE:Ljava/lang/String; = "info/exclude"

.field public static final INFO_HTTP_ALTERNATES:Ljava/lang/String; = "info/http-alternates"

.field public static final INFO_REFS:Ljava/lang/String; = "info/refs"

.field public static final LOCK_SUFFIX:Ljava/lang/String; = ".lock"

.field public static final LOGS:Ljava/lang/String; = "logs"

.field public static final MASTER:Ljava/lang/String; = "master"

.field public static final MERGE_HEAD:Ljava/lang/String; = "MERGE_HEAD"

.field public static final MERGE_MSG:Ljava/lang/String; = "MERGE_MSG"

.field public static final MODULES:Ljava/lang/String; = "modules"

.field public static final OBJECTS:Ljava/lang/String; = "objects"

.field public static final OBJECT_ID_LENGTH:I = 0x14

.field public static final OBJECT_ID_STRING_LENGTH:I = 0x28

.field public static final OBJ_BAD:I = -0x1

.field public static final OBJ_BLOB:I = 0x3

.field public static final OBJ_COMMIT:I = 0x1

.field public static final OBJ_EXT:I = 0x0

.field public static final OBJ_OFS_DELTA:I = 0x6

.field public static final OBJ_REF_DELTA:I = 0x7

.field public static final OBJ_TAG:I = 0x4

.field public static final OBJ_TREE:I = 0x2

.field public static final OBJ_TYPE_5:I = 0x5

.field public static final ORIG_HEAD:Ljava/lang/String; = "ORIG_HEAD"

.field public static final OS_USER_DIR:Ljava/lang/String; = "user.dir"

.field public static final OS_USER_NAME_KEY:Ljava/lang/String; = "user.name"

.field public static final PACKED_REFS:Ljava/lang/String; = "packed-refs"

.field public static final PACK_SIGNATURE:[B

.field public static final REFTABLE:Ljava/lang/String; = "reftable"

.field public static final REVERT_HEAD:Ljava/lang/String; = "REVERT_HEAD"

.field public static final R_HEADS:Ljava/lang/String; = "refs/heads/"

.field public static final R_NOTES:Ljava/lang/String; = "refs/notes/"

.field public static final R_NOTES_COMMITS:Ljava/lang/String; = "refs/notes/commits"

.field public static final R_REFS:Ljava/lang/String; = "refs/"

.field public static final R_REMOTES:Ljava/lang/String; = "refs/remotes/"

.field public static final R_STASH:Ljava/lang/String; = "refs/stash"

.field public static final R_TAGS:Ljava/lang/String; = "refs/tags/"

.field public static final SHALLOW:Ljava/lang/String; = "shallow"

.field public static final SIGNED_OFF_BY_TAG:Ljava/lang/String; = "Signed-off-by: "

.field public static final SQUASH_MSG:Ljava/lang/String; = "SQUASH_MSG"

.field public static final STASH:Ljava/lang/String; = "stash"

.field public static final TABLES_LIST:Ljava/lang/String; = "tables.list"

.field public static final TYPE_BLOB:Ljava/lang/String; = "blob"

.field public static final TYPE_COMMIT:Ljava/lang/String; = "commit"

.field public static final TYPE_TAG:Ljava/lang/String; = "tag"

.field public static final TYPE_TREE:Ljava/lang/String; = "tree"

.field public static final UNKNOWN_USER_DEFAULT:Ljava/lang/String; = "unknown-user"

.field public static final XDG_CONFIG_HOME:Ljava/lang/String; = "XDG_CONFIG_HOME"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "commit"

    .line 91
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/Constants;->ENCODED_TYPE_COMMIT:[B

    const-string v0, "blob"

    .line 93
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/Constants;->ENCODED_TYPE_BLOB:[B

    const-string v0, "tree"

    .line 95
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/Constants;->ENCODED_TYPE_TREE:[B

    const-string v0, "tag"

    .line 97
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/Constants;->ENCODED_TYPE_TAG:[B

    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 195
    fill-array-data v0, :array_5e

    sput-object v0, Lorg/eclipse/jgit/lib/Constants;->PACK_SIGNATURE:[B

    .line 683
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0}, Ljava/security/MessageDigest;->getDigestLength()I

    move-result v0

    const/16 v1, 0x14

    if-ne v1, v0, :cond_51

    .line 685
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    sput-object v0, Lorg/eclipse/jgit/lib/Constants;->CHARSET:Ljava/nio/charset/Charset;

    .line 686
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/Constants;->CHARACTER_ENCODING:Ljava/lang/String;

    const-string v0, "e69de29bb2d1d6434b8b29ae775ad8c2e48c5391"

    .line 724
    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 723
    sput-object v0, Lorg/eclipse/jgit/lib/Constants;->EMPTY_BLOB_ID:Lorg/eclipse/jgit/lib/ObjectId;

    const-string v0, "4b825dc642cb6eb9a060e54bf8d69288fbee4904"

    .line 732
    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 731
    sput-object v0, Lorg/eclipse/jgit/lib/Constants;->EMPTY_TREE_ID:Lorg/eclipse/jgit/lib/ObjectId;

    return-void

    .line 684
    :cond_51
    new-instance v0, Ljava/lang/LinkageError;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->incorrectOBJECT_ID_LENGTH:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/LinkageError;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :array_5e
    .array-data 1
        0x50t
        0x41t
        0x43t
        0x4bt
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 741
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decodeTypeString(Lorg/eclipse/jgit/lib/AnyObjectId;[BBLorg/eclipse/jgit/util/MutableInteger;)I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 570
    :try_start_0
    iget v0, p3, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    .line 571
    aget-byte v1, p1, v0

    const/16 v2, 0x6f

    const/16 v3, 0x62

    if-eq v1, v3, :cond_b5

    const/16 v3, 0x63

    const/16 v4, 0x74

    if-eq v1, v3, :cond_7b

    if-ne v1, v4, :cond_6f

    add-int/lit8 v1, v0, 0x1

    .line 593
    aget-byte v1, p1, v1

    const/16 v2, 0x61

    if-eq v1, v2, :cond_50

    const/16 v2, 0x72

    if-ne v1, v2, :cond_44

    add-int/lit8 v1, v0, 0x2

    .line 602
    aget-byte v1, p1, v1

    const/16 v2, 0x65

    if-ne v1, v2, :cond_38

    add-int/lit8 v1, v0, 0x3

    .line 603
    aget-byte v1, p1, v1

    if-ne v1, v2, :cond_38

    add-int/lit8 v1, v0, 0x4

    .line 604
    aget-byte p1, p1, v1

    if-ne p1, p2, :cond_38

    add-int/lit8 v0, v0, 0x5

    .line 606
    iput v0, p3, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    const/4 p0, 0x2

    return p0

    .line 605
    :cond_38
    new-instance p1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidType:Ljava/lang/String;

    invoke-direct {p1, p0, p2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    throw p1

    .line 610
    :cond_44
    new-instance p1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidType:Ljava/lang/String;

    invoke-direct {p1, p0, p2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    throw p1

    :cond_50
    add-int/lit8 v1, v0, 0x2

    .line 595
    aget-byte v1, p1, v1

    const/16 v2, 0x67

    if-ne v1, v2, :cond_63

    add-int/lit8 v1, v0, 0x3

    .line 596
    aget-byte p1, p1, v1

    if-ne p1, p2, :cond_63

    const/4 p1, 0x4

    add-int/2addr v0, p1

    .line 598
    iput v0, p3, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    return p1

    .line 597
    :cond_63
    new-instance p1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidType:Ljava/lang/String;

    invoke-direct {p1, p0, p2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    throw p1

    .line 614
    :cond_6f
    new-instance p1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidType:Ljava/lang/String;

    invoke-direct {p1, p0, p2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    throw p1

    :cond_7b
    add-int/lit8 v1, v0, 0x1

    .line 582
    aget-byte v1, p1, v1

    if-ne v1, v2, :cond_a9

    add-int/lit8 v1, v0, 0x2

    .line 583
    aget-byte v1, p1, v1

    const/16 v2, 0x6d

    if-ne v1, v2, :cond_a9

    add-int/lit8 v1, v0, 0x3

    .line 584
    aget-byte v1, p1, v1

    if-ne v1, v2, :cond_a9

    add-int/lit8 v1, v0, 0x4

    .line 585
    aget-byte v1, p1, v1

    const/16 v2, 0x69

    if-ne v1, v2, :cond_a9

    add-int/lit8 v1, v0, 0x5

    .line 586
    aget-byte v1, p1, v1

    if-ne v1, v4, :cond_a9

    add-int/lit8 v1, v0, 0x6

    .line 587
    aget-byte p1, p1, v1

    if-ne p1, p2, :cond_a9

    add-int/lit8 v0, v0, 0x7

    .line 589
    iput v0, p3, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    const/4 p0, 0x1

    return p0

    .line 588
    :cond_a9
    new-instance p1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidType:Ljava/lang/String;

    invoke-direct {p1, p0, p2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    throw p1

    :cond_b5
    add-int/lit8 v1, v0, 0x1

    .line 573
    aget-byte v1, p1, v1

    const/16 v4, 0x6c

    if-ne v1, v4, :cond_d5

    add-int/lit8 v1, v0, 0x2

    .line 574
    aget-byte v1, p1, v1

    if-ne v1, v2, :cond_d5

    add-int/lit8 v1, v0, 0x3

    .line 575
    aget-byte v1, p1, v1

    if-ne v1, v3, :cond_d5

    add-int/lit8 v1, v0, 0x4

    .line 576
    aget-byte p1, p1, v1

    if-ne p1, p2, :cond_d5

    add-int/lit8 v0, v0, 0x5

    .line 578
    iput v0, p3, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    const/4 p0, 0x3

    return p0

    .line 577
    :cond_d5
    new-instance p1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidType:Ljava/lang/String;

    invoke-direct {p1, p0, p2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    throw p1
    :try_end_e1
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_e1} :catch_e1

    :catch_e1
    move-exception p1

    .line 617
    new-instance p2, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 618
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidType:Ljava/lang/String;

    .line 617
    invoke-direct {p2, p0, p3}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 619
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/errors/CorruptObjectException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 620
    throw p2
.end method

.method public static encode(Ljava/lang/String;)[B
    .registers 4

    .line 669
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, p0}, Ljava/nio/charset/Charset;->encode(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 670
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    .line 671
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v1

    if-nez v1, :cond_1e

    .line 672
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    .line 673
    array-length v2, v1

    if-ne v2, v0, :cond_1e

    return-object v1

    .line 677
    :cond_1e
    new-array v0, v0, [B

    .line 678
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public static encodeASCII(J)[B
    .registers 2

    .line 633
    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static encodeASCII(Ljava/lang/String;)[B
    .registers 6

    .line 649
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    new-array v1, v0, [B

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    :goto_8
    if-gez v0, :cond_b

    return-object v1

    .line 651
    :cond_b
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x7f

    if-gt v3, v4, :cond_19

    int-to-byte v3, v3

    .line 654
    aput-byte v3, v1, v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 653
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->notASCIIString:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static encodedTypeString(I)[B
    .registers 5

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2e

    const/4 v1, 0x2

    if-eq p0, v1, :cond_2b

    const/4 v1, 0x3

    if-eq p0, v1, :cond_28

    const/4 v1, 0x4

    if-ne p0, v1, :cond_f

    .line 539
    sget-object p0, Lorg/eclipse/jgit/lib/Constants;->ENCODED_TYPE_TAG:[B

    return-object p0

    .line 541
    :cond_f
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 542
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->badObjectType:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v0, v3

    .line 541
    invoke-static {v2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 537
    :cond_28
    sget-object p0, Lorg/eclipse/jgit/lib/Constants;->ENCODED_TYPE_BLOB:[B

    return-object p0

    .line 535
    :cond_2b
    sget-object p0, Lorg/eclipse/jgit/lib/Constants;->ENCODED_TYPE_TREE:[B

    return-object p0

    .line 533
    :cond_2e
    sget-object p0, Lorg/eclipse/jgit/lib/Constants;->ENCODED_TYPE_COMMIT:[B

    return-object p0
.end method

.method public static newMessageDigest()Ljava/security/MessageDigest;
    .registers 6

    const-string v0, "SHA-1"

    .line 492
    :try_start_2
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0
    :try_end_6
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_2 .. :try_end_6} :catch_7

    return-object v0

    :catch_7
    move-exception v1

    .line 494
    new-instance v2, Ljava/lang/RuntimeException;

    .line 495
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->requiredHashFunctionNotAvailable:Ljava/lang/String;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    .line 494
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method public static typeString(I)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2e

    const/4 v1, 0x2

    if-eq p0, v1, :cond_2b

    const/4 v1, 0x3

    if-eq p0, v1, :cond_28

    const/4 v1, 0x4

    if-ne p0, v1, :cond_f

    const-string p0, "tag"

    return-object p0

    .line 516
    :cond_f
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 517
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->badObjectType:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v0, v3

    .line 516
    invoke-static {v2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_28
    const-string p0, "blob"

    return-object p0

    :cond_2b
    const-string p0, "tree"

    return-object p0

    :cond_2e
    const-string p0, "commit"

    return-object p0
.end method
