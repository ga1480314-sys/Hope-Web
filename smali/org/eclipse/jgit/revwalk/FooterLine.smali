###### Class org.eclipse.jgit.revwalk.FooterLine (org.eclipse.jgit.revwalk.FooterLine)
.class public final Lorg/eclipse/jgit/revwalk/FooterLine;
.super Ljava/lang/Object;
.source "FooterLine.java"


# instance fields
.field private final buffer:[B

.field private final enc:Ljava/nio/charset/Charset;

.field private final keyEnd:I

.field private final keyStart:I

.field private final valEnd:I

.field private final valStart:I


# direct methods
.method constructor <init>([BLjava/nio/charset/Charset;IIII)V
    .registers 7

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->buffer:[B

    .line 42
    iput-object p2, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->enc:Ljava/nio/charset/Charset;

    .line 43
    iput p3, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->keyStart:I

    .line 44
    iput p4, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->keyEnd:I

    .line 45
    iput p5, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->valStart:I

    .line 46
    iput p6, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->valEnd:I

    return-void
.end method


# virtual methods
.method public getEmailAddress()Ljava/lang/String;
    .registers 5

    .line 107
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->buffer:[B

    iget v1, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->valStart:I

    const/16 v2, 0x3c

    invoke-static {v0, v1, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v0

    .line 108
    iget v1, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->valEnd:I

    const/4 v2, 0x0

    if-gt v1, v0, :cond_27

    .line 109
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->buffer:[B

    iget v1, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->valStart:I

    const/16 v3, 0x40

    invoke-static {v0, v1, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v0

    .line 110
    iget v1, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->valStart:I

    if-ge v1, v0, :cond_26

    iget v1, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->valEnd:I

    if-ge v0, v1, :cond_26

    .line 111
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/FooterLine;->getValue()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_26
    return-object v2

    .line 114
    :cond_27
    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->buffer:[B

    const/16 v3, 0x3e

    invoke-static {v1, v0, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BIC)I

    move-result v1

    .line 115
    iget v3, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->valEnd:I

    if-ge v3, v1, :cond_34

    return-object v2

    .line 117
    :cond_34
    iget-object v2, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->enc:Ljava/nio/charset/Charset;

    iget-object v3, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->buffer:[B

    add-int/lit8 v1, v1, -0x1

    invoke-static {v2, v3, v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .registers 5

    .line 80
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->enc:Ljava/nio/charset/Charset;

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->buffer:[B

    iget v2, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->keyStart:I

    iget v3, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->keyEnd:I

    invoke-static {v0, v1, v2, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .registers 5

    .line 93
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->enc:Ljava/nio/charset/Charset;

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->buffer:[B

    iget v2, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->valStart:I

    iget v3, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->valEnd:I

    invoke-static {v0, v1, v2, v3}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public matches(Lorg/eclipse/jgit/revwalk/FooterKey;)Z
    .registers 8

    .line 57
    iget-object p1, p1, Lorg/eclipse/jgit/revwalk/FooterKey;->raw:[B

    .line 58
    array-length v0, p1

    .line 59
    iget v1, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->keyStart:I

    .line 60
    iget v2, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->keyEnd:I

    sub-int/2addr v2, v1

    const/4 v3, 0x0

    if-eq v2, v0, :cond_c

    return v3

    :cond_c
    move v2, v3

    :goto_d
    if-lt v2, v0, :cond_11

    const/4 p1, 0x1

    return p1

    .line 63
    :cond_11
    iget-object v4, p0, Lorg/eclipse/jgit/revwalk/FooterLine;->buffer:[B

    add-int/lit8 v5, v1, 0x1

    aget-byte v1, v4, v1

    const/16 v4, 0x41

    if-gt v4, v1, :cond_22

    const/16 v4, 0x5a

    if-gt v1, v4, :cond_22

    add-int/lit8 v1, v1, 0x20

    int-to-byte v1, v1

    :cond_22
    add-int/lit8 v4, v2, 0x1

    .line 66
    aget-byte v2, p1, v2

    if-eq v1, v2, :cond_29

    return v3

    :cond_29
    move v2, v4

    move v1, v5

    goto :goto_d
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/FooterLine;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/FooterLine;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
