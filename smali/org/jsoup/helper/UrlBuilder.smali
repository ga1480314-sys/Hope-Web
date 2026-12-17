###### Class org.jsoup.helper.UrlBuilder (org.jsoup.helper.UrlBuilder)
.class final Lorg/jsoup/helper/UrlBuilder;
.super Ljava/lang/Object;
.source "UrlBuilder.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field q:Ljava/lang/StringBuilder;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field u:Ljava/net/URL;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method constructor <init>(Ljava/net/URL;)V
    .registers 3

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lorg/jsoup/helper/UrlBuilder;->u:Ljava/net/URL;

    .line 29
    invoke-virtual {p1}, Ljava/net/URL;->getQuery()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1b

    .line 30
    invoke-static {}, Lorg/jsoup/internal/StringUtil;->borrowBuilder()Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lorg/jsoup/helper/UrlBuilder;->u:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->getQuery()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iput-object p1, p0, Lorg/jsoup/helper/UrlBuilder;->q:Ljava/lang/StringBuilder;

    :cond_1b
    return-void
.end method

.method private static appendToAscii(Ljava/lang/String;ZLjava/lang/StringBuilder;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 90
    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_40

    .line 91
    invoke-virtual {p0, v0}, Ljava/lang/String;->codePointAt(I)I

    move-result v1

    const/16 v2, 0x20

    if-ne v1, v2, :cond_1e

    if-eqz p1, :cond_18

    const/16 v1, 0x2b

    .line 93
    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    goto :goto_1a

    :cond_18
    const-string v1, "%20"

    :goto_1a
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_3d

    :cond_1e
    const/16 v2, 0x7f

    if-le v1, v2, :cond_39

    .line 95
    new-instance v2, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Character;->toChars(I)[C

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([C)V

    sget-object v1, Lorg/jsoup/helper/DataUtil;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3d

    :cond_39
    int-to-char v1, v1

    .line 98
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_3d
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_40
    return-void
.end method

.method private static decodePart(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 82
    :try_start_0
    sget-object v0, Lorg/jsoup/helper/DataUtil;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_a
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_a} :catch_b

    return-object p0

    :catch_b
    move-exception p0

    .line 84
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method appendKeyVal(Lorg/jsoup/Connection$KeyVal;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lorg/jsoup/helper/UrlBuilder;->q:Ljava/lang/StringBuilder;

    if-nez v0, :cond_b

    .line 71
    invoke-static {}, Lorg/jsoup/internal/StringUtil;->borrowBuilder()Ljava/lang/StringBuilder;

    move-result-object v0

    iput-object v0, p0, Lorg/jsoup/helper/UrlBuilder;->q:Ljava/lang/StringBuilder;

    goto :goto_10

    :cond_b
    const/16 v1, 0x26

    .line 73
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 74
    :goto_10
    iget-object v0, p0, Lorg/jsoup/helper/UrlBuilder;->q:Ljava/lang/StringBuilder;

    .line 75
    invoke-interface {p1}, Lorg/jsoup/Connection$KeyVal;->key()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lorg/jsoup/helper/DataUtil;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x3d

    .line 76
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 77
    invoke-interface {p1}, Lorg/jsoup/Connection$KeyVal;->value()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lorg/jsoup/helper/DataUtil;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method build()Ljava/net/URL;
    .registers 10

    .line 36
    :try_start_0
    new-instance v8, Ljava/net/URI;

    iget-object v0, p0, Lorg/jsoup/helper/UrlBuilder;->u:Ljava/net/URL;

    .line 37
    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Lorg/jsoup/helper/UrlBuilder;->u:Ljava/net/URL;

    .line 38
    invoke-virtual {v0}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lorg/jsoup/helper/UrlBuilder;->u:Ljava/net/URL;

    .line 39
    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jsoup/helper/UrlBuilder;->decodePart(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/net/IDN;->toASCII(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lorg/jsoup/helper/UrlBuilder;->u:Ljava/net/URL;

    .line 40
    invoke-virtual {v0}, Ljava/net/URL;->getPort()I

    move-result v4

    iget-object v0, p0, Lorg/jsoup/helper/UrlBuilder;->u:Ljava/net/URL;

    .line 41
    invoke-virtual {v0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jsoup/helper/UrlBuilder;->decodePart(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Ljava/net/URI;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    invoke-virtual {v8}, Ljava/net/URI;->toASCIIString()Ljava/lang/String;

    move-result-object v0

    .line 46
    iget-object v1, p0, Lorg/jsoup/helper/UrlBuilder;->q:Ljava/lang/StringBuilder;

    if-nez v1, :cond_42

    iget-object v1, p0, Lorg/jsoup/helper/UrlBuilder;->u:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->getRef()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_78

    .line 47
    :cond_42
    invoke-static {}, Lorg/jsoup/internal/StringUtil;->borrowBuilder()Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 48
    iget-object v1, p0, Lorg/jsoup/helper/UrlBuilder;->q:Ljava/lang/StringBuilder;

    if-eqz v1, :cond_5d

    const/16 v1, 0x3f

    .line 49
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 50
    iget-object v1, p0, Lorg/jsoup/helper/UrlBuilder;->q:Ljava/lang/StringBuilder;

    invoke-static {v1}, Lorg/jsoup/internal/StringUtil;->releaseBuilder(Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2, v0}, Lorg/jsoup/helper/UrlBuilder;->appendToAscii(Ljava/lang/String;ZLjava/lang/StringBuilder;)V

    .line 52
    :cond_5d
    iget-object v1, p0, Lorg/jsoup/helper/UrlBuilder;->u:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->getRef()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_74

    const/16 v1, 0x23

    .line 53
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 54
    iget-object v1, p0, Lorg/jsoup/helper/UrlBuilder;->u:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->getRef()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Lorg/jsoup/helper/UrlBuilder;->appendToAscii(Ljava/lang/String;ZLjava/lang/StringBuilder;)V

    .line 56
    :cond_74
    invoke-static {v0}, Lorg/jsoup/internal/StringUtil;->releaseBuilder(Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v0

    .line 58
    :cond_78
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lorg/jsoup/helper/UrlBuilder;->u:Ljava/net/URL;
    :try_end_7f
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_7f} :catch_80
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_7f} :catch_80
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_7f} :catch_80

    return-object v1

    .line 65
    :catch_80
    iget-object v0, p0, Lorg/jsoup/helper/UrlBuilder;->u:Ljava/net/URL;

    return-object v0
.end method
