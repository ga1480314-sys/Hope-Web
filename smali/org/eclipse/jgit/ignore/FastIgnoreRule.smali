###### Class org.eclipse.jgit.ignore.FastIgnoreRule (org.eclipse.jgit.ignore.FastIgnoreRule)
.class public Lorg/eclipse/jgit/ignore/FastIgnoreRule;
.super Ljava/lang/Object;
.source "FastIgnoreRule.java"


# static fields
.field private static final LOG:Lorg/slf4j/Logger;

.field public static final PATH_SEPARATOR:C = '/'


# instance fields
.field private dirOnly:Z

.field private inverse:Z

.field private matcher:Lorg/eclipse/jgit/ignore/IMatcher;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 35
    const-class v0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    .line 34
    sput-object v0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->LOG:Lorg/slf4j/Logger;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    sget-object v0, Lorg/eclipse/jgit/ignore/IMatcher;->NO_MATCH:Lorg/eclipse/jgit/ignore/IMatcher;

    iput-object v0, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->matcher:Lorg/eclipse/jgit/ignore/IMatcher;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 7

    .line 58
    invoke-direct {p0}, Lorg/eclipse/jgit/ignore/FastIgnoreRule;-><init>()V

    .line 60
    :try_start_3
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->parse(Ljava/lang/String;)V
    :try_end_6
    .catch Lorg/eclipse/jgit/errors/InvalidPatternException; {:try_start_3 .. :try_end_6} :catch_7

    goto :goto_21

    :catch_7
    move-exception p1

    .line 62
    sget-object v0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->LOG:Lorg/slf4j/Logger;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->badIgnorePattern:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 63
    invoke-virtual {p1}, Lorg/eclipse/jgit/errors/InvalidPatternException;->getPattern()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 62
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_21
    return-void
.end method


# virtual methods
.method public dirOnly()Z
    .registers 2

    .line 179
    iget-boolean v0, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->dirOnly:Z

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    .line 240
    :cond_4
    instance-of v0, p1, Lorg/eclipse/jgit/ignore/FastIgnoreRule;

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 243
    :cond_a
    check-cast p1, Lorg/eclipse/jgit/ignore/FastIgnoreRule;

    .line 244
    iget-boolean v0, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->inverse:Z

    iget-boolean v2, p1, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->inverse:Z

    if-eq v0, v2, :cond_13

    return v1

    .line 246
    :cond_13
    iget-boolean v0, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->dirOnly:Z

    iget-boolean v2, p1, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->dirOnly:Z

    if-eq v0, v2, :cond_1a

    return v1

    .line 248
    :cond_1a
    iget-object v0, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->matcher:Lorg/eclipse/jgit/ignore/IMatcher;

    iget-object p1, p1, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->matcher:Lorg/eclipse/jgit/ignore/IMatcher;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getNameOnly()Z
    .registers 2

    .line 170
    iget-object v0, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->matcher:Lorg/eclipse/jgit/ignore/IMatcher;

    instance-of v0, v0, Lorg/eclipse/jgit/ignore/internal/PathMatcher;

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getNegation()Z
    .registers 2

    .line 188
    iget-boolean v0, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->inverse:Z

    return v0
.end method

.method public getResult()Z
    .registers 2

    .line 197
    iget-boolean v0, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->inverse:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public hashCode()I
    .registers 6

    .line 229
    iget-boolean v0, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->inverse:Z

    const/16 v1, 0x4cf

    const/16 v2, 0x4d5

    if-eqz v0, :cond_a

    move v0, v1

    goto :goto_b

    :cond_a
    move v0, v2

    :goto_b
    const/16 v3, 0x1f

    add-int/2addr v0, v3

    mul-int/2addr v0, v3

    .line 230
    iget-boolean v4, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->dirOnly:Z

    if-eqz v4, :cond_14

    goto :goto_15

    :cond_14
    move v1, v2

    :goto_15
    add-int/2addr v0, v1

    mul-int/2addr v0, v3

    .line 231
    iget-object v1, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->matcher:Lorg/eclipse/jgit/ignore/IMatcher;

    if-nez v1, :cond_1d

    const/4 v1, 0x0

    goto :goto_21

    :cond_1d
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_21
    add-int/2addr v0, v1

    return v0
.end method

