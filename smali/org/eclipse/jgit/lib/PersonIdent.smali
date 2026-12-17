###### Class org.eclipse.jgit.lib.PersonIdent (org.eclipse.jgit.lib.PersonIdent)
.class public Lorg/eclipse/jgit/lib/PersonIdent;
.super Ljava/lang/Object;
.source "PersonIdent.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final emailAddress:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final tzOffset:I

.field private final when:J


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 161
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->getCurrentTime()J

    move-result-wide v0

    invoke-direct {p0, p1, p2, v0, v1}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;J)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;J)V
    .registers 12

    .line 240
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    .line 241
    invoke-virtual {v0, p3, p4}, Lorg/eclipse/jgit/util/SystemReader;->getTimezone(J)I

    move-result v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;JI)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;JI)V
    .registers 6

    .line 265
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1c

    if-eqz p2, :cond_10

    .line 273
    iput-object p1, p0, Lorg/eclipse/jgit/lib/PersonIdent;->name:Ljava/lang/String;

    .line 274
    iput-object p2, p0, Lorg/eclipse/jgit/lib/PersonIdent;->emailAddress:Ljava/lang/String;

    .line 275
    iput-wide p3, p0, Lorg/eclipse/jgit/lib/PersonIdent;->when:J

    .line 276
    iput p5, p0, Lorg/eclipse/jgit/lib/PersonIdent;->tzOffset:I

    return-void

    .line 271
    :cond_10
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 272
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->personIdentEmailNonNull:Ljava/lang/String;

    .line 271
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 268
    :cond_1c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 269
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->personIdentNameNonNull:Ljava/lang/String;

    .line 268
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Date;Ljava/util/TimeZone;)V
    .registers 11

    .line 220
    invoke-virtual {p3}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    .line 221
    invoke-virtual {p3}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    .line 220
    invoke-virtual {p4, v0, v1}, Ljava/util/TimeZone;->getOffset(J)I

    move-result p3

    const p4, 0xea60

    .line 221
    div-int v5, p3, p4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;JI)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/eclipse/jgit/util/time/ProposedTimestamp;)V
    .registers 6

    .line 178
    invoke-virtual {p3}, Lorg/eclipse/jgit/util/time/ProposedTimestamp;->millis()J

    move-result-wide v0

    invoke-direct {p0, p1, p2, v0, v1}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;J)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/PersonIdent;)V
    .registers 3

    .line 148
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getEmailAddress()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/PersonIdent;JI)V
    .registers 11

    .line 235
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getEmailAddress()Ljava/lang/String;

    move-result-object v2

    move-object v0, p0

    move-wide v3, p2

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;JI)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/PersonIdent;Ljava/util/Date;)V
    .registers 9

    .line 205
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getEmailAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    iget v5, p1, Lorg/eclipse/jgit/lib/PersonIdent;->tzOffset:I

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;JI)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/PersonIdent;Ljava/util/Date;Ljava/util/TimeZone;)V
    .registers 5

    .line 192
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getEmailAddress()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1, p2, p3}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Date;Ljava/util/TimeZone;)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 138
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object p1

    sget-object v0, Lorg/eclipse/jgit/lib/UserConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/StoredConfig;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/UserConfig;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Lorg/eclipse/jgit/lib/UserConfig;)V

    return-void
.end method

