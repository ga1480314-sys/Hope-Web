###### Class org.eclipse.jgit.fnmatch.GroupHead (org.eclipse.jgit.fnmatch.GroupHead)
.class final Lorg/eclipse/jgit/fnmatch/GroupHead;
.super Lorg/eclipse/jgit/fnmatch/AbstractHead;
.source "GroupHead.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterPattern;,
        Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;,
        Lorg/eclipse/jgit/fnmatch/GroupHead$DigitPattern;,
        Lorg/eclipse/jgit/fnmatch/GroupHead$LetterPattern;,
        Lorg/eclipse/jgit/fnmatch/GroupHead$LowerPattern;,
        Lorg/eclipse/jgit/fnmatch/GroupHead$OneCharacterPattern;,
        Lorg/eclipse/jgit/fnmatch/GroupHead$PunctPattern;,
        Lorg/eclipse/jgit/fnmatch/GroupHead$UpperPattern;,
        Lorg/eclipse/jgit/fnmatch/GroupHead$WhitespacePattern;
    }
.end annotation


# static fields
.field private static final REGEX_PATTERN:Ljava/util/regex/Pattern;


# instance fields
.field private final characterClasses:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterPattern;",
            ">;"
        }
    .end annotation
.end field

.field private final inverse:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "([^-][-][^-]|\\[[.:=].*?[.:=]\\])"

    .line 26
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 25
    sput-object v0, Lorg/eclipse/jgit/fnmatch/GroupHead;->REGEX_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/InvalidPatternException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 32
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/fnmatch/AbstractHead;-><init>(Z)V

    .line 33
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    const-string v1, "!"

    .line 34
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->inverse:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_1a

    .line 36
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 38
    :cond_1a
    sget-object v1, Lorg/eclipse/jgit/fnmatch/GroupHead;->REGEX_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 39
    :goto_20
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-nez v3, :cond_3e

    .line 93
    :goto_26
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lt v0, p2, :cond_2d

    return-void

    .line 94
    :cond_2d
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p2

    .line 95
    iget-object v1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    new-instance v2, Lorg/eclipse/jgit/fnmatch/GroupHead$OneCharacterPattern;

    invoke-direct {v2, p2}, Lorg/eclipse/jgit/fnmatch/GroupHead$OneCharacterPattern;-><init>(C)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    .line 40
    :cond_3e
    invoke-virtual {v1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 41
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_66

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_66

    .line 42
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/4 v4, 0x2

    .line 43
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result p1

    .line 44
    iget-object v4, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    new-instance v5, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;

    invoke-direct {v5, v3, p1}, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;-><init>(CC)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1c3

    :cond_66
    const-string v3, "[:alnum:]"

    .line 45
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7e

    .line 46
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    sget-object v3, Lorg/eclipse/jgit/fnmatch/GroupHead$LetterPattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$LetterPattern;

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 47
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    sget-object v3, Lorg/eclipse/jgit/fnmatch/GroupHead$DigitPattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$DigitPattern;

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1c3

    :cond_7e
    const-string v3, "[:alpha:]"

    .line 48
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8f

    .line 49
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    sget-object v3, Lorg/eclipse/jgit/fnmatch/GroupHead$LetterPattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$LetterPattern;

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1c3

    :cond_8f
    const-string v3, "[:blank:]"

    .line 50
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/16 v4, 0x20

    if-eqz v3, :cond_b1

    .line 51
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    new-instance v3, Lorg/eclipse/jgit/fnmatch/GroupHead$OneCharacterPattern;

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/fnmatch/GroupHead$OneCharacterPattern;-><init>(C)V

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 52
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    new-instance v3, Lorg/eclipse/jgit/fnmatch/GroupHead$OneCharacterPattern;

    const/16 v4, 0x9

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/fnmatch/GroupHead$OneCharacterPattern;-><init>(C)V

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1c3

    :cond_b1
    const-string v3, "[:cntrl:]"

    .line 53
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d3

    .line 54
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    new-instance v3, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;

    const/16 v4, 0x1f

    invoke-direct {v3, v0, v4}, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;-><init>(CC)V

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 55
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    new-instance v3, Lorg/eclipse/jgit/fnmatch/GroupHead$OneCharacterPattern;

    const/16 v4, 0x7f

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/fnmatch/GroupHead$OneCharacterPattern;-><init>(C)V

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1c3

    :cond_d3
    const-string v3, "[:digit:]"

    .line 56
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e4

    .line 57
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    sget-object v3, Lorg/eclipse/jgit/fnmatch/GroupHead$DigitPattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$DigitPattern;

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1c3

    :cond_e4
    const-string v3, "[:graph:]"

    .line 58
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/16 v5, 0x7e

    if-eqz v3, :cond_10a

    .line 59
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    new-instance v3, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;

    const/16 v4, 0x21

    invoke-direct {v3, v4, v5}, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;-><init>(CC)V

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    sget-object v3, Lorg/eclipse/jgit/fnmatch/GroupHead$LetterPattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$LetterPattern;

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 61
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    sget-object v3, Lorg/eclipse/jgit/fnmatch/GroupHead$DigitPattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$DigitPattern;

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1c3

    :cond_10a
    const-string v3, "[:lower:]"

    .line 62
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11b

    .line 63
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    sget-object v3, Lorg/eclipse/jgit/fnmatch/GroupHead$LowerPattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$LowerPattern;

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1c3

    :cond_11b
    const-string v3, "[:print:]"

    .line 64
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13d

    .line 65
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    new-instance v3, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;

    invoke-direct {v3, v4, v5}, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;-><init>(CC)V

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 66
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    sget-object v3, Lorg/eclipse/jgit/fnmatch/GroupHead$LetterPattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$LetterPattern;

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 67
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    sget-object v3, Lorg/eclipse/jgit/fnmatch/GroupHead$DigitPattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$DigitPattern;

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1c3

    :cond_13d
    const-string v3, "[:punct:]"

    .line 68
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14e

    .line 69
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    sget-object v3, Lorg/eclipse/jgit/fnmatch/GroupHead$PunctPattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$PunctPattern;

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1c3

    :cond_14e
    const-string v3, "[:space:]"

    .line 70
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15e

    .line 71
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    sget-object v3, Lorg/eclipse/jgit/fnmatch/GroupHead$WhitespacePattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$WhitespacePattern;

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c3

    :cond_15e
    const-string v3, "[:upper:]"

    .line 72
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16e

    .line 73
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    sget-object v3, Lorg/eclipse/jgit/fnmatch/GroupHead$UpperPattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$UpperPattern;

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c3

    :cond_16e
    const-string v3, "[:xdigit:]"

    .line 74
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a1

    .line 75
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    new-instance v3, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;

    const/16 v4, 0x30

    const/16 v5, 0x39

    invoke-direct {v3, v4, v5}, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;-><init>(CC)V

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 76
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    new-instance v3, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;

    const/16 v4, 0x61

    const/16 v5, 0x66

    invoke-direct {v3, v4, v5}, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;-><init>(CC)V

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 77
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    new-instance v3, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;

    const/16 v4, 0x41

    const/16 v5, 0x46

    invoke-direct {v3, v4, v5}, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;-><init>(CC)V

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c3

    :cond_1a1
    const-string v3, "[:word:]"

    .line 78
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1ce

    .line 79
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    new-instance v3, Lorg/eclipse/jgit/fnmatch/GroupHead$OneCharacterPattern;

    const/16 v4, 0x5f

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/fnmatch/GroupHead$OneCharacterPattern;-><init>(C)V

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 80
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    sget-object v3, Lorg/eclipse/jgit/fnmatch/GroupHead$LetterPattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$LetterPattern;

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    iget-object p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    sget-object v3, Lorg/eclipse/jgit/fnmatch/GroupHead$DigitPattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$DigitPattern;

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1c3
    const-string p1, ""

    .line 89
    invoke-virtual {v1, p1}, Ljava/util/regex/Matcher;->replaceFirst(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 90
    invoke-virtual {v1, p1}, Ljava/util/regex/Matcher;->reset(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    goto/16 :goto_20

    .line 84
    :cond_1ce
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->characterClassIsNotSupported:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v0

    .line 83
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 86
    new-instance v0, Lorg/eclipse/jgit/errors/InvalidPatternException;

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/errors/InvalidPatternException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method protected final matches(C)Z
    .registers 4

    .line 102
    iget-object v0, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->characterClasses:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_f

    .line 107
    iget-boolean p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->inverse:Z

    return p1

    .line 102
    :cond_f
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterPattern;

    .line 103
    invoke-interface {v1, p1}, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterPattern;->matches(C)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 104
    iget-boolean p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead;->inverse:Z

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

###### Class org.eclipse.jgit.fnmatch.GroupHead.CharacterPattern (org.eclipse.jgit.fnmatch.GroupHead$CharacterPattern)
.class interface abstract Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterPattern;
.super Ljava/lang/Object;
.source "GroupHead.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/fnmatch/GroupHead;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "CharacterPattern"
.end annotation


# virtual methods
.method public abstract matches(C)Z
.end method

###### Class org.eclipse.jgit.fnmatch.GroupHead.CharacterRange (org.eclipse.jgit.fnmatch.GroupHead$CharacterRange)
.class final Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;
.super Ljava/lang/Object;
.source "GroupHead.java"

# interfaces
.implements Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterPattern;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/fnmatch/GroupHead;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CharacterRange"
.end annotation


# instance fields
.field private final end:C

.field private final start:C


# direct methods
.method constructor <init>(CC)V
    .registers 3

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    iput-char p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;->start:C

    .line 126
    iput-char p2, p0, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;->end:C

    return-void
.end method


# virtual methods
.method public final matches(C)Z
    .registers 3

    .line 131
    iget-char v0, p0, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;->start:C

    if-gt v0, p1, :cond_a

    iget-char v0, p0, Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterRange;->end:C

    if-gt p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

###### Class org.eclipse.jgit.fnmatch.GroupHead.DigitPattern (org.eclipse.jgit.fnmatch.GroupHead$DigitPattern)
.class final Lorg/eclipse/jgit/fnmatch/GroupHead$DigitPattern;
.super Ljava/lang/Object;
.source "GroupHead.java"

# interfaces
.implements Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterPattern;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/fnmatch/GroupHead;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DigitPattern"
.end annotation


# static fields
.field static final INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$DigitPattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 136
    new-instance v0, Lorg/eclipse/jgit/fnmatch/GroupHead$DigitPattern;

    invoke-direct {v0}, Lorg/eclipse/jgit/fnmatch/GroupHead$DigitPattern;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/fnmatch/GroupHead$DigitPattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$DigitPattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final matches(C)Z
    .registers 2

    .line 140
    invoke-static {p1}, Ljava/lang/Character;->isDigit(C)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.fnmatch.GroupHead.LetterPattern (org.eclipse.jgit.fnmatch.GroupHead$LetterPattern)
.class final Lorg/eclipse/jgit/fnmatch/GroupHead$LetterPattern;
.super Ljava/lang/Object;
.source "GroupHead.java"

# interfaces
.implements Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterPattern;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/fnmatch/GroupHead;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LetterPattern"
.end annotation


# static fields
.field static final INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$LetterPattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 145
    new-instance v0, Lorg/eclipse/jgit/fnmatch/GroupHead$LetterPattern;

    invoke-direct {v0}, Lorg/eclipse/jgit/fnmatch/GroupHead$LetterPattern;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/fnmatch/GroupHead$LetterPattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$LetterPattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final matches(C)Z
    .registers 2

    .line 149
    invoke-static {p1}, Ljava/lang/Character;->isLetter(C)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.fnmatch.GroupHead.LowerPattern (org.eclipse.jgit.fnmatch.GroupHead$LowerPattern)
.class final Lorg/eclipse/jgit/fnmatch/GroupHead$LowerPattern;
.super Ljava/lang/Object;
.source "GroupHead.java"

# interfaces
.implements Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterPattern;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/fnmatch/GroupHead;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LowerPattern"
.end annotation


# static fields
.field static final INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$LowerPattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 154
    new-instance v0, Lorg/eclipse/jgit/fnmatch/GroupHead$LowerPattern;

    invoke-direct {v0}, Lorg/eclipse/jgit/fnmatch/GroupHead$LowerPattern;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/fnmatch/GroupHead$LowerPattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$LowerPattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final matches(C)Z
    .registers 2

    .line 158
    invoke-static {p1}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.fnmatch.GroupHead.OneCharacterPattern (org.eclipse.jgit.fnmatch.GroupHead$OneCharacterPattern)
.class final Lorg/eclipse/jgit/fnmatch/GroupHead$OneCharacterPattern;
.super Ljava/lang/Object;
.source "GroupHead.java"

# interfaces
.implements Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterPattern;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/fnmatch/GroupHead;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "OneCharacterPattern"
.end annotation


# instance fields
.field private expectedCharacter:C


# direct methods
.method constructor <init>(C)V
    .registers 2

    .line 183
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 184
    iput-char p1, p0, Lorg/eclipse/jgit/fnmatch/GroupHead$OneCharacterPattern;->expectedCharacter:C

    return-void
.end method


# virtual methods
.method public final matches(C)Z
    .registers 3

    .line 189
    iget-char v0, p0, Lorg/eclipse/jgit/fnmatch/GroupHead$OneCharacterPattern;->expectedCharacter:C

    if-ne v0, p1, :cond_6

    const/4 p1, 0x1

    return p1

    :cond_6
    const/4 p1, 0x0

    return p1
.end method

###### Class org.eclipse.jgit.fnmatch.GroupHead.PunctPattern (org.eclipse.jgit.fnmatch.GroupHead$PunctPattern)
.class final Lorg/eclipse/jgit/fnmatch/GroupHead$PunctPattern;
.super Ljava/lang/Object;
.source "GroupHead.java"

# interfaces
.implements Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterPattern;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/fnmatch/GroupHead;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PunctPattern"
.end annotation


# static fields
.field static final INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$PunctPattern;

.field private static punctCharacters:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 194
    new-instance v0, Lorg/eclipse/jgit/fnmatch/GroupHead$PunctPattern;

    invoke-direct {v0}, Lorg/eclipse/jgit/fnmatch/GroupHead$PunctPattern;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/fnmatch/GroupHead$PunctPattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$PunctPattern;

    const-string v0, "-!\"#$%&\'()*+,./:;<=>?@[\\]_`{|}~"

    .line 196
    sput-object v0, Lorg/eclipse/jgit/fnmatch/GroupHead$PunctPattern;->punctCharacters:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 193
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public matches(C)Z
    .registers 3

    .line 200
    sget-object v0, Lorg/eclipse/jgit/fnmatch/GroupHead$PunctPattern;->punctCharacters:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_b

    const/4 p1, 0x1

    return p1

    :cond_b
    const/4 p1, 0x0

    return p1
.end method

###### Class org.eclipse.jgit.fnmatch.GroupHead.UpperPattern (org.eclipse.jgit.fnmatch.GroupHead$UpperPattern)
.class final Lorg/eclipse/jgit/fnmatch/GroupHead$UpperPattern;
.super Ljava/lang/Object;
.source "GroupHead.java"

# interfaces
.implements Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterPattern;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/fnmatch/GroupHead;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "UpperPattern"
.end annotation


# static fields
.field static final INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$UpperPattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 163
    new-instance v0, Lorg/eclipse/jgit/fnmatch/GroupHead$UpperPattern;

    invoke-direct {v0}, Lorg/eclipse/jgit/fnmatch/GroupHead$UpperPattern;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/fnmatch/GroupHead$UpperPattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$UpperPattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final matches(C)Z
    .registers 2

    .line 167
    invoke-static {p1}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.fnmatch.GroupHead.WhitespacePattern (org.eclipse.jgit.fnmatch.GroupHead$WhitespacePattern)
.class final Lorg/eclipse/jgit/fnmatch/GroupHead$WhitespacePattern;
.super Ljava/lang/Object;
.source "GroupHead.java"

# interfaces
.implements Lorg/eclipse/jgit/fnmatch/GroupHead$CharacterPattern;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/fnmatch/GroupHead;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WhitespacePattern"
.end annotation


# static fields
.field static final INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$WhitespacePattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 172
    new-instance v0, Lorg/eclipse/jgit/fnmatch/GroupHead$WhitespacePattern;

    invoke-direct {v0}, Lorg/eclipse/jgit/fnmatch/GroupHead$WhitespacePattern;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/fnmatch/GroupHead$WhitespacePattern;->INSTANCE:Lorg/eclipse/jgit/fnmatch/GroupHead$WhitespacePattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final matches(C)Z
    .registers 2

    .line 176
    invoke-static {p1}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result p1

    return p1
.end method
