###### Class org.apache.commons.text.lookup.StringLookupFactory (org.apache.commons.text.lookup.StringLookupFactory)
.class public final Lorg/apache/commons/text/lookup/StringLookupFactory;
.super Ljava/lang/Object;
.source "StringLookupFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;
    }
.end annotation


# static fields
.field public static final DEFAULT_STRING_LOOKUPS_PROPERTY:Ljava/lang/String; = "org.apache.commons.text.lookup.StringLookupFactory.defaultStringLookups"

.field public static final INSTANCE:Lorg/apache/commons/text/lookup/StringLookupFactory;

.field static final INSTANCE_BASE64_DECODER:Lorg/apache/commons/text/lookup/FunctionStringLookup;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/text/lookup/FunctionStringLookup<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final INSTANCE_BASE64_ENCODER:Lorg/apache/commons/text/lookup/FunctionStringLookup;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/text/lookup/FunctionStringLookup<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final INSTANCE_ENVIRONMENT_VARIABLES:Lorg/apache/commons/text/lookup/FunctionStringLookup;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/text/lookup/FunctionStringLookup<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final INSTANCE_NULL:Lorg/apache/commons/text/lookup/FunctionStringLookup;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/text/lookup/FunctionStringLookup<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final INSTANCE_SYSTEM_PROPERTIES:Lorg/apache/commons/text/lookup/FunctionStringLookup;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/text/lookup/FunctionStringLookup<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final KEY_BASE64_DECODER:Ljava/lang/String; = "base64Decoder"

.field public static final KEY_BASE64_ENCODER:Ljava/lang/String; = "base64Encoder"

.field public static final KEY_CONST:Ljava/lang/String; = "const"

.field public static final KEY_DATE:Ljava/lang/String; = "date"

.field public static final KEY_DNS:Ljava/lang/String; = "dns"

.field public static final KEY_ENV:Ljava/lang/String; = "env"

.field public static final KEY_FILE:Ljava/lang/String; = "file"

.field public static final KEY_JAVA:Ljava/lang/String; = "java"

.field public static final KEY_LOCALHOST:Ljava/lang/String; = "localhost"

.field public static final KEY_PROPERTIES:Ljava/lang/String; = "properties"

.field public static final KEY_RESOURCE_BUNDLE:Ljava/lang/String; = "resourceBundle"

.field public static final KEY_SCRIPT:Ljava/lang/String; = "script"

.field public static final KEY_SYS:Ljava/lang/String; = "sys"

.field public static final KEY_URL:Ljava/lang/String; = "url"

.field public static final KEY_URL_DECODER:Ljava/lang/String; = "urlDecoder"

.field public static final KEY_URL_ENCODER:Ljava/lang/String; = "urlEncoder"

.field public static final KEY_XML:Ljava/lang/String; = "xml"