.method private constructor <init>(Lorg/eclipse/jgit/lib/UserConfig;)V
    .registers 3

    .line 245
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/UserConfig;->getCommitterName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/UserConfig;->getCommitterEmail()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static appendSanitized(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x0

    .line 100
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x20

    if-ge v0, v1, :cond_13

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-le v1, v2, :cond_10

    goto :goto_13

    :cond_10
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 103
    :cond_13
    :goto_13
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    :goto_17
    if-le v1, v0, :cond_25

    add-int/lit8 v3, v1, -0x1

    .line 104
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-le v3, v2, :cond_22

    goto :goto_25

    :cond_22
    add-int/lit8 v1, v1, -0x1

    goto :goto_17

    :cond_25
    :goto_25
    if-lt v0, v1, :cond_28

    return-void

    .line 109
    :cond_28
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0xa

    if-eq v2, v3, :cond_3b

    const/16 v3, 0x3c

    if-eq v2, v3, :cond_3b

    const/16 v3, 0x3e

    if-eq v2, v3, :cond_3b

    .line 116
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3b
    add-int/lit8 v0, v0, 0x1

    goto :goto_25
.end method

.method public static appendTimezone(Ljava/lang/StringBuilder;I)V
    .registers 5

    if-gez p1, :cond_6

    neg-int p1, p1

    const/16 v0, 0x2d

    goto :goto_8

    :cond_6
    const/16 v0, 0x2b

    .line 70
    :goto_8
    div-int/lit8 v1, p1, 0x3c

    .line 71
    rem-int/lit8 p1, p1, 0x3c

    .line 73
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v0, 0x30

    const/16 v2, 0xa

    if-ge v1, v2, :cond_18

    .line 75
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 77
    :cond_18
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-ge p1, v2, :cond_20

    .line 79
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 81
    :cond_20
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    return-void
.end method

.method public static getTimeZone(I)Ljava/util/TimeZone;
    .registers 3

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "GMT"

    .line 44
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    invoke-static {v0, p0}, Lorg/eclipse/jgit/lib/PersonIdent;->appendTimezone(Ljava/lang/StringBuilder;I)V

    .line 46
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 10

    .line 341
    instance-of v0, p1, Lorg/eclipse/jgit/lib/PersonIdent;

    const/4 v1, 0x0

    if-eqz v0, :cond_31

    .line 342
    check-cast p1, Lorg/eclipse/jgit/lib/PersonIdent;

    .line 343
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/PersonIdent;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 344
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/PersonIdent;->getEmailAddress()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getEmailAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 345
    iget-wide v2, p0, Lorg/eclipse/jgit/lib/PersonIdent;->when:J

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    iget-wide v6, p1, Lorg/eclipse/jgit/lib/PersonIdent;->when:J

    div-long/2addr v6, v4

    cmp-long p1, v2, v6

    if-nez p1, :cond_31

    const/4 p1, 0x1

    return p1

    :cond_31
    return v1
.end method

.method public getEmailAddress()Ljava/lang/String;
    .registers 2

    .line 294
    iget-object v0, p0, Lorg/eclipse/jgit/lib/PersonIdent;->emailAddress:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 285
    iget-object v0, p0, Lorg/eclipse/jgit/lib/PersonIdent;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getTimeZone()Ljava/util/TimeZone;
    .registers 2

    .line 312
    iget v0, p0, Lorg/eclipse/jgit/lib/PersonIdent;->tzOffset:I

    invoke-static {v0}, Lorg/eclipse/jgit/lib/PersonIdent;->getTimeZone(I)Ljava/util/TimeZone;

    move-result-object v0

    return-object v0
.end method

.method public getTimeZoneOffset()I
    .registers 2

    .line 322
    iget v0, p0, Lorg/eclipse/jgit/lib/PersonIdent;->tzOffset:I

    return v0
.end method

.method public getWhen()Ljava/util/Date;
    .registers 4

    .line 303
    new-instance v0, Ljava/util/Date;

    iget-wide v1, p0, Lorg/eclipse/jgit/lib/PersonIdent;->when:J

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    return-object v0
.end method

.method public hashCode()I
    .registers 6

    .line 332
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/PersonIdent;->getEmailAddress()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 334
    iget-wide v1, p0, Lorg/eclipse/jgit/lib/PersonIdent;->when:J

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    long-to-int v1, v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toExternalString()Ljava/lang/String;
    .registers 6

    .line 356
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 357
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/PersonIdent;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/PersonIdent;->appendSanitized(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    const-string v1, " <"

    .line 358
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 359
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/PersonIdent;->getEmailAddress()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/PersonIdent;->appendSanitized(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    const-string v1, "> "

    .line 360
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 361
    iget-wide v1, p0, Lorg/eclipse/jgit/lib/PersonIdent;->when:J

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    .line 362
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 363
    iget v1, p0, Lorg/eclipse/jgit/lib/PersonIdent;->tzOffset:I

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/PersonIdent;->appendTimezone(Ljava/lang/StringBuilder;I)V

    .line 364
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 371
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PersonIdent["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 373
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "EEE MMM d HH:mm:ss yyyy Z"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 374
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/PersonIdent;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 377
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/PersonIdent;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    .line 378
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 379
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/PersonIdent;->getEmailAddress()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 380
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 381
    iget-wide v2, p0, Lorg/eclipse/jgit/lib/PersonIdent;->when:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    .line 382
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 384
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
