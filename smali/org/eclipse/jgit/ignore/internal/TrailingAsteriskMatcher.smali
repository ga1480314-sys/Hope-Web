###### Class org.eclipse.jgit.ignore.internal.TrailingAsteriskMatcher (org.eclipse.jgit.ignore.internal.TrailingAsteriskMatcher)
.class public Lorg/eclipse/jgit/ignore/internal/TrailingAsteriskMatcher;
.super Lorg/eclipse/jgit/ignore/internal/NameMatcher;
.source "TrailingAsteriskMatcher.java"


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/Character;Z)V
    .registers 5

    const/4 v0, 0x1

    .line 18
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/eclipse/jgit/ignore/internal/NameMatcher;-><init>(Ljava/lang/String;Ljava/lang/Character;ZZ)V

    .line 20
    iget-object p2, p0, Lorg/eclipse/jgit/ignore/internal/TrailingAsteriskMatcher;->subPattern:Ljava/lang/String;

    iget-object p3, p0, Lorg/eclipse/jgit/ignore/internal/TrailingAsteriskMatcher;->subPattern:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    sub-int/2addr p3, v0

    invoke-virtual {p2, p3}, Ljava/lang/String;->charAt(I)C

    move-result p2

    const/16 p3, 0x2a

    if-ne p2, p3, :cond_16

    return-void

    .line 21
    :cond_16
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 22
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Pattern must have trailing asterisk: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 21
    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public matches(Ljava/lang/String;II)Z
    .registers 10

    .line 29
    iget-object v0, p0, Lorg/eclipse/jgit/ignore/internal/TrailingAsteriskMatcher;->subPattern:Ljava/lang/String;

    .line 31
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-nez v1, :cond_b

    return v2

    :cond_b
    sub-int/2addr p3, p2

    const/4 v3, 0x0

    if-le v1, p3, :cond_10

    return v3

    :cond_10
    move p3, v3

    :goto_11
    if-lt p3, v1, :cond_14

    return v2

    .line 40
    :cond_14
    invoke-virtual {v0, p3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    add-int v5, p3, p2

    .line 41
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-eq v4, v5, :cond_21

    return v3

    :cond_21
    add-int/lit8 p3, p3, 0x1

    goto :goto_11
.end method
