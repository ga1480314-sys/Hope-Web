###### Class org.eclipse.jgit.revwalk.filter.PatternMatchRevFilter (org.eclipse.jgit.revwalk.filter.PatternMatchRevFilter)
.class public abstract Lorg/eclipse/jgit/revwalk/filter/PatternMatchRevFilter;
.super Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.source "PatternMatchRevFilter.java"


# instance fields
.field private final compiledPattern:Ljava/util/regex/Matcher;

.field private final patternText:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Ljava/lang/String;ZZI)V
    .registers 6

    .line 71
    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;-><init>()V

    .line 73
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_5c

    .line 75
    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/filter/PatternMatchRevFilter;->patternText:Ljava/lang/String;

    if-eqz p2, :cond_49

    const-string p2, "^"

    .line 78
    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    const-string v0, ".*"

    if-nez p2, :cond_2a

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_2a

    .line 79
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_2a
    const-string p2, "$"

    .line 80
    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_49

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_49

    .line 81
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_49
    if-eqz p3, :cond_4f

    .line 83
    invoke-static {p1}, Lorg/eclipse/jgit/revwalk/filter/PatternMatchRevFilter;->forceToRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 84
    :cond_4f
    invoke-static {p1, p4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object p1

    const-string p2, ""

    invoke-virtual {p1, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/revwalk/filter/PatternMatchRevFilter;->compiledPattern:Ljava/util/regex/Matcher;

    return-void

    .line 74
    :cond_5c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->cannotMatchOnEmptyString:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected static final forceToRaw(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 43
    invoke-static {p0}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p0

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 45
    array-length v1, p0

    const/4 v2, 0x0

    :goto_c
    if-lt v2, v1, :cond_13

    .line 47
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 45
    :cond_13
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    int-to-char v3, v3

    .line 46
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_c
.end method


# virtual methods
.method public include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    iget-object p1, p0, Lorg/eclipse/jgit/revwalk/filter/PatternMatchRevFilter;->compiledPattern:Ljava/util/regex/Matcher;

    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/revwalk/filter/PatternMatchRevFilter;->text(Lorg/eclipse/jgit/revwalk/RevCommit;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/regex/Matcher;->reset(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result p1

    return p1
.end method

.method public pattern()Ljava/lang/String;
    .registers 2

    .line 93
    iget-object v0, p0, Lorg/eclipse/jgit/revwalk/filter/PatternMatchRevFilter;->patternText:Ljava/lang/String;

    return-object v0
.end method

.method public requiresCommitBody()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method protected abstract text(Lorg/eclipse/jgit/revwalk/RevCommit;)Ljava/lang/CharSequence;
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-super {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "(\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/revwalk/filter/PatternMatchRevFilter;->patternText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
