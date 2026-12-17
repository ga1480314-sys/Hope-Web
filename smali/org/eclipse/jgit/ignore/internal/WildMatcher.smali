###### Class org.eclipse.jgit.ignore.internal.WildMatcher (org.eclipse.jgit.ignore.internal.WildMatcher)
.class public final Lorg/eclipse/jgit/ignore/internal/WildMatcher;
.super Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;
.source "WildMatcher.java"


# static fields
.field static final WILDMATCH:Ljava/lang/String; = "**"

.field static final WILDMATCH2:Ljava/lang/String; = "/**"


# direct methods
.method constructor <init>(Z)V
    .registers 3

    const-string v0, "**"

    .line 26
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

.method private static isSubdirectory(Ljava/lang/String;)Z
    .registers 3

    const/16 v0, 0x2f

    .line 44
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_11

    .line 45
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v1, 0x1

    sub-int/2addr p0, v1

    if-ge v0, p0, :cond_11

    return v1

    :cond_11
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final matches(Ljava/lang/String;II)Z
    .registers 4

    const/4 p1, 0x1

    return p1
.end method

.method public final matches(Ljava/lang/String;ZZ)Z
    .registers 5

    .line 33
    iget-boolean v0, p0, Lorg/eclipse/jgit/ignore/internal/WildMatcher;->dirOnly:Z

    if-eqz v0, :cond_10

    if-nez p2, :cond_10

    if-nez p3, :cond_e

    .line 34
    invoke-static {p1}, Lorg/eclipse/jgit/ignore/internal/WildMatcher;->isSubdirectory(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_10

    :cond_e
    const/4 p1, 0x0

    return p1

    :cond_10
    const/4 p1, 0x1

    return p1
.end method
