###### Class org.eclipse.jgit.lib.ObjectChecker (org.eclipse.jgit.lib.ObjectChecker)
.class public Lorg/eclipse/jgit/lib/ObjectChecker;
.super Ljava/lang/Object;
.source "ObjectChecker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;
    }
.end annotation


# static fields
.field public static final author:[B

.field public static final committer:[B

.field private static final dotGitmodules:[B

.field public static final encoding:[B

.field public static final object:[B

.field public static final parent:[B

.field public static final tag:[B

.field public static final tagger:[B

.field public static final tree:[B

.field public static final type:[B


# instance fields
.field private allowInvalidPersonIdent:Z

.field private final bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

.field private errors:Ljava/util/EnumSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumSet<",
            "Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;",
            ">;"
        }
    .end annotation
.end field

.field private final gitsubmodules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/GitmoduleEntry;",
            ">;"
        }
    .end annotation
.end field

.field private macosx:Z

.field private skipList:Lorg/eclipse/jgit/lib/ObjectIdSet;

.field private final tempId:Lorg/eclipse/jgit/lib/MutableObjectId;

.field private windows:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "tree "

    .line 84
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->tree:[B

    const-string v0, "parent "

    .line 87
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->parent:[B

    const-string v0, "author "

    .line 90
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->author:[B

    const-string v0, "committer "

    .line 93
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->committer:[B

    const-string v0, "encoding "

    .line 96
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->encoding:[B

    const-string v0, "object "

    .line 99
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->object:[B

    const-string v0, "type "

    .line 102
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->type:[B

    const-string v0, "tag "

    .line 105
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->tag:[B

    const-string v0, "tagger "

    .line 108
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->tagger:[B

    const-string v0, ".gitmodules"

    .line 111
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->dotGitmodules:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 174
    new-instance v0, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->tempId:Lorg/eclipse/jgit/lib/MutableObjectId;

    .line 175
    new-instance v0, Lorg/eclipse/jgit/util/MutableInteger;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/MutableInteger;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    .line 177
    const-class v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-static {v0}, Ljava/util/EnumSet;->allOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->errors:Ljava/util/EnumSet;

    .line 183
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->gitsubmodules:Ljava/util/List;

    return-void
.end method

.method private checkId([B)Z
    .registers 6

    .line 361
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iget v0, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    const/4 v1, 0x0

    .line 363
    :try_start_5
    iget-object v2, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->tempId:Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-virtual {v2, p1, v0}, Lorg/eclipse/jgit/lib/MutableObjectId;->fromString([BI)V
    :try_end_a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_a} :catch_22

    add-int/lit8 v0, v0, 0x28

    .line 370
    aget-byte v2, p1, v0

    const/16 v3, 0xa

    if-ne v2, v3, :cond_19

    .line 371
    iget-object p1, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p1, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    return v1

    .line 374
    :cond_19
    iget-object v2, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    iput p1, v2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    return v1

    .line 365
    :catch_22
    iget-object v2, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    iput p1, v2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    return v1
.end method

.method private checkNotWindowsDevice([BIILorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 15
    .param p4    # Lorg/eclipse/jgit/lib/AnyObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 956
    aget-byte v0, p1, p2

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result v0

    const/16 v1, 0x61

    const/16 v2, 0x75

    const/16 v3, 0x2e

    const/4 v4, 0x3

    if-eq v0, v1, :cond_132

    const/16 v1, 0x63

    const/4 v5, 0x0

    const/16 v6, 0x6e

    const/4 v7, 0x4

    const/4 v8, 0x1

    if-eq v0, v1, :cond_c2

    const/16 v1, 0x70

    const/16 v9, 0x6c

    if-eq v0, v9, :cond_7c

    if-eq v0, v6, :cond_51

    if-eq v0, v1, :cond_24

    goto/16 :goto_15d

    :cond_24
    sub-int/2addr p3, p2

    if-lt p3, v4, :cond_15d

    add-int/lit8 v0, p2, 0x1

    .line 1010
    aget-byte v0, p1, v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result v0

    const/16 v1, 0x72

    if-ne v0, v1, :cond_15d

    add-int/lit8 v0, p2, 0x2

    .line 1011
    aget-byte v0, p1, v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result v0

    if-ne v0, v6, :cond_15d

    if-eq p3, v4, :cond_44

    add-int/2addr p2, v4

    .line 1012
    aget-byte p1, p1, p2

    if-ne p1, v3, :cond_15d

    .line 1013
    :cond_44
    sget-object p1, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->WIN32_BAD_NAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 1014
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidNamePrn:Ljava/lang/String;

    .line 1013
    invoke-direct {p0, p1, p4, p2}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    goto/16 :goto_15d

    :cond_51
    sub-int/2addr p3, p2

    if-lt p3, v4, :cond_15d

    add-int/lit8 v0, p2, 0x1

    .line 1000
    aget-byte v0, p1, v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result v0

    if-ne v0, v2, :cond_15d

    add-int/lit8 v0, p2, 0x2

    .line 1001
    aget-byte v0, p1, v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result v0

    if-ne v0, v9, :cond_15d

    if-eq p3, v4, :cond_6f

    add-int/2addr p2, v4

    .line 1002
    aget-byte p1, p1, p2

    if-ne p1, v3, :cond_15d

    .line 1003
    :cond_6f
    sget-object p1, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->WIN32_BAD_NAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 1004
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidNameNul:Ljava/lang/String;

    .line 1003
    invoke-direct {p0, p1, p4, p2}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    goto/16 :goto_15d

    :cond_7c
    sub-int/2addr p3, p2

    if-lt p3, v7, :cond_15d

    add-int/lit8 v0, p2, 0x1

    .line 988
    aget-byte v0, p1, v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result v0

    if-ne v0, v1, :cond_15d

    add-int/lit8 v0, p2, 0x2

    .line 989
    aget-byte v0, p1, v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result v0

    const/16 v1, 0x74

    if-ne v0, v1, :cond_15d

    add-int/lit8 v0, p2, 0x3

    .line 990
    aget-byte v1, p1, v0

    invoke-static {v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->isPositiveDigit(B)Z

    move-result v1

    if-eqz v1, :cond_15d

    if-eq p3, v7, :cond_a6

    add-int/2addr p2, v7

    .line 991
    aget-byte p2, p1, p2

    if-ne p2, v3, :cond_15d

    .line 992
    :cond_a6
    sget-object p2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->WIN32_BAD_NAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 993
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidNameLpt:Ljava/lang/String;

    new-array v1, v8, [Ljava/lang/Object;

    .line 994
    aget-byte p1, p1, v0

    int-to-char p1, p1

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    aput-object p1, v1, v5

    .line 992
    invoke-static {p3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p4, p1}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    goto/16 :goto_15d

    :cond_c2
    sub-int/2addr p3, p2

    const/16 v0, 0x6f

    if-lt p3, v4, :cond_ee

    add-int/lit8 v1, p2, 0x2

    .line 969
    aget-byte v1, p1, v1

    invoke-static {v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result v1

    if-ne v1, v6, :cond_ee

    add-int/lit8 v1, p2, 0x1

    .line 970
    aget-byte v1, p1, v1

    invoke-static {v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result v1

    if-ne v1, v0, :cond_ee

    if-eq p3, v4, :cond_e3

    add-int/lit8 v1, p2, 0x3

    .line 971
    aget-byte v1, p1, v1

    if-ne v1, v3, :cond_ee

    .line 972
    :cond_e3
    sget-object v1, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->WIN32_BAD_NAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 973
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidNameCon:Ljava/lang/String;

    .line 972
    invoke-direct {p0, v1, p4, v2}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    :cond_ee
    if-lt p3, v7, :cond_15d

    add-int/lit8 v1, p2, 0x2

    .line 976
    aget-byte v1, p1, v1

    invoke-static {v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result v1

    const/16 v2, 0x6d

    if-ne v1, v2, :cond_15d

    add-int/lit8 v1, p2, 0x1

    .line 977
    aget-byte v1, p1, v1

    invoke-static {v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result v1

    if-ne v1, v0, :cond_15d

    add-int/lit8 v0, p2, 0x3

    .line 978
    aget-byte v1, p1, v0

    invoke-static {v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->isPositiveDigit(B)Z

    move-result v1

    if-eqz v1, :cond_15d

    if-eq p3, v7, :cond_117

    add-int/2addr p2, v7

    .line 979
    aget-byte p2, p1, p2

    if-ne p2, v3, :cond_15d

    .line 980
    :cond_117
    sget-object p2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->WIN32_BAD_NAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 981
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidNameCom:Ljava/lang/String;

    new-array v1, v8, [Ljava/lang/Object;

    .line 982
    aget-byte p1, p1, v0

    int-to-char p1, p1

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    aput-object p1, v1, v5

    .line 980
    invoke-static {p3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p4, p1}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    goto :goto_15d

    :cond_132
    sub-int/2addr p3, p2

    if-lt p3, v4, :cond_15d

    add-int/lit8 v0, p2, 0x1

    .line 959
    aget-byte v0, p1, v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result v0

    if-ne v0, v2, :cond_15d

    add-int/lit8 v0, p2, 0x2

    .line 960
    aget-byte v0, p1, v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result v0

    const/16 v1, 0x78

    if-ne v0, v1, :cond_15d

    if-eq p3, v4, :cond_152

    add-int/2addr p2, v4

    .line 961
    aget-byte p1, p1, p2

    if-ne p1, v3, :cond_15d

    .line 962
    :cond_152
    sget-object p1, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->WIN32_BAD_NAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 963
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidNameAux:Ljava/lang/String;

    .line 962
    invoke-direct {p0, p1, p4, p2}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    :cond_15d
    :goto_15d
    return-void
.end method

.method private checkPathSegment2([BIILorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 12
    .param p4    # Lorg/eclipse/jgit/lib/AnyObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    if-ne p2, p3, :cond_e

    .line 798
    sget-object p1, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->EMPTY_NAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectNameZeroLength:Ljava/lang/String;

    invoke-direct {p0, p1, p4, p2}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    return-void

    .line 802
    :cond_e
    aget-byte v0, p1, p2

    const/16 v1, 0x2e

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_80

    sub-int v0, p3, p2

    if-eq v0, v3, :cond_74

    const/4 v4, 0x2

    if-eq v0, v4, :cond_62

    const/4 v4, 0x4

    if-eq v0, v4, :cond_42

    if-le v0, v4, :cond_9d

    add-int/lit8 v0, p2, 0x1

    .line 821
    invoke-static {p1, v0, p3}, Lorg/eclipse/jgit/lib/ObjectChecker;->isNormalizedGit([BII)Z

    move-result v0

    if-eqz v0, :cond_9d

    .line 822
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->HAS_DOTGIT:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 823
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidName:Ljava/lang/String;

    new-array v5, v3, [Ljava/lang/Object;

    .line 824
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v2

    .line 822
    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v0, p4, v4}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    goto :goto_9d

    :cond_42
    add-int/lit8 v0, p2, 0x1

    .line 814
    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->isGit([BI)Z

    move-result v0

    if-eqz v0, :cond_9d

    .line 815
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->HAS_DOTGIT:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 816
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidName:Ljava/lang/String;

    new-array v5, v3, [Ljava/lang/Object;

    .line 817
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v2

    .line 815
    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v0, p4, v4}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    goto :goto_9d

    :cond_62
    add-int/lit8 v0, p2, 0x1

    .line 808
    aget-byte v0, p1, v0

    if-ne v0, v1, :cond_9d

    .line 809
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->HAS_DOTDOT:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 810
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectNameDotDot:Ljava/lang/String;

    .line 809
    invoke-direct {p0, v0, p4, v4}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    goto :goto_9d

    .line 805
    :cond_74
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->HAS_DOT:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectNameDot:Ljava/lang/String;

    invoke-direct {p0, v0, p4, v4}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    goto :goto_9d

    .line 827
    :cond_80
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/lib/ObjectChecker;->isGitTilde1([BII)Z

    move-result v0

    if-eqz v0, :cond_9d

    .line 828
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->HAS_DOTGIT:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 829
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidName:Ljava/lang/String;

    new-array v5, v3, [Ljava/lang/Object;

    .line 830
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v2

    .line 828
    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v0, p4, v4}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 832
    :cond_9d
    :goto_9d
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->macosx:Z

    if-eqz v0, :cond_be

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/ObjectChecker;->isMacHFSGit([BIILorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-eqz v0, :cond_be

    .line 833
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->HAS_DOTGIT:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 834
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidNameIgnorableUnicode:Ljava/lang/String;

    new-array v5, v3, [Ljava/lang/Object;

    .line 835
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v2

    .line 833
    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v0, p4, v4}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 838
    :cond_be
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->windows:Z

    if-eqz v0, :cond_ee

    add-int/lit8 v0, p3, -0x1

    .line 840
    aget-byte v4, p1, v0

    const/16 v5, 0x20

    if-eq v4, v5, :cond_cc

    if-ne v4, v1, :cond_e6

    .line 841
    :cond_cc
    sget-object v1, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->WIN32_BAD_NAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 842
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidNameEnd:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    .line 843
    aget-byte v0, p1, v0

    int-to-char v0, v0

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    aput-object v0, v3, v2

    .line 841
    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, p4, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    :cond_e6
    sub-int v0, p3, p2

    const/4 v1, 0x3

    if-lt v0, v1, :cond_ee

    .line 846
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkNotWindowsDevice([BIILorg/eclipse/jgit/lib/AnyObjectId;)V

    :cond_ee
    return-void
.end method

.method private checkPersonIdent([BLorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 6
    .param p2    # Lorg/eclipse/jgit/lib/AnyObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 380
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->allowInvalidPersonIdent:Z

    if-eqz v0, :cond_f

    .line 381
    iget-object p2, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iget v0, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    iput p1, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    return-void

    .line 385
    :cond_f
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iget v0, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    const/16 v1, 0x3c

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v0

    .line 386
    iget-object v2, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iget v2, v2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    if-eq v0, v2, :cond_ed

    add-int/lit8 v2, v0, -0x1

    aget-byte v2, p1, v2

    if-eq v2, v1, :cond_27

    goto/16 :goto_ed

    :cond_27
    const/16 v1, 0x3e

    .line 392
    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v2

    if-eq v2, v0, :cond_d7

    add-int/lit8 v0, v2, -0x1

    .line 393
    aget-byte v0, p1, v0

    if-eq v0, v1, :cond_37

    goto/16 :goto_d7

    .line 398
    :cond_37
    array-length v0, p1

    if-eq v2, v0, :cond_c1

    aget-byte v0, p1, v2

    const/16 v1, 0x20

    if-eq v0, v1, :cond_42

    goto/16 :goto_c1

    :cond_42
    add-int/lit8 v2, v2, 0x1

    .line 405
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    invoke-static {p1, v2, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I

    .line 406
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iget v0, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    if-eq v2, v0, :cond_ab

    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iget v0, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    array-length v2, p1

    if-eq v0, v2, :cond_ab

    .line 407
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iget v0, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    aget-byte v0, p1, v0

    if-eq v0, v1, :cond_5f

    goto :goto_ab

    .line 413
    :cond_5f
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iget v0, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    add-int/lit8 v0, v0, 0x1

    .line 414
    iget-object v1, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I

    .line 415
    iget-object v1, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iget v1, v1, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    if-ne v0, v1, :cond_86

    .line 416
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->BAD_TIMEZONE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectBadTimezone:Ljava/lang/String;

    invoke-direct {p0, v0, p2, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 417
    iget-object p2, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iget v0, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    iput p1, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    return-void

    .line 421
    :cond_86
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iget v0, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    .line 422
    aget-byte v1, p1, v0

    const/16 v2, 0xa

    if-ne v1, v2, :cond_97

    .line 423
    iget-object p1, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    goto :goto_aa

    .line 425
    :cond_97
    sget-object v1, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->BAD_TIMEZONE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectBadTimezone:Ljava/lang/String;

    invoke-direct {p0, v1, p2, v2}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 426
    iget-object p2, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    iput p1, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    :goto_aa
    return-void

    .line 408
    :cond_ab
    :goto_ab
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->BAD_DATE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectBadDate:Ljava/lang/String;

    invoke-direct {p0, v0, p2, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 409
    iget-object p2, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iget v0, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    iput p1, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    return-void

    .line 399
    :cond_c1
    :goto_c1
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->MISSING_SPACE_BEFORE_DATE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 400
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectBadDate:Ljava/lang/String;

    .line 399
    invoke-direct {p0, v0, p2, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 401
    iget-object p2, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iget v0, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    iput p1, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    return-void

    .line 394
    :cond_d7
    :goto_d7
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->BAD_EMAIL:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectBadEmail:Ljava/lang/String;

    invoke-direct {p0, v0, p2, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 395
    iget-object p2, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iget v0, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    iput p1, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    return-void

    .line 387
    :cond_ed
    :goto_ed
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->MISSING_EMAIL:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectMissingEmail:Ljava/lang/String;

    invoke-direct {p0, v0, p2, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 388
    iget-object p2, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iget v0, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    invoke-static {p1, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    iput p1, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    return-void
.end method

.method private checkTruncatedIgnorableUTF8([BIILorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 8
    .param p4    # Lorg/eclipse/jgit/lib/AnyObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    add-int/lit8 v0, p2, 0x2

    const/4 v1, 0x1

    if-lt v0, p3, :cond_1e

    .line 939
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->BAD_UTF8:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 940
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidNameInvalidUtf8:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    .line 941
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/lib/ObjectChecker;->toHexString([BII)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v1, p2

    .line 939
    invoke-static {v2, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p4, p1}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    return p2

    :cond_1e
    return v1
.end method

.method private static duplicateName([BII)Z
    .registers 14

    .line 537
    array-length v0, p0

    add-int/lit8 v1, p2, 0x1

    add-int/lit8 v1, v1, 0x14

    :goto_5
    const/4 v2, 0x0

    move v9, v2

    :goto_7
    if-lt v1, v0, :cond_a

    return v2

    :cond_a
    add-int/lit8 v7, v1, 0x1

    .line 544
    aget-byte v1, p0, v1

    const/16 v3, 0x20

    if-ne v3, v1, :cond_37

    move v1, v7

    :goto_13
    if-ne v1, v0, :cond_16

    return v2

    :cond_16
    add-int/lit8 v10, v1, 0x1

    .line 555
    aget-byte v1, p0, v1

    if-nez v1, :cond_35

    add-int/lit8 v1, v7, 0x1

    if-ne v1, v10, :cond_21

    return v2

    :cond_21
    add-int/lit8 v8, v10, -0x1

    move-object v3, p0

    move v4, p1

    move v5, p2

    move-object v6, p0

    .line 562
    invoke-static/range {v3 .. v9}, Lorg/eclipse/jgit/util/Paths;->compareSameName([BII[BIII)I

    move-result v1

    if-gez v1, :cond_2e

    return v2

    :cond_2e
    if-nez v1, :cond_32

    const/4 p0, 0x1

    return p0

    :cond_32
    add-int/lit8 v1, v10, 0x14

    goto :goto_5

    :cond_35
    move v1, v10

    goto :goto_13

    :cond_37
    shl-int/lit8 v3, v9, 0x3

    add-int/lit8 v1, v1, -0x30

    add-int v9, v3, v1

    move v1, v7

    goto :goto_7
.end method

.method private idFor(I[B)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 5
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 709
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->skipList:Lorg/eclipse/jgit/lib/ObjectIdSet;

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    .line 710
    :try_start_5
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;-><init>()V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_17

    .line 711
    :try_start_a
    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;->idFor(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_12

    .line 712
    :try_start_e
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;->close()V

    return-object p1

    :catchall_12
    move-exception v1

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;->close()V

    throw v1
    :try_end_17
    .catchall {:try_start_e .. :try_end_17} :catchall_17

    :catchall_17
    move-exception p1

    if-eqz v1, :cond_20

    if-eq v1, p1, :cond_1f

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1f
    move-object p1, v1

    :cond_20
    throw p1

    :cond_21
    return-object v1
.end method

.method private static isGit([BI)Z
    .registers 4

    .line 1037
    aget-byte v0, p0, p1

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result v0

    const/16 v1, 0x67

    if-ne v0, v1, :cond_24

    add-int/lit8 v0, p1, 0x1

    .line 1038
    aget-byte v0, p0, v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result v0

    const/16 v1, 0x69

    if-ne v0, v1, :cond_24

    add-int/lit8 p1, p1, 0x2

    .line 1039
    aget-byte p0, p0, p1

    invoke-static {p0}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result p0

    const/16 p1, 0x74

    if-ne p0, p1, :cond_24

    const/4 p0, 0x1

    return p0

    :cond_24
    const/4 p0, 0x0

    return p0
.end method

.method private static isGitTilde1([BII)Z
    .registers 5

    sub-int/2addr p2, p1

    const/4 v0, 0x5

    const/4 v1, 0x0

    if-eq p2, v0, :cond_6

    return v1

    .line 1143
    :cond_6
    aget-byte p2, p0, p1

    invoke-static {p2}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result p2

    const/16 v0, 0x67

    if-ne p2, v0, :cond_3a

    add-int/lit8 p2, p1, 0x1

    aget-byte p2, p0, p2

    invoke-static {p2}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result p2

    const/16 v0, 0x69

    if-ne p2, v0, :cond_3a

    add-int/lit8 p2, p1, 0x2

    .line 1144
    aget-byte p2, p0, p2

    invoke-static {p2}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result p2

    const/16 v0, 0x74

    if-ne p2, v0, :cond_3a

    add-int/lit8 p2, p1, 0x3

    aget-byte p2, p0, p2

    const/16 v0, 0x7e

    if-ne p2, v0, :cond_3a

    add-int/lit8 p1, p1, 0x4

    .line 1145
    aget-byte p0, p0, p1

    const/16 p1, 0x31

    if-ne p0, p1, :cond_3a

    const/4 p0, 0x1

    return p0

    :cond_3a
    return v1
.end method

.method private isGitmodules([BIILorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 9
    .param p4    # Lorg/eclipse/jgit/lib/AnyObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    sub-int v0, p3, p2

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-ge v0, v1, :cond_8

    return v2

    .line 1075
    :cond_8
    sget-object v1, Lorg/eclipse/jgit/lib/ObjectChecker;->dotGitmodules:[B

    array-length v3, v1

    if-ne v0, v3, :cond_14

    .line 1076
    invoke-static {p1, p2, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_29

    .line 1077
    :cond_14
    iget-boolean v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->macosx:Z

    if-eqz v0, :cond_1e

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/ObjectChecker;->isMacHFSGitmodules([BIILorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p4

    if-nez p4, :cond_29

    .line 1078
    :cond_1e
    iget-boolean p4, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->windows:Z

    if-eqz p4, :cond_2b

    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/lib/ObjectChecker;->isNTFSGitmodules([BII)Z

    move-result p1

    if-nez p1, :cond_29

    goto :goto_2b

    :cond_29
    const/4 p1, 0x1

    return p1

    :cond_2b
    :goto_2b
    return v2
.end method

.method private static isInvalidOnWindows(B)Z
    .registers 3

    const/16 v0, 0x22

    const/4 v1, 0x1

    if-eq p0, v0, :cond_2a

    const/16 v0, 0x2a

    if-eq p0, v0, :cond_2a

    const/16 v0, 0x3a

    if-eq p0, v0, :cond_2a

    const/16 v0, 0x3c

    if-eq p0, v0, :cond_2a

    const/16 v0, 0x5c

    if-eq p0, v0, :cond_2a

    const/16 v0, 0x7c

    if-eq p0, v0, :cond_2a

    const/16 v0, 0x3e

    if-eq p0, v0, :cond_2a

    const/16 v0, 0x3f

    if-eq p0, v0, :cond_2a

    if-gt v1, p0, :cond_28

    const/16 v0, 0x1f

    if-gt p0, v0, :cond_28

    return v1

    :cond_28
    const/4 p0, 0x0

    return p0

    :cond_2a
    return v1
.end method

.method private isMacHFSGit([BIILorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 12
    .param p4    # Lorg/eclipse/jgit/lib/AnyObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    const/4 v0, 0x4

    new-array v5, v0, [B

    .line 927
    fill-array-data v5, :array_10

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v6, p4

    .line 928
    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/lib/ObjectChecker;->isMacHFSPath([BII[BLorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    return p1

    :array_10
    .array-data 1
        0x2et
        0x67t
        0x69t
        0x74t
    .end array-data
.end method

.method private isMacHFSGitmodules([BIILorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 11
    .param p4    # Lorg/eclipse/jgit/lib/AnyObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 933
    sget-object v4, Lorg/eclipse/jgit/lib/ObjectChecker;->dotGitmodules:[B

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/lib/ObjectChecker;->isMacHFSPath([BII[BLorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    return p1
.end method

.method private isMacHFSPath([BII[BLorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 12
    .param p5    # Lorg/eclipse/jgit/lib/AnyObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_3
    const/4 v3, 0x1

    if-lt p2, p3, :cond_d

    .line 919
    array-length p1, p4

    if-ne v1, p1, :cond_c

    if-eqz v2, :cond_c

    return v3

    :cond_c
    return v0

    .line 858
    :cond_d
    aget-byte v4, p1, p2

    const/16 v5, -0x1e

    if-eq v4, v5, :cond_43

    const/16 v5, -0x11

    if-eq v4, v5, :cond_2a

    .line 911
    array-length v3, p4

    if-ne v1, v3, :cond_1b

    return v0

    :cond_1b
    add-int/lit8 p2, p2, 0x1

    .line 914
    invoke-static {v4}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result v3

    add-int/lit8 v4, v1, 0x1

    aget-byte v1, p4, v1

    if-eq v3, v1, :cond_28

    return v0

    :cond_28
    move v1, v4

    goto :goto_3

    .line 899
    :cond_2a
    invoke-direct {p0, p1, p2, p3, p5}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkTruncatedIgnorableUTF8([BIILorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-nez v2, :cond_31

    return v0

    :cond_31
    add-int/lit8 v2, p2, 0x1

    .line 903
    aget-byte v2, p1, v2

    const/16 v4, -0x45

    if-ne v2, v4, :cond_42

    add-int/lit8 v2, p2, 0x2

    .line 904
    aget-byte v2, p1, v2

    const/16 v4, -0x41

    if-ne v2, v4, :cond_42

    goto :goto_6a

    :cond_42
    return v0

    .line 860
    :cond_43
    invoke-direct {p0, p1, p2, p3, p5}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkTruncatedIgnorableUTF8([BIILorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-nez v2, :cond_4a

    return v0

    :cond_4a
    add-int/lit8 v2, p2, 0x1

    .line 863
    aget-byte v2, p1, v2

    const/16 v4, -0x80

    if-eq v2, v4, :cond_5f

    const/16 v4, -0x7f

    if-eq v2, v4, :cond_57

    return v0

    :cond_57
    add-int/lit8 v2, p2, 0x2

    .line 882
    aget-byte v2, p1, v2

    packed-switch v2, :pswitch_data_6e

    return v0

    :cond_5f
    add-int/lit8 v2, p2, 0x2

    .line 865
    aget-byte v2, p1, v2

    packed-switch v2, :pswitch_data_7e

    packed-switch v2, :pswitch_data_8a

    return v0

    :goto_6a
    :pswitch_6a
    add-int/lit8 p2, p2, 0x3

    move v2, v3

    goto :goto_3

    :pswitch_data_6e
    .packed-switch -0x56
        :pswitch_6a
        :pswitch_6a
        :pswitch_6a
        :pswitch_6a
        :pswitch_6a
        :pswitch_6a
    .end packed-switch

    :pswitch_data_7e
    .packed-switch -0x74
        :pswitch_6a
        :pswitch_6a
        :pswitch_6a
        :pswitch_6a
    .end packed-switch

    :pswitch_data_8a
    .packed-switch -0x56
        :pswitch_6a
        :pswitch_6a
        :pswitch_6a
        :pswitch_6a
        :pswitch_6a
    .end packed-switch
.end method

.method private isNTFSGitmodules([BII)Z
    .registers 11

    sub-int v0, p3, p2

    const/16 v1, 0xb

    if-ne v0, v1, :cond_d

    .line 1096
    sget-object p3, Lorg/eclipse/jgit/lib/ObjectChecker;->dotGitmodules:[B

    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/lib/ObjectChecker;->matchLowerCase([BI[B)Z

    move-result p1

    return p1

    :cond_d
    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eq v0, v1, :cond_13

    return v2

    :cond_13
    const/4 v0, 0x7

    new-array v0, v0, [B

    .line 1104
    fill-array-data v0, :array_6a

    .line 1105
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->matchLowerCase([BI[B)Z

    move-result v0

    const/16 v1, 0x7e

    const/4 v3, 0x6

    if-eqz v0, :cond_24

    add-int/2addr p2, v3

    goto :goto_36

    :cond_24
    new-array v0, v3, [B

    .line 1108
    fill-array-data v0, :array_72

    move v4, v2

    :goto_2a
    if-lt v4, v3, :cond_2d

    goto :goto_36

    .line 1110
    :cond_2d
    aget-byte v5, p1, p2

    invoke-static {v5}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result v5

    int-to-byte v5, v5

    if-ne v5, v1, :cond_5f

    :goto_36
    sub-int v0, p3, p2

    const/4 v3, 0x2

    if-ge v0, v3, :cond_3c

    return v2

    .line 1124
    :cond_3c
    aget-byte v0, p1, p2

    if-eq v0, v1, :cond_41

    return v2

    :cond_41
    const/4 v0, 0x1

    add-int/2addr p2, v0

    .line 1128
    aget-byte v1, p1, p2

    const/16 v3, 0x31

    if-lt v1, v3, :cond_5e

    const/16 v3, 0x39

    if-le v1, v3, :cond_4e

    goto :goto_5e

    :cond_4e
    add-int/2addr p2, v0

    :goto_4f
    if-ne p2, p3, :cond_52

    return v0

    .line 1133
    :cond_52
    aget-byte v1, p1, p2

    const/16 v4, 0x30

    if-lt v1, v4, :cond_5e

    if-le v1, v3, :cond_5b

    goto :goto_5e

    :cond_5b
    add-int/lit8 p2, p2, 0x1

    goto :goto_4f

    :cond_5e
    :goto_5e
    return v2

    .line 1114
    :cond_5f
    aget-byte v6, v0, v4

    if-eq v5, v6, :cond_64

    return v2

    :cond_64
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 p2, p2, 0x1

    goto :goto_2a

    nop

    :array_6a
    .array-data 1
        0x67t
        0x69t
        0x74t
        0x6dt
        0x6ft
        0x64t
        0x7et
    .end array-data

    :array_72
    .array-data 1
        0x67t
        0x69t
        0x37t
        0x65t
        0x62t
        0x61t
    .end array-data
.end method

.method private static isNormalizedGit([BII)Z
    .registers 10

    .line 1149
    invoke-static {p0, p1}, Lorg/eclipse/jgit/lib/ObjectChecker;->isGit([BI)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    move v2, v1

    move v3, v2

    :goto_b
    add-int/lit8 v4, p1, 0x2

    if-lt v4, p2, :cond_10

    goto :goto_21

    .line 1154
    :cond_10
    aget-byte v5, p0, p2

    const/16 v6, 0x2e

    if-ne v5, v6, :cond_19

    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    :cond_19
    const/16 v6, 0x20

    if-ne v5, v6, :cond_21

    move v3, v0

    :goto_1e
    add-int/lit8 p2, p2, -0x1

    goto :goto_b

    :cond_21
    :goto_21
    if-ne p2, v4, :cond_28

    if-eq v2, v0, :cond_27

    if-eqz v3, :cond_28

    :cond_27
    return v0

    :cond_28
    return v1
.end method

.method private static isPositiveDigit(B)Z
    .registers 2

    const/16 v0, 0x31

    if-gt v0, p0, :cond_a

    const/16 v0, 0x39

    if-gt p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private match([B[B)Z
    .registers 4

    .line 1167
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iget v0, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    invoke-static {p1, v0, p2}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result p1

    if-gez p1, :cond_c

    const/4 p1, 0x0

    return p1

    .line 1171
    :cond_c
    iget-object p2, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iput p1, p2, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    const/4 p1, 0x1

    return p1
.end method

.method private matchLowerCase([BI[B)Z
    .registers 8

    .line 1082
    array-length v0, p3

    add-int/2addr v0, p2

    array-length v1, p1

    const/4 v2, 0x0

    if-le v0, v1, :cond_7

    return v2

    :cond_7
    move v0, v2

    .line 1085
    :goto_8
    array-length v1, p3

    if-lt v0, v1, :cond_d

    const/4 p1, 0x1

    return p1

    .line 1086
    :cond_d
    aget-byte v1, p1, p2

    invoke-static {v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->toLower(B)C

    move-result v1

    aget-byte v3, p3, v0

    if-eq v1, v3, :cond_18

    return v2

    :cond_18
    add-int/lit8 v0, v0, 0x1

    add-int/lit8 p2, p2, 0x1

    goto :goto_8
.end method

.method private normalize([BII)Ljava/lang/String;
    .registers 4

    .line 1213
    invoke-static {p1, p2, p3}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 1214
    iget-boolean p2, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->macosx:Z

    if-eqz p2, :cond_14

    sget-object p2, Ljava/text/Normalizer$Form;->NFC:Ljava/text/Normalizer$Form;

    invoke-static {p1, p2}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p1

    :cond_14
    return-object p1
.end method

.method private report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V
    .registers 5
    .param p2    # Lorg/eclipse/jgit/lib/AnyObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 719
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->errors:Ljava/util/EnumSet;

    invoke-virtual {v0, p1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    if-eqz p2, :cond_14

    .line 720
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->skipList:Lorg/eclipse/jgit/lib/ObjectIdSet;

    if-eqz v0, :cond_14

    invoke-interface {v0, p2}, Lorg/eclipse/jgit/lib/ObjectIdSet;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-nez v0, :cond_22

    :cond_14
    if-eqz p2, :cond_1c

    .line 722
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    invoke-direct {v0, p1, p2, p3}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    throw v0

    .line 724
    :cond_1c
    new-instance p1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    invoke-direct {p1, p3}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_22
    return-void
.end method

.method private scanPathSegment([BIILorg/eclipse/jgit/lib/AnyObjectId;)I
    .registers 8
    .param p4    # Lorg/eclipse/jgit/lib/AnyObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    :goto_0
    if-lt p2, p3, :cond_3

    return p2

    .line 685
    :cond_3
    aget-byte v0, p1, p2

    if-nez v0, :cond_8

    return p2

    :cond_8
    const/16 v1, 0x2f

    if-ne v0, v1, :cond_17

    .line 690
    sget-object v1, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->FULL_PATHNAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 691
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectNameContainsSlash:Ljava/lang/String;

    .line 690
    invoke-direct {p0, v1, p4, v2}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 693
    :cond_17
    iget-boolean v1, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->windows:Z

    if-eqz v1, :cond_59

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->isInvalidOnWindows(B)Z

    move-result v1

    if-eqz v1, :cond_59

    const/16 p1, 0x1f

    const/4 p2, 0x0

    const/4 p3, 0x1

    if-le v0, p1, :cond_3f

    .line 695
    new-instance p1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 696
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p4

    iget-object p4, p4, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectNameContainsChar:Ljava/lang/String;

    new-array p3, p3, [Ljava/lang/Object;

    .line 697
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    aput-object v0, p3, p2

    .line 695
    invoke-static {p4, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 699
    :cond_3f
    new-instance p1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 700
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p4

    iget-object p4, p4, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectNameContainsByte:Ljava/lang/String;

    new-array p3, p3, [Ljava/lang/Object;

    and-int/lit16 v0, v0, 0xff

    .line 701
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p3, p2

    .line 699
    invoke-static {p4, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_59
    add-int/lit8 p2, p2, 0x1

    goto :goto_0
.end method

.method private static toHexString([BII)Ljava/lang/String;
    .registers 7

    .line 948
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_7
    if-lt p1, p2, :cond_e

    .line 951
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_e
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    .line 950
    aget-byte v2, p0, p1

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "%02x"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    goto :goto_7
.end method

.method private static toLower(B)C
    .registers 2

    const/16 v0, 0x41

    if-gt v0, p0, :cond_c

    const/16 v0, 0x5a

    if-gt p0, v0, :cond_c

    add-int/lit8 p0, p0, 0x20

    int-to-char p0, p0

    return p0

    :cond_c
    int-to-char p0, p0

    return p0
.end method


# virtual methods
.method public check(I[B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 313
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/lib/ObjectChecker;->idFor(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {p0, v0, p1, p2}, Lorg/eclipse/jgit/lib/ObjectChecker;->check(Lorg/eclipse/jgit/lib/AnyObjectId;I[B)V

    return-void
.end method

.method public check(Lorg/eclipse/jgit/lib/AnyObjectId;I[B)V
    .registers 7
    .param p1    # Lorg/eclipse/jgit/lib/AnyObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    const/4 v0, 0x1

    if-eq p2, v0, :cond_3f

    const/4 v1, 0x2

    if-eq p2, v1, :cond_3b

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-eq p2, v1, :cond_29

    const/4 v1, 0x4

    if-eq p2, v1, :cond_25

    .line 354
    sget-object p3, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->UNKNOWN_TYPE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 355
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidType2:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    .line 356
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v0, v2

    .line 354
    invoke-static {v1, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p3, p1, p2}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    goto :goto_42

    .line 339
    :cond_25
    invoke-virtual {p0, p1, p3}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkTag(Lorg/eclipse/jgit/lib/AnyObjectId;[B)V

    goto :goto_42

    .line 345
    :cond_29
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectChecker;->newBlobObjectChecker()Lorg/eclipse/jgit/lib/BlobObjectChecker;

    move-result-object p2

    if-nez p2, :cond_33

    .line 347
    invoke-virtual {p0, p3}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkBlob([B)V

    goto :goto_42

    .line 349
    :cond_33
    array-length v0, p3

    invoke-interface {p2, p3, v2, v0}, Lorg/eclipse/jgit/lib/BlobObjectChecker;->update([BII)V

    .line 350
    invoke-interface {p2, p1}, Lorg/eclipse/jgit/lib/BlobObjectChecker;->endBlob(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_42

    .line 342
    :cond_3b
    invoke-virtual {p0, p1, p3}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkTree(Lorg/eclipse/jgit/lib/AnyObjectId;[B)V

    goto :goto_42

    .line 336
    :cond_3f
    invoke-virtual {p0, p1, p3}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkCommit(Lorg/eclipse/jgit/lib/AnyObjectId;[B)V

    :goto_42
    return-void
.end method

.method public checkBlob([B)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    return-void
.end method

.method public checkCommit(Lorg/eclipse/jgit/lib/AnyObjectId;[B)V
    .registers 5
    .param p1    # Lorg/eclipse/jgit/lib/AnyObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 455
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    const/4 v1, 0x0

    iput v1, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    .line 457
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->tree:[B

    invoke-direct {p0, p2, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->match([B[B)Z

    move-result v0

    if-nez v0, :cond_19

    .line 458
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->MISSING_TREE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectNotreeHeader:Ljava/lang/String;

    invoke-direct {p0, v0, p1, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    goto :goto_2a

    .line 459
    :cond_19
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkId([B)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 460
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->BAD_TREE_SHA1:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidTree:Ljava/lang/String;

    invoke-direct {p0, v0, p1, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 463
    :cond_2a
    :goto_2a
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->parent:[B

    invoke-direct {p0, p2, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->match([B[B)Z

    move-result v0

    if-nez v0, :cond_61

    .line 470
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->author:[B

    invoke-direct {p0, p2, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->match([B[B)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 471
    invoke-direct {p0, p2, p1}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkPersonIdent([BLorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_49

    .line 473
    :cond_3e
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->MISSING_AUTHOR:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectNoAuthor:Ljava/lang/String;

    invoke-direct {p0, v0, p1, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 476
    :goto_49
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->committer:[B

    invoke-direct {p0, p2, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->match([B[B)Z

    move-result v0

    if-eqz v0, :cond_55

    .line 477
    invoke-direct {p0, p2, p1}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkPersonIdent([BLorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_60

    .line 479
    :cond_55
    sget-object p2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->MISSING_COMMITTER:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 480
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectNoCommitter:Ljava/lang/String;

    .line 479
    invoke-direct {p0, p2, p1, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    :goto_60
    return-void

    .line 464
    :cond_61
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkId([B)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 465
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->BAD_PARENT_SHA1:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 466
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidParent:Ljava/lang/String;

    .line 465
    invoke-direct {p0, v0, p1, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    goto :goto_2a
.end method

.method public checkCommit([B)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 439
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/lib/ObjectChecker;->idFor(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkCommit(Lorg/eclipse/jgit/lib/AnyObjectId;[B)V

    return-void
.end method

.method public checkPath(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 741
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    const/4 v0, 0x0

    .line 742
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkPath([BII)V

    return-void
.end method

.method public checkPath([BII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    move v0, p2

    :goto_1
    if-lt p2, p3, :cond_7

    .line 770
    invoke-virtual {p0, p1, v0, p3}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkPathSegment([BII)V

    return-void

    .line 765
    :cond_7
    aget-byte v1, p1, p2

    const/16 v2, 0x2f

    if-ne v1, v2, :cond_12

    .line 766
    invoke-virtual {p0, p1, v0, p2}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkPathSegment([BII)V

    add-int/lit8 v0, p2, 0x1

    :cond_12
    add-int/lit8 p2, p2, 0x1

    goto :goto_1
.end method

.method public checkPathSegment([BII)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 788
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->scanPathSegment([BIILorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v1

    if-ge v1, p3, :cond_18

    .line 789
    aget-byte v1, p1, v1

    if-eqz v1, :cond_c

    goto :goto_18

    .line 790
    :cond_c
    new-instance p1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 791
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectNameContainsNullByte:Ljava/lang/String;

    .line 790
    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 792
    :cond_18
    :goto_18
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkPathSegment2([BIILorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method

.method public checkTag(Lorg/eclipse/jgit/lib/AnyObjectId;[B)V
    .registers 5
    .param p1    # Lorg/eclipse/jgit/lib/AnyObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    .line 509
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    const/4 v1, 0x0

    iput v1, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    .line 510
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->object:[B

    invoke-direct {p0, p2, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->match([B[B)Z

    move-result v0

    if-nez v0, :cond_19

    .line 511
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->MISSING_OBJECT:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 512
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectNoObjectHeader:Ljava/lang/String;

    .line 511
    invoke-direct {p0, v0, p1, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    goto :goto_2a

    .line 513
    :cond_19
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkId([B)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 514
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->BAD_OBJECT_SHA1:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 515
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidObject:Ljava/lang/String;

    .line 514
    invoke-direct {p0, v0, p1, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 518
    :cond_2a
    :goto_2a
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->type:[B

    invoke-direct {p0, p2, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->match([B[B)Z

    move-result v0

    if-nez v0, :cond_3d

    .line 519
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->MISSING_TYPE_ENTRY:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 520
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectNoTypeHeader:Ljava/lang/String;

    .line 519
    invoke-direct {p0, v0, p1, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 522
    :cond_3d
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iget v1, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    invoke-static {p2, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v1

    iput v1, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    .line 524
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->tag:[B

    invoke-direct {p0, p2, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->match([B[B)Z

    move-result v0

    if-nez v0, :cond_5a

    .line 525
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->MISSING_TAG_ENTRY:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 526
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectNoTagHeader:Ljava/lang/String;

    .line 525
    invoke-direct {p0, v0, p1, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 528
    :cond_5a
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->bufPtr:Lorg/eclipse/jgit/util/MutableInteger;

    iget v1, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    invoke-static {p2, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v1

    iput v1, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    .line 530
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker;->tagger:[B

    invoke-direct {p0, p2, v0}, Lorg/eclipse/jgit/lib/ObjectChecker;->match([B[B)Z

    move-result v0

    if-eqz v0, :cond_6f

    .line 531
    invoke-direct {p0, p2, p1}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkPersonIdent([BLorg/eclipse/jgit/lib/AnyObjectId;)V

    :cond_6f
    return-void
.end method

.method public checkTag([B)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    const/4 v0, 0x4

    .line 493
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/lib/ObjectChecker;->idFor(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkTag(Lorg/eclipse/jgit/lib/AnyObjectId;[B)V

    return-void
.end method

.method public checkTree(Lorg/eclipse/jgit/lib/AnyObjectId;[B)V
    .registers 19
    .param p1    # Lorg/eclipse/jgit/lib/AnyObjectId;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v10, p2

    .line 599
    array-length v11, v10

    .line 602
    iget-boolean v2, v0, Lorg/eclipse/jgit/lib/ObjectChecker;->windows:Z

    if-nez v2, :cond_12

    iget-boolean v2, v0, Lorg/eclipse/jgit/lib/ObjectChecker;->macosx:Z

    if-eqz v2, :cond_10

    goto :goto_12

    :cond_10
    const/4 v2, 0x0

    goto :goto_17

    .line 603
    :cond_12
    :goto_12
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    :goto_17
    move-object v12, v2

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1c
    if-lt v2, v11, :cond_1f

    return-void

    :cond_1f
    const/4 v14, 0x0

    :goto_20
    if-eq v2, v11, :cond_11d

    add-int/lit8 v15, v2, 0x1

    .line 613
    aget-byte v2, v10, v2

    const/16 v6, 0x20

    if-ne v6, v2, :cond_f0

    .line 628
    invoke-static {v14}, Lorg/eclipse/jgit/lib/FileMode;->fromBits(I)Lorg/eclipse/jgit/lib/FileMode;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/FileMode;->getObjectType()I

    move-result v2

    const/4 v6, -0x1

    if-eq v2, v6, :cond_d6

    .line 635
    invoke-direct {v0, v10, v15, v11, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->scanPathSegment([BIILorg/eclipse/jgit/lib/AnyObjectId;)I

    move-result v9

    if-eq v9, v11, :cond_ca

    .line 636
    aget-byte v2, v10, v9

    if-nez v2, :cond_ca

    .line 640
    invoke-direct {v0, v10, v15, v9, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkPathSegment2([BIILorg/eclipse/jgit/lib/AnyObjectId;)V

    if-eqz v12, :cond_5a

    .line 642
    invoke-direct {v0, v10, v15, v9}, Lorg/eclipse/jgit/lib/ObjectChecker;->normalize([BII)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v12, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6b

    .line 643
    sget-object v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->DUPLICATE_ENTRIES:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 644
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectDuplicateEntryNames:Ljava/lang/String;

    .line 643
    invoke-direct {v0, v2, v1, v6}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    goto :goto_6b

    .line 646
    :cond_5a
    invoke-static {v10, v15, v9}, Lorg/eclipse/jgit/lib/ObjectChecker;->duplicateName([BII)Z

    move-result v2

    if-eqz v2, :cond_6b

    .line 647
    sget-object v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->DUPLICATE_ENTRIES:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 648
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectDuplicateEntryNames:Ljava/lang/String;

    .line 647
    invoke-direct {v0, v2, v1, v6}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    :cond_6b
    :goto_6b
    if-eqz v3, :cond_87

    move-object/from16 v2, p2

    move-object/from16 v6, p2

    move v7, v15

    move v8, v9

    move v13, v9

    move v9, v14

    .line 652
    invoke-static/range {v2 .. v9}, Lorg/eclipse/jgit/util/Paths;->compare([BIII[BIII)I

    move-result v2

    if-lez v2, :cond_88

    .line 656
    sget-object v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->TREE_NOT_SORTED:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 657
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectIncorrectSorting:Ljava/lang/String;

    .line 656
    invoke-direct {v0, v2, v1, v3}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    goto :goto_88

    :cond_87
    move v13, v9

    :cond_88
    :goto_88
    add-int/lit8 v2, v13, 0x15

    if-gt v2, v11, :cond_be

    .line 671
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    add-int/lit8 v4, v2, -0x14

    invoke-virtual {v3, v10, v4}, Lorg/eclipse/jgit/lib/ObjectId;->compareTo([BI)I

    move-result v3

    if-nez v3, :cond_a3

    .line 672
    sget-object v3, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->NULL_SHA1:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectZeroId:Ljava/lang/String;

    invoke-direct {v0, v3, v1, v5}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    :cond_a3
    if-eqz v1, :cond_b9

    .line 675
    invoke-direct {v0, v10, v15, v13, v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->isGitmodules([BIILorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    if-eqz v3, :cond_b9

    .line 676
    invoke-static {v10, v4}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([BI)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 677
    iget-object v4, v0, Lorg/eclipse/jgit/lib/ObjectChecker;->gitsubmodules:Ljava/util/List;

    new-instance v5, Lorg/eclipse/jgit/lib/GitmoduleEntry;

    invoke-direct {v5, v1, v3}, Lorg/eclipse/jgit/lib/GitmoduleEntry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_b9
    move v4, v13

    move v5, v14

    move v3, v15

    goto/16 :goto_1c

    .line 667
    :cond_be
    new-instance v1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 668
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectTruncatedInObjectId:Ljava/lang/String;

    .line 667
    invoke-direct {v1, v2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 637
    :cond_ca
    new-instance v1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 638
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectTruncatedInName:Ljava/lang/String;

    .line 637
    invoke-direct {v1, v2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 629
    :cond_d6
    new-instance v1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 630
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidMode2:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    .line 631
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x0

    aput-object v4, v3, v6

    .line 629
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_f0
    const/4 v6, 0x0

    const/16 v7, 0x30

    if-lt v2, v7, :cond_111

    const/16 v8, 0x37

    if-gt v2, v8, :cond_111

    if-nez v14, :cond_108

    if-ne v2, v7, :cond_108

    .line 621
    sget-object v7, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->ZERO_PADDED_FILEMODE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 622
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v8

    iget-object v8, v8, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidModeStartsZero:Ljava/lang/String;

    .line 621
    invoke-direct {v0, v7, v1, v8}, Lorg/eclipse/jgit/lib/ObjectChecker;->report(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    :cond_108
    shl-int/lit8 v7, v14, 0x3

    add-int/lit8 v2, v2, -0x30

    add-int v14, v7, v2

    move v2, v15

    goto/16 :goto_20

    .line 617
    :cond_111
    new-instance v1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 618
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidModeChar:Ljava/lang/String;

    .line 617
    invoke-direct {v1, v2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 610
    :cond_11d
    new-instance v1, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 611
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectTruncatedInMode:Ljava/lang/String;

    .line 610
    invoke-direct {v1, v2}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public checkTree([B)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CorruptObjectException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 583
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/lib/ObjectChecker;->idFor(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/lib/ObjectChecker;->checkTree(Lorg/eclipse/jgit/lib/AnyObjectId;[B)V

    return-void
.end method

.method public getGitsubmodules()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/GitmoduleEntry;",
            ">;"
        }
    .end annotation

    .line 1227
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->gitsubmodules:Ljava/util/List;

    return-object v0
.end method

.method public newBlobObjectChecker()Lorg/eclipse/jgit/lib/BlobObjectChecker;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public reset()V
    .registers 2

    .line 1242
    iget-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->gitsubmodules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public setAllowInvalidPersonIdent(Z)Lorg/eclipse/jgit/lib/ObjectChecker;
    .registers 2

    .line 265
    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->allowInvalidPersonIdent:Z

    return-object p0
.end method

.method public setAllowLeadingZeroFileMode(Z)Lorg/eclipse/jgit/lib/ObjectChecker;
    .registers 3

    .line 250
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->ZERO_PADDED_FILEMODE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/lib/ObjectChecker;->setIgnore(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Z)Lorg/eclipse/jgit/lib/ObjectChecker;

    move-result-object p1

    return-object p1
.end method

.method public setIgnore(Ljava/util/Set;)Lorg/eclipse/jgit/lib/ObjectChecker;
    .registers 3
    .param p1    # Ljava/util/Set;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;",
            ">;)",
            "Lorg/eclipse/jgit/lib/ObjectChecker;"
        }
    .end annotation

    .line 208
    const-class v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-static {v0}, Ljava/util/EnumSet;->allOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->errors:Ljava/util/EnumSet;

    if-eqz p1, :cond_d

    .line 210
    invoke-virtual {v0, p1}, Ljava/util/EnumSet;->removeAll(Ljava/util/Collection;)Z

    :cond_d
    return-object p0
.end method

.method public setIgnore(Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;Z)Lorg/eclipse/jgit/lib/ObjectChecker;
    .registers 3

    if-eqz p2, :cond_8

    .line 228
    iget-object p2, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->errors:Ljava/util/EnumSet;

    invoke-virtual {p2, p1}, Ljava/util/EnumSet;->remove(Ljava/lang/Object;)Z

    goto :goto_d

    .line 230
    :cond_8
    iget-object p2, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->errors:Ljava/util/EnumSet;

    invoke-virtual {p2, p1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :goto_d
    return-object p0
.end method

.method public setSafeForMacOS(Z)Lorg/eclipse/jgit/lib/ObjectChecker;
    .registers 2

    .line 294
    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->macosx:Z

    return-object p0
.end method

.method public setSafeForWindows(Z)Lorg/eclipse/jgit/lib/ObjectChecker;
    .registers 2

    .line 279
    iput-boolean p1, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->windows:Z

    return-object p0
.end method

.method public setSkipList(Lorg/eclipse/jgit/lib/ObjectIdSet;)Lorg/eclipse/jgit/lib/ObjectChecker;
    .registers 2
    .param p1    # Lorg/eclipse/jgit/lib/ObjectIdSet;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 195
    iput-object p1, p0, Lorg/eclipse/jgit/lib/ObjectChecker;->skipList:Lorg/eclipse/jgit/lib/ObjectIdSet;

    return-object p0
.end method

###### Class org.eclipse.jgit.lib.ObjectChecker.ErrorType (org.eclipse.jgit.lib.ObjectChecker$ErrorType)
.class public final enum Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;
.super Ljava/lang/Enum;
.source "ObjectChecker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/lib/ObjectChecker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ErrorType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum BAD_DATE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum BAD_EMAIL:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum BAD_OBJECT_SHA1:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum BAD_PARENT_SHA1:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum BAD_TIMEZONE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum BAD_TREE_SHA1:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum BAD_UTF8:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum DUPLICATE_ENTRIES:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum EMPTY_NAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum FULL_PATHNAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum GITMODULES_BLOB:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum GITMODULES_LARGE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum GITMODULES_NAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum GITMODULES_PARSE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum GITMODULES_PATH:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum GITMODULES_SYMLINK:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum GITMODULES_URL:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum HAS_DOT:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum HAS_DOTDOT:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum HAS_DOTGIT:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum MISSING_AUTHOR:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum MISSING_COMMITTER:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum MISSING_EMAIL:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum MISSING_OBJECT:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum MISSING_SPACE_BEFORE_DATE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum MISSING_TAG_ENTRY:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum MISSING_TREE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum MISSING_TYPE_ENTRY:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum NULL_SHA1:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum TREE_NOT_SORTED:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum UNKNOWN_TYPE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum WIN32_BAD_NAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

.field public static final enum ZERO_PADDED_FILEMODE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;


# direct methods
.method static constructor <clinit>()V
    .registers 35

    .line 119
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v1, "NULL_SHA1"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    .line 121
    sput-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->NULL_SHA1:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 122
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v3, "DUPLICATE_ENTRIES"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->DUPLICATE_ENTRIES:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 123
    new-instance v3, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v5, "TREE_NOT_SORTED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->TREE_NOT_SORTED:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 124
    new-instance v5, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v7, "ZERO_PADDED_FILEMODE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->ZERO_PADDED_FILEMODE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 125
    new-instance v7, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v9, "EMPTY_NAME"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->EMPTY_NAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 126
    new-instance v9, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v11, "FULL_PATHNAME"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->FULL_PATHNAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 127
    new-instance v11, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v13, "HAS_DOT"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->HAS_DOT:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 128
    new-instance v13, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v15, "HAS_DOTDOT"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->HAS_DOTDOT:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 129
    new-instance v15, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v14, "HAS_DOTGIT"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->HAS_DOTGIT:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 130
    new-instance v14, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v12, "BAD_OBJECT_SHA1"

    const/16 v10, 0x9

    invoke-direct {v14, v12, v10}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v14, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->BAD_OBJECT_SHA1:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 131
    new-instance v12, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v10, "BAD_PARENT_SHA1"

    const/16 v8, 0xa

    invoke-direct {v12, v10, v8}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v12, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->BAD_PARENT_SHA1:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 132
    new-instance v10, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v8, "BAD_TREE_SHA1"

    const/16 v6, 0xb

    invoke-direct {v10, v8, v6}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->BAD_TREE_SHA1:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 133
    new-instance v8, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v6, "MISSING_AUTHOR"

    const/16 v4, 0xc

    invoke-direct {v8, v6, v4}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->MISSING_AUTHOR:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 134
    new-instance v6, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v4, "MISSING_COMMITTER"

    const/16 v2, 0xd

    invoke-direct {v6, v4, v2}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->MISSING_COMMITTER:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 135
    new-instance v4, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v2, "MISSING_OBJECT"

    move-object/from16 v16, v6

    const/16 v6, 0xe

    invoke-direct {v4, v2, v6}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->MISSING_OBJECT:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 136
    new-instance v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v6, "MISSING_TREE"

    move-object/from16 v17, v4

    const/16 v4, 0xf

    invoke-direct {v2, v6, v4}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->MISSING_TREE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 137
    new-instance v6, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v4, "MISSING_TYPE_ENTRY"

    move-object/from16 v18, v2

    const/16 v2, 0x10

    invoke-direct {v6, v4, v2}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->MISSING_TYPE_ENTRY:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 138
    new-instance v4, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v2, "MISSING_TAG_ENTRY"

    move-object/from16 v19, v6

    const/16 v6, 0x11

    invoke-direct {v4, v2, v6}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->MISSING_TAG_ENTRY:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 139
    new-instance v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v6, "BAD_DATE"

    move-object/from16 v20, v4

    const/16 v4, 0x12

    invoke-direct {v2, v6, v4}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->BAD_DATE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 140
    new-instance v6, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v4, "BAD_EMAIL"

    move-object/from16 v21, v2

    const/16 v2, 0x13

    invoke-direct {v6, v4, v2}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->BAD_EMAIL:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 141
    new-instance v4, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v2, "BAD_TIMEZONE"

    move-object/from16 v22, v6

    const/16 v6, 0x14

    invoke-direct {v4, v2, v6}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->BAD_TIMEZONE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 142
    new-instance v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v6, "MISSING_EMAIL"

    move-object/from16 v23, v4

    const/16 v4, 0x15

    invoke-direct {v2, v6, v4}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->MISSING_EMAIL:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 143
    new-instance v6, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v4, "MISSING_SPACE_BEFORE_DATE"

    move-object/from16 v24, v2

    const/16 v2, 0x16

    invoke-direct {v6, v4, v2}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->MISSING_SPACE_BEFORE_DATE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 144
    new-instance v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v4, "GITMODULES_BLOB"

    move-object/from16 v25, v6

    const/16 v6, 0x17

    invoke-direct {v2, v4, v6}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->GITMODULES_BLOB:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 145
    new-instance v4, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v6, "GITMODULES_LARGE"

    move-object/from16 v26, v2

    const/16 v2, 0x18

    invoke-direct {v4, v6, v2}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->GITMODULES_LARGE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 146
    new-instance v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v6, "GITMODULES_NAME"

    move-object/from16 v27, v4

    const/16 v4, 0x19

    invoke-direct {v2, v6, v4}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->GITMODULES_NAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 147
    new-instance v4, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v6, "GITMODULES_PARSE"

    move-object/from16 v28, v2

    const/16 v2, 0x1a

    invoke-direct {v4, v6, v2}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->GITMODULES_PARSE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 148
    new-instance v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v6, "GITMODULES_PATH"

    move-object/from16 v29, v4

    const/16 v4, 0x1b

    invoke-direct {v2, v6, v4}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->GITMODULES_PATH:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 149
    new-instance v4, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v6, "GITMODULES_SYMLINK"

    move-object/from16 v30, v2

    const/16 v2, 0x1c

    invoke-direct {v4, v6, v2}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->GITMODULES_SYMLINK:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 150
    new-instance v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v6, "GITMODULES_URL"

    move-object/from16 v31, v4

    const/16 v4, 0x1d

    invoke-direct {v2, v6, v4}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->GITMODULES_URL:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 151
    new-instance v4, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v6, "UNKNOWN_TYPE"

    move-object/from16 v32, v2

    const/16 v2, 0x1e

    invoke-direct {v4, v6, v2}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->UNKNOWN_TYPE:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 153
    new-instance v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v6, "WIN32_BAD_NAME"

    move-object/from16 v33, v4

    const/16 v4, 0x1f

    invoke-direct {v2, v6, v4}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    .line 154
    sput-object v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->WIN32_BAD_NAME:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    .line 155
    new-instance v4, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const-string v6, "BAD_UTF8"

    move-object/from16 v34, v2

    const/16 v2, 0x20

    invoke-direct {v4, v6, v2}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->BAD_UTF8:Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const/16 v2, 0x21

    new-array v2, v2, [Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const/4 v6, 0x0

    aput-object v0, v2, v6

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const/4 v0, 0x2

    aput-object v3, v2, v0

    const/4 v0, 0x3

    aput-object v5, v2, v0

    const/4 v0, 0x4

    aput-object v7, v2, v0

    const/4 v0, 0x5

    aput-object v9, v2, v0

    const/4 v0, 0x6

    aput-object v11, v2, v0

    const/4 v0, 0x7

    aput-object v13, v2, v0

    const/16 v0, 0x8

    aput-object v15, v2, v0

    const/16 v0, 0x9

    aput-object v14, v2, v0

    const/16 v0, 0xa

    aput-object v12, v2, v0

    const/16 v0, 0xb

    aput-object v10, v2, v0

    const/16 v0, 0xc

    aput-object v8, v2, v0

    const/16 v0, 0xd

    aput-object v16, v2, v0

    const/16 v0, 0xe

    aput-object v17, v2, v0

    const/16 v0, 0xf

    aput-object v18, v2, v0

    const/16 v0, 0x10

    aput-object v19, v2, v0

    const/16 v0, 0x11

    aput-object v20, v2, v0

    const/16 v0, 0x12

    aput-object v21, v2, v0

    const/16 v0, 0x13

    aput-object v22, v2, v0

    const/16 v0, 0x14

    aput-object v23, v2, v0

    const/16 v0, 0x15

    aput-object v24, v2, v0

    const/16 v0, 0x16

    aput-object v25, v2, v0

    const/16 v0, 0x17

    aput-object v26, v2, v0

    const/16 v0, 0x18

    aput-object v27, v2, v0

    const/16 v0, 0x19

    aput-object v28, v2, v0

    const/16 v0, 0x1a

    aput-object v29, v2, v0

    const/16 v0, 0x1b

    aput-object v30, v2, v0

    const/16 v0, 0x1c

    aput-object v31, v2, v0

    const/16 v0, 0x1d

    aput-object v32, v2, v0

    const/16 v0, 0x1e

    aput-object v33, v2, v0

    const/16 v0, 0x1f

    aput-object v34, v2, v0

    const/16 v0, 0x20

    aput-object v4, v2, v0

    .line 118
    sput-object v2, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 118
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->ENUM$VALUES:[Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public getMessageId()Ljava/lang/String;
    .registers 6

    .line 160
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectChecker$ErrorType;->name()Ljava/lang/String;

    move-result-object v0

    .line 161
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v2, 0x0

    .line 162
    :goto_e
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v2, v3, :cond_19

    .line 170
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 163
    :cond_19
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5f

    if-eq v3, v4, :cond_29

    .line 165
    invoke-static {v3}, Lorg/eclipse/jgit/util/StringUtils;->toLowerCase(C)C

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_32

    :cond_29
    add-int/lit8 v2, v2, 0x1

    .line 167
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_32
    add-int/lit8 v2, v2, 0x1

    goto :goto_e
.end method
