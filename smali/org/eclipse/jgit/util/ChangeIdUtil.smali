###### Class org.eclipse.jgit.util.ChangeIdUtil (org.eclipse.jgit.util.ChangeIdUtil)
.class public Lorg/eclipse/jgit/util/ChangeIdUtil;
.super Ljava/lang/Object;
.source "ChangeIdUtil.java"


# static fields
.field static final CHANGE_ID:Ljava/lang/String; = "Change-Id:"

.field private static final changeIdPattern:Ljava/util/regex/Pattern;

.field private static final footerPattern:Ljava/util/regex/Pattern;

.field private static final includeInFooterPattern:Ljava/util/regex/Pattern;

.field private static final issuePattern:Ljava/util/regex/Pattern;

.field private static final trailingWhitespace:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "^(Bug|Issue)[a-zA-Z0-9-]*:.*$"

    .line 90
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 89
    sput-object v0, Lorg/eclipse/jgit/util/ChangeIdUtil;->issuePattern:Ljava/util/regex/Pattern;

    const-string v0, "(^[a-zA-Z0-9-]+:(?!//).*$)"

    .line 93
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 92
    sput-object v0, Lorg/eclipse/jgit/util/ChangeIdUtil;->footerPattern:Ljava/util/regex/Pattern;

    const-string v0, "(^Change-Id: *I[a-f0-9]{40}$)"

    .line 96
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 95
    sput-object v0, Lorg/eclipse/jgit/util/ChangeIdUtil;->changeIdPattern:Ljava/util/regex/Pattern;

    const-string v0, "^[ \\[].*$"

    .line 99
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 98
    sput-object v0, Lorg/eclipse/jgit/util/ChangeIdUtil;->includeInFooterPattern:Ljava/util/regex/Pattern;

    const-string v0, "\\s+$"

    .line 101
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/util/ChangeIdUtil;->trailingWhitespace:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static clean(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "(?i)(?m)^Signed-off-by:.*$\n?"

    const-string v1, ""

    .line 36
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "(?m)^#.*$\n?"

    .line 37
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "(?m)\n\n\n+"

    const-string v2, "\\\n"

    .line 38
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\n*$"

    .line 39
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "(?s)\ndiff --git.*"

    .line 40
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 41
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static computeChangeId(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 8

    .line 65
    invoke-static {p4}, Lorg/eclipse/jgit/util/ChangeIdUtil;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 66
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return-object v1

    .line 68
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "tree "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 70
    invoke-static {p0}, Lorg/eclipse/jgit/lib/ObjectId;->toString(Lorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n"

    .line 71
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_30

    const-string v2, "parent "

    .line 73
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    invoke-static {p1}, Lorg/eclipse/jgit/lib/ObjectId;->toString(Lorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_30
    const-string p0, "author "

    .line 77
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/PersonIdent;->toExternalString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\ncommitter "

    .line 79
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    invoke-virtual {p3}, Lorg/eclipse/jgit/lib/PersonIdent;->toExternalString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n\n"

    .line 82
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    :try_start_50
    new-instance p0, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;

    invoke-direct {p0}, Lorg/eclipse/jgit/lib/ObjectInserter$Formatter;-><init>()V
    :try_end_55
    .catchall {:try_start_50 .. :try_end_55} :catchall_6c

    .line 85
    :try_start_55
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p0, p2, p1}, Lorg/eclipse/jgit/lib/ObjectInserter;->idFor(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1
    :try_end_62
    .catchall {:try_start_55 .. :try_end_62} :catchall_66

    .line 86
    :try_start_62
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    return-object p1

    :catchall_66
    move-exception p1

    move-object v1, p1

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    throw v1
    :try_end_6c
    .catchall {:try_start_62 .. :try_end_6c} :catchall_6c

    :catchall_6c
    move-exception p0

    if-eqz v1, :cond_75

    if-eq v1, p0, :cond_74

    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_74
    move-object p0, v1

    :cond_75
    throw p0
.end method

.method public static indexOfChangeId(Ljava/lang/String;Ljava/lang/String;)I
    .registers 8

    .line 203
    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 204
    array-length v0, p0

    const/4 v1, -0x1

    if-nez v0, :cond_9

    return v1

    .line 208
    :cond_9
    array-length v0, p0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    const/4 v3, 0x0

    move v4, v3

    :goto_e
    if-gez v0, :cond_12

    move v4, v3

    goto :goto_30

    :cond_12
    if-nez v4, :cond_1d

    .line 209
    aget-object v5, p0, v0

    invoke-static {v5}, Lorg/eclipse/jgit/util/ChangeIdUtil;->isEmptyLine(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1d

    goto :goto_58

    .line 212
    :cond_1d
    sget-object v4, Lorg/eclipse/jgit/util/ChangeIdUtil;->changeIdPattern:Ljava/util/regex/Pattern;

    aget-object v5, p0, v0

    invoke-static {v5}, Lorg/eclipse/jgit/util/ChangeIdUtil;->trimRight(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    if-eqz v4, :cond_4c

    move v4, v0

    :goto_30
    move v0, v3

    :goto_31
    if-lt v3, v4, :cond_3d

    .line 223
    aget-object p0, p0, v4

    const-string p1, "Change-Id:"

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    add-int/2addr v0, p0

    return v0

    .line 220
    :cond_3d
    aget-object v1, p0, v3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    .line 221
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    add-int/lit8 v3, v3, 0x1

    goto :goto_31

    .line 215
    :cond_4c
    aget-object v4, p0, v0

    invoke-static {v4}, Lorg/eclipse/jgit/util/ChangeIdUtil;->isEmptyLine(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_5b

    if-nez v0, :cond_57

    goto :goto_5b

    :cond_57
    move v4, v2

    :goto_58
    add-int/lit8 v0, v0, -0x1

    goto :goto_e

    :cond_5b
    :goto_5b
    return v1
.end method

.method public static indexOfFirstFooterLine([Ljava/lang/String;)I
    .registers 6

    .line 245
    array-length v0, p0

    .line 246
    array-length v1, p0

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_4
    if-gt v1, v2, :cond_7

    goto :goto_3a

    .line 247
    :cond_7
    sget-object v3, Lorg/eclipse/jgit/util/ChangeIdUtil;->footerPattern:Ljava/util/regex/Pattern;

    aget-object v4, p0, v1

    invoke-virtual {v3, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    if-eqz v3, :cond_17

    move v0, v1

    goto :goto_36

    .line 251
    :cond_17
    array-length v3, p0

    if-eq v0, v3, :cond_23

    aget-object v3, p0, v1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_23

    goto :goto_3a

    .line 253
    :cond_23
    array-length v3, p0

    if-eq v0, v3, :cond_39

    .line 254
    sget-object v0, Lorg/eclipse/jgit/util/ChangeIdUtil;->includeInFooterPattern:Ljava/util/regex/Pattern;

    aget-object v3, p0, v1

    invoke-virtual {v0, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_39

    add-int/lit8 v0, v1, 0x1

    :goto_36
    add-int/lit8 v1, v1, -0x1

    goto :goto_4

    .line 258
    :cond_39
    array-length v0, p0

    :goto_3a
    return v0
.end method

.method public static insertId(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    .line 116
    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/util/ChangeIdUtil;->insertId(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static insertId(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Z)Ljava/lang/String;
    .registers 10

    const-string v0, "\n"

    .line 141
    invoke-static {p0, v0}, Lorg/eclipse/jgit/util/ChangeIdUtil;->indexOfChangeId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    const-string v2, "Change-Id: I"

    const/4 v3, 0x0

    if-lez v1, :cond_35

    if-nez p2, :cond_e

    return-object p0

    .line 146
    :cond_e
    new-instance p2, Ljava/lang/StringBuilder;

    .line 147
    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 146
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 148
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    invoke-static {p1}, Lorg/eclipse/jgit/lib/ObjectId;->toString(Lorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    .line 151
    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->indexOf(II)I

    move-result p1

    if-lez p1, :cond_30

    .line 154
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    :cond_30
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 158
    :cond_35
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 159
    invoke-static {p0}, Lorg/eclipse/jgit/util/ChangeIdUtil;->indexOfFirstFooterLine([Ljava/lang/String;)I

    move-result p2

    move v1, p2

    move v4, v1

    .line 161
    :goto_3f
    array-length v5, p0

    if-lt v1, v5, :cond_43

    goto :goto_55

    .line 162
    :cond_43
    sget-object v5, Lorg/eclipse/jgit/util/ChangeIdUtil;->issuePattern:Ljava/util/regex/Pattern;

    aget-object v6, p0, v1

    invoke-virtual {v5, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-eqz v5, :cond_55

    add-int/lit8 v4, v1, 0x1

    move v1, v4

    goto :goto_3f

    .line 168
    :cond_55
    :goto_55
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    :goto_5a
    if-lt v3, v4, :cond_84

    .line 174
    array-length v5, p0

    if-ne v4, v5, :cond_64

    if-ne v4, p2, :cond_64

    .line 175
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    :cond_64
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 178
    invoke-static {p1}, Lorg/eclipse/jgit/lib/ObjectId;->toString(Lorg/eclipse/jgit/lib/ObjectId;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 179
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    :goto_71
    array-length p1, p0

    if-lt v3, p1, :cond_79

    .line 184
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 181
    :cond_79
    aget-object p1, p0, v3

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_71

    .line 171
    :cond_84
    aget-object v5, p0, v3

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 172
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_5a
.end method

.method private static isEmptyLine(Ljava/lang/String;)Z
    .registers 1

    .line 227
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private static trimRight(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 231
    sget-object v0, Lorg/eclipse/jgit/util/ChangeIdUtil;->trailingWhitespace:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, ""

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
