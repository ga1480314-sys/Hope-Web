###### Class org.eclipse.jgit.ignore.internal.AbstractMatcher (org.eclipse.jgit.ignore.internal.AbstractMatcher)
.class public abstract Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;
.super Ljava/lang/Object;
.source "AbstractMatcher.java"

# interfaces
.implements Lorg/eclipse/jgit/ignore/IMatcher;


# instance fields
.field final dirOnly:Z

.field final pattern:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Z)V
    .registers 3

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;->pattern:Ljava/lang/String;

    .line 33
    iput-boolean p2, p0, Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;->dirOnly:Z

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 53
    :cond_4
    instance-of v1, p1, Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 55
    :cond_a
    check-cast p1, Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;

    .line 56
    iget-boolean v1, p0, Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;->dirOnly:Z

    iget-boolean v3, p1, Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;->dirOnly:Z

    if-ne v1, v3, :cond_1d

    iget-object v1, p0, Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;->pattern:Ljava/lang/String;

    iget-object p1, p1, Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;->pattern:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1d

    return v0

    :cond_1d
    return v2
.end method

.method public hashCode()I
    .registers 2

    .line 45
    iget-object v0, p0, Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;->pattern:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 39
    iget-object v0, p0, Lorg/eclipse/jgit/ignore/internal/AbstractMatcher;->pattern:Ljava/lang/String;

    return-object v0
.end method
