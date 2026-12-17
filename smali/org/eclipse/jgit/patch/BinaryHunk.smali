###### Class org.eclipse.jgit.patch.BinaryHunk (org.eclipse.jgit.patch.BinaryHunk)
.class public Lorg/eclipse/jgit/patch/BinaryHunk;
.super Ljava/lang/Object;
.source "BinaryHunk.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/patch/BinaryHunk$Type;
    }
.end annotation


# static fields
.field private static final DELTA:[B

.field private static final LITERAL:[B


# instance fields
.field endOffset:I

.field private final file:Lorg/eclipse/jgit/patch/FileHeader;

.field private length:I

.field final startOffset:I

.field private type:Lorg/eclipse/jgit/patch/BinaryHunk$Type;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "literal "

    .line 23
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/BinaryHunk;->LITERAL:[B

    const-string v0, "delta "

    .line 25
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/patch/BinaryHunk;->DELTA:[B

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/patch/FileHeader;I)V
    .registers 3

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lorg/eclipse/jgit/patch/BinaryHunk;->file:Lorg/eclipse/jgit/patch/FileHeader;

    .line 52
    iput p2, p0, Lorg/eclipse/jgit/patch/BinaryHunk;->startOffset:I

    return-void
.end method


# virtual methods
.method public getBuffer()[B
    .registers 2

    .line 70
    iget-object v0, p0, Lorg/eclipse/jgit/patch/BinaryHunk;->file:Lorg/eclipse/jgit/patch/FileHeader;

    iget-object v0, v0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    return-object v0
.end method

.method public getEndOffset()I
    .registers 2

    .line 88
    iget v0, p0, Lorg/eclipse/jgit/patch/BinaryHunk;->endOffset:I

    return v0
.end method

.method public getFileHeader()Lorg/eclipse/jgit/patch/FileHeader;
    .registers 2

    .line 61
    iget-object v0, p0, Lorg/eclipse/jgit/patch/BinaryHunk;->file:Lorg/eclipse/jgit/patch/FileHeader;

    return-object v0
.end method

.method public getSize()I
    .registers 2

    .line 106
    iget v0, p0, Lorg/eclipse/jgit/patch/BinaryHunk;->length:I

    return v0
.end method

.method public getStartOffset()I
    .registers 2

    .line 79
    iget v0, p0, Lorg/eclipse/jgit/patch/BinaryHunk;->startOffset:I

    return v0
.end method

.method public getType()Lorg/eclipse/jgit/patch/BinaryHunk$Type;
    .registers 2

    .line 97
    iget-object v0, p0, Lorg/eclipse/jgit/patch/BinaryHunk;->type:Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    return-object v0
.end method

.method parseHunk(II)I
    .registers 7

    .line 110
    iget-object v0, p0, Lorg/eclipse/jgit/patch/BinaryHunk;->file:Lorg/eclipse/jgit/patch/FileHeader;

    iget-object v0, v0, Lorg/eclipse/jgit/patch/FileHeader;->buf:[B

    .line 112
    sget-object v1, Lorg/eclipse/jgit/patch/BinaryHunk;->LITERAL:[B

    invoke-static {v0, p1, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v2

    const/4 v3, 0x0

    if-ltz v2, :cond_1a

    .line 113
    sget-object v2, Lorg/eclipse/jgit/patch/BinaryHunk$Type;->LITERAL_DEFLATED:Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    iput-object v2, p0, Lorg/eclipse/jgit/patch/BinaryHunk;->type:Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    .line 114
    array-length v1, v1

    add-int/2addr v1, p1

    invoke-static {v0, v1, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I

    move-result v1

    iput v1, p0, Lorg/eclipse/jgit/patch/BinaryHunk;->length:I

    goto :goto_2e

    .line 116
    :cond_1a
    sget-object v1, Lorg/eclipse/jgit/patch/BinaryHunk;->DELTA:[B

    invoke-static {v0, p1, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->match([BI[B)I

    move-result v2

    if-ltz v2, :cond_45

    .line 117
    sget-object v2, Lorg/eclipse/jgit/patch/BinaryHunk$Type;->DELTA_DEFLATED:Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    iput-object v2, p0, Lorg/eclipse/jgit/patch/BinaryHunk;->type:Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    .line 118
    array-length v1, v1

    add-int/2addr v1, p1

    invoke-static {v0, v1, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->parseBase10([BILorg/eclipse/jgit/util/MutableInteger;)I

    move-result v1

    iput v1, p0, Lorg/eclipse/jgit/patch/BinaryHunk;->length:I

    .line 127
    :goto_2e
    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    :cond_32
    if-lt p1, p2, :cond_35

    goto :goto_44

    .line 134
    :cond_35
    aget-byte v1, v0, p1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_3d

    const/4 v1, 0x1

    goto :goto_3e

    :cond_3d
    const/4 v1, 0x0

    .line 135
    :goto_3e
    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result p1

    if-eqz v1, :cond_32

    :goto_44
    return p1

    :cond_45
    const/4 p1, -0x1

    return p1
.end method

###### Class org.eclipse.jgit.patch.BinaryHunk.Type (org.eclipse.jgit.patch.BinaryHunk$Type)
.class public final enum Lorg/eclipse/jgit/patch/BinaryHunk$Type;
.super Ljava/lang/Enum;
.source "BinaryHunk.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/patch/BinaryHunk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/patch/BinaryHunk$Type;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DELTA_DEFLATED:Lorg/eclipse/jgit/patch/BinaryHunk$Type;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/patch/BinaryHunk$Type;

.field public static final enum LITERAL_DEFLATED:Lorg/eclipse/jgit/patch/BinaryHunk$Type;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 29
    new-instance v0, Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    const-string v1, "LITERAL_DEFLATED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/patch/BinaryHunk$Type;-><init>(Ljava/lang/String;I)V

    .line 30
    sput-object v0, Lorg/eclipse/jgit/patch/BinaryHunk$Type;->LITERAL_DEFLATED:Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    .line 32
    new-instance v1, Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    const-string v3, "DELTA_DEFLATED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/patch/BinaryHunk$Type;-><init>(Ljava/lang/String;I)V

    .line 33
    sput-object v1, Lorg/eclipse/jgit/patch/BinaryHunk$Type;->DELTA_DEFLATED:Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 28
    sput-object v3, Lorg/eclipse/jgit/patch/BinaryHunk$Type;->ENUM$VALUES:[Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 28
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/patch/BinaryHunk$Type;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/patch/BinaryHunk$Type;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/patch/BinaryHunk$Type;->ENUM$VALUES:[Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/patch/BinaryHunk$Type;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
