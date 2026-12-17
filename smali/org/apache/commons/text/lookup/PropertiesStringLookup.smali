###### Class org.apache.commons.text.lookup.PropertiesStringLookup (org.apache.commons.text.lookup.PropertiesStringLookup)
.class final Lorg/apache/commons/text/lookup/PropertiesStringLookup;
.super Lorg/apache/commons/text/lookup/AbstractStringLookup;
.source "PropertiesStringLookup.java"


# static fields
.field static final INSTANCE:Lorg/apache/commons/text/lookup/PropertiesStringLookup;

.field static final SEPARATOR:Ljava/lang/String; = "::"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 47
    new-instance v0, Lorg/apache/commons/text/lookup/PropertiesStringLookup;

    invoke-direct {v0}, Lorg/apache/commons/text/lookup/PropertiesStringLookup;-><init>()V

    sput-object v0, Lorg/apache/commons/text/lookup/PropertiesStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/PropertiesStringLookup;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 62
    invoke-direct {p0}, Lorg/apache/commons/text/lookup/AbstractStringLookup;-><init>()V

    return-void
.end method

.method static toPropertyKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "::"

    .line 56
    invoke-static {p0, v0, p1}, Lorg/apache/commons/text/lookup/AbstractStringLookup;->toLookupKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public lookup(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    const-string v0, "::"

    .line 83
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 84
    array-length v2, v1

    const/4 v3, 0x1

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-lt v2, v4, :cond_50

    .line 89
    aget-object v1, v1, v5

    .line 90
    invoke-static {p1, v0}, Lorg/apache/commons/lang3/StringUtils;->substringAfter(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 92
    :try_start_16
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    new-array v2, v5, [Ljava/lang/String;

    .line 93
    invoke-static {v1, v2}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v2

    new-array v6, v5, [Ljava/nio/file/OpenOption;

    invoke-static {v2, v6}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_27} :catch_42

    .line 94
    :try_start_27
    invoke-virtual {v0, v2}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_34

    if-eqz v2, :cond_2f

    .line 95
    :try_start_2c
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 96
    :cond_2f
    invoke-virtual {v0, p1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_33} :catch_42

    return-object p1

    :catchall_34
    move-exception v0

    .line 93
    :try_start_35
    throw v0
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_36

    :catchall_36
    move-exception v6

    if-eqz v2, :cond_41

    .line 95
    :try_start_39
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_3d

    goto :goto_41

    :catchall_3d
    move-exception v2

    :try_start_3e
    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_41
    :goto_41
    throw v6
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_42} :catch_42

    :catch_42
    move-exception v0

    new-array v2, v4, [Ljava/lang/Object;

    aput-object v1, v2, v5

    aput-object p1, v2, v3

    const-string p1, "Error looking up properties [%s] and key [%s]."

    .line 98
    invoke-static {v0, p1, v2}, Lorg/apache/commons/text/lookup/IllegalArgumentExceptions;->format(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    :cond_50
    new-array v0, v4, [Ljava/lang/Object;

    aput-object p1, v0, v5

    const-string p1, "DocumentPath"

    const-string v1, "Key"

    .line 87
    invoke-static {p1, v1}, Lorg/apache/commons/text/lookup/PropertiesStringLookup;->toPropertyKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v3

    const-string p1, "Bad properties key format [%s]; expected format is %s."

    .line 86
    invoke-static {p1, v0}, Lorg/apache/commons/text/lookup/IllegalArgumentExceptions;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method
