###### Class org.eclipse.jgit.util.GitDateParser (org.eclipse.jgit.util.GitDateParser)
.class public Lorg/eclipse/jgit/util/GitDateParser;
.super Ljava/lang/Object;
.source "GitDateParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;
    }
.end annotation


# static fields
.field public static final NEVER:Ljava/util/Date;

.field private static formatCache:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/util/Map<",
            "Ljava/util/Locale;",
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;",
            "Ljava/text/SimpleDateFormat;",
            ">;>;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 37
    new-instance v0, Ljava/util/Date;

    const-wide v1, 0x7fffffffffffffffL

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    sput-object v0, Lorg/eclipse/jgit/util/GitDateParser;->NEVER:Ljava/util/Date;

    .line 43
    new-instance v0, Lorg/eclipse/jgit/util/GitDateParser$1;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/GitDateParser$1;-><init>()V

    .line 42
    sput-object v0, Lorg/eclipse/jgit/util/GitDateParser;->formatCache:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getDateFormat(Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;Ljava/util/Locale;)Ljava/text/SimpleDateFormat;
    .registers 4

    .line 56
    sget-object v0, Lorg/eclipse/jgit/util/GitDateParser;->formatCache:Ljava/lang/ThreadLocal;

    .line 57
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 59
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    if-nez v1, :cond_1d

    .line 61
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 62
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    invoke-static {p0, p1, v1}, Lorg/eclipse/jgit/util/GitDateParser;->getNewSimpleDateFormat(Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;Ljava/util/Locale;Ljava/util/Map;)Ljava/text/SimpleDateFormat;

    move-result-object p0

    return-object p0

    .line 65
    :cond_1d
    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/text/SimpleDateFormat;

    if-eqz v0, :cond_26

    return-object v0

    .line 68
    :cond_26
    invoke-static {p0, p1, v1}, Lorg/eclipse/jgit/util/GitDateParser;->getNewSimpleDateFormat(Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;Ljava/util/Locale;Ljava/util/Map;)Ljava/text/SimpleDateFormat;

    move-result-object p0

    return-object p0
.end method