# direct methods
.method public static synthetic $r8$lambda$qEfM5BkBiyKLhxh3FFETOUT1Oj0(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$sKRTJ6Nnjl0HUfAmjreOQTU8IQQ(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 308
    new-instance v0, Lorg/apache/commons/text/lookup/StringLookupFactory;

    invoke-direct {v0}, Lorg/apache/commons/text/lookup/StringLookupFactory;-><init>()V

    sput-object v0, Lorg/apache/commons/text/lookup/StringLookupFactory;->INSTANCE:Lorg/apache/commons/text/lookup/StringLookupFactory;

    .line 330
    new-instance v0, Lorg/apache/commons/text/lookup/StringLookupFactory$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$$ExternalSyntheticLambda0;-><init>()V

    .line 331
    invoke-static {v0}, Lorg/apache/commons/text/lookup/FunctionStringLookup;->on(Ljava/util/function/Function;)Lorg/apache/commons/text/lookup/FunctionStringLookup;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/text/lookup/StringLookupFactory;->INSTANCE_BASE64_DECODER:Lorg/apache/commons/text/lookup/FunctionStringLookup;

    .line 354
    new-instance v0, Lorg/apache/commons/text/lookup/StringLookupFactory$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$$ExternalSyntheticLambda1;-><init>()V

    .line 355
    invoke-static {v0}, Lorg/apache/commons/text/lookup/FunctionStringLookup;->on(Ljava/util/function/Function;)Lorg/apache/commons/text/lookup/FunctionStringLookup;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/text/lookup/StringLookupFactory;->INSTANCE_BASE64_ENCODER:Lorg/apache/commons/text/lookup/FunctionStringLookup;

    .line 378
    new-instance v0, Lorg/apache/commons/text/lookup/StringLookupFactory$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0}, Lorg/apache/commons/text/lookup/FunctionStringLookup;->on(Ljava/util/function/Function;)Lorg/apache/commons/text/lookup/FunctionStringLookup;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/text/lookup/StringLookupFactory;->INSTANCE_ENVIRONMENT_VARIABLES:Lorg/apache/commons/text/lookup/FunctionStringLookup;

    .line 383
    new-instance v0, Lorg/apache/commons/text/lookup/StringLookupFactory$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v0}, Lorg/apache/commons/text/lookup/FunctionStringLookup;->on(Ljava/util/function/Function;)Lorg/apache/commons/text/lookup/FunctionStringLookup;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/text/lookup/StringLookupFactory;->INSTANCE_NULL:Lorg/apache/commons/text/lookup/FunctionStringLookup;

    .line 388
    new-instance v0, Lorg/apache/commons/text/lookup/StringLookupFactory$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {v0}, Lorg/apache/commons/text/lookup/FunctionStringLookup;->on(Ljava/util/function/Function;)Lorg/apache/commons/text/lookup/FunctionStringLookup;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/text/lookup/StringLookupFactory;->INSTANCE_SYSTEM_PROPERTIES:Lorg/apache/commons/text/lookup/FunctionStringLookup;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 552
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clear()V
    .registers 0

    .line 525
    invoke-static {}, Lorg/apache/commons/text/lookup/ConstantStringLookup;->clear()V

    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 331
    new-instance v0, Ljava/lang/String;

    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object p0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method static synthetic lambda$static$1(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 355
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$static$2(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method static toKey(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 534
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static toMap(Ljava/util/Map;)Ljava/util/Map;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Map<",
            "TK;TV;>;)",
            "Ljava/util/Map<",
            "TK;TV;>;"
        }
    .end annotation

    if-nez p0, :cond_6

    .line 546
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p0

    :cond_6
    return-object p0
.end method


# virtual methods
.method public addDefaultStringLookups(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/commons/text/lookup/StringLookup;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_b

    .line 567
    sget-object v0, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->INSTANCE:Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;

    invoke-virtual {v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->getDefaultStringLookups()Ljava/util/Map;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_b
    return-void
.end method

.method public base64DecoderStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 595
    sget-object v0, Lorg/apache/commons/text/lookup/StringLookupFactory;->INSTANCE_BASE64_DECODER:Lorg/apache/commons/text/lookup/FunctionStringLookup;

    return-object v0
.end method

.method public base64EncoderStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 622
    sget-object v0, Lorg/apache/commons/text/lookup/StringLookupFactory;->INSTANCE_BASE64_ENCODER:Lorg/apache/commons/text/lookup/FunctionStringLookup;

    return-object v0
.end method

.method public base64StringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 651
    sget-object v0, Lorg/apache/commons/text/lookup/StringLookupFactory;->INSTANCE_BASE64_DECODER:Lorg/apache/commons/text/lookup/FunctionStringLookup;

    return-object v0
.end method

.method public biFunctionStringLookup(Ljava/util/function/BiFunction;)Lorg/apache/commons/text/lookup/BiStringLookup;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            "U:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/BiFunction<",
            "Ljava/lang/String;",
            "TU;TR;>;)",
            "Lorg/apache/commons/text/lookup/BiStringLookup<",
            "TU;>;"
        }
    .end annotation

    .line 665
    invoke-static {p1}, Lorg/apache/commons/text/lookup/BiFunctionStringLookup;->on(Ljava/util/function/BiFunction;)Lorg/apache/commons/text/lookup/BiFunctionStringLookup;

    move-result-object p1

    return-object p1
.end method

.method public constantStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 703
    sget-object v0, Lorg/apache/commons/text/lookup/ConstantStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/ConstantStringLookup;

    return-object v0
.end method

.method public dateStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 730
    sget-object v0, Lorg/apache/commons/text/lookup/DateStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/DateStringLookup;

    return-object v0
.end method

.method public dnsStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 770
    sget-object v0, Lorg/apache/commons/text/lookup/DnsStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/DnsStringLookup;

    return-object v0
.end method

.method public environmentVariableStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 798
    sget-object v0, Lorg/apache/commons/text/lookup/StringLookupFactory;->INSTANCE_ENVIRONMENT_VARIABLES:Lorg/apache/commons/text/lookup/FunctionStringLookup;

    return-object v0
.end method

.method public fileStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 825
    sget-object v0, Lorg/apache/commons/text/lookup/FileStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/AbstractStringLookup;

    return-object v0
.end method

.method public functionStringLookup(Ljava/util/function/Function;)Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "TR;>;)",
            "Lorg/apache/commons/text/lookup/StringLookup;"
        }
    .end annotation

    .line 838
    invoke-static {p1}, Lorg/apache/commons/text/lookup/FunctionStringLookup;->on(Ljava/util/function/Function;)Lorg/apache/commons/text/lookup/FunctionStringLookup;

    move-result-object p1

    return-object p1
.end method

.method public interpolatorStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 866
    sget-object v0, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/AbstractStringLookup;

    return-object v0
.end method

.method public interpolatorStringLookup(Ljava/util/Map;)Lorg/apache/commons/text/lookup/StringLookup;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "TV;>;)",
            "Lorg/apache/commons/text/lookup/StringLookup;"
        }
    .end annotation

    .line 897
    new-instance v0, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;

    invoke-direct {v0, p1}, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;-><init>(Ljava/util/Map;)V

    return-object v0
.end method

.method public interpolatorStringLookup(Ljava/util/Map;Lorg/apache/commons/text/lookup/StringLookup;Z)Lorg/apache/commons/text/lookup/StringLookup;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/commons/text/lookup/StringLookup;",
            ">;",
            "Lorg/apache/commons/text/lookup/StringLookup;",
            "Z)",
            "Lorg/apache/commons/text/lookup/StringLookup;"
        }
    .end annotation

    .line 884
    new-instance v0, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;

    invoke-direct {v0, p1, p2, p3}, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;-><init>(Ljava/util/Map;Lorg/apache/commons/text/lookup/StringLookup;Z)V

    return-object v0
