###### Class javax.mail.internet.MailDateFormat (javax.mail.internet.MailDateFormat)
.class public Ljavax/mail/internet/MailDateFormat;
.super Ljava/text/SimpleDateFormat;
.source "MailDateFormat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;,
        Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;,
        Ljavax/mail/internet/MailDateFormat$AbstractDateParser;
    }
.end annotation


# static fields
.field private static final LEAP_SECOND:I = 0x3c

.field private static final LOGGER:Lcom/sun/mail/util/MailLogger;

.field private static final PATTERN:Ljava/lang/String; = "EEE, d MMM yyyy HH:mm:ss Z (z)"

.field private static final UNKNOWN_DAY_NAME:I = -0x1

.field private static final UTC:Ljava/util/TimeZone;

.field private static final serialVersionUID:J = -0x711451d5f59c82abL


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 130
    new-instance v0, Lcom/sun/mail/util/MailLogger;

    const/4 v1, 0x0

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-class v3, Ljavax/mail/internet/MailDateFormat;

    const-string v4, "DEBUG"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/sun/mail/util/MailLogger;-><init>(Ljava/lang/Class;Ljava/lang/String;ZLjava/io/PrintStream;)V

    sput-object v0, Ljavax/mail/internet/MailDateFormat;->LOGGER:Lcom/sun/mail/util/MailLogger;

    const-string v0, "UTC"

    .line 134
    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    sput-object v0, Ljavax/mail/internet/MailDateFormat;->UTC:Ljava/util/TimeZone;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    const-string v0, "EEE, d MMM yyyy HH:mm:ss Z (z)"

    .line 142
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p0, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    return-void
.end method

.method static synthetic access$000()Lcom/sun/mail/util/MailLogger;
    .registers 1

    .line 125
    sget-object v0, Ljavax/mail/internet/MailDateFormat;->LOGGER:Lcom/sun/mail/util/MailLogger;

    return-object v0
.end method

.method static synthetic access$100(Ljavax/mail/internet/MailDateFormat;IIIIIIII)Ljava/util/Date;
    .registers 9

    .line 125
    invoke-direct/range {p0 .. p8}, Ljavax/mail/internet/MailDateFormat;->toDate(IIIIIIII)Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 169
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    const-string p1, "EEE, d MMM yyyy HH:mm:ss Z (z)"

    .line 170
    invoke-super {p0, p1}, Ljava/text/SimpleDateFormat;->applyPattern(Ljava/lang/String;)V

    return-void
.end method

.method private superApplyPattern(Ljava/lang/String;)V
    .registers 2

    .line 285
    invoke-super {p0, p1}, Ljava/text/SimpleDateFormat;->applyPattern(Ljava/lang/String;)V

    return-void
.end method

.method private toDate(IIIIIIII)Ljava/util/Date;
    .registers 16

    const/16 v0, 0x3c

    if-ne p7, v0, :cond_6

    const/16 p7, 0x3b

    :cond_6
    move v6, p7

    .line 353
    iget-object p7, p0, Ljavax/mail/internet/MailDateFormat;->calendar:Ljava/util/Calendar;

    invoke-virtual {p7}, Ljava/util/Calendar;->getTimeZone()Ljava/util/TimeZone;

    move-result-object p7

    .line 355
    :try_start_d
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat;->calendar:Ljava/util/Calendar;

    sget-object v1, Ljavax/mail/internet/MailDateFormat;->UTC:Ljava/util/TimeZone;

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->setTimeZone(Ljava/util/TimeZone;)V

    .line 356
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat;->calendar:Ljava/util/Calendar;

    invoke-virtual {v0}, Ljava/util/Calendar;->clear()V

    .line 357
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat;->calendar:Ljava/util/Calendar;

    move v1, p4

    move v2, p3

    move v3, p2

    move v4, p5

    move v5, p6

    invoke-virtual/range {v0 .. v6}, Ljava/util/Calendar;->set(IIIIII)V

    const/4 p2, -0x1

    if-eq p1, p2, :cond_38

    .line 359
    iget-object p2, p0, Ljavax/mail/internet/MailDateFormat;->calendar:Ljava/util/Calendar;

    const/4 p3, 0x7

    .line 360
    invoke-virtual {p2, p3}, Ljava/util/Calendar;->get(I)I

    move-result p2

    if-ne p1, p2, :cond_30

    goto :goto_38

    .line 364
    :cond_30
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Inconsistent day-name"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 361
    :cond_38
    :goto_38
    iget-object p1, p0, Ljavax/mail/internet/MailDateFormat;->calendar:Ljava/util/Calendar;

    const/16 p2, 0xc

    invoke-virtual {p1, p2, p8}, Ljava/util/Calendar;->add(II)V

    .line 362
    iget-object p1, p0, Ljavax/mail/internet/MailDateFormat;->calendar:Ljava/util/Calendar;

    invoke-virtual {p1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p1
    :try_end_45
    .catchall {:try_start_d .. :try_end_45} :catchall_4b

    .line 367
    iget-object p2, p0, Ljavax/mail/internet/MailDateFormat;->calendar:Ljava/util/Calendar;

    invoke-virtual {p2, p7}, Ljava/util/Calendar;->setTimeZone(Ljava/util/TimeZone;)V

    return-object p1

    :catchall_4b
    move-exception p1

    iget-object p2, p0, Ljavax/mail/internet/MailDateFormat;->calendar:Ljava/util/Calendar;

    invoke-virtual {p2, p7}, Ljava/util/Calendar;->setTimeZone(Ljava/util/TimeZone;)V

    .line 368
    throw p1
.end method

.method private writeReplace()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/ObjectStreamException;
        }
    .end annotation

    .line 153
    new-instance v0, Ljavax/mail/internet/MailDateFormat;

    invoke-direct {v0}, Ljavax/mail/internet/MailDateFormat;-><init>()V

    const-string v1, "EEE, d MMM yyyy HH:mm:ss \'XXXXX\' (z)"

    .line 154
    invoke-direct {v0, v1}, Ljavax/mail/internet/MailDateFormat;->superApplyPattern(Ljava/lang/String;)V

    .line 155
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljavax/mail/internet/MailDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    return-object v0
.end method


