###### Class org.apache.tools.ant.util.regexp.Jdk14RegexpRegexp (org.apache.tools.ant.util.regexp.Jdk14RegexpRegexp)
.class public Lorg/apache/tools/ant/util/regexp/Jdk14RegexpRegexp;
.super Lorg/apache/tools/ant/util/regexp/Jdk14RegexpMatcher;
.source "Jdk14RegexpRegexp.java"

# interfaces
.implements Lorg/apache/tools/ant/util/regexp/Regexp;


# static fields
.field private static final DECIMAL:I = 0xa


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Lorg/apache/tools/ant/util/regexp/Jdk14RegexpMatcher;-><init>()V

    return-void
.end method


# virtual methods
.method protected getSubsOptions(I)I
    .registers 3

    const/16 v0, 0x10

    .line 40
    invoke-static {p1, v0}, Lorg/apache/tools/ant/util/regexp/RegexpUtil;->hasFlag(II)Z

    move-result p1

    if-eqz p1, :cond_9

    goto :goto_a

    :cond_9
    const/4 v0, 0x1

    :goto_a
    return v0
.end method

.method public substitute(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 59
    :goto_6
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_49

    .line 60
    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x24

    if-ne v2, v3, :cond_1a

    const-string v2, "\\$"

    .line 62
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_46

    :cond_1a
    const/16 v4, 0x5c

    if-ne v2, v4, :cond_43

    add-int/lit8 v1, v1, 0x1

    .line 65
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_3f

    .line 66
    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0xa

    .line 67
    invoke-static {v2, v4}, Ljava/lang/Character;->digit(CI)I

    move-result v4

    const/4 v5, -0x1

    if-le v4, v5, :cond_3b

    .line 69
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_46

    .line 71
    :cond_3b
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_46

    .line 75
    :cond_3f
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_46

    .line 78
    :cond_43
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_46
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 82
    :cond_49
    invoke-virtual {p0, p3}, Lorg/apache/tools/ant/util/regexp/Jdk14RegexpRegexp;->getSubsOptions(I)I

    move-result p2

    .line 83
    invoke-virtual {p0, p3}, Lorg/apache/tools/ant/util/regexp/Jdk14RegexpRegexp;->getCompiledPattern(I)Ljava/util/regex/Pattern;

    move-result-object p3

    .line 84
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 86
    invoke-virtual {p3, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p3

    const/16 v2, 0x10

    .line 87
    invoke-static {p2, v2}, Lorg/apache/tools/ant/util/regexp/RegexpUtil;->hasFlag(II)Z

    move-result p2

    if-eqz p2, :cond_6e

    .line 88
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_82

    .line 89
    :cond_6e
    invoke-virtual {p3}, Ljava/util/regex/Matcher;->find()Z

    move-result p2

    if-eqz p2, :cond_7f

    .line 90
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, v1, p1}, Ljava/util/regex/Matcher;->appendReplacement(Ljava/lang/StringBuffer;Ljava/lang/String;)Ljava/util/regex/Matcher;

    .line 91
    invoke-virtual {p3, v1}, Ljava/util/regex/Matcher;->appendTail(Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    goto :goto_82

    .line 93
    :cond_7f
    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 95
    :goto_82
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