.end method

.method public interpolatorStringLookup(Lorg/apache/commons/text/lookup/StringLookup;)Lorg/apache/commons/text/lookup/StringLookup;
    .registers 3

    .line 909
    new-instance v0, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;

    invoke-direct {v0, p1}, Lorg/apache/commons/text/lookup/InterpolatorStringLookup;-><init>(Lorg/apache/commons/text/lookup/StringLookup;)V

    return-object v0
.end method

.method public javaPlatformStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 949
    sget-object v0, Lorg/apache/commons/text/lookup/JavaPlatformStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/JavaPlatformStringLookup;

    return-object v0
.end method

.method public localHostStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 982
    sget-object v0, Lorg/apache/commons/text/lookup/LocalHostStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/LocalHostStringLookup;

    return-object v0
.end method

.method public mapStringLookup(Ljava/util/Map;)Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "TV;>;)",
            "Lorg/apache/commons/text/lookup/StringLookup;"
        }
    .end annotation

    .line 993
    invoke-static {p1}, Lorg/apache/commons/text/lookup/FunctionStringLookup;->on(Ljava/util/Map;)Lorg/apache/commons/text/lookup/FunctionStringLookup;

    move-result-object p1

    return-object p1
.end method

.method public nullStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 1002
    sget-object v0, Lorg/apache/commons/text/lookup/StringLookupFactory;->INSTANCE_NULL:Lorg/apache/commons/text/lookup/FunctionStringLookup;

    return-object v0
.end method

