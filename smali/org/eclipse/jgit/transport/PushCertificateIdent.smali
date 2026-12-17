###### Class org.eclipse.jgit.transport.PushCertificateIdent (org.eclipse.jgit.transport.PushCertificateIdent)
.class public Lorg/eclipse/jgit/transport/PushCertificateIdent;
.super Ljava/lang/Object;
.source "PushCertificateIdent.java"


# instance fields
.field private final raw:Ljava/lang/String;

.field private final tzOffset:I

.field private final userId:Ljava/lang/String;

.field private final when:J


# direct methods
.method public constructor <init>(Ljava/lang/String;JI)V
    .registers 8

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->userId:Ljava/lang/String;

    .line 121
    iput-wide p2, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->when:J

    .line 122
    iput p4, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->tzOffset:I

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 p1, 0x20

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    div-long/2addr p2, v1

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 124
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 125
    invoke-static {p1, p4}, Lorg/eclipse/jgit/lib/PersonIdent;->appendTimezone(Ljava/lang/StringBuilder;I)V

    .line 126
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->raw:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;JI)V
    .registers 6

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 131
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->raw:Ljava/lang/String;

    .line 132
    iput-object p2, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->userId:Ljava/lang/String;

    .line 133
    iput-wide p3, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->when:J

    .line 134
    iput p5, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->tzOffset:I

    return-void
.end method