.method private static getNewSimpleDateFormat(Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;Ljava/util/Locale;Ljava/util/Map;)Ljava/text/SimpleDateFormat;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;",
            "Ljava/util/Locale;",
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;",
            "Ljava/text/SimpleDateFormat;",
            ">;)",
            "Ljava/text/SimpleDateFormat;"
        }
    .end annotation

    .line 75
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    .line 76
    invoke-static {p0}, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;->access$2(Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;)Ljava/lang/String;

    move-result-object v1

    .line 75
    invoke-virtual {v0, v1, p1}, Lorg/eclipse/jgit/util/SystemReader;->getSimpleDateFormat(Ljava/lang/String;Ljava/util/Locale;)Ljava/text/SimpleDateFormat;

    move-result-object p1

    .line 77
    invoke-interface {p2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public static parse(Ljava/lang/String;Ljava/util/Calendar;)Ljava/util/Date;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 142
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/util/GitDateParser;->parse(Ljava/lang/String;Ljava/util/Calendar;Ljava/util/Locale;)Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Ljava/lang/String;Ljava/util/Calendar;Ljava/util/Locale;)Ljava/util/Date;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 187
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "never"

    .line 190
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 191
    sget-object p0, Lorg/eclipse/jgit/util/GitDateParser;->NEVER:Ljava/util/Date;

    return-object p0

    .line 192
    :cond_f
    invoke-static {p0, p1}, Lorg/eclipse/jgit/util/GitDateParser;->parse_relative(Ljava/lang/String;Ljava/util/Calendar;)Ljava/util/Date;

    move-result-object p1

    if-eqz p1, :cond_16

    return-object p1

    .line 195
    :cond_16
    invoke-static {}, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;->values()[Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_1d
    if-lt v2, v0, :cond_69

    .line 202
    invoke-static {}, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;->values()[Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    move-result-object p1

    .line 203
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\""

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 204
    aget-object v2, p1, v1

    invoke-static {v2}, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;->access$2(Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const/4 v2, 0x1

    move v3, v2

    .line 205
    :goto_36
    array-length v4, p1

    if-ge v3, v4, :cond_4b

    const-string v4, "\", \""

    .line 206
    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v5, p1, v3

    invoke-static {v5}, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;->access$2(Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_36

    .line 207
    :cond_4b
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    new-instance p1, Ljava/text/ParseException;

    .line 209
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->cannotParseDate:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p0, v3, v1

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v3, v2

    .line 208
    invoke-static {v0, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0, v1}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw p1

    .line 195
    :cond_69
    aget-object v3, p1, v2

    .line 197
    :try_start_6b
    invoke-static {p0, v3, p2}, Lorg/eclipse/jgit/util/GitDateParser;->parse_simple(Ljava/lang/String;Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;Ljava/util/Locale;)Ljava/util/Date;

    move-result-object p0
    :try_end_6f
    .catch Ljava/text/ParseException; {:try_start_6b .. :try_end_6f} :catch_70

    return-object p0

    :catch_70
    add-int/lit8 v2, v2, 0x1

    goto :goto_1d
.end method

.method private static parse_relative(Ljava/lang/String;Ljava/util/Calendar;)Ljava/util/Date;
    .registers 14

    .line 225
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    const-string v1, "now"

    .line 228
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    if-nez p1, :cond_18

    .line 229
    new-instance p0, Ljava/util/Date;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->getCurrentTime()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Ljava/util/Date;-><init>(J)V

    goto :goto_1c

    .line 230
    :cond_18
    invoke-virtual {p1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p0

    :goto_1c
    return-object p0

    :cond_1d
    if-nez p1, :cond_34

    .line 234
    new-instance p1, Ljava/util/GregorianCalendar;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v1

    .line 235
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->getLocale()Ljava/util/Locale;

    move-result-object v2

    .line 234
    invoke-direct {p1, v1, v2}, Ljava/util/GregorianCalendar;-><init>(Ljava/util/TimeZone;Ljava/util/Locale;)V

    .line 236
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->getCurrentTime()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    goto :goto_3a

    .line 238
    :cond_34
    invoke-virtual {p1}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Calendar;

    :goto_3a
    const-string v0, "yesterday"

    .line 240
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0xd

    const/16 v2, 0xc

    const/16 v3, 0xb

    const/4 v4, 0x5

    const/4 v5, 0x0

    if-eqz v0, :cond_64

    const/4 p0, -0x1

    .line 241
    invoke-virtual {p1, v4, p0}, Ljava/util/Calendar;->add(II)V

    .line 242
    invoke-virtual {p1, v3, v5}, Ljava/util/Calendar;->set(II)V

    .line 243
    invoke-virtual {p1, v2, v5}, Ljava/util/Calendar;->set(II)V

    .line 244
    invoke-virtual {p1, v1, v5}, Ljava/util/Calendar;->set(II)V

    const/16 p0, 0xe

    .line 245
    invoke-virtual {p1, p0, v5}, Ljava/util/Calendar;->set(II)V

    .line 246
    invoke-virtual {p1, p0, v5}, Ljava/util/Calendar;->set(II)V

    .line 247
    invoke-virtual {p1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p0

    return-object p0

    :cond_64
    const-string v0, "\\.| "

    .line 251
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 252
    array-length v0, p0

    const/4 v6, 0x3

    const/4 v7, 0x0

    if-lt v0, v6, :cond_14c

    const/4 v8, 0x1

    and-int/2addr v0, v8

    if-eqz v0, :cond_14c

    .line 256
    array-length v0, p0

    sub-int/2addr v0, v8

    aget-object v0, p0, v0

    const-string v9, "ago"

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_81

    goto/16 :goto_14c

    .line 259
    :cond_81
    :goto_81
    array-length v0, p0

    const/4 v9, 0x2

    sub-int/2addr v0, v9

    if-lt v5, v0, :cond_8b

    .line 301
    invoke-virtual {p1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p0

    return-object p0

    .line 261
    :cond_8b
    :try_start_8b
    aget-object v0, p0, v5

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_91
    .catch Ljava/lang/NumberFormatException; {:try_start_8b .. :try_end_91} :catch_14c

    add-int/lit8 v10, v5, 0x1

    .line 265
    aget-object v10, p0, v10

    if-nez v10, :cond_98

    return-object v7

    .line 268
    :cond_98
    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v11

    sparse-switch v11, :sswitch_data_14e

    goto/16 :goto_14c

    :sswitch_a1
    const-string v9, "seconds"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_128

    goto/16 :goto_14c

    :sswitch_ab
    const-string v9, "minutes"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_144

    goto/16 :goto_14c

    :sswitch_b5
    const-string v9, "years"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_e7

    goto/16 :goto_14c

    :sswitch_bf
    const-string v9, "weeks"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_f5

    goto/16 :goto_14c

    :sswitch_c9
    const-string v11, "month"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_136

    goto/16 :goto_14c

    :sswitch_d3
    const-string v9, "hours"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_103

    goto/16 :goto_14c

    :sswitch_dd
    const-string v9, "year"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_e7

    goto/16 :goto_14c

    :cond_e7
    neg-int v0, v0

    .line 271
    invoke-virtual {p1, v8, v0}, Ljava/util/Calendar;->add(II)V

    goto :goto_148

    :sswitch_ec
    const-string v9, "week"

    .line 268
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_f5

    goto :goto_14c

    :cond_f5
    neg-int v0, v0

    .line 279
    invoke-virtual {p1, v6, v0}, Ljava/util/Calendar;->add(II)V

    goto :goto_148

    :sswitch_fa
    const-string v9, "hour"

    .line 268
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_103

    goto :goto_14c

    :cond_103
    neg-int v0, v0

    .line 287
    invoke-virtual {p1, v3, v0}, Ljava/util/Calendar;->add(II)V

    goto :goto_148

    :sswitch_108
    const-string v9, "days"

    .line 268
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_11a

    goto :goto_14c

    :sswitch_111
    const-string v9, "day"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_11a

    goto :goto_14c

    :cond_11a
    neg-int v0, v0

    .line 283
    invoke-virtual {p1, v4, v0}, Ljava/util/Calendar;->add(II)V

    goto :goto_148

    :sswitch_11f
    const-string v9, "second"

    .line 268
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_128

    goto :goto_14c

    :cond_128
    neg-int v0, v0

    .line 295
    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->add(II)V

    goto :goto_148

    :sswitch_12d
    const-string v11, "months"

    .line 268
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_136

    goto :goto_14c

    :cond_136
    neg-int v0, v0

    .line 275
    invoke-virtual {p1, v9, v0}, Ljava/util/Calendar;->add(II)V

    goto :goto_148

    :sswitch_13b
    const-string v9, "minute"

    .line 268
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_144

    goto :goto_14c

    :cond_144
    neg-int v0, v0

    .line 291
    invoke-virtual {p1, v2, v0}, Ljava/util/Calendar;->add(II)V

    :goto_148
    add-int/lit8 v5, v5, 0x2

    goto/16 :goto_81

    :catch_14c
    :cond_14c
    :goto_14c
    return-object v7

    nop

    :sswitch_data_14e
    .sparse-switch
        -0x400459ec -> :sswitch_13b
        -0x3fafd20d -> :sswitch_12d
        -0x3604bb8c -> :sswitch_11f
        0x1839c -> :sswitch_111
        0x2ef057 -> :sswitch_108
        0x30f5e4 -> :sswitch_fa
        0x379ff4 -> :sswitch_ec
        0x38883d -> :sswitch_dd
        0x5edc70f -> :sswitch_d3
        0x6342280 -> :sswitch_c9
        0x6bc5eff -> :sswitch_bf
        0x6d87fd6 -> :sswitch_b5
        0x3f791cdf -> :sswitch_ab
        0x756d4a7f -> :sswitch_a1
    .end sparse-switch
.end method

.method private static parse_simple(Ljava/lang/String;Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;Ljava/util/Locale;)Ljava/util/Date;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 216
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/GitDateParser;->getDateFormat(Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;Ljava/util/Locale;)Ljava/text/SimpleDateFormat;

    move-result-object p1

    const/4 p2, 0x0

    .line 217
    invoke-virtual {p1, p2}, Ljava/text/SimpleDateFormat;->setLenient(Z)V

    .line 218
    invoke-virtual {p1, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

###### Class org.eclipse.jgit.util.GitDateParser.AnonymousClass1 (org.eclipse.jgit.util.GitDateParser$1)
.class Lorg/eclipse/jgit/util/GitDateParser$1;
.super Ljava/lang/ThreadLocal;
.source "GitDateParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/GitDateParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/ThreadLocal<",
        "Ljava/util/Map<",
        "Ljava/util/Locale;",
        "Ljava/util/Map<",
        "Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;",
        "Ljava/text/SimpleDateFormat;",
        ">;>;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic initialValue()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/util/GitDateParser$1;->initialValue()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method protected initialValue()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/util/Locale;",
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;",
            "Ljava/text/SimpleDateFormat;",
            ">;>;"
        }
    .end annotation

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    return-object v0
.end method

###### Class org.eclipse.jgit.util.GitDateParser.ParseableSimpleDateFormat (org.eclipse.jgit.util.GitDateParser$ParseableSimpleDateFormat)
.class final enum Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;
.super Ljava/lang/Enum;
.source "GitDateParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/GitDateParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "ParseableSimpleDateFormat"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DEFAULT:Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

.field public static final enum ISO:Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

.field public static final enum LOCAL:Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

.field public static final enum RFC:Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

.field public static final enum SHORT:Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

.field public static final enum SHORT_WITH_DOTS:Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

.field public static final enum SHORT_WITH_DOTS_REVERSE:Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

.field public static final enum SHORT_WITH_SLASH:Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;


# instance fields
.field private final formatStr:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 16

    .line 87
    new-instance v0, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss Z"

    const-string v2, "ISO"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;->ISO:Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    .line 88
    new-instance v1, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    const-string v2, "EEE, dd MMM yyyy HH:mm:ss Z"

    const-string v4, "RFC"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;->RFC:Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    .line 89
    new-instance v2, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    const-string v4, "yyyy-MM-dd"

    const-string v6, "SHORT"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;->SHORT:Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    .line 90
    new-instance v4, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    const-string v6, "dd.MM.yyyy"

    const-string v8, "SHORT_WITH_DOTS_REVERSE"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;->SHORT_WITH_DOTS_REVERSE:Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    .line 91
    new-instance v6, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    const-string v8, "yyyy.MM.dd"

    const-string v10, "SHORT_WITH_DOTS"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v6, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;->SHORT_WITH_DOTS:Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    .line 92
    new-instance v8, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    const-string v10, "MM/dd/yyyy"

    const-string v12, "SHORT_WITH_SLASH"

    const/4 v13, 0x5

    invoke-direct {v8, v12, v13, v10}, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v8, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;->SHORT_WITH_SLASH:Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    .line 93
    new-instance v10, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    const-string v12, "EEE MMM dd HH:mm:ss yyyy Z"

    const-string v14, "DEFAULT"

    const/4 v15, 0x6

    invoke-direct {v10, v14, v15, v12}, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v10, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;->DEFAULT:Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    .line 94
    new-instance v12, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    const-string v14, "EEE MMM dd HH:mm:ss yyyy"

    const-string v15, "LOCAL"

    const/4 v13, 0x7

    invoke-direct {v12, v15, v13, v14}, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v12, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;->LOCAL:Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    const/16 v14, 0x8

    new-array v14, v14, [Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    aput-object v0, v14, v3

    aput-object v1, v14, v5

    aput-object v2, v14, v7

    aput-object v4, v14, v9

    aput-object v6, v14, v11

    const/4 v0, 0x5

    aput-object v8, v14, v0

    const/4 v0, 0x6

    aput-object v10, v14, v0

    aput-object v12, v14, v13

    .line 86
    sput-object v14, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;->ENUM$VALUES:[Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    .line 98
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 99
    iput-object p3, p0, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;->formatStr:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;)Ljava/lang/String;
    .registers 1

    .line 96
    iget-object p0, p0, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;->formatStr:Ljava/lang/String;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;->ENUM$VALUES:[Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/util/GitDateParser$ParseableSimpleDateFormat;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