.method public propertiesStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 1040
    sget-object v0, Lorg/apache/commons/text/lookup/PropertiesStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/PropertiesStringLookup;

    return-object v0
.end method

.method public resourceBundleStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 1073
    sget-object v0, Lorg/apache/commons/text/lookup/ResourceBundleStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/ResourceBundleStringLookup;

    return-object v0
.end method

.method public resourceBundleStringLookup(Ljava/lang/String;)Lorg/apache/commons/text/lookup/StringLookup;
    .registers 3

    .line 1101
    new-instance v0, Lorg/apache/commons/text/lookup/ResourceBundleStringLookup;

    invoke-direct {v0, p1}, Lorg/apache/commons/text/lookup/ResourceBundleStringLookup;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public scriptStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 1143
    sget-object v0, Lorg/apache/commons/text/lookup/ScriptStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/ScriptStringLookup;

    return-object v0
.end method

.method public systemPropertyStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 1170
    sget-object v0, Lorg/apache/commons/text/lookup/StringLookupFactory;->INSTANCE_SYSTEM_PROPERTIES:Lorg/apache/commons/text/lookup/FunctionStringLookup;

    return-object v0
.end method

.method public urlDecoderStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 1203
    sget-object v0, Lorg/apache/commons/text/lookup/UrlDecoderStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/UrlDecoderStringLookup;

    return-object v0
.end method

.method public urlEncoderStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 1236
    sget-object v0, Lorg/apache/commons/text/lookup/UrlEncoderStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/UrlEncoderStringLookup;

    return-object v0
.end method

.method public urlStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 1282
    sget-object v0, Lorg/apache/commons/text/lookup/UrlStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/UrlStringLookup;

    return-object v0
.end method

.method public xmlStringLookup()Lorg/apache/commons/text/lookup/StringLookup;
    .registers 2

    .line 1316
    sget-object v0, Lorg/apache/commons/text/lookup/XmlStringLookup;->INSTANCE:Lorg/apache/commons/text/lookup/XmlStringLookup;

    return-object v0
.end method

###### Class org.apache.commons.text.lookup.StringLookupFactory.DefaultStringLookupsHolder (org.apache.commons.text.lookup.StringLookupFactory$DefaultStringLookupsHolder)
.class final Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;
.super Ljava/lang/Object;
.source "StringLookupFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/text/lookup/StringLookupFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DefaultStringLookupsHolder"
.end annotation


# static fields
.field static final INSTANCE:Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;


# instance fields
.field private final defaultStringLookups:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/commons/text/lookup/StringLookup;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 215
    new-instance v0, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;

    invoke-static {}, Ljava/lang/System;->getProperties()Ljava/util/Properties;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;-><init>(Ljava/util/Properties;)V

    sput-object v0, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->INSTANCE:Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;

    return-void
.end method

