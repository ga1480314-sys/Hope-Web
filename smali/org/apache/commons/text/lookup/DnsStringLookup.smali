###### Class org.apache.commons.text.lookup.DnsStringLookup (org.apache.commons.text.lookup.DnsStringLookup)
.class final Lorg/apache/commons/text/lookup/DnsStringLookup;
.super Lorg/apache/commons/text/lookup/AbstractStringLookup;
.source "DnsStringLookup.java"


# static fields
.field static final INSTANCE:Lorg/apache/commons/text/lookup/DnsStringLookup;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 64
    new-instance v0, Lorg/apache/commons/text/lookup/DnsStringLookup;

    invoke-direct {v0}, Lorg/apache/commons/text/lookup/DnsStringLookup;-><init>()V

    sput-object v0, Lorg/apache/commons/text/lookup/DnsStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/DnsStringLookup;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 69
    invoke-direct {p0}, Lorg/apache/commons/text/lookup/AbstractStringLookup;-><init>()V

    return-void
.end method


# virtual methods
.method public lookup(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 84
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\\|"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 85
    array-length v2, v1

    const/4 v3, 0x0

    .line 86
    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v6, 0x2

    if-ge v2, v6, :cond_1b

    goto :goto_21

    .line 87
    :cond_1b
    aget-object p1, v1, v5

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 89
    :goto_21
    :try_start_21
    invoke-static {p1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p1

    .line 90
    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, -0x4468640c

    if-eq v1, v2, :cond_4c

    const v2, 0x337a8b

    if-eq v1, v2, :cond_43

    const v2, 0x4fd2efc4    # 7.0778573E9f

    if-eq v1, v2, :cond_39

    goto :goto_56

    :cond_39
    const-string v1, "canonical-name"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_56

    move v3, v5

    goto :goto_57

    :cond_43
    const-string v1, "name"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_56

    goto :goto_57

    :cond_4c
    const-string v1, "address"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_56

    move v3, v6

    goto :goto_57

    :cond_56
    :goto_56
    const/4 v3, -0x1

    :goto_57
    if-eqz v3, :cond_6c

    if-eq v3, v5, :cond_67

    if-eq v3, v6, :cond_62

    .line 98
    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 96
    :cond_62
    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 94
    :cond_67
    invoke-virtual {p1}, Ljava/net/InetAddress;->getCanonicalHostName()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 92
    :cond_6c
    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostName()Ljava/lang/String;

    move-result-object p1
    :try_end_70
    .catch Ljava/net/UnknownHostException; {:try_start_21 .. :try_end_70} :catch_71

    return-object p1

    :catch_71
    return-object v0
.end method