.method public static parse(Ljava/lang/String;)Lorg/eclipse/jgit/transport/PushCertificateIdent;
    .registers 16

    .line 64
    new-instance v0, Lorg/eclipse/jgit/util/MutableInteger;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/MutableInteger;-><init>()V

    .line 65
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 66
    array-length v2, v1

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    const/16 v4, 0x20

    .line 67
    invoke-static {v1, v4, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->lastIndexOfTrim([BCI)I

    move-result v2

    if-ltz v2, :cond_72

    .line 68
    aget-byte v5, v1, v2

    if-eq v5, v4, :cond_1c

    goto/16 :goto_72

    :cond_1c
    add-int/lit8 v5, v2, 0x1

    .line 72
    invoke-static {v1, v5, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseTimeZoneOffset([BILorg/eclipse/jgit/util/MutableInteger;)I

    move-result v6

    .line 73
    iget v7, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    const/4 v8, 0x0

    if-eq v7, v5, :cond_29

    move v7, v3

    goto :goto_2a

    :cond_29
    move v7, v8

    .line 75
    :goto_2a
    invoke-static {v1, v4, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->lastIndexOfTrim([BCI)I

    move-result v2

    if-ltz v2, :cond_66

    .line 76
    aget-byte v9, v1, v2

    if-eq v9, v4, :cond_35

    goto :goto_66

    :cond_35
    add-int/2addr v2, v3

    .line 80
    invoke-static {v1, v2, v0}, Lorg/eclipse/jgit/util/RawParseUtils;->parseLongBase10([BILorg/eclipse/jgit/util/MutableInteger;)J

    move-result-wide v9

    .line 81
    iget v0, v0, Lorg/eclipse/jgit/util/MutableInteger;->value:I

    if-eq v0, v2, :cond_40

    move v0, v3

    goto :goto_41

    :cond_40
    move v0, v8

    :goto_41
    if-eqz v7, :cond_48

    if-eqz v0, :cond_48

    sub-int/2addr v2, v3

    move v14, v6

    goto :goto_53

    :cond_48
    const-wide/16 v9, 0x0

    if-eqz v7, :cond_51

    if-nez v0, :cond_51

    add-int/lit8 v2, v5, -0x1

    goto :goto_52

    .line 96
    :cond_51
    array-length v2, v1

    :goto_52
    move v14, v8

    .line 99
    :goto_53
    new-instance v11, Ljava/lang/String;

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v11, v1, v8, v2, v0}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 101
    new-instance v0, Lorg/eclipse/jgit/transport/PushCertificateIdent;

    const-wide/16 v1, 0x3e8

    mul-long v12, v9, v1

    move-object v9, v0

    move-object v10, p0

    invoke-direct/range {v9 .. v14}, Lorg/eclipse/jgit/transport/PushCertificateIdent;-><init>(Ljava/lang/String;Ljava/lang/String;JI)V

    return-object v0

    .line 77
    :cond_66
    :goto_66
    new-instance v0, Lorg/eclipse/jgit/transport/PushCertificateIdent;

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    move-object v1, v0

    move-object v2, p0

    move-object v3, p0

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/transport/PushCertificateIdent;-><init>(Ljava/lang/String;Ljava/lang/String;JI)V

    return-object v0

    .line 69
    :cond_72
    :goto_72
    new-instance v0, Lorg/eclipse/jgit/transport/PushCertificateIdent;

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    move-object v7, v0

    move-object v8, p0

    move-object v9, p0

    invoke-direct/range {v7 .. v12}, Lorg/eclipse/jgit/transport/PushCertificateIdent;-><init>(Ljava/lang/String;Ljava/lang/String;JI)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 234
    instance-of v0, p1, Lorg/eclipse/jgit/transport/PushCertificateIdent;

    if-eqz v0, :cond_12

    .line 235
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->raw:Ljava/lang/String;

    check-cast p1, Lorg/eclipse/jgit/transport/PushCertificateIdent;

    iget-object p1, p1, Lorg/eclipse/jgit/transport/PushCertificateIdent;->raw:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method public getEmailAddress()Ljava/lang/String;
    .registers 5

    .line 191
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->userId:Ljava/lang/String;

    const/16 v1, 0x3c

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_c

    return-object v1

    .line 195
    :cond_c
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->userId:Ljava/lang/String;

    const/16 v3, 0x3e

    invoke-virtual {v2, v3, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    if-gez v2, :cond_17

    return-object v1

    .line 199
    :cond_17
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->userId:Ljava/lang/String;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 5

    .line 169
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->userId:Ljava/lang/String;

    const/16 v1, 0x3c

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_14

    .line 170
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->userId:Ljava/lang/String;

    const/16 v2, 0x3e

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    if-gez v1, :cond_1a

    .line 171
    :cond_14
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->userId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    :cond_1a
    add-int/lit8 v0, v0, -0x1

    const/16 v1, 0x20

    if-ltz v0, :cond_28

    .line 174
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->userId:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-eq v2, v1, :cond_1a

    :cond_28
    const/4 v2, 0x0

    :goto_29
    if-ge v2, v0, :cond_37

    .line 178
    iget-object v3, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->userId:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v3, v1, :cond_34

    goto :goto_37

    :cond_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    .line 181
    :cond_37
    :goto_37
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->userId:Ljava/lang/String;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRaw()Ljava/lang/String;
    .registers 2

    .line 149
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->raw:Ljava/lang/String;

    return-object v0
.end method

.method public getTimeZone()Ljava/util/TimeZone;
    .registers 2

    .line 218
    iget v0, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->tzOffset:I

    invoke-static {v0}, Lorg/eclipse/jgit/lib/PersonIdent;->getTimeZone(I)Ljava/util/TimeZone;

    move-result-object v0

    return-object v0
.end method

.method public getTimeZoneOffset()I
    .registers 2

    .line 228
    iget v0, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->tzOffset:I

    return v0
.end method

.method public getUserId()Ljava/lang/String;
    .registers 2

    .line 158
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->userId:Ljava/lang/String;

    return-object v0
.end method

.method public getWhen()Ljava/util/Date;
    .registers 4

    .line 208
    new-instance v0, Ljava/util/Date;

    iget-wide v1, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->when:J

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    .line 241
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->raw:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 249
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "EEE MMM d HH:mm:ss yyyy Z"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 250
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PushCertificateIdent;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 251
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "[raw=\""

    .line 252
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->raw:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\", userId=\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 253
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->userId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 254
    iget-wide v2, p0, Lorg/eclipse/jgit/transport/PushCertificateIdent;->when:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 251
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