.method constructor <init>(Ljava/util/Properties;)V
    .registers 4

    .line 287
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "org.apache.commons.text.lookup.StringLookupFactory.defaultStringLookups"

    .line 289
    invoke-virtual {p1, v0}, Ljava/util/Properties;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 290
    invoke-virtual {p1, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->parseStringLookups(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    goto :goto_18

    .line 291
    :cond_14
    invoke-static {}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->createDefaultStringLookups()Ljava/util/Map;

    move-result-object p1

    .line 293
    :goto_18
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->defaultStringLookups:Ljava/util/Map;

    return-void
.end method

.method private static addLookup(Lorg/apache/commons/text/lookup/DefaultStringLookup;Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/text/lookup/DefaultStringLookup;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/commons/text/lookup/StringLookup;",
            ">;)V"
        }
    .end annotation

    .line 224
    invoke-virtual {p0}, Lorg/apache/commons/text/lookup/DefaultStringLookup;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/commons/text/lookup/StringLookupFactory;->toKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/commons/text/lookup/DefaultStringLookup;->getStringLookup()Lorg/apache/commons/text/lookup/StringLookup;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 226
    sget-object v0, Lorg/apache/commons/text/lookup/DefaultStringLookup;->BASE64_DECODER:Lorg/apache/commons/text/lookup/DefaultStringLookup;

    invoke-virtual {v0, p0}, Lorg/apache/commons/text/lookup/DefaultStringLookup;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    const-string v0, "base64"

    .line 228
    invoke-static {v0}, Lorg/apache/commons/text/lookup/StringLookupFactory;->toKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/commons/text/lookup/DefaultStringLookup;->getStringLookup()Lorg/apache/commons/text/lookup/StringLookup;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_24
    return-void
.end method

.method private static createDefaultStringLookups()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/commons/text/lookup/StringLookup;",
            ">;"
        }
    .end annotation

    .line 237
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 239
    sget-object v1, Lorg/apache/commons/text/lookup/DefaultStringLookup;->BASE64_DECODER:Lorg/apache/commons/text/lookup/DefaultStringLookup;

    invoke-static {v1, v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->addLookup(Lorg/apache/commons/text/lookup/DefaultStringLookup;Ljava/util/Map;)V

    .line 240
    sget-object v1, Lorg/apache/commons/text/lookup/DefaultStringLookup;->BASE64_ENCODER:Lorg/apache/commons/text/lookup/DefaultStringLookup;

    invoke-static {v1, v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->addLookup(Lorg/apache/commons/text/lookup/DefaultStringLookup;Ljava/util/Map;)V

    .line 241
    sget-object v1, Lorg/apache/commons/text/lookup/DefaultStringLookup;->CONST:Lorg/apache/commons/text/lookup/DefaultStringLookup;

    invoke-static {v1, v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->addLookup(Lorg/apache/commons/text/lookup/DefaultStringLookup;Ljava/util/Map;)V

    .line 242
    sget-object v1, Lorg/apache/commons/text/lookup/DefaultStringLookup;->DATE:Lorg/apache/commons/text/lookup/DefaultStringLookup;

    invoke-static {v1, v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->addLookup(Lorg/apache/commons/text/lookup/DefaultStringLookup;Ljava/util/Map;)V

    .line 243
    sget-object v1, Lorg/apache/commons/text/lookup/DefaultStringLookup;->ENVIRONMENT:Lorg/apache/commons/text/lookup/DefaultStringLookup;

    invoke-static {v1, v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->addLookup(Lorg/apache/commons/text/lookup/DefaultStringLookup;Ljava/util/Map;)V

    .line 244
    sget-object v1, Lorg/apache/commons/text/lookup/DefaultStringLookup;->FILE:Lorg/apache/commons/text/lookup/DefaultStringLookup;

    invoke-static {v1, v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->addLookup(Lorg/apache/commons/text/lookup/DefaultStringLookup;Ljava/util/Map;)V

    .line 245
    sget-object v1, Lorg/apache/commons/text/lookup/DefaultStringLookup;->JAVA:Lorg/apache/commons/text/lookup/DefaultStringLookup;

    invoke-static {v1, v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->addLookup(Lorg/apache/commons/text/lookup/DefaultStringLookup;Ljava/util/Map;)V

    .line 246
    sget-object v1, Lorg/apache/commons/text/lookup/DefaultStringLookup;->LOCAL_HOST:Lorg/apache/commons/text/lookup/DefaultStringLookup;

    invoke-static {v1, v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->addLookup(Lorg/apache/commons/text/lookup/DefaultStringLookup;Ljava/util/Map;)V

    .line 247
    sget-object v1, Lorg/apache/commons/text/lookup/DefaultStringLookup;->PROPERTIES:Lorg/apache/commons/text/lookup/DefaultStringLookup;

    invoke-static {v1, v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->addLookup(Lorg/apache/commons/text/lookup/DefaultStringLookup;Ljava/util/Map;)V

    .line 248
    sget-object v1, Lorg/apache/commons/text/lookup/DefaultStringLookup;->RESOURCE_BUNDLE:Lorg/apache/commons/text/lookup/DefaultStringLookup;

    invoke-static {v1, v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->addLookup(Lorg/apache/commons/text/lookup/DefaultStringLookup;Ljava/util/Map;)V

    .line 249
    sget-object v1, Lorg/apache/commons/text/lookup/DefaultStringLookup;->SYSTEM_PROPERTIES:Lorg/apache/commons/text/lookup/DefaultStringLookup;

    invoke-static {v1, v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->addLookup(Lorg/apache/commons/text/lookup/DefaultStringLookup;Ljava/util/Map;)V

    .line 250
    sget-object v1, Lorg/apache/commons/text/lookup/DefaultStringLookup;->URL_DECODER:Lorg/apache/commons/text/lookup/DefaultStringLookup;

    invoke-static {v1, v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->addLookup(Lorg/apache/commons/text/lookup/DefaultStringLookup;Ljava/util/Map;)V

    .line 251
    sget-object v1, Lorg/apache/commons/text/lookup/DefaultStringLookup;->URL_ENCODER:Lorg/apache/commons/text/lookup/DefaultStringLookup;

    invoke-static {v1, v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->addLookup(Lorg/apache/commons/text/lookup/DefaultStringLookup;Ljava/util/Map;)V

    .line 252
    sget-object v1, Lorg/apache/commons/text/lookup/DefaultStringLookup;->XML:Lorg/apache/commons/text/lookup/DefaultStringLookup;

    invoke-static {v1, v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->addLookup(Lorg/apache/commons/text/lookup/DefaultStringLookup;Ljava/util/Map;)V

    return-object v0
.end method

.method private static parseStringLookups(Ljava/lang/String;)Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/commons/text/lookup/StringLookup;",
            ">;"
        }
    .end annotation

    .line 265
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    :try_start_5
    const-string v1, "[\\s,]+"

    .line 268
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_d
    if-ge v3, v2, :cond_25

    aget-object v4, v1, v3

    .line 269
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_22

    .line 270
    invoke-virtual {v4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/apache/commons/text/lookup/DefaultStringLookup;->valueOf(Ljava/lang/String;)Lorg/apache/commons/text/lookup/DefaultStringLookup;

    move-result-object v4

    invoke-static {v4, v0}, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->addLookup(Lorg/apache/commons/text/lookup/DefaultStringLookup;Ljava/util/Map;)V
    :try_end_22
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_22} :catch_26

    :cond_22
    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :cond_25
    return-object v0

    :catch_26
    move-exception v0

    .line 274
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid default string lookups definition: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method getDefaultStringLookups()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/apache/commons/text/lookup/StringLookup;",
            ">;"
        }
    .end annotation

    .line 301
    iget-object v0, p0, Lorg/apache/commons/text/lookup/StringLookupFactory$DefaultStringLookupsHolder;->defaultStringLookups:Ljava/util/Map;

    return-object v0
.end method

###### Class org.apache.commons.text.lookup.StringLookupFactory$$ExternalSyntheticLambda0 (org.apache.commons.text.lookup.StringLookupFactory$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/apache/commons/text/lookup/StringLookupFactory$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/commons/text/lookup/StringLookupFactory;->lambda$static$0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.commons.text.lookup.StringLookupFactory$$ExternalSyntheticLambda1 (org.apache.commons.text.lookup.StringLookupFactory$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/apache/commons/text/lookup/StringLookupFactory$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/commons/text/lookup/StringLookupFactory;->lambda$static$1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.commons.text.lookup.StringLookupFactory$$ExternalSyntheticLambda2 (org.apache.commons.text.lookup.StringLookupFactory$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/apache/commons/text/lookup/StringLookupFactory$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/commons/text/lookup/StringLookupFactory;->$r8$lambda$qEfM5BkBiyKLhxh3FFETOUT1Oj0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.commons.text.lookup.StringLookupFactory$$ExternalSyntheticLambda3 (org.apache.commons.text.lookup.StringLookupFactory$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/apache/commons/text/lookup/StringLookupFactory$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/commons/text/lookup/StringLookupFactory;->lambda$static$2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.apache.commons.text.lookup.StringLookupFactory$$ExternalSyntheticLambda4 (org.apache.commons.text.lookup.StringLookupFactory$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/apache/commons/text/lookup/StringLookupFactory$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/apache/commons/text/lookup/StringLookupFactory;->$r8$lambda$sKRTJ6Nnjl0HUfAmjreOQTU8IQQ(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
