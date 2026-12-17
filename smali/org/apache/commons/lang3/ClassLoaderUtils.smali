###### Class org.apache.commons.lang3.ClassLoaderUtils (org.apache.commons.lang3.ClassLoaderUtils)
.class public Lorg/apache/commons/lang3/ClassLoaderUtils;
.super Ljava/lang/Object;
.source "ClassLoaderUtils.java"


# static fields
.field private static final EMPTY_URL_ARRAY:[Ljava/net/URL;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/net/URL;

    .line 31
    sput-object v0, Lorg/apache/commons/lang3/ClassLoaderUtils;->EMPTY_URL_ARRAY:[Ljava/net/URL;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getSystemURLs()[Ljava/net/URL;
    .registers 1

    .line 40
    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/commons/lang3/ClassLoaderUtils;->getURLs(Ljava/lang/ClassLoader;)[Ljava/net/URL;

    move-result-object v0

    return-object v0
.end method

.method public static getThreadURLs()[Ljava/net/URL;
    .registers 1

    .line 50
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/commons/lang3/ClassLoaderUtils;->getURLs(Ljava/lang/ClassLoader;)[Ljava/net/URL;

    move-result-object v0

    return-object v0
.end method

.method private static getURLs(Ljava/lang/ClassLoader;)[Ljava/net/URL;
    .registers 2

    .line 54
    instance-of v0, p0, Ljava/net/URLClassLoader;

    if-eqz v0, :cond_b

    check-cast p0, Ljava/net/URLClassLoader;

    invoke-virtual {p0}, Ljava/net/URLClassLoader;->getURLs()[Ljava/net/URL;

    move-result-object p0

    goto :goto_d

    :cond_b
    sget-object p0, Lorg/apache/commons/lang3/ClassLoaderUtils;->EMPTY_URL_ARRAY:[Ljava/net/URL;

    :goto_d
    return-object p0
.end method

.method public static toString(Ljava/lang/ClassLoader;)Ljava/lang/String;
    .registers 2

    .line 64
    instance-of v0, p0, Ljava/net/URLClassLoader;

    if-eqz v0, :cond_b

    .line 65
    check-cast p0, Ljava/net/URLClassLoader;

    invoke-static {p0}, Lorg/apache/commons/lang3/ClassLoaderUtils;->toString(Ljava/net/URLClassLoader;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 67
    :cond_b
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Ljava/net/URLClassLoader;)Ljava/lang/String;
    .registers 2

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/net/URLClassLoader;->getURLs()[Ljava/net/URL;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
