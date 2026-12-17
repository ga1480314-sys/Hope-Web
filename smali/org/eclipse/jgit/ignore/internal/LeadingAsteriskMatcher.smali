###### Class org.eclipse.jgit.ignore.internal.LeadingAsteriskMatcher (org.eclipse.jgit.ignore.internal.LeadingAsteriskMatcher)
.class public Lorg/eclipse/jgit/ignore/internal/LeadingAsteriskMatcher;
.super Lorg/eclipse/jgit/ignore/internal/NameMatcher;
.source "LeadingAsteriskMatcher.java"


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/Character;Z)V
    .registers 5

    const/4 v0, 0x1

    .line 18
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/eclipse/jgit/ignore/internal/NameMatcher;-><init>(Ljava/lang/String;Ljava/lang/Character;ZZ)V

    .line 20
    iget-object p2, p0, Lorg/eclipse/jgit/ignore/internal/LeadingAsteriskMatcher;->subPattern:Ljava/lang/String;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Ljava/lang/String;->charAt(I)C

    move-result p2

    const/16 p3, 0x2a

    if-ne p2, p3, :cond_10

    return-void

    .line 21
    :cond_10
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 22
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Pattern must have leading asterisk: "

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
    .registers 9

    .line 29
    iget-object v0, p0, Lorg/eclipse/jgit/ignore/internal/LeadingAsteriskMatcher;->subPattern:Ljava/lang/String;

    .line 32
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-nez v1, :cond_b

    return v2

    :cond_b
    sub-int p2, p3, p2

    const/4 v3, 0x0

    if-le v1, p2, :cond_11

    return v3

    :cond_11
    sub-int/2addr p3, v2

    :goto_12
    if-gtz v1, :cond_15

    return v2

    .line 41
    :cond_15
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result p2

    .line 42
    invoke-virtual {p1, p3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq p2, v4, :cond_20

    return v3

    :cond_20
    add-int/lit8 v1, v1, -0x1

    add-int/lit8 p3, p3, -0x1

    goto :goto_12
.end method