# virtual methods
.method public applyLocalizedPattern(Ljava/lang/String;)V
    .registers 3

    .line 264
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Method applyLocalizedPattern() shouldn\'t be called"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public applyPattern(Ljava/lang/String;)V
    .registers 3

    .line 277
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Method applyPattern() shouldn\'t be called"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2

    .line 125
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat;->clone()Ljavax/mail/internet/MailDateFormat;

    move-result-object v0

    return-object v0
.end method

.method public clone()Ljavax/mail/internet/MailDateFormat;
    .registers 2

    .line 181
    invoke-super {p0}, Ljava/text/SimpleDateFormat;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/mail/internet/MailDateFormat;

    return-object v0
.end method

.method public format(Ljava/util/Date;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;
    .registers 4

    .line 197
    invoke-super {p0, p1, p2, p3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    move-result-object p1

    return-object p1
.end method

.method public get2DigitYearStart()Ljava/util/Date;
    .registers 3

    .line 300
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Method get2DigitYearStart() shouldn\'t be called"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/util/Date;
    .registers 6

    const/4 v0, 0x0

    if-eqz p1, :cond_31

    if-eqz p2, :cond_31

    .line 222
    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    if-ltz v1, :cond_30

    invoke-virtual {p2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v1, v2, :cond_16

    goto :goto_30

    .line 226
    :cond_16
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat;->isLenient()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 227
    new-instance v0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;

    invoke-direct {v0, p0, p1, p2}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;-><init>(Ljavax/mail/internet/MailDateFormat;Ljava/lang/String;Ljava/text/ParsePosition;)V

    invoke-virtual {v0}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->parse()Ljava/util/Date;

    move-result-object p1

    goto :goto_2f

    .line 228
    :cond_26
    new-instance v0, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;

    invoke-direct {v0, p0, p1, p2}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;-><init>(Ljavax/mail/internet/MailDateFormat;Ljava/lang/String;Ljava/text/ParsePosition;)V

    invoke-virtual {v0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parse()Ljava/util/Date;

    move-result-object p1

    :goto_2f
    return-object p1

    :cond_30
    :goto_30
    return-object v0

    .line 221
    :cond_31
    throw v0
.end method

.method public set2DigitYearStart(Ljava/util/Date;)V
    .registers 3

    .line 314
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Method set2DigitYearStart() shouldn\'t be called"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setCalendar(Ljava/util/Calendar;)V
    .registers 3

    .line 239
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Method setCalendar() shouldn\'t be called"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setDateFormatSymbols(Ljava/text/DateFormatSymbols;)V
    .registers 3

    .line 327
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Method setDateFormatSymbols() shouldn\'t be called"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setNumberFormat(Ljava/text/NumberFormat;)V
    .registers 3

    .line 251
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Method setNumberFormat() shouldn\'t be called"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class javax.mail.internet.MailDateFormat.AbstractDateParser (javax.mail.internet.MailDateFormat$AbstractDateParser)
.class abstract Ljavax/mail/internet/MailDateFormat$AbstractDateParser;
.super Ljava/lang/Object;
.source "MailDateFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljavax/mail/internet/MailDateFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "AbstractDateParser"
.end annotation


# static fields
.field static final INVALID_CHAR:I = -0x1

.field static final MAX_YEAR_DIGITS:I = 0x8


# instance fields
.field final pos:Ljava/text/ParsePosition;

.field final text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/text/ParsePosition;)V
    .registers 3

    .line 392
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 393
    iput-object p1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->text:Ljava/lang/String;

    .line 394
    iput-object p2, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    return-void
.end method


# virtual methods
.method final getAsciiDigit()I
    .registers 4

    .line 641
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->getChar()I

    move-result v0

    const/16 v1, 0x30

    if-gt v1, v0, :cond_14

    const/16 v1, 0x39

    if-gt v0, v1, :cond_14

    int-to-char v0, v0

    const/16 v1, 0xa

    .line 643
    invoke-static {v0, v1}, Ljava/lang/Character;->digit(CI)I

    move-result v0

    return v0

    :cond_14
    const/4 v1, -0x1

    if-eq v0, v1, :cond_22

    .line 646
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Ljava/text/ParsePosition;->setIndex(I)V

    :cond_22
    return v1
.end method

.method final getChar()I
    .registers 4

    .line 653
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_26

    .line 654
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->text:Ljava/lang/String;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 655
    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/text/ParsePosition;->setIndex(I)V

    return v0

    :cond_26
    const/4 v0, -0x1

    return v0
.end method

.method isValidZoneOffset(I)Z
    .registers 3

    .line 592
    rem-int/lit8 p1, p1, 0x64

    const/16 v0, 0x3c

    if-ge p1, v0, :cond_8

    const/4 p1, 0x1

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    :goto_9
    return p1
.end method

.method final parse()Ljava/util/Date;
    .registers 7

    .line 398
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    .line 400
    :try_start_6
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->tryParse()Ljava/util/Date;

    move-result-object v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_a} :catch_b

    return-object v0

    :catch_b
    move-exception v1

    .line 402
    invoke-static {}, Ljavax/mail/internet/MailDateFormat;->access$000()Lcom/sun/mail/util/MailLogger;

    move-result-object v2

    sget-object v3, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v2, v3}, Lcom/sun/mail/util/MailLogger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v2

    if-eqz v2, :cond_38

    .line 403
    invoke-static {}, Ljavax/mail/internet/MailDateFormat;->access$000()Lcom/sun/mail/util/MailLogger;

    move-result-object v2

    sget-object v3, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Bad date: \'"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->text:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v1}, Lcom/sun/mail/util/MailLogger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 405
    :cond_38
    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/text/ParsePosition;->setErrorIndex(I)V

    .line 406
    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v1, v0}, Ljava/text/ParsePosition;->setIndex(I)V

    const/4 v0, 0x0

    return-object v0
.end method

.method final parseAsciiDigits(I)I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 596
    invoke-virtual {p0, p1, p1}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->parseAsciiDigits(II)I

    move-result p1

    return p1
.end method

