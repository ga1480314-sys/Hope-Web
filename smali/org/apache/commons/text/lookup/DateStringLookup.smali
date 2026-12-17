###### Class org.apache.commons.text.lookup.DateStringLookup (org.apache.commons.text.lookup.DateStringLookup)
.class final Lorg/apache/commons/text/lookup/DateStringLookup;
.super Lorg/apache/commons/text/lookup/AbstractStringLookup;
.source "DateStringLookup.java"


# static fields
.field static final INSTANCE:Lorg/apache/commons/text/lookup/DateStringLookup;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 52
    new-instance v0, Lorg/apache/commons/text/lookup/DateStringLookup;

    invoke-direct {v0}, Lorg/apache/commons/text/lookup/DateStringLookup;-><init>()V

    sput-object v0, Lorg/apache/commons/text/lookup/DateStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/DateStringLookup;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 57
    invoke-direct {p0}, Lorg/apache/commons/text/lookup/AbstractStringLookup;-><init>()V

    return-void
.end method

.method private formatDate(JLjava/lang/String;)Ljava/lang/String;
    .registers 5

    if-eqz p3, :cond_15

    .line 72
    :try_start_2
    invoke-static {p3}, Lorg/apache/commons/lang3/time/FastDateFormat;->getInstance(Ljava/lang/String;)Lorg/apache/commons/lang3/time/FastDateFormat;

    move-result-object p3
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_6} :catch_7

    goto :goto_16

    :catch_7
    move-exception p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p3, p2, v0

    const-string p3, "Invalid date format: [%s]"

    .line 74
    invoke-static {p1, p3, p2}, Lorg/apache/commons/text/lookup/IllegalArgumentExceptions;->format(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    :cond_15
    const/4 p3, 0x0

    :goto_16
    if-nez p3, :cond_1c

    .line 78
    invoke-static {}, Lorg/apache/commons/lang3/time/FastDateFormat;->getInstance()Lorg/apache/commons/lang3/time/FastDateFormat;

    move-result-object p3

    .line 80
    :cond_1c
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p3, v0}, Lorg/apache/commons/lang3/time/FastDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public lookup(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 92
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p1}, Lorg/apache/commons/text/lookup/DateStringLookup;->formatDate(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
