###### Class org.eclipse.jgit.util.RelativeDateFormatter (org.eclipse.jgit.util.RelativeDateFormatter)
.class public Lorg/eclipse/jgit/util/RelativeDateFormatter;
.super Ljava/lang/Object;
.source "RelativeDateFormatter.java"


# static fields
.field static final DAY_IN_MILLIS:J = 0x5265c00L

.field static final HOUR_IN_MILLIS:J = 0x36ee80L

.field static final MINUTE_IN_MILLIS:J = 0xea60L

.field static final MONTH_IN_MILLIS:J = 0x9a7ec800L

.field static final SECOND_IN_MILLIS:J = 0x3e8L

.field static final WEEK_IN_MILLIS:J = 0x240c8400L

.field static final YEAR_IN_MILLIS:J = 0x757b12c00L


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static format(Ljava/util/Date;)Ljava/lang/String;
    .registers 15

    .line 49
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->getCurrentTime()J

    move-result-wide v0

    .line 50
    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-gez p0, :cond_1a

    .line 54
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p0

    iget-object p0, p0, Lorg/eclipse/jgit/internal/JGitText;->inTheFuture:Ljava/lang/String;

    return-object p0

    :cond_1a
    const-wide/32 v4, 0xea60

    .line 57
    invoke-static {v4, v5}, Lorg/eclipse/jgit/util/RelativeDateFormatter;->upperLimit(J)J

    move-result-wide v6

    cmp-long p0, v0, v6

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-gez p0, :cond_40

    .line 58
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p0

    iget-object p0, p0, Lorg/eclipse/jgit/internal/JGitText;->secondsAgo:Ljava/lang/String;

    new-array v2, v7, [Ljava/lang/Object;

    const-wide/16 v3, 0x3e8

    .line 59
    invoke-static {v0, v1, v3, v4}, Lorg/eclipse/jgit/util/RelativeDateFormatter;->round(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v2, v6

    .line 58
    invoke-static {p0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_40
    const-wide/32 v8, 0x36ee80

    .line 62
    invoke-static {v8, v9}, Lorg/eclipse/jgit/util/RelativeDateFormatter;->upperLimit(J)J

    move-result-wide v10

    cmp-long p0, v0, v10

    if-gez p0, :cond_62

    .line 63
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p0

    iget-object p0, p0, Lorg/eclipse/jgit/internal/JGitText;->minutesAgo:Ljava/lang/String;

    new-array v2, v7, [Ljava/lang/Object;

    .line 64
    invoke-static {v0, v1, v4, v5}, Lorg/eclipse/jgit/util/RelativeDateFormatter;->round(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v2, v6

    .line 63
    invoke-static {p0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_62
    const-wide/32 v4, 0x5265c00

    .line 67
    invoke-static {v4, v5}, Lorg/eclipse/jgit/util/RelativeDateFormatter;->upperLimit(J)J

    move-result-wide v10

    cmp-long p0, v0, v10

    if-gez p0, :cond_84

    .line 68
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p0

    iget-object p0, p0, Lorg/eclipse/jgit/internal/JGitText;->hoursAgo:Ljava/lang/String;

    new-array v2, v7, [Ljava/lang/Object;

    .line 69
    invoke-static {v0, v1, v8, v9}, Lorg/eclipse/jgit/util/RelativeDateFormatter;->round(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v2, v6

    .line 68
    invoke-static {p0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_84
    const-wide/32 v8, 0x48190800

    cmp-long p0, v0, v8

    if-gez p0, :cond_a2

    .line 73
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p0

    iget-object p0, p0, Lorg/eclipse/jgit/internal/JGitText;->daysAgo:Ljava/lang/String;

    new-array v2, v7, [Ljava/lang/Object;

    .line 74
    invoke-static {v0, v1, v4, v5}, Lorg/eclipse/jgit/util/RelativeDateFormatter;->round(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v2, v6

    .line 73
    invoke-static {p0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_a2
    const-wide v4, 0x1687d2800L

    cmp-long p0, v0, v4

    if-gez p0, :cond_c5

    .line 78
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p0

    iget-object p0, p0, Lorg/eclipse/jgit/internal/JGitText;->weeksAgo:Ljava/lang/String;

    new-array v2, v7, [Ljava/lang/Object;

    const-wide/32 v3, 0x240c8400

    .line 79
    invoke-static {v0, v1, v3, v4}, Lorg/eclipse/jgit/util/RelativeDateFormatter;->round(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v2, v6

    .line 78
    invoke-static {p0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_c5
    const-wide v4, 0x757b12c00L

    cmp-long p0, v0, v4

    const-wide v8, 0x9a7ec800L

    if-gez p0, :cond_ea

    .line 83
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p0

    iget-object p0, p0, Lorg/eclipse/jgit/internal/JGitText;->monthsAgo:Ljava/lang/String;

    new-array v2, v7, [Ljava/lang/Object;

    .line 84
    invoke-static {v0, v1, v8, v9}, Lorg/eclipse/jgit/util/RelativeDateFormatter;->round(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v2, v6

    .line 83
    invoke-static {p0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_ea
    const-wide v10, 0x24b675dc00L

    cmp-long p0, v0, v10

    if-gez p0, :cond_154

    .line 88
    invoke-static {v0, v1, v8, v9}, Lorg/eclipse/jgit/util/RelativeDateFormatter;->round(JJ)J

    move-result-wide v10

    const-wide/16 v12, 0xc

    div-long/2addr v10, v12

    const-wide/16 v12, 0x1

    cmp-long p0, v10, v12

    if-lez p0, :cond_107

    .line 89
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p0

    iget-object p0, p0, Lorg/eclipse/jgit/internal/JGitText;->years:Ljava/lang/String;

    goto :goto_10d

    .line 90
    :cond_107
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p0

    iget-object p0, p0, Lorg/eclipse/jgit/internal/JGitText;->year:Ljava/lang/String;

    :goto_10d
    mul-long/2addr v4, v10

    sub-long/2addr v0, v4

    .line 91
    invoke-static {v0, v1, v8, v9}, Lorg/eclipse/jgit/util/RelativeDateFormatter;->round(JJ)J

    move-result-wide v0

    cmp-long v4, v0, v12

    if-lez v4, :cond_11e

    .line 93
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->months:Ljava/lang/String;

    goto :goto_129

    :cond_11e
    if-nez v4, :cond_127

    .line 94
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->month:Ljava/lang/String;

    goto :goto_129

    :cond_127
    const-string v4, ""

    :goto_129
    cmp-long v2, v0, v2

    if-nez v2, :cond_134

    .line 96
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->years0MonthsAgo:Ljava/lang/String;

    goto :goto_13a

    .line 97
    :cond_134
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->yearsMonthsAgo:Ljava/lang/String;

    :goto_13a
    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/Object;

    .line 98
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v3, v6

    aput-object p0, v3, v7

    const/4 p0, 0x2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v3, p0

    const/4 p0, 0x3

    aput-object v4, v3, p0

    .line 95
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 102
    :cond_154
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p0

    iget-object p0, p0, Lorg/eclipse/jgit/internal/JGitText;->yearsAgo:Ljava/lang/String;

    new-array v2, v7, [Ljava/lang/Object;

    .line 103
    invoke-static {v0, v1, v4, v5}, Lorg/eclipse/jgit/util/RelativeDateFormatter;->round(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v2, v6

    .line 102
    invoke-static {p0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static round(JJ)J
    .registers 6

    const-wide/16 v0, 0x2

    .line 112
    div-long v0, p2, v0

    add-long/2addr p0, v0

    div-long/2addr p0, p2

    return-wide p0
.end method

.method private static upperLimit(J)J
    .registers 4

    const-wide/16 v0, 0x2

    .line 107
    div-long v0, p0, v0

    add-long/2addr p0, v0

    return-wide p0
.end method
