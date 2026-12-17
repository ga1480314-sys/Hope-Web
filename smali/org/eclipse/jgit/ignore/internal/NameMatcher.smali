###### Class org.eclipse.jgit.ignore.internal.NameMatcher (org.eclipse.jgit.ignore.internal.NameMatcher)
.class public Lorg/eclipse/jgit/ignore/internal/NameMatcher;
.super Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;
.source "NameMatcher.java"


# instance fields
.field final beginning:Z

.field final slash:C

.field final subPattern:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/Character;ZZ)V
    .registers 6

    .line 28
    invoke-direct {p0, p1, p3}, Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;-><init>(Ljava/lang/String;Z)V

    .line 29
    invoke-static {p2}, Lorg/eclipse/jgit/ignore/internal/Strings;->getPathSeparator(Ljava/lang/Character;)C

    move-result p2

    iput-char p2, p0, Lorg/eclipse/jgit/ignore/internal/NameMatcher;->slash:C

    if-eqz p4, :cond_f

    .line 31
    invoke-static {p1}, Lorg/eclipse/jgit/ignore/internal/Strings;->deleteBackslash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 33
    :cond_f
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    const/4 p4, 0x1

    const/4 v0, 0x0

    if-nez p3, :cond_18

    goto :goto_1f

    :cond_18
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p3

    if-ne p3, p2, :cond_1f

    move v0, p4

    :cond_1f
    :goto_1f
    iput-boolean v0, p0, Lorg/eclipse/jgit/ignore/internal/NameMatcher;->beginning:Z

    if-nez v0, :cond_26

    .line 35
    iput-object p1, p0, Lorg/eclipse/jgit/ignore/internal/NameMatcher;->subPattern:Ljava/lang/String;

    goto :goto_2c

    .line 37
    :cond_26
    invoke-virtual {p1, p4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/ignore/internal/NameMatcher;->subPattern:Ljava/lang/String;

    :goto_2c
    return-void
.end method


# virtual methods
.method public matches(Ljava/lang/String;II)Z
    .registers 9

    .line 95
    iget-object v0, p0, Lorg/eclipse/jgit/ignore/internal/NameMatcher;->subPattern:Ljava/lang/String;

    .line 96
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr p3, p2

    const/4 v2, 0x0

    if-eq v1, p3, :cond_b

    return v2

    :cond_b
    move p3, v2

    :goto_c
    if-lt p3, v1, :cond_10

    const/4 p1, 0x1

    return p1

    .line 101
    :cond_10
    invoke-virtual {v0, p3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int v4, p3, p2

    .line 102
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v3, v4, :cond_1d

    return v2

    :cond_1d
    add-int/lit8 p3, p3, 0x1

    goto :goto_c
.end method

.method public matches(Ljava/lang/String;ZZ)Z
    .registers 9

    .line 47
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez v0, :cond_12

    .line 48
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    iget-char v4, p0, Lorg/eclipse/jgit/ignore/internal/NameMatcher;->slash:C

    if-ne v3, v4, :cond_12

    move v3, v1

    goto :goto_13

    :cond_12
    move v3, v2

    :goto_13
    if-eqz p3, :cond_47

    .line 53
    iget-char p3, p0, Lorg/eclipse/jgit/ignore/internal/NameMatcher;->slash:C

    add-int/lit8 v4, v0, -0x1

    invoke-virtual {p1, p3, v4}, Ljava/lang/String;->lastIndexOf(II)I

    move-result p3

    if-ne p3, v4, :cond_29

    .line 56
    iget-char v4, p0, Lorg/eclipse/jgit/ignore/internal/NameMatcher;->slash:C

    add-int/lit8 p3, p3, -0x1

    invoke-virtual {p1, v4, p3}, Ljava/lang/String;->lastIndexOf(II)I

    move-result p3

    add-int/lit8 v0, v0, -0x1

    :cond_29
    if-ge p3, v3, :cond_30

    .line 61
    invoke-virtual {p0, p1, v3, v0}, Lorg/eclipse/jgit/ignore/internal/NameMatcher;->matches(Ljava/lang/String;II)Z

    move-result p1

    goto :goto_3e

    .line 65
    :cond_30
    iget-boolean v3, p0, Lorg/eclipse/jgit/ignore/internal/NameMatcher;->beginning:Z

    if-nez v3, :cond_3c

    add-int/2addr p3, v1

    .line 66
    invoke-virtual {p0, p1, p3, v0}, Lorg/eclipse/jgit/ignore/internal/NameMatcher;->matches(Ljava/lang/String;II)Z

    move-result p1

    if-eqz p1, :cond_3c

    goto :goto_3d

    :cond_3c
    move v1, v2

    :goto_3d
    move p1, v1

    :goto_3e
    if-eqz p1, :cond_45

    .line 68
    iget-boolean p3, p0, Lorg/eclipse/jgit/ignore/internal/NameMatcher;->dirOnly:Z

    if-eqz p3, :cond_45

    goto :goto_46

    :cond_45
    move p2, p1

    :goto_46
    return p2

    :cond_47
    :goto_47
    if-lt v3, v0, :cond_4a

    goto :goto_69

    .line 74
    :cond_4a
    iget-char p3, p0, Lorg/eclipse/jgit/ignore/internal/NameMatcher;->slash:C

    invoke-virtual {p1, p3, v3}, Ljava/lang/String;->indexOf(II)I

    move-result p3

    if-gez p3, :cond_53

    move p3, v0

    :cond_53
    if-le p3, v3, :cond_65

    .line 78
    invoke-virtual {p0, p1, v3, p3}, Lorg/eclipse/jgit/ignore/internal/NameMatcher;->matches(Ljava/lang/String;II)Z

    move-result v3

    if-eqz v3, :cond_65

    .line 81
    iget-boolean p1, p0, Lorg/eclipse/jgit/ignore/internal/NameMatcher;->dirOnly:Z

    if-eqz p1, :cond_64

    if-nez p2, :cond_64

    if-lt p3, v0, :cond_64

    return v2

    :cond_64
    return v1

    .line 83
    :cond_65
    iget-boolean v3, p0, Lorg/eclipse/jgit/ignore/internal/NameMatcher;->beginning:Z

    if-eqz v3, :cond_6a

    :goto_69
    return v2

    :cond_6a
    add-int/lit8 v3, p3, 0x1

    goto :goto_47
.end method
