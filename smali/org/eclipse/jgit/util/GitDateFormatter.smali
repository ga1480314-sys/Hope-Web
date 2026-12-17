###### Class org.eclipse.jgit.util.GitDateFormatter (org.eclipse.jgit.util.GitDateFormatter)
.class public Lorg/eclipse/jgit/util/GitDateFormatter;
.super Ljava/lang/Object;
.source "GitDateFormatter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/util/GitDateFormatter$Format;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$util$GitDateFormatter$Format:[I


# instance fields
.field private dateTimeInstance:Ljava/text/DateFormat;

.field private dateTimeInstance2:Ljava/text/DateFormat;

.field private final format:Lorg/eclipse/jgit/util/GitDateFormatter$Format;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$util$GitDateFormatter$Format()[I
    .registers 3

    .line 27
    sget-object v0, Lorg/eclipse/jgit/util/GitDateFormatter;->$SWITCH_TABLE$org$eclipse$jgit$util$GitDateFormatter$Format:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->values()[Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->DEFAULT:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->ISO:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->LOCAL:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->LOCALE:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_31
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_31} :catch_31

    :catch_31
    :try_start_31
    sget-object v1, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->LOCALELOCAL:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_3b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_31 .. :try_end_3b} :catch_3b

    :catch_3b
    :try_start_3b
    sget-object v1, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->RAW:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_44
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3b .. :try_end_44} :catch_44

    :catch_44
    :try_start_44
    sget-object v1, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->RELATIVE:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_4d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_44 .. :try_end_4d} :catch_4d

    :catch_4d
    :try_start_4d
    sget-object v1, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->RFC:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_56
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4d .. :try_end_56} :catch_56

    :catch_56
    :try_start_56
    sget-object v1, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->SHORT:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_5f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_56 .. :try_end_5f} :catch_5f

    :catch_5f
    sput-object v0, Lorg/eclipse/jgit/util/GitDateFormatter;->$SWITCH_TABLE$org$eclipse$jgit$util$GitDateFormatter$Format:[I

    return-object v0
.end method

.method public constructor <init>(Lorg/eclipse/jgit/util/GitDateFormatter$Format;)V
    .registers 4

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    iput-object p1, p0, Lorg/eclipse/jgit/util/GitDateFormatter;->format:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    .line 95
    invoke-static {}, Lorg/eclipse/jgit/util/GitDateFormatter;->$SWITCH_TABLE$org$eclipse$jgit$util$GitDateFormatter$Format()[I

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_6b

    const/4 v0, 0x3

    if-eq p1, v0, :cond_5f

    const/4 v0, 0x4

    if-eq p1, v0, :cond_53

    const/4 v0, 0x5

    if-eq p1, v0, :cond_47

    const/4 v0, 0x6

    if-eq p1, v0, :cond_3b

    const/16 v0, 0x8

    if-eq p1, v0, :cond_27

    const/16 v0, 0x9

    if-eq p1, v0, :cond_27

    goto :goto_76

    .line 119
    :cond_27
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object p1

    const/4 v0, 0x2

    .line 120
    invoke-virtual {p1, v0, v0}, Lorg/eclipse/jgit/util/SystemReader;->getDateTimeInstance(II)Ljava/text/DateFormat;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/util/GitDateFormatter;->dateTimeInstance:Ljava/text/DateFormat;

    const-string v0, "Z"

    .line 122
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/SystemReader;->getSimpleDateFormat(Ljava/lang/String;)Ljava/text/SimpleDateFormat;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/util/GitDateFormatter;->dateTimeInstance2:Ljava/text/DateFormat;

    goto :goto_76

    .line 115
    :cond_3b
    new-instance p1, Ljava/text/SimpleDateFormat;

    const-string v0, "yyyy-MM-dd"

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p1, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object p1, p0, Lorg/eclipse/jgit/util/GitDateFormatter;->dateTimeInstance:Ljava/text/DateFormat;

    goto :goto_76

    .line 111
    :cond_47
    new-instance p1, Ljava/text/SimpleDateFormat;

    const-string v0, "EEE, dd MMM yyyy HH:mm:ss Z"

    .line 112
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p1, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 111
    iput-object p1, p0, Lorg/eclipse/jgit/util/GitDateFormatter;->dateTimeInstance:Ljava/text/DateFormat;

    goto :goto_76

    .line 103
    :cond_53
    new-instance p1, Ljava/text/SimpleDateFormat;

    const-string v0, "yyyy-MM-dd HH:mm:ss Z"

    .line 104
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p1, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 103
    iput-object p1, p0, Lorg/eclipse/jgit/util/GitDateFormatter;->dateTimeInstance:Ljava/text/DateFormat;

    goto :goto_76

    .line 107
    :cond_5f
    new-instance p1, Ljava/text/SimpleDateFormat;

    const-string v0, "EEE MMM dd HH:mm:ss yyyy"

    .line 108
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p1, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 107
    iput-object p1, p0, Lorg/eclipse/jgit/util/GitDateFormatter;->dateTimeInstance:Ljava/text/DateFormat;

    goto :goto_76

    .line 99
    :cond_6b
    new-instance p1, Ljava/text/SimpleDateFormat;

    const-string v0, "EEE MMM dd HH:mm:ss yyyy Z"

    .line 100
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p1, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 99
    iput-object p1, p0, Lorg/eclipse/jgit/util/GitDateFormatter;->dateTimeInstance:Ljava/text/DateFormat;

    :goto_76
    return-void
.end method


# virtual methods
.method public formatDate(Lorg/eclipse/jgit/lib/PersonIdent;)Ljava/lang/String;
    .registers 12

    .line 137
    invoke-static {}, Lorg/eclipse/jgit/util/GitDateFormatter;->$SWITCH_TABLE$org$eclipse$jgit$util$GitDateFormatter$Format()[I

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/util/GitDateFormatter;->format:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_d7

    const/4 v2, 0x3

    if-eq v0, v2, :cond_bf

    const/4 v3, 0x7

    if-eq v0, v3, :cond_82

    const/16 v1, 0x8

    if-eq v0, v1, :cond_3e

    const/16 v1, 0x9

    if-eq v0, v1, :cond_bf

    .line 166
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v0

    if-nez v0, :cond_2a

    .line 168
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->getTimeZone()Ljava/util/TimeZone;

    .line 169
    :cond_2a
    iget-object v0, p0, Lorg/eclipse/jgit/util/GitDateFormatter;->dateTimeInstance:Ljava/text/DateFormat;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 170
    iget-object v0, p0, Lorg/eclipse/jgit/util/GitDateFormatter;->dateTimeInstance:Ljava/text/DateFormat;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getWhen()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 158
    :cond_3e
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v0

    if-nez v0, :cond_4c

    .line 160
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/SystemReader;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v0

    .line 161
    :cond_4c
    iget-object v1, p0, Lorg/eclipse/jgit/util/GitDateFormatter;->dateTimeInstance:Ljava/text/DateFormat;

    invoke-virtual {v1, v0}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 162
    iget-object v1, p0, Lorg/eclipse/jgit/util/GitDateFormatter;->dateTimeInstance2:Ljava/text/DateFormat;

    invoke-virtual {v1, v0}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 163
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/eclipse/jgit/util/GitDateFormatter;->dateTimeInstance:Ljava/text/DateFormat;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getWhen()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 164
    iget-object v1, p0, Lorg/eclipse/jgit/util/GitDateFormatter;->dateTimeInstance2:Ljava/text/DateFormat;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getWhen()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 163
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 139
    :cond_82
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getTimeZoneOffset()I

    move-result v0

    if-gez v0, :cond_8b

    const-string v3, "-"

    goto :goto_8d

    :cond_8b
    const-string v3, "+"

    :goto_8d
    if-gez v0, :cond_90

    neg-int v0, v0

    .line 146
    :cond_90
    div-int/lit8 v4, v0, 0x3c

    .line 147
    rem-int/lit8 v0, v0, 0x3c

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    .line 149
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getWhen()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    div-long/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 v6, 0x0

    aput-object p1, v5, v6

    const/4 p1, 0x1

    aput-object v3, v5, p1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v5, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v5, v2

    const-string p1, "%d %s%02d%02d"

    .line 148
    invoke-static {p1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 154
    :cond_bf
    iget-object v0, p0, Lorg/eclipse/jgit/util/GitDateFormatter;->dateTimeInstance:Ljava/text/DateFormat;

    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v1

    .line 155
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/SystemReader;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v1

    .line 154
    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 156
    iget-object v0, p0, Lorg/eclipse/jgit/util/GitDateFormatter;->dateTimeInstance:Ljava/text/DateFormat;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getWhen()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 151
    :cond_d7
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/PersonIdent;->getWhen()Ljava/util/Date;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/util/RelativeDateFormatter;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.util.GitDateFormatter.Format (org.eclipse.jgit.util.GitDateFormatter$Format)
.class public final enum Lorg/eclipse/jgit/util/GitDateFormatter$Format;
.super Ljava/lang/Enum;
.source "GitDateFormatter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/util/GitDateFormatter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Format"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/util/GitDateFormatter$Format;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DEFAULT:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/util/GitDateFormatter$Format;

.field public static final enum ISO:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

.field public static final enum LOCAL:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

.field public static final enum LOCALE:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

.field public static final enum LOCALELOCAL:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

.field public static final enum RAW:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

.field public static final enum RELATIVE:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

.field public static final enum RFC:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

.field public static final enum SHORT:Lorg/eclipse/jgit/util/GitDateFormatter$Format;


# direct methods
.method static constructor <clinit>()V
    .registers 16

    .line 40
    new-instance v0, Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    const-string v1, "DEFAULT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;-><init>(Ljava/lang/String;I)V

    .line 43
    sput-object v0, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->DEFAULT:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    .line 45
    new-instance v1, Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    const-string v3, "RELATIVE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;-><init>(Ljava/lang/String;I)V

    .line 48
    sput-object v1, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->RELATIVE:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    .line 50
    new-instance v3, Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    const-string v5, "LOCAL"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;-><init>(Ljava/lang/String;I)V

    .line 53
    sput-object v3, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->LOCAL:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    .line 55
    new-instance v5, Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    const-string v7, "ISO"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;-><init>(Ljava/lang/String;I)V

    .line 58
    sput-object v5, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->ISO:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    .line 60
    new-instance v7, Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    const-string v9, "RFC"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;-><init>(Ljava/lang/String;I)V

    .line 63
    sput-object v7, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->RFC:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    .line 65
    new-instance v9, Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    const-string v11, "SHORT"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;-><init>(Ljava/lang/String;I)V

    .line 68
    sput-object v9, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->SHORT:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    .line 70
    new-instance v11, Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    const-string v13, "RAW"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;-><init>(Ljava/lang/String;I)V

    .line 73
    sput-object v11, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->RAW:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    .line 75
    new-instance v13, Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    const-string v15, "LOCALE"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;-><init>(Ljava/lang/String;I)V

    .line 78
    sput-object v13, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->LOCALE:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    .line 80
    new-instance v15, Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    const-string v14, "LOCALELOCAL"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lorg/eclipse/jgit/util/GitDateFormatter$Format;-><init>(Ljava/lang/String;I)V

    .line 83
    sput-object v15, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->LOCALELOCAL:Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    const/16 v14, 0x9

    new-array v14, v14, [Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    aput-object v0, v14, v2

    aput-object v1, v14, v4

    aput-object v3, v14, v6

    aput-object v5, v14, v8

    aput-object v7, v14, v10

    const/4 v0, 0x5

    aput-object v9, v14, v0

    const/4 v0, 0x6

    aput-object v11, v14, v0

    const/4 v0, 0x7

    aput-object v13, v14, v0

    aput-object v15, v14, v12

    .line 38
    sput-object v14, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->ENUM$VALUES:[Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 38
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/util/GitDateFormatter$Format;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/util/GitDateFormatter$Format;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/util/GitDateFormatter$Format;->ENUM$VALUES:[Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/util/GitDateFormatter$Format;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
