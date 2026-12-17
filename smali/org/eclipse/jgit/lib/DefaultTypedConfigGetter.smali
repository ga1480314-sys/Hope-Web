###### Class org.eclipse.jgit.lib.DefaultTypedConfigGetter (org.eclipse.jgit.lib.DefaultTypedConfigGetter)
.class public Lorg/eclipse/jgit/lib/DefaultTypedConfigGetter;
.super Ljava/lang/Object;
.source "DefaultTypedConfigGetter.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/TypedConfigGetter;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static varargs match(Ljava/lang/String;[Ljava/lang/String;)Z
    .registers 6

    .line 251
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-lt v2, v0, :cond_6

    return v1

    :cond_6
    aget-object v3, p1, v2

    if-eqz v3, :cond_12

    .line 252
    invoke-virtual {v3, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    add-int/lit8 v2, v2, 0x1

    goto :goto_3
.end method

.method private static notTimeUnit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/IllegalArgumentException;
    .registers 11

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x3

    if-eqz p1, :cond_21

    .line 262
    new-instance v4, Ljava/lang/IllegalArgumentException;

    .line 263
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->invalidTimeUnitValue3:Ljava/lang/String;

    const/4 v6, 0x4

    new-array v6, v6, [Ljava/lang/Object;

    aput-object p0, v6, v2

    aput-object p1, v6, v1

    aput-object p2, v6, v0

    aput-object p3, v6, v3

    invoke-static {v5, v6}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 262
    invoke-direct {v4, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-object v4

    .line 266
    :cond_21
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 267
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->invalidTimeUnitValue2:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p0, v3, v2

    aput-object p2, v3, v1

    aput-object p3, v3, v0

    invoke-static {v4, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 266
    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-object p1
.end method


# virtual methods
.method public getBoolean(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 10

    .line 38
    invoke-virtual {p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/Config;->getRawString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_7

    return p5

    .line 42
    :cond_7
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Config;->isMissing(Ljava/lang/String;)Z

    move-result p3

    const/4 p5, 0x1

    if-eqz p3, :cond_f

    return p5

    .line 46
    :cond_f
    :try_start_f
    invoke-static {p1}, Lorg/eclipse/jgit/util/StringUtils;->toBoolean(Ljava/lang/String;)Z

    move-result p1
    :try_end_13
    .catch Ljava/lang/IllegalArgumentException; {:try_start_f .. :try_end_13} :catch_14

    return p1

    :catch_14
    move-exception p3

    .line 48
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 49
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->invalidBooleanValue:Ljava/lang/String;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    aput-object p4, v2, p5

    const/4 p2, 0x2

    aput-object p1, v2, p2

    .line 48
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public getEnum(Lorg/eclipse/jgit/lib/Config;[Ljava/lang/Enum;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "*>;>(",
            "Lorg/eclipse/jgit/lib/Config;",
            "[TT;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "TT;)TT;"
        }
    .end annotation

    .line 57
    invoke-virtual {p1, p3, p4, p5}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_7

    return-object p6

    :cond_7
    const/4 p6, 0x0

    .line 61
    aget-object v0, p2, p6

    instance-of v0, v0, Lorg/eclipse/jgit/lib/Config$ConfigEnum;

    if-eqz v0, :cond_22

    .line 62
    array-length v0, p2

    move v1, p6

    :goto_10
    if-lt v1, v0, :cond_13

    goto :goto_22

    :cond_13
    aget-object v2, p2, v1

    .line 63
    move-object v3, v2

    check-cast v3, Lorg/eclipse/jgit/lib/Config$ConfigEnum;

    invoke-interface {v3, p1}, Lorg/eclipse/jgit/lib/Config$ConfigEnum;->matchConfigValue(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1f

    return-object v2

    :cond_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    :cond_22
    :goto_22
    const/16 v0, 0x20

    const/16 v1, 0x5f

    .line 69
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x2d

    .line 74
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 78
    array-length v1, p2

    const/4 v2, 0x0

    move v4, p6

    move-object v3, v2

    :goto_34
    if-lt v4, v1, :cond_7b

    if-eqz v2, :cond_43

    if-eqz v3, :cond_43

    .line 94
    :try_start_3a
    invoke-static {v0}, Lorg/eclipse/jgit/util/StringUtils;->toBoolean(Ljava/lang/String;)Z

    move-result p1
    :try_end_3e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3a .. :try_end_3e} :catch_43

    if-eqz p1, :cond_41

    goto :goto_42

    :cond_41
    move-object v2, v3

    :goto_42
    return-object v2

    :catch_43
    :cond_43
    const/4 p2, 0x2

    const/4 v0, 0x3

    const/4 v1, 0x1

    if-eqz p4, :cond_63

    .line 101
    new-instance v2, Ljava/lang/IllegalArgumentException;

    .line 102
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->enumValueNotSupported3:Ljava/lang/String;

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p3, v4, p6

    aput-object p4, v4, v1

    aput-object p5, v4, p2

    aput-object p1, v4, v0

    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 101
    invoke-direct {v2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 105
    :cond_63
    new-instance p4, Ljava/lang/IllegalArgumentException;

    .line 106
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->enumValueNotSupported2:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p3, v0, p6

    aput-object p5, v0, v1

    aput-object p1, v0, p2

    .line 105
    invoke-static {v2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p4

    .line 78
    :cond_7b
    aget-object v5, p2, v4

    .line 79
    invoke-virtual {v5}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v0}, Lorg/eclipse/jgit/util/StringUtils;->equalsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_88

    return-object v5

    .line 81
    :cond_88
    invoke-virtual {v5}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v6

    const-string v7, "TRUE"

    invoke-static {v6, v7}, Lorg/eclipse/jgit/util/StringUtils;->equalsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_96

    move-object v2, v5

    goto :goto_a3

    .line 83
    :cond_96
    invoke-virtual {v5}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v6

    const-string v7, "FALSE"

    invoke-static {v6, v7}, Lorg/eclipse/jgit/util/StringUtils;->equalsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a3

    move-object v3, v5

    :cond_a3
    :goto_a3
    add-int/lit8 v4, v4, 0x1

    goto :goto_34
.end method

.method public getInt(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I
    .registers 12

    int-to-long v4, p5

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    .line 113
    invoke-virtual/range {v0 .. v5}, Lorg/eclipse/jgit/lib/Config;->getLong(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/32 v2, -0x80000000

    cmp-long p1, v2, v0

    if-gtz p1, :cond_19

    const-wide/32 v2, 0x7fffffff

    cmp-long p1, v0, v2

    if-gtz p1, :cond_19

    long-to-int p1, v0

    return p1

    .line 117
    :cond_19
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 118
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->integerValueOutOfRange:Ljava/lang/String;

    const/4 p5, 0x2

    new-array p5, p5, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p2, p5, v0

    const/4 p2, 0x1

    aput-object p4, p5, p2

    invoke-static {p3, p5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 117
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getLong(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)J
    .registers 14

    .line 125
    invoke-virtual {p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_7

    return-wide p5

    .line 129
    :cond_7
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    .line 130
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_12

    return-wide p5

    .line 134
    :cond_12
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lorg/eclipse/jgit/util/StringUtils;->toLowerCase(C)C

    move-result v0

    const/16 v2, 0x67

    const-wide/16 v3, 0x1

    if-eq v0, v2, :cond_37

    const/16 v2, 0x6b

    if-eq v0, v2, :cond_34

    const/16 v2, 0x6d

    if-eq v0, v2, :cond_30

    move-wide v5, v3

    goto :goto_3a

    :cond_30
    const-wide/32 v5, 0x100000

    goto :goto_3a

    :cond_34
    const-wide/16 v5, 0x400

    goto :goto_3a

    :cond_37
    const-wide/32 v5, 0x40000000

    :goto_3a
    cmp-long v0, v5, v3

    const/4 v2, 0x0

    if-lez v0, :cond_4c

    .line 146
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p3, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    .line 148
    :cond_4c
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_53

    return-wide p5

    .line 152
    :cond_53
    :try_start_53
    invoke-static {p3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p1
    :try_end_57
    .catch Ljava/lang/NumberFormatException; {:try_start_53 .. :try_end_57} :catch_59

    mul-long/2addr v5, p1

    return-wide v5

    :catch_59
    move-exception p3

    .line 154
    new-instance p5, Ljava/lang/IllegalArgumentException;

    .line 155
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p6

    iget-object p6, p6, Lorg/eclipse/jgit/internal/JGitText;->invalidIntegerValue:Ljava/lang/String;

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p2, v0, v2

    aput-object p4, v0, v1

    const/4 p2, 0x2

    aput-object p1, v0, p2

    .line 154
    invoke-static {p6, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p5, p1, p3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p5
.end method

.method public getRefSpecs(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Config;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;"
        }
    .end annotation

    .line 276
    invoke-virtual {p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/Config;->getStringList(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 277
    new-instance p2, Ljava/util/ArrayList;

    array-length p3, p1

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    .line 278
    array-length p3, p1

    const/4 p4, 0x0

    :goto_c
    if-lt p4, p3, :cond_f

    return-object p2

    :cond_f
    aget-object v0, p1, p4

    .line 279
    new-instance v1, Lorg/eclipse/jgit/transport/RefSpec;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/transport/RefSpec;-><init>(Ljava/lang/String;)V

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p4, p4, 0x1

    goto :goto_c
.end method

.method public getTimeUnit(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/concurrent/TimeUnit;)J
    .registers 13

    .line 164
    invoke-virtual {p1, p2, p3, p4}, Lorg/eclipse/jgit/lib/Config;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_7

    return-wide p5

    .line 170
    :cond_7
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 171
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_12

    return-wide p5

    :cond_12
    const-string v1, "-"

    .line 175
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_121

    const-string v0, "^(0|[1-9][0-9]*)\\s*(.*)$"

    .line 179
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 180
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 181
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-nez v1, :cond_2b

    return-wide p5

    :cond_2b
    const/4 p5, 0x1

    .line 185
    invoke-virtual {v0, p5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p6

    const/4 v1, 0x2

    .line 186
    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 191
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_42

    move-object p4, p7

    goto/16 :goto_108

    :cond_42
    const-string v1, "ns"

    const-string v2, "nanoseconds"

    .line 195
    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/DefaultTypedConfigGetter;->match(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_54

    .line 196
    sget-object p4, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    goto/16 :goto_108

    :cond_54
    const-string v1, "us"

    const-string v2, "microseconds"

    .line 199
    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/DefaultTypedConfigGetter;->match(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_66

    .line 200
    sget-object p4, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    goto/16 :goto_108

    :cond_66
    const-string v1, "ms"

    const-string v2, "milliseconds"

    .line 203
    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/DefaultTypedConfigGetter;->match(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_78

    .line 204
    sget-object p4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    goto/16 :goto_108

    :cond_78
    const-string v1, "second"

    const-string v2, "seconds"

    const-string v3, "s"

    const-string v4, "sec"

    .line 207
    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/DefaultTypedConfigGetter;->match(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8e

    .line 208
    sget-object p4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    goto/16 :goto_108

    :cond_8e
    const-string v1, "minute"

    const-string v2, "minutes"

    const-string v3, "m"

    const-string v4, "min"

    .line 211
    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/DefaultTypedConfigGetter;->match(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a3

    .line 212
    sget-object p4, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    goto :goto_108

    :cond_a3
    const-string v1, "hour"

    const-string v2, "hours"

    const-string v3, "h"

    const-string v4, "hr"

    .line 215
    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/DefaultTypedConfigGetter;->match(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b8

    .line 216
    sget-object p4, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    goto :goto_108

    :cond_b8
    const-string v1, "day"

    const-string v2, "days"

    const-string v3, "d"

    .line 219
    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/DefaultTypedConfigGetter;->match(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_cb

    .line 220
    sget-object p4, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    goto :goto_108

    :cond_cb
    const-string p5, "week"

    const-string v1, "weeks"

    const-string v2, "w"

    .line 223
    filled-new-array {v2, p5, v1}, [Ljava/lang/String;

    move-result-object p5

    invoke-static {v0, p5}, Lorg/eclipse/jgit/lib/DefaultTypedConfigGetter;->match(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p5

    if-eqz p5, :cond_df

    .line 224
    sget-object p4, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const/4 p5, 0x7

    goto :goto_108

    :cond_df
    const-string p5, "month"

    const-string v1, "months"

    const-string v2, "mon"

    .line 227
    filled-new-array {v2, p5, v1}, [Ljava/lang/String;

    move-result-object p5

    invoke-static {v0, p5}, Lorg/eclipse/jgit/lib/DefaultTypedConfigGetter;->match(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p5

    if-eqz p5, :cond_f4

    .line 228
    sget-object p4, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const/16 p5, 0x1e

    goto :goto_108

    :cond_f4
    const-string p5, "year"

    const-string v1, "years"

    const-string v2, "y"

    .line 231
    filled-new-array {v2, p5, v1}, [Ljava/lang/String;

    move-result-object p5

    invoke-static {v0, p5}, Lorg/eclipse/jgit/lib/DefaultTypedConfigGetter;->match(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p5

    if-eqz p5, :cond_11c

    .line 232
    sget-object p4, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const/16 p5, 0x16d

    .line 240
    :goto_108
    :try_start_108
    invoke-static {p6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    int-to-long p5, p5

    mul-long/2addr v1, p5

    invoke-virtual {p7, v1, v2, p4}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide p1
    :try_end_112
    .catch Ljava/lang/NumberFormatException; {:try_start_108 .. :try_end_112} :catch_113

    return-wide p1

    :catch_113
    move-exception p4

    .line 243
    invoke-static {p2, p3, v0, p1}, Lorg/eclipse/jgit/lib/DefaultTypedConfigGetter;->notTimeUnit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    .line 245
    invoke-virtual {p1, p4}, Ljava/lang/IllegalArgumentException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 246
    throw p1

    .line 236
    :cond_11c
    invoke-static {p2, p3, p4, p1}, Lorg/eclipse/jgit/lib/DefaultTypedConfigGetter;->notTimeUnit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    .line 176
    :cond_121
    invoke-static {p2, p3, p4, p1}, Lorg/eclipse/jgit/lib/DefaultTypedConfigGetter;->notTimeUnit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method
