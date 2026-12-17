###### Class org.apache.commons.text.lookup.UrlStringLookup (org.apache.commons.text.lookup.UrlStringLookup)
.class final Lorg/apache/commons/text/lookup/UrlStringLookup;
.super Lorg/apache/commons/text/lookup/AbstractStringLookup;
.source "UrlStringLookup.java"


# static fields
.field static final INSTANCE:Lorg/apache/commons/text/lookup/UrlStringLookup;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 43
    new-instance v0, Lorg/apache/commons/text/lookup/UrlStringLookup;

    invoke-direct {v0}, Lorg/apache/commons/text/lookup/UrlStringLookup;-><init>()V

    sput-object v0, Lorg/apache/commons/text/lookup/UrlStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/UrlStringLookup;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Lorg/apache/commons/text/lookup/AbstractStringLookup;-><init>()V

    return-void
.end method


# virtual methods
.method public lookup(Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 66
    :cond_4
    sget-object v0, Lorg/apache/commons/text/lookup/UrlStringLookup;->SPLIT_STR:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 67
    array-length v1, v0

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-lt v1, v3, :cond_70

    .line 72
    aget-object v0, v0, v4

    const/16 v1, 0x3a

    .line 73
    invoke-static {p1, v1}, Lorg/apache/commons/lang3/StringUtils;->substringAfter(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 75
    :try_start_18
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 77
    new-instance v5, Ljava/io/StringWriter;

    const/16 v6, 0x2000

    invoke-direct {v5, v6}, Ljava/io/StringWriter;-><init>(I)V

    new-array v6, v6, [C

    .line 79
    new-instance v7, Ljava/io/BufferedInputStream;

    invoke-virtual {v1}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v7, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_2f} :catch_62

    .line 80
    :try_start_2f
    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, v7, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_34
    .catchall {:try_start_2f .. :try_end_34} :catchall_56

    .line 82
    :goto_34
    :try_start_34
    invoke-virtual {v1, v6}, Ljava/io/InputStreamReader;->read([C)I

    move-result v8

    const/4 v9, -0x1

    if-eq v9, v8, :cond_3f

    .line 83
    invoke-virtual {v5, v6, v4, v8}, Ljava/io/StringWriter;->write([CII)V
    :try_end_3e
    .catchall {:try_start_34 .. :try_end_3e} :catchall_4a

    goto :goto_34

    .line 85
    :cond_3f
    :try_start_3f
    invoke-virtual {v1}, Ljava/io/InputStreamReader;->close()V
    :try_end_42
    .catchall {:try_start_3f .. :try_end_42} :catchall_56

    :try_start_42
    invoke-virtual {v7}, Ljava/io/BufferedInputStream;->close()V

    .line 86
    invoke-virtual {v5}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_49} :catch_62

    return-object p1

    :catchall_4a
    move-exception v5

    .line 79
    :try_start_4b
    throw v5
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_4c

    :catchall_4c
    move-exception v6

    .line 85
    :try_start_4d
    invoke-virtual {v1}, Ljava/io/InputStreamReader;->close()V
    :try_end_50
    .catchall {:try_start_4d .. :try_end_50} :catchall_51

    goto :goto_55

    :catchall_51
    move-exception v1

    :try_start_52
    invoke-virtual {v5, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_55
    throw v6
    :try_end_56
    .catchall {:try_start_52 .. :try_end_56} :catchall_56

    :catchall_56
    move-exception v1

    .line 79
    :try_start_57
    throw v1
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_58

    :catchall_58
    move-exception v5

    .line 85
    :try_start_59
    invoke-virtual {v7}, Ljava/io/BufferedInputStream;->close()V
    :try_end_5c
    .catchall {:try_start_59 .. :try_end_5c} :catchall_5d

    goto :goto_61

    :catchall_5d
    move-exception v6

    :try_start_5e
    invoke-virtual {v1, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_61
    throw v5
    :try_end_62
    .catch Ljava/lang/Exception; {:try_start_5e .. :try_end_62} :catch_62

    :catch_62
    move-exception v1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v4

    aput-object v0, v3, v2

    const-string p1, "Error looking up URL [%s] with Charset [%s]."

    .line 88
    invoke-static {v1, p1, v3}, Lorg/apache/commons/text/lookup/IllegalArgumentExceptions;->format(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    :cond_70
    new-array v0, v2, [Ljava/lang/Object;

    aput-object p1, v0, v4

    const-string p1, "Bad URL key format [%s]; expected format is DocumentPath:Key."

    .line 69
    invoke-static {p1, v0}, Lorg/apache/commons/text/lookup/IllegalArgumentExceptions;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method