.method public isEmpty()Z
    .registers 3

    .line 208
    iget-object v0, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->matcher:Lorg/eclipse/jgit/ignore/IMatcher;

    sget-object v1, Lorg/eclipse/jgit/ignore/IMatcher;->NO_MATCH:Lorg/eclipse/jgit/ignore/IMatcher;

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public isMatch(Ljava/lang/String;Z)Z
    .registers 4

    const/4 v0, 0x0

    .line 132
    invoke-virtual {p0, p1, p2, v0}, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->isMatch(Ljava/lang/String;ZZ)Z

    move-result p1

    return p1
.end method

.method public isMatch(Ljava/lang/String;ZZ)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 158
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b

    return v0

    .line 160
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->matcher:Lorg/eclipse/jgit/ignore/IMatcher;

    invoke-interface {v0, p1, p2, p3}, Lorg/eclipse/jgit/ignore/IMatcher;->matches(Ljava/lang/String;ZZ)Z

    move-result p1

    return p1
.end method

.method parse(Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/InvalidPatternException;
        }
    .end annotation

    if-eqz p1, :cond_86

    .line 75
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_12

    .line 76
    iput-boolean v1, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->dirOnly:Z

    .line 77
    iput-boolean v1, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->inverse:Z

    .line 78
    sget-object p1, Lorg/eclipse/jgit/ignore/IMatcher;->NO_MATCH:Lorg/eclipse/jgit/ignore/IMatcher;

    iput-object p1, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->matcher:Lorg/eclipse/jgit/ignore/IMatcher;

    return-void

    .line 81
    :cond_12
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x21

    const/4 v3, 0x1

    if-ne v0, v2, :cond_1d

    move v0, v3

    goto :goto_1e

    :cond_1d
    move v0, v1

    :goto_1e
    iput-boolean v0, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->inverse:Z

    if-eqz v0, :cond_33

    .line 83
    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 84
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_33

    .line 85
    iput-boolean v1, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->dirOnly:Z

    .line 86
    sget-object p1, Lorg/eclipse/jgit/ignore/IMatcher;->NO_MATCH:Lorg/eclipse/jgit/ignore/IMatcher;

    iput-object p1, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->matcher:Lorg/eclipse/jgit/ignore/IMatcher;

    return-void

    .line 90
    :cond_33
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v4, 0x23

    if-ne v0, v4, :cond_42

    .line 91
    sget-object p1, Lorg/eclipse/jgit/ignore/IMatcher;->NO_MATCH:Lorg/eclipse/jgit/ignore/IMatcher;

    iput-object p1, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->matcher:Lorg/eclipse/jgit/ignore/IMatcher;

    .line 92
    iput-boolean v1, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->dirOnly:Z

    return-void

    .line 95
    :cond_42
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x5c

    if-ne v0, v1, :cond_5c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v3, :cond_5c

    .line 96
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-eq v0, v2, :cond_58

    if-ne v0, v4, :cond_5c

    .line 99
    :cond_58
    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 102
    :cond_5c
    invoke-static {p1}, Lorg/eclipse/jgit/ignore/internal/Strings;->isDirectoryPattern(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->dirOnly:Z

    const/16 v1, 0x2f

    if-eqz v0, :cond_79

    .line 104
    invoke-static {p1}, Lorg/eclipse/jgit/ignore/internal/Strings;->stripTrailingWhitespace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 105
    invoke-static {p1, v1}, Lorg/eclipse/jgit/ignore/internal/Strings;->stripTrailing(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p1

    .line 106
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_79

    .line 107
    sget-object p1, Lorg/eclipse/jgit/ignore/IMatcher;->NO_MATCH:Lorg/eclipse/jgit/ignore/IMatcher;

    iput-object p1, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->matcher:Lorg/eclipse/jgit/ignore/IMatcher;

    return-void

    .line 112
    :cond_79
    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    iget-boolean v1, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->dirOnly:Z

    .line 111
    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/ignore/internal/PathMatcher;->createPathMatcher(Ljava/lang/String;Ljava/lang/Character;Z)Lorg/eclipse/jgit/ignore/IMatcher;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->matcher:Lorg/eclipse/jgit/ignore/IMatcher;

    return-void

    .line 73
    :cond_86
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Pattern must not be null!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 214
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 215
    iget-boolean v1, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->inverse:Z

    if-eqz v1, :cond_e

    const/16 v1, 0x21

    .line 216
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 217
    :cond_e
    iget-object v1, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->matcher:Lorg/eclipse/jgit/ignore/IMatcher;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 218
    iget-boolean v1, p0, Lorg/eclipse/jgit/ignore/FastIgnoreRule;->dirOnly:Z

    if-eqz v1, :cond_1c

    const/16 v1, 0x2f

    .line 219
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 220
    :cond_1c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
