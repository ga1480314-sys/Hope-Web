###### Class org.apache.commons.lang3.Charsets (org.apache.commons.lang3.Charsets)
.class Lorg/apache/commons/lang3/Charsets;
.super Ljava/lang/Object;
.source "Charsets.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static toCharset(Ljava/lang/String;)Ljava/nio/charset/Charset;
    .registers 1

    if-nez p0, :cond_7

    .line 56
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object p0

    goto :goto_b

    :cond_7
    invoke-static {p0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p0

    :goto_b
    return-object p0
.end method

.method static toCharset(Ljava/nio/charset/Charset;)Ljava/nio/charset/Charset;
    .registers 1

    if-nez p0, :cond_6

    .line 44
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object p0

    :cond_6
    return-object p0
.end method

.method static toCharsetName(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    if-nez p0, :cond_a

    .line 66
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object p0

    :cond_a
    return-object p0
.end method