.method final parseAsciiDigits(II)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 600
    invoke-virtual {p0, p1, p2, v0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->parseAsciiDigits(IIZ)I

    move-result p1

    return p1
.end method

.method final parseAsciiDigits(IIZ)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    if-ge v0, p2, :cond_14

    .line 607
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->peekAsciiDigit()Z

    move-result v2

    if-eqz v2, :cond_14

    mul-int/lit8 v1, v1, 0xa

    .line 608
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->getAsciiDigit()I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_14
    if-lt v0, p1, :cond_22

    if-ne v0, p2, :cond_21

    if-nez p3, :cond_21

    .line 613
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->peekAsciiDigit()Z

    move-result p3

    if-eqz p3, :cond_21

    goto :goto_22

    :cond_21
    return v1

    .line 614
    :cond_22
    :goto_22
    iget-object p3, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {p3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-virtual {p3, v1}, Ljava/text/ParsePosition;->setIndex(I)V

    if-ne p1, p2, :cond_33

    .line 620
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_4c

    .line 621
    :cond_33
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "between "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " and "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 622
    :goto_4c
    new-instance p2, Ljava/text/ParseException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Invalid input: expected "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " ASCII digits"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p3, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    .line 623
    invoke-virtual {p3}, Ljava/text/ParsePosition;->getIndex()I

    move-result p3

    invoke-direct {p2, p1, p3}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw p2
.end method

.method final parseChar(C)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 634
    invoke-virtual {p0, p1}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipChar(C)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 635
    :cond_7
    new-instance v0, Ljava/text/ParseException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid input: expected \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\'"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    .line 636
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    invoke-direct {v0, p1, v1}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method final parseDayName()I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 417
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->getChar()I

    move-result v0

    const/4 v1, -0x1

    const-string v2, "Invalid day-name"

    if-eq v0, v1, :cond_7f

    const/16 v1, 0x46

    const/4 v3, 0x1

    if-eq v0, v1, :cond_5d

    const/16 v1, 0x4d

    const/16 v4, 0x6e

    if-eq v0, v1, :cond_53

    const/16 v1, 0x57

    const/16 v5, 0x65

    if-eq v0, v1, :cond_49

    const/16 v1, 0x53

    const/16 v6, 0x75

    if-eq v0, v1, :cond_36

    const/16 v1, 0x54

    if-ne v0, v1, :cond_69

    .line 426
    invoke-virtual {p0, v6, v5}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipPair(CC)Z

    move-result v0

    if-eqz v0, :cond_2c

    const/4 v0, 0x3

    return v0

    :cond_2c
    const/16 v0, 0x68

    .line 428
    invoke-virtual {p0, v0, v6}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipPair(CC)Z

    move-result v0

    if-eqz v0, :cond_69

    const/4 v0, 0x5

    return v0

    .line 419
    :cond_36
    invoke-virtual {p0, v6, v4}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipPair(CC)Z

    move-result v0

    if-eqz v0, :cond_3d

    return v3

    :cond_3d
    const/16 v0, 0x61

    const/16 v1, 0x74

    .line 421
    invoke-virtual {p0, v0, v1}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipPair(CC)Z

    move-result v0

    if-eqz v0, :cond_69

    const/4 v0, 0x7

    return v0

    :cond_49
    const/16 v0, 0x64

    .line 438
    invoke-virtual {p0, v5, v0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipPair(CC)Z

    move-result v0

    if-eqz v0, :cond_69

    const/4 v0, 0x4

    return v0

    :cond_53
    const/16 v0, 0x6f

    .line 433
    invoke-virtual {p0, v0, v4}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipPair(CC)Z

    move-result v0

    if-eqz v0, :cond_69

    const/4 v0, 0x2

    return v0

    :cond_5d
    const/16 v0, 0x72

    const/16 v1, 0x69

    .line 443
    invoke-virtual {p0, v0, v1}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipPair(CC)Z

    move-result v0

    if-eqz v0, :cond_69

    const/4 v0, 0x6

    return v0

    .line 451
    :cond_69
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 452
    new-instance v0, Ljava/text/ParseException;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    invoke-direct {v0, v2, v1}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v0

    .line 448
    :cond_7f
    new-instance v0, Ljava/text/ParseException;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    .line 449
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    invoke-direct {v0, v2, v1}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method final parseFoldingWhiteSpace()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 627
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipFoldingWhiteSpace()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 628
    :cond_7
    new-instance v0, Ljava/text/ParseException;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    .line 629
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    const-string v2, "Invalid input: expected FWS"

    invoke-direct {v0, v2, v1}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method final parseMonthName(Z)I
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 460
    invoke-virtual/range {p0 .. p0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->getChar()I

    move-result v1

    const/16 v2, 0x52

    const/16 v3, 0x50

    const/16 v4, 0x41

    const/16 v5, 0x43

    const/16 v6, 0x55

    const-string v7, "Invalid month"

    const/16 v8, 0x45

    const/16 v9, 0x72

    const/16 v10, 0x61

    const/16 v11, 0x75

    const/16 v12, 0x70

    const/16 v13, 0x63

    const/4 v14, 0x1

    const/16 v15, 0x65

    sparse-switch v1, :sswitch_data_180

    goto/16 :goto_16a

    :sswitch_26
    if-nez p1, :cond_16a

    goto :goto_42

    :sswitch_29
    if-nez p1, :cond_16a

    goto :goto_53

    :sswitch_2c
    if-nez p1, :cond_16a

    goto :goto_68

    :sswitch_2f
    if-nez p1, :cond_16a

    goto :goto_81

    :sswitch_32
    if-nez p1, :cond_16a

    goto/16 :goto_c1

    :sswitch_36
    if-nez p1, :cond_16a

    goto/16 :goto_115

    :sswitch_3a
    if-nez p1, :cond_16a

    goto/16 :goto_128

    :sswitch_3e
    if-nez p1, :cond_16a

    goto/16 :goto_139

    .line 536
    :goto_42
    :sswitch_42
    invoke-virtual {v0, v15, v12}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipPair(CC)Z

    move-result v1

    if-nez v1, :cond_50

    if-nez p1, :cond_16a

    .line 537
    invoke-virtual {v0, v15, v8, v12, v3}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipAlternativePair(CCCC)Z

    move-result v1

    if-eqz v1, :cond_16a

    :cond_50
    const/16 v1, 0x8

    return v1

    :goto_53
    :sswitch_53
    const/16 v1, 0x74

    .line 526
    invoke-virtual {v0, v13, v1}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipPair(CC)Z

    move-result v2

    if-nez v2, :cond_65

    if-nez p1, :cond_16a

    const/16 v2, 0x54

    .line 527
    invoke-virtual {v0, v13, v5, v1, v2}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipAlternativePair(CCCC)Z

    move-result v1

    if-eqz v1, :cond_16a

    :cond_65
    const/16 v1, 0x9

    return v1

    :goto_68
    :sswitch_68
    const/16 v1, 0x6f

    const/16 v2, 0x76

    .line 546
    invoke-virtual {v0, v1, v2}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipPair(CC)Z

    move-result v3

    if-nez v3, :cond_7e

    if-nez p1, :cond_16a

    const/16 v3, 0x4f

    const/16 v4, 0x56

    .line 547
    invoke-virtual {v0, v1, v3, v2, v4}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipAlternativePair(CCCC)Z

    move-result v1

    if-eqz v1, :cond_16a

    :cond_7e
    const/16 v1, 0xa

    return v1

    .line 486
    :goto_81
    :sswitch_81
    invoke-virtual {v0, v10}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipChar(C)Z

    move-result v1

    if-nez v1, :cond_8f

    if-nez p1, :cond_16a

    invoke-virtual {v0, v4}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipChar(C)Z

    move-result v1

    if-eqz v1, :cond_16a

    .line 487
    :cond_8f
    invoke-virtual {v0, v9}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipChar(C)Z

    move-result v1

    if-nez v1, :cond_bf

    if-nez p1, :cond_9e

    .line 488
    invoke-virtual {v0, v2}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipChar(C)Z

    move-result v1

    if-eqz v1, :cond_9e

    goto :goto_bf

    :cond_9e
    const/16 v1, 0x79

    .line 490
    invoke-virtual {v0, v1}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipChar(C)Z

    move-result v1

    if-nez v1, :cond_bd

    if-nez p1, :cond_b1

    const/16 v1, 0x59

    .line 491
    invoke-virtual {v0, v1}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipChar(C)Z

    move-result v1

    if-eqz v1, :cond_b1

    goto :goto_bd

    .line 494
    :cond_b1
    iget-object v1, v0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    sub-int/2addr v2, v14

    invoke-virtual {v1, v2}, Ljava/text/ParsePosition;->setIndex(I)V

    goto/16 :goto_16a

    :cond_bd
    :goto_bd
    const/4 v1, 0x4

    return v1

    :cond_bf
    :goto_bf
    const/4 v1, 0x2

    return v1

    .line 466
    :goto_c1
    :sswitch_c1
    invoke-virtual {v0, v11}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipChar(C)Z

    move-result v1

    const/16 v2, 0x4e

    const/16 v3, 0x6e

    if-nez v1, :cond_e4

    if-nez p1, :cond_d4

    invoke-virtual {v0, v6}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipChar(C)Z

    move-result v1

    if-eqz v1, :cond_d4

    goto :goto_e4

    .line 476
    :cond_d4
    invoke-virtual {v0, v10, v3}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipPair(CC)Z

    move-result v1

    if-nez v1, :cond_e2

    if-nez p1, :cond_16a

    .line 477
    invoke-virtual {v0, v10, v4, v3, v2}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipAlternativePair(CCCC)Z

    move-result v1

    if-eqz v1, :cond_16a

    :cond_e2
    const/4 v1, 0x0

    return v1

    :cond_e4
    :goto_e4
    const/16 v1, 0x6c

    .line 467
    invoke-virtual {v0, v1}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipChar(C)Z

    move-result v1

    if-nez v1, :cond_113

    if-nez p1, :cond_f7

    const/16 v1, 0x4c

    .line 468
    invoke-virtual {v0, v1}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipChar(C)Z

    move-result v1

    if-eqz v1, :cond_f7

    goto :goto_113

    .line 470
    :cond_f7
    invoke-virtual {v0, v3}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipChar(C)Z

    move-result v1

    if-nez v1, :cond_111

    if-nez p1, :cond_106

    .line 471
    invoke-virtual {v0, v2}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipChar(C)Z

    move-result v1

    if-eqz v1, :cond_106

    goto :goto_111

    .line 474
    :cond_106
    iget-object v1, v0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    sub-int/2addr v2, v14

    invoke-virtual {v1, v2}, Ljava/text/ParsePosition;->setIndex(I)V

    goto :goto_16a

    :cond_111
    :goto_111
    const/4 v1, 0x5

    return v1

    :cond_113
    :goto_113
    const/4 v1, 0x6

    return v1

    :goto_115
    :sswitch_115
    const/16 v1, 0x62

    .line 556
    invoke-virtual {v0, v15, v1}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipPair(CC)Z

    move-result v2

    if-nez v2, :cond_127

    if-nez p1, :cond_16a

    const/16 v2, 0x42

    .line 557
    invoke-virtual {v0, v15, v8, v1, v2}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipAlternativePair(CCCC)Z

    move-result v1

    if-eqz v1, :cond_16a

    :cond_127
    return v14

    .line 516
    :goto_128
    :sswitch_128
    invoke-virtual {v0, v15, v13}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipPair(CC)Z

    move-result v1

    if-nez v1, :cond_136

    if-nez p1, :cond_16a

    .line 517
    invoke-virtual {v0, v15, v8, v13, v5}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipAlternativePair(CCCC)Z

    move-result v1

    if-eqz v1, :cond_16a

    :cond_136
    const/16 v1, 0xb

    return v1

    :goto_139
    :sswitch_139
    const/16 v1, 0x67

    .line 503
    invoke-virtual {v0, v11, v1}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipPair(CC)Z

    move-result v4

    if-nez v4, :cond_15c

    if-nez p1, :cond_14c

    const/16 v4, 0x47

    .line 504
    invoke-virtual {v0, v11, v6, v1, v4}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipAlternativePair(CCCC)Z

    move-result v1

    if-eqz v1, :cond_14c

    goto :goto_15c

    .line 506
    :cond_14c
    invoke-virtual {v0, v12, v9}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipPair(CC)Z

    move-result v1

    if-nez v1, :cond_15a

    if-nez p1, :cond_16a

    .line 507
    invoke-virtual {v0, v12, v3, v9, v2}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipAlternativePair(CCCC)Z

    move-result v1

    if-eqz v1, :cond_16a

    :cond_15a
    const/4 v1, 0x3

    return v1

    :cond_15c
    :goto_15c
    const/4 v1, 0x7

    return v1

    .line 562
    :sswitch_15e
    new-instance v1, Ljava/text/ParseException;

    iget-object v2, v0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    invoke-direct {v1, v7, v2}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v1

    .line 564
    :cond_16a
    :goto_16a
    iget-object v1, v0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    sub-int/2addr v2, v14

    invoke-virtual {v1, v2}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 565
    new-instance v1, Ljava/text/ParseException;

    iget-object v2, v0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    invoke-direct {v1, v7, v2}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v1

    :sswitch_data_180
    .sparse-switch
        -0x1 -> :sswitch_15e
        0x41 -> :sswitch_139
        0x44 -> :sswitch_128
        0x46 -> :sswitch_115
        0x4a -> :sswitch_c1
        0x4d -> :sswitch_81
        0x4e -> :sswitch_68
        0x4f -> :sswitch_53
        0x53 -> :sswitch_42
        0x61 -> :sswitch_3e
        0x64 -> :sswitch_3a
        0x66 -> :sswitch_36
        0x6a -> :sswitch_32
        0x6d -> :sswitch_2f
        0x6e -> :sswitch_2c
        0x6f -> :sswitch_29
        0x73 -> :sswitch_26
    .end sparse-switch
.end method

.method final parseZoneOffset()I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 575
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->getChar()I

    move-result v0

    const/4 v1, -0x1

    const-string v2, "Invalid zone"

    const/4 v3, 0x1

    const/16 v4, 0x2b

    if-eq v0, v4, :cond_29

    const/16 v5, 0x2d

    if-ne v0, v5, :cond_11

    goto :goto_29

    :cond_11
    if-eq v0, v1, :cond_1d

    .line 586
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 588
    :cond_1d
    new-instance v0, Ljava/text/ParseException;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    invoke-direct {v0, v2, v1}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v0

    :cond_29
    :goto_29
    const/4 v5, 0x4

    .line 577
    invoke-virtual {p0, v5, v5, v3}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->parseAsciiDigits(IIZ)I

    move-result v5

    .line 578
    invoke-virtual {p0, v5}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->isValidZoneOffset(I)Z

    move-result v6

    if-eqz v6, :cond_41

    if-ne v0, v4, :cond_37

    goto :goto_38

    :cond_37
    move v1, v3

    .line 583
    :goto_38
    div-int/lit8 v0, v5, 0x64

    mul-int/lit8 v0, v0, 0x3c

    rem-int/lit8 v5, v5, 0x64

    add-int/2addr v0, v5

    mul-int/2addr v1, v0

    return v1

    .line 579
    :cond_41
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    add-int/lit8 v1, v1, -0x5

    invoke-virtual {v0, v1}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 580
    new-instance v0, Ljava/text/ParseException;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    invoke-direct {v0, v2, v1}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method final peekAsciiDigit()Z
    .registers 3

    .line 758
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_30

    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->text:Ljava/lang/String;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    .line 759
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x30

    if-gt v1, v0, :cond_30

    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->text:Ljava/lang/String;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    .line 760
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x39

    if-gt v0, v1, :cond_30

    const/4 v0, 0x1

    goto :goto_31

    :cond_30
    const/4 v0, 0x0

    :goto_31
    return v0
.end method

.method final peekChar(C)Z
    .registers 4

    .line 771
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1e

    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->text:Ljava/lang/String;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    .line 772
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, p1, :cond_1e

    const/4 p1, 0x1

    goto :goto_1f

    :cond_1e
    const/4 p1, 0x0

    :goto_1f
    return p1
.end method

.method peekFoldingWhiteSpace()Z
    .registers 3

    .line 764
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_40

    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->text:Ljava/lang/String;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    .line 765
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x20

    if-eq v0, v1, :cond_3e

    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->text:Ljava/lang/String;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    .line 766
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x9

    if-eq v0, v1, :cond_3e

    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->text:Ljava/lang/String;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    .line 767
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_40

    :cond_3e
    const/4 v0, 0x1

    goto :goto_41

    :cond_40
    const/4 v0, 0x0

    :goto_41
    return v0
.end method

.method final skipAlternative(CC)Z
    .registers 3

    .line 733
    invoke-virtual {p0, p1}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipChar(C)Z

    move-result p1

    if-nez p1, :cond_f

    invoke-virtual {p0, p2}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipChar(C)Z

    move-result p1

    if-eqz p1, :cond_d

    goto :goto_f

    :cond_d
    const/4 p1, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 p1, 0x1

    :goto_10
    return p1
.end method

.method final skipAlternativePair(CCCC)Z
    .registers 5

    .line 722
    invoke-virtual {p0, p1, p2}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipAlternative(CC)Z

    move-result p1

    if-eqz p1, :cond_18

    .line 723
    invoke-virtual {p0, p3, p4}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipAlternative(CC)Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_e

    return p2

    .line 726
    :cond_e
    iget-object p1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {p1}, Ljava/text/ParsePosition;->getIndex()I

    move-result p3

    sub-int/2addr p3, p2

    invoke-virtual {p1, p3}, Ljava/text/ParsePosition;->setIndex(I)V

    :cond_18
    const/4 p1, 0x0

    return p1
.end method

.method final skipAlternativeTriple(CCCCCC)Z
    .registers 7

    .line 707
    invoke-virtual {p0, p1, p2, p3, p4}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipAlternativePair(CCCC)Z

    move-result p1

    if-eqz p1, :cond_19

    .line 709
    invoke-virtual {p0, p5, p6}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipAlternative(CC)Z

    move-result p1

    if-eqz p1, :cond_e

    const/4 p1, 0x1

    return p1

    .line 712
    :cond_e
    iget-object p1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {p1}, Ljava/text/ParsePosition;->getIndex()I

    move-result p2

    add-int/lit8 p2, p2, -0x2

    invoke-virtual {p1, p2}, Ljava/text/ParsePosition;->setIndex(I)V

    :cond_19
    const/4 p1, 0x0

    return p1
.end method

.method final skipChar(C)Z
    .registers 4

    .line 748
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_28

    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->text:Ljava/lang/String;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    .line 749
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, p1, :cond_28

    .line 750
    iget-object p1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {p1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/text/ParsePosition;->setIndex(I)V

    return v1

    :cond_28
    const/4 p1, 0x0

    return p1
.end method

.method skipFoldingWhiteSpace()Z
    .registers 5

    const/16 v0, 0x20

    .line 664
    invoke-virtual {p0, v0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipChar(C)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1c

    .line 665
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->peekFoldingWhiteSpace()Z

    move-result v0

    if-nez v0, :cond_11

    return v2

    .line 668
    :cond_11
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-virtual {v0, v3}, Ljava/text/ParsePosition;->setIndex(I)V

    goto :goto_23

    .line 670
    :cond_1c
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->peekFoldingWhiteSpace()Z

    move-result v0

    if-nez v0, :cond_23

    return v1

    .line 675
    :cond_23
    :goto_23
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    .line 676
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipWhiteSpace()Z

    move-result v3

    if-eqz v3, :cond_42

    .line 677
    :cond_2f
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipNewline()Z

    move-result v3

    if-eqz v3, :cond_41

    .line 678
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipWhiteSpace()Z

    move-result v3

    if-nez v3, :cond_2f

    .line 679
    iget-object v2, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v2, v0}, Ljava/text/ParsePosition;->setIndex(I)V

    return v1

    :cond_41
    return v2

    .line 684
    :cond_42
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipNewline()Z

    move-result v3

    if-eqz v3, :cond_4f

    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipWhiteSpace()Z

    move-result v3

    if-eqz v3, :cond_4f

    return v2

    .line 687
    :cond_4f
    iget-object v2, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v2, v0}, Ljava/text/ParsePosition;->setIndex(I)V

    return v1
.end method

.method final skipNewline()Z
    .registers 3

    const/16 v0, 0xd

    const/16 v1, 0xa

    .line 699
    invoke-virtual {p0, v0, v1}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipPair(CC)Z

    move-result v0

    return v0
.end method

.method final skipPair(CC)Z
    .registers 4

    .line 737
    invoke-virtual {p0, p1}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipChar(C)Z

    move-result p1

    if-eqz p1, :cond_18

    .line 738
    invoke-virtual {p0, p2}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipChar(C)Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_e

    return p2

    .line 741
    :cond_e
    iget-object p1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {p1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    sub-int/2addr v0, p2

    invoke-virtual {p1, v0}, Ljava/text/ParsePosition;->setIndex(I)V

    :cond_18
    const/4 p1, 0x0

    return p1
.end method

.method final skipWhiteSpace()Z
    .registers 4

    .line 693
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    :goto_6
    const/16 v1, 0x20

    const/16 v2, 0x9

    .line 694
    invoke-virtual {p0, v1, v2}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->skipAlternative(CC)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_6

    .line 695
    :cond_11
    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    if-le v1, v0, :cond_1b

    const/4 v0, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v0, 0x0

    :goto_1c
    return v0
.end method

.method abstract tryParse()Ljava/util/Date;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation
.end method

###### Class javax.mail.internet.MailDateFormat.Rfc2822LenientParser (javax.mail.internet.MailDateFormat$Rfc2822LenientParser)
.class Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;
.super Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;
.source "MailDateFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljavax/mail/internet/MailDateFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Rfc2822LenientParser"
.end annotation


# instance fields
.field private hasDefaultFws:Ljava/lang/Boolean;

.field final synthetic this$0:Ljavax/mail/internet/MailDateFormat;


# direct methods
.method constructor <init>(Ljavax/mail/internet/MailDateFormat;Ljava/lang/String;Ljava/text/ParsePosition;)V
    .registers 4

    .line 890
    iput-object p1, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->this$0:Ljavax/mail/internet/MailDateFormat;

    .line 891
    invoke-direct {p0, p1, p2, p3}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;-><init>(Ljavax/mail/internet/MailDateFormat;Ljava/lang/String;Ljava/text/ParsePosition;)V

    return-void
.end method


# virtual methods
.method isMonthNameCaseSensitive()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method isValidZoneOffset(I)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method parseDay()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 905
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->skipFoldingWhiteSpace()Z

    const/4 v0, 0x1

    const/4 v1, 0x3

    .line 906
    invoke-virtual {p0, v0, v1}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->parseAsciiDigits(II)I

    move-result v0

    return v0
.end method

.method parseFwsBetweenTimeOfDayAndZone()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 957
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->skipFoldingWhiteSpace()Z

    return-void
.end method

.method parseFwsInMonth()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 913
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->hasDefaultFws:Ljava/lang/Boolean;

    const/16 v1, 0x2d

    if-nez v0, :cond_16

    .line 914
    invoke-virtual {p0, v1}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->skipChar(C)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->hasDefaultFws:Ljava/lang/Boolean;

    .line 915
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->skipFoldingWhiteSpace()Z

    goto :goto_23

    .line 916
    :cond_16
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 917
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->skipFoldingWhiteSpace()Z

    goto :goto_23

    .line 919
    :cond_20
    invoke-virtual {p0, v1}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->parseChar(C)V

    :goto_23
    return-void
.end method

.method parseHour()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x2

    .line 942
    invoke-virtual {p0, v0, v1}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->parseAsciiDigits(II)I

    move-result v0

    return v0
.end method

.method parseMinute()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x2

    .line 947
    invoke-virtual {p0, v0, v1}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->parseAsciiDigits(II)I

    move-result v0

    return v0
.end method

.method parseOptionalBegin()I
    .registers 3

    .line 896
    :goto_0
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_22

    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->peekAsciiDigit()Z

    move-result v0

    if-nez v0, :cond_22

    .line 897
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->pos:Ljava/text/ParsePosition;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/text/ParsePosition;->setIndex(I)V

    goto :goto_0

    :cond_22
    const/4 v0, -0x1

    return v0
.end method

.method parseSecond()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x2

    .line 952
    invoke-virtual {p0, v0, v1}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->parseAsciiDigits(II)I

    move-result v0

    return v0
.end method

.method parseYear()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    const/4 v0, 0x1

    const/16 v1, 0x8

    .line 930
    invoke-virtual {p0, v0, v1}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->parseAsciiDigits(II)I

    move-result v0

    const/16 v1, 0x3e8

    if-lt v0, v1, :cond_c

    return v0

    :cond_c
    const/16 v1, 0x32

    if-lt v0, v1, :cond_13

    add-int/lit16 v0, v0, 0x76c

    return v0

    :cond_13
    add-int/lit16 v0, v0, 0x7d0

    return v0
.end method

.method parseZone()I
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 963
    :try_start_1
    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    iget-object v2, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->text:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_b9

    const/16 v1, 0x2b

    .line 967
    invoke-virtual {p0, v1}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->peekChar(C)Z

    move-result v1

    if-nez v1, :cond_b4

    const/16 v1, 0x2d

    invoke-virtual {p0, v1}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->peekChar(C)Z

    move-result v1

    if-eqz v1, :cond_21

    goto/16 :goto_b4

    :cond_21
    const/16 v1, 0x55

    const/16 v2, 0x75

    const/16 v3, 0x74

    const/16 v4, 0x54

    .line 969
    invoke-virtual {p0, v1, v2, v4, v3}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->skipAlternativePair(CCCC)Z

    move-result v1

    if-eqz v1, :cond_30

    return v0

    :cond_30
    const/16 v6, 0x47

    const/16 v7, 0x67

    const/16 v8, 0x4d

    const/16 v9, 0x6d

    const/16 v10, 0x54

    const/16 v11, 0x74

    move-object v5, p0

    .line 971
    invoke-virtual/range {v5 .. v11}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->skipAlternativeTriple(CCCCCC)Z

    move-result v1

    if-eqz v1, :cond_44

    return v0

    :cond_44
    const/16 v1, 0x45

    const/16 v2, 0x65

    .line 976
    invoke-virtual {p0, v1, v2}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->skipAlternative(CC)Z

    move-result v1
    :try_end_4c
    .catch Ljava/text/ParseException; {:try_start_1 .. :try_end_4c} :catch_c7

    const-string v2, "Invalid zone"

    if-eqz v1, :cond_52

    const/4 v1, 0x4

    goto :goto_75

    :cond_52
    const/16 v1, 0x43

    const/16 v5, 0x63

    .line 978
    :try_start_56
    invoke-virtual {p0, v1, v5}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->skipAlternative(CC)Z

    move-result v1

    if-eqz v1, :cond_5e

    const/4 v1, 0x5

    goto :goto_75

    :cond_5e
    const/16 v1, 0x4d

    const/16 v5, 0x6d

    .line 980
    invoke-virtual {p0, v1, v5}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->skipAlternative(CC)Z

    move-result v1

    if-eqz v1, :cond_6a

    const/4 v1, 0x6

    goto :goto_75

    :cond_6a
    const/16 v1, 0x50

    const/16 v5, 0x70

    .line 982
    invoke-virtual {p0, v1, v5}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->skipAlternative(CC)Z

    move-result v1

    if-eqz v1, :cond_a8

    const/4 v1, 0x7

    :goto_75
    const/16 v5, 0x53

    const/16 v6, 0x73

    .line 988
    invoke-virtual {p0, v5, v6, v4, v3}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->skipAlternativePair(CCCC)Z

    move-result v5

    if-eqz v5, :cond_82

    add-int/lit8 v1, v1, 0x1

    goto :goto_8c

    :cond_82
    const/16 v5, 0x44

    const/16 v6, 0x64

    .line 990
    invoke-virtual {p0, v5, v6, v4, v3}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->skipAlternativePair(CCCC)Z

    move-result v3

    if-eqz v3, :cond_8f

    :goto_8c
    mul-int/lit8 v1, v1, 0x3c

    return v1

    .line 992
    :cond_8f
    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->pos:Ljava/text/ParsePosition;

    iget-object v3, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v1, v3}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 993
    new-instance v1, Ljava/text/ParseException;

    iget-object v3, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->pos:Ljava/text/ParsePosition;

    .line 994
    invoke-virtual {v3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v3

    invoke-direct {v1, v2, v3}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v1

    .line 985
    :cond_a8
    new-instance v1, Ljava/text/ParseException;

    iget-object v3, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->pos:Ljava/text/ParsePosition;

    .line 986
    invoke-virtual {v3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v3

    invoke-direct {v1, v2, v3}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v1

    .line 968
    :cond_b4
    :goto_b4
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->parseZoneOffset()I

    move-result v0

    return v0

    .line 964
    :cond_b9
    new-instance v1, Ljava/text/ParseException;

    const-string v2, "Missing zone"

    iget-object v3, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v3}, Ljava/text/ParsePosition;->getIndex()I

    move-result v3

    invoke-direct {v1, v2, v3}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v1
    :try_end_c7
    .catch Ljava/text/ParseException; {:try_start_56 .. :try_end_c7} :catch_c7

    :catch_c7
    move-exception v1

    .line 999
    invoke-static {}, Ljavax/mail/internet/MailDateFormat;->access$000()Lcom/sun/mail/util/MailLogger;

    move-result-object v2

    sget-object v3, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v2, v3}, Lcom/sun/mail/util/MailLogger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v2

    if-eqz v2, :cond_f4

    .line 1000
    invoke-static {}, Ljavax/mail/internet/MailDateFormat;->access$000()Lcom/sun/mail/util/MailLogger;

    move-result-object v2

    sget-object v3, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "No timezone? : \'"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->text:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v1}, Lcom/sun/mail/util/MailLogger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_f4
    return v0
.end method

.method peekFoldingWhiteSpace()Z
    .registers 3

    .line 1035
    invoke-super {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->peekFoldingWhiteSpace()Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->pos:Ljava/text/ParsePosition;

    .line 1036
    invoke-virtual {v0}, Ljava/text/ParsePosition;->getIndex()I

    move-result v0

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_25

    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->text:Ljava/lang/String;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->pos:Ljava/text/ParsePosition;

    .line 1037
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_25

    goto :goto_27

    :cond_25
    const/4 v0, 0x0

    goto :goto_28

    :cond_27
    :goto_27
    const/4 v0, 0x1

    :goto_28
    return v0
.end method

.method skipFoldingWhiteSpace()Z
    .registers 4

    .line 1014
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->peekFoldingWhiteSpace()Z

    move-result v0

    .line 1017
    :goto_4
    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    iget-object v2, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->text:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_3d

    .line 1018
    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->text:Ljava/lang/String;

    iget-object v2, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x9

    if-eq v1, v2, :cond_2f

    const/16 v2, 0xa

    if-eq v1, v2, :cond_2f

    const/16 v2, 0xd

    if-eq v1, v2, :cond_2f

    const/16 v2, 0x20

    if-eq v1, v2, :cond_2f

    goto :goto_3d

    .line 1023
    :cond_2f
    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->pos:Ljava/text/ParsePosition;

    iget-object v2, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822LenientParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/text/ParsePosition;->setIndex(I)V

    goto :goto_4

    :cond_3d
    :goto_3d
    return v0
.end method

###### Class javax.mail.internet.MailDateFormat.Rfc2822StrictParser (javax.mail.internet.MailDateFormat$Rfc2822StrictParser)
.class Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;
.super Ljavax/mail/internet/MailDateFormat$AbstractDateParser;
.source "MailDateFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljavax/mail/internet/MailDateFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Rfc2822StrictParser"
.end annotation


# instance fields
.field final synthetic this$0:Ljavax/mail/internet/MailDateFormat;


# direct methods
.method constructor <init>(Ljavax/mail/internet/MailDateFormat;Ljava/lang/String;Ljava/text/ParsePosition;)V
    .registers 4

    .line 779
    iput-object p1, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->this$0:Ljavax/mail/internet/MailDateFormat;

    .line 780
    invoke-direct {p0, p2, p3}, Ljavax/mail/internet/MailDateFormat$AbstractDateParser;-><init>(Ljava/lang/String;Ljava/text/ParsePosition;)V

    return-void
.end method


# virtual methods
.method isMonthNameCaseSensitive()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method parseDay()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 829
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->skipFoldingWhiteSpace()Z

    const/4 v0, 0x1

    const/4 v1, 0x2

    .line 830
    invoke-virtual {p0, v0, v1}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseAsciiDigits(II)I

    move-result v0

    return v0
.end method

.method parseFwsBetweenTimeOfDayAndZone()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 877
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseFoldingWhiteSpace()V

    return-void
.end method

.method parseFwsInMonth()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 844
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseFoldingWhiteSpace()V

    return-void
.end method

.method parseHour()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 865
    invoke-virtual {p0, v0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseAsciiDigits(I)I

    move-result v0

    return v0
.end method

.method parseMinute()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 869
    invoke-virtual {p0, v0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseAsciiDigits(I)I

    move-result v0

    return v0
.end method

.method parseMonth()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 837
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseFwsInMonth()V

    .line 838
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->isMonthNameCaseSensitive()Z

    move-result v0

    invoke-virtual {p0, v0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseMonthName(Z)I

    move-result v0

    .line 839
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseFwsInMonth()V

    return v0
.end method

.method parseOptionalBegin()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 818
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->peekAsciiDigit()Z

    move-result v0

    if-nez v0, :cond_13

    .line 819
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->skipFoldingWhiteSpace()Z

    .line 820
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseDayName()I

    move-result v0

    const/16 v1, 0x2c

    .line 821
    invoke-virtual {p0, v1}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseChar(C)V

    goto :goto_14

    :cond_13
    const/4 v0, -0x1

    :goto_14
    return v0
.end method

.method parseSecond()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 873
    invoke-virtual {p0, v0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseAsciiDigits(I)I

    move-result v0

    return v0
.end method

.method parseYear()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    const/16 v0, 0x8

    const/4 v1, 0x4

    .line 852
    invoke-virtual {p0, v1, v0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseAsciiDigits(II)I

    move-result v0

    const/16 v2, 0x76c

    if-lt v0, v2, :cond_c

    return v0

    .line 856
    :cond_c
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->pos:Ljava/text/ParsePosition;

    iget-object v2, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/text/ParsePosition;->setIndex(I)V

    .line 857
    :goto_18
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->text:Ljava/lang/String;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x30

    if-ne v0, v1, :cond_38

    .line 858
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->pos:Ljava/text/ParsePosition;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/text/ParsePosition;->setIndex(I)V

    goto :goto_18

    .line 860
    :cond_38
    new-instance v0, Ljava/text/ParseException;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->pos:Ljava/text/ParsePosition;

    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    const-string v2, "Invalid year"

    invoke-direct {v0, v2, v1}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method parseZone()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 881
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseZoneOffset()I

    move-result v0

    return v0
.end method

.method tryParse()Ljava/util/Date;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 785
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseOptionalBegin()I

    move-result v1

    .line 787
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseDay()I

    move-result v2

    .line 788
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseMonth()I

    move-result v3

    .line 789
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseYear()I

    move-result v4

    .line 791
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseFoldingWhiteSpace()V

    .line 793
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseHour()I

    move-result v5

    const/16 v0, 0x3a

    .line 794
    invoke-virtual {p0, v0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseChar(C)V

    .line 795
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseMinute()I

    move-result v6

    .line 796
    invoke-virtual {p0, v0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->skipChar(C)Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseSecond()I

    move-result v0

    goto :goto_2c

    :cond_2b
    const/4 v0, 0x0

    :goto_2c
    move v7, v0

    .line 798
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseFwsBetweenTimeOfDayAndZone()V

    .line 800
    invoke-virtual {p0}, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->parseZone()I

    move-result v8

    .line 803
    :try_start_34
    iget-object v0, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->this$0:Ljavax/mail/internet/MailDateFormat;

    invoke-static/range {v0 .. v8}, Ljavax/mail/internet/MailDateFormat;->access$100(Ljavax/mail/internet/MailDateFormat;IIIIIIII)Ljava/util/Date;

    move-result-object v0
    :try_end_3a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_34 .. :try_end_3a} :catch_3b

    return-object v0

    .line 806
    :catch_3b
    new-instance v0, Ljava/text/ParseException;

    iget-object v1, p0, Ljavax/mail/internet/MailDateFormat$Rfc2822StrictParser;->pos:Ljava/text/ParsePosition;

    .line 808
    invoke-virtual {v1}, Ljava/text/ParsePosition;->getIndex()I

    move-result v1

    const-string v2, "Invalid input: some of the calendar fields have invalid values, or day-name is inconsistent with date"

    invoke-direct {v0, v2, v1}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method
