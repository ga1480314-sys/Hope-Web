###### Class cn.leancloud.gson.GsonWrapper (cn.leancloud.gson.GsonWrapper)
.class public Lcn/leancloud/gson/GsonWrapper;
.super Ljava/lang/Object;
.source "GsonWrapper.java"


# static fields
.field public static final DEFFAULT_DATE_FORMAT:Ljava/lang/String; = "yyyy-MM-dd HH:mm:ss"

.field static final baseOperationAdapter:Lcn/leancloud/gson/BaseOperationAdapter;

.field public static final defaultLocale:Ljava/util/Locale;

.field public static final defaultTimeZone:Ljava/util/TimeZone;

.field static final gson:Lcom/google/gson/Gson;

.field static final jsonArrayAdapter:Lcn/leancloud/gson/JSONArrayAdapter;

.field static final jsonObjectAdapter:Lcn/leancloud/gson/JSONObjectAdapter;

.field static final objectDeserializer:Lcn/leancloud/gson/ObjectDeserializer;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 22
    new-instance v0, Lcn/leancloud/gson/ObjectDeserializer;

    invoke-direct {v0}, Lcn/leancloud/gson/ObjectDeserializer;-><init>()V

    sput-object v0, Lcn/leancloud/gson/GsonWrapper;->objectDeserializer:Lcn/leancloud/gson/ObjectDeserializer;

    .line 23
    new-instance v1, Lcn/leancloud/gson/BaseOperationAdapter;

    invoke-direct {v1}, Lcn/leancloud/gson/BaseOperationAdapter;-><init>()V

    sput-object v1, Lcn/leancloud/gson/GsonWrapper;->baseOperationAdapter:Lcn/leancloud/gson/BaseOperationAdapter;

    .line 24
    new-instance v2, Lcn/leancloud/gson/JSONObjectAdapter;

    invoke-direct {v2}, Lcn/leancloud/gson/JSONObjectAdapter;-><init>()V

    sput-object v2, Lcn/leancloud/gson/GsonWrapper;->jsonObjectAdapter:Lcn/leancloud/gson/JSONObjectAdapter;

    .line 25
    new-instance v3, Lcn/leancloud/gson/JSONArrayAdapter;

    invoke-direct {v3}, Lcn/leancloud/gson/JSONArrayAdapter;-><init>()V

    sput-object v3, Lcn/leancloud/gson/GsonWrapper;->jsonArrayAdapter:Lcn/leancloud/gson/JSONArrayAdapter;

    .line 27
    new-instance v4, Lcom/google/gson/GsonBuilder;

    invoke-direct {v4}, Lcom/google/gson/GsonBuilder;-><init>()V

    invoke-virtual {v4}, Lcom/google/gson/GsonBuilder;->serializeNulls()Lcom/google/gson/GsonBuilder;

    move-result-object v4

    const/4 v5, 0x3

    new-array v5, v5, [I

    fill-array-data v5, :array_13e

    .line 28
    invoke-virtual {v4, v5}, Lcom/google/gson/GsonBuilder;->excludeFieldsWithModifiers([I)Lcom/google/gson/GsonBuilder;

    move-result-object v4

    const-class v5, Lcn/leancloud/LCObject;

    .line 29
    invoke-virtual {v4, v5, v0}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v4

    const-class v5, Lcn/leancloud/LCUser;

    .line 30
    invoke-virtual {v4, v5, v0}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v4

    const-class v5, Lcn/leancloud/LCFile;

    .line 31
    invoke-virtual {v4, v5, v0}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v4

    const-class v5, Lcn/leancloud/LCRole;

    .line 32
    invoke-virtual {v4, v5, v0}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v4

    const-class v5, Lcn/leancloud/LCStatus;

    .line 33
    invoke-virtual {v4, v5, v0}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v4

    const-class v5, Lcn/leancloud/LCInstallation;

    .line 34
    invoke-virtual {v4, v5, v0}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v4

    const-class v5, Lcn/leancloud/LCFriendshipRequest;

    .line 35
    invoke-virtual {v4, v5, v0}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v4

    const-class v5, Lcn/leancloud/LCFriendship;

    .line 36
    invoke-virtual {v4, v5, v0}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v4, Lcn/leancloud/ops/BaseOperation;

    .line 37
    invoke-virtual {v0, v4, v1}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v4, Lcn/leancloud/ops/AddOperation;

    .line 38
    invoke-virtual {v0, v4, v1}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v4, Lcn/leancloud/ops/AddRelationOperation;

    .line 39
    invoke-virtual {v0, v4, v1}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v4, Lcn/leancloud/ops/AddUniqueOperation;

    .line 40
    invoke-virtual {v0, v4, v1}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v4, Lcn/leancloud/ops/BitAndOperation;

    .line 41
    invoke-virtual {v0, v4, v1}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v4, Lcn/leancloud/ops/BitOrOperation;

    .line 42
    invoke-virtual {v0, v4, v1}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v4, Lcn/leancloud/ops/BitXOROperation;

    .line 43
    invoke-virtual {v0, v4, v1}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v4, Lcn/leancloud/ops/CompoundOperation;

    .line 44
    invoke-virtual {v0, v4, v1}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v4, Lcn/leancloud/ops/DecrementOperation;

    .line 45
    invoke-virtual {v0, v4, v1}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v4, Lcn/leancloud/ops/DeleteOperation;

    .line 46
    invoke-virtual {v0, v4, v1}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v4, Lcn/leancloud/ops/IncrementOperation;

    .line 47
    invoke-virtual {v0, v4, v1}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v4, Lcn/leancloud/ops/NumericOperation;

    .line 48
    invoke-virtual {v0, v4, v1}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v4, Lcn/leancloud/ops/RemoveOperation;

    .line 49
    invoke-virtual {v0, v4, v1}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v4, Lcn/leancloud/ops/RemoveRelationOperation;

    .line 50
    invoke-virtual {v0, v4, v1}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v4, Lcn/leancloud/ops/SetOperation;

    .line 51
    invoke-virtual {v0, v4, v1}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v1, Lcn/leancloud/gson/GsonObject;

    .line 52
    invoke-virtual {v0, v1, v2}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v1, Lcn/leancloud/json/JSONObject;

    .line 53
    invoke-virtual {v0, v1, v2}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v1, Lcn/leancloud/gson/GsonArray;

    .line 54
    invoke-virtual {v0, v1, v3}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v1, Ljava/util/Date;

    new-instance v2, Lcn/leancloud/gson/GsonUTCDateAdapter;

    invoke-direct {v2}, Lcn/leancloud/gson/GsonUTCDateAdapter;-><init>()V

    .line 55
    invoke-virtual {v0, v1, v2}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v1, Lcn/leancloud/upload/FileUploadToken;

    new-instance v2, Lcn/leancloud/gson/GeneralSimpleObjectAdapter;

    const-class v3, Lcn/leancloud/upload/FileUploadToken;

    invoke-direct {v2, v3}, Lcn/leancloud/gson/GeneralSimpleObjectAdapter;-><init>(Ljava/lang/Class;)V

    .line 56
    invoke-virtual {v0, v1, v2}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v1, Lcn/leancloud/service/AppAccessEndpoint;

    new-instance v2, Lcn/leancloud/gson/GeneralSimpleObjectAdapter;

    const-class v3, Lcn/leancloud/service/AppAccessEndpoint;

    invoke-direct {v2, v3}, Lcn/leancloud/gson/GeneralSimpleObjectAdapter;-><init>(Ljava/lang/Class;)V

    .line 58
    invoke-virtual {v0, v1, v2}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v1, Lcn/leancloud/sms/LCCaptchaDigest;

    new-instance v2, Lcn/leancloud/gson/GeneralSimpleObjectAdapter;

    const-class v3, Lcn/leancloud/sms/LCCaptchaDigest;

    invoke-direct {v2, v3}, Lcn/leancloud/gson/GeneralSimpleObjectAdapter;-><init>(Ljava/lang/Class;)V

    .line 60
    invoke-virtual {v0, v1, v2}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v1, Lcn/leancloud/sms/LCCaptchaValidateResult;

    new-instance v2, Lcn/leancloud/gson/GeneralSimpleObjectAdapter;

    const-class v3, Lcn/leancloud/sms/LCCaptchaValidateResult;

    invoke-direct {v2, v3}, Lcn/leancloud/gson/GeneralSimpleObjectAdapter;-><init>(Ljava/lang/Class;)V

    .line 62
    invoke-virtual {v0, v1, v2}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    new-instance v1, Lcn/leancloud/gson/GsonWrapper$1;

    invoke-direct {v1}, Lcn/leancloud/gson/GsonWrapper$1;-><init>()V

    .line 64
    invoke-virtual {v1}, Lcn/leancloud/gson/GsonWrapper$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    new-instance v2, Lcn/leancloud/gson/MapDeserializerDoubleAsIntFix;

    invoke-direct {v2}, Lcn/leancloud/gson/MapDeserializerDoubleAsIntFix;-><init>()V

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    const-class v1, Ljava/util/Map;

    new-instance v2, Lcn/leancloud/gson/MapDeserializerDoubleAsIntFix;

    invoke-direct {v2}, Lcn/leancloud/gson/MapDeserializerDoubleAsIntFix;-><init>()V

    .line 65
    invoke-virtual {v0, v1, v2}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    .line 66
    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->setLenient()Lcom/google/gson/GsonBuilder;

    move-result-object v0

    .line 67
    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object v0

    sput-object v0, Lcn/leancloud/gson/GsonWrapper;->gson:Lcom/google/gson/Gson;

    .line 156
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    sput-object v0, Lcn/leancloud/gson/GsonWrapper;->defaultTimeZone:Ljava/util/TimeZone;

    .line 157
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    sput-object v0, Lcn/leancloud/gson/GsonWrapper;->defaultLocale:Ljava/util/Locale;

    return-void

    :array_13e
    .array-data 4
        0x8
        0x80
        0x40
    .end array-data
.end method

.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final castToDate(Ljava/lang/Object;)Ljava/util/Date;
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 166
    :cond_4
    instance-of v1, p0, Ljava/util/Calendar;

    if-eqz v1, :cond_f

    .line 167
    check-cast p0, Ljava/util/Calendar;

    invoke-virtual {p0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p0

    return-object p0

    .line 170
    :cond_f
    instance-of v1, p0, Ljava/util/Date;

    if-eqz v1, :cond_16

    .line 171
    check-cast p0, Ljava/util/Date;

    return-object p0

    .line 176
    :cond_16
    instance-of v1, p0, Ljava/math/BigDecimal;

    const-string v2, "can not cast to Date, value : "

    if-eqz v1, :cond_37

    .line 177
    move-object v0, p0

    check-cast v0, Ljava/math/BigDecimal;

    .line 178
    invoke-virtual {v0}, Ljava/math/BigDecimal;->scale()I

    move-result v1

    const/16 v3, -0x64

    if-lt v1, v3, :cond_31

    const/16 v3, 0x64

    if-gt v1, v3, :cond_31

    .line 180
    invoke-virtual {v0}, Ljava/math/BigDecimal;->longValue()J

    move-result-wide v0

    goto/16 :goto_d1

    .line 182
    :cond_31
    invoke-virtual {v0}, Ljava/math/BigDecimal;->longValueExact()J

    move-result-wide v0

    goto/16 :goto_d1

    .line 184
    :cond_37
    instance-of v1, p0, Ljava/lang/Number;

    if-eqz v1, :cond_44

    .line 185
    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    goto/16 :goto_d1

    .line 186
    :cond_44
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_cf

    .line 187
    move-object v1, p0

    check-cast v1, Ljava/lang/String;

    const/16 v3, 0x2d

    .line 189
    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_ba

    .line 191
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    const-string/jumbo v0, "yyyy-MM-dd HH:mm:ss"

    const/16 v3, 0x13

    if-ne p0, v3, :cond_60

    goto :goto_96

    .line 193
    :cond_60
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v4, 0xa

    if-ne p0, v4, :cond_6c

    const-string/jumbo v0, "yyyy-MM-dd"

    goto :goto_96

    .line 195
    :cond_6c
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    if-ne p0, v3, :cond_73

    goto :goto_96

    .line 197
    :cond_73
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v0, 0x1d

    if-ne p0, v0, :cond_93

    const/16 p0, 0x1a

    .line 198
    invoke-virtual {v1, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x3a

    if-ne p0, v0, :cond_93

    const/16 p0, 0x1c

    .line 199
    invoke-virtual {v1, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x30

    if-ne p0, v0, :cond_93

    const-string/jumbo v0, "yyyy-MM-dd\'T\'HH:mm:ss.SSSXXX"

    goto :goto_96

    :cond_93
    const-string/jumbo v0, "yyyy-MM-dd HH:mm:ss.SSS"

    .line 205
    :goto_96
    new-instance p0, Ljava/text/SimpleDateFormat;

    sget-object v3, Lcn/leancloud/gson/GsonWrapper;->defaultLocale:Ljava/util/Locale;

    invoke-direct {p0, v0, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 206
    sget-object v0, Lcn/leancloud/gson/GsonWrapper;->defaultTimeZone:Ljava/util/TimeZone;

    invoke-virtual {p0, v0}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 208
    :try_start_a2
    invoke-virtual {p0, v1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0
    :try_end_a6
    .catch Ljava/text/ParseException; {:try_start_a2 .. :try_end_a6} :catch_a7

    return-object p0

    .line 210
    :catch_a7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 214
    :cond_ba
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_ce

    const-string v3, "null"

    .line 215
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c9

    goto :goto_ce

    .line 219
    :cond_c9
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    goto :goto_d1

    :cond_ce
    :goto_ce
    return-object v0

    :cond_cf
    const-wide/16 v0, -0x1

    :goto_d1
    const-wide/16 v3, 0x0

    cmp-long v3, v0, v3

    if-ltz v3, :cond_dd

    .line 226
    new-instance p0, Ljava/util/Date;

    invoke-direct {p0, v0, v1}, Ljava/util/Date;-><init>(J)V

    return-object p0

    .line 223
    :cond_dd
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getAdapter(Ljava/lang/Class;)Lcom/google/gson/TypeAdapter;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lcom/google/gson/TypeAdapter<",
            "TT;>;"
        }
    .end annotation

    .line 81
    sget-object v0, Lcn/leancloud/gson/GsonWrapper;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v0, p0}, Lcom/google/gson/Gson;->getAdapter(Ljava/lang/Class;)Lcom/google/gson/TypeAdapter;

    move-result-object p0

    return-object p0
.end method

.method public static getGsonInstance()Lcom/google/gson/Gson;
    .registers 1

    .line 70
    sget-object v0, Lcn/leancloud/gson/GsonWrapper;->gson:Lcom/google/gson/Gson;

    return-object v0
.end method

.method public static parseObject(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 100
    :try_start_0
    sget-object v0, Lcn/leancloud/gson/GsonWrapper;->gson:Lcom/google/gson/Gson;

    new-instance v1, Lcn/leancloud/gson/GsonWrapper$2;

    invoke-direct {v1}, Lcn/leancloud/gson/GsonWrapper$2;-><init>()V

    invoke-virtual {v1}, Lcn/leancloud/gson/GsonWrapper$2;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    return-object p0

    .line 103
    :catch_10
    sget-object v0, Lcn/leancloud/gson/GsonWrapper;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v0, p0}, Lcom/google/gson/Gson;->toJsonTree(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object p0

    .line 104
    invoke-virtual {p0}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4b

    .line 105
    invoke-virtual {p0}, Lcom/google/gson/JsonElement;->getAsJsonPrimitive()Lcom/google/gson/JsonPrimitive;

    move-result-object p0

    .line 106
    invoke-virtual {p0}, Lcom/google/gson/JsonPrimitive;->isBoolean()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 107
    invoke-virtual {p0}, Lcom/google/gson/JsonPrimitive;->getAsBoolean()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 108
    :cond_30
    invoke-virtual {p0}, Lcom/google/gson/JsonPrimitive;->isString()Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 109
    invoke-virtual {p0}, Lcom/google/gson/JsonPrimitive;->getAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 110
    :cond_3b
    invoke-virtual {p0}, Lcom/google/gson/JsonPrimitive;->isNumber()Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 111
    invoke-virtual {p0}, Lcom/google/gson/JsonPrimitive;->getAsNumber()Ljava/lang/Number;

    move-result-object p0

    invoke-static {p0}, Lcn/leancloud/gson/NumberDeserializerDoubleAsIntFix;->parsePrecisionNumber(Ljava/lang/Number;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_4a
    return-object v1

    .line 115
    :cond_4b
    invoke-virtual {p0}, Lcom/google/gson/JsonElement;->isJsonArray()Z

    move-result v0

    if-eqz v0, :cond_56

    .line 116
    invoke-virtual {p0}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object p0

    return-object p0

    :cond_56
    return-object v1
.end method

.method public static parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 124
    invoke-virtual {p1}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-nez v0, :cond_16

    const-class v0, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_16

    .line 128
    :cond_f
    sget-object v0, Lcn/leancloud/gson/GsonWrapper;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v0, p0, p1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 125
    :cond_16
    :goto_16
    sget-object v0, Lcn/leancloud/gson/GsonWrapper;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v0, p0}, Lcom/google/gson/Gson;->toJsonTree(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object p0

    .line 126
    invoke-virtual {v0, p0, p1}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static parseObject(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Type;",
            ")TT;"
        }
    .end annotation

    .line 133
    invoke-static {p1}, Lcn/leancloud/utils/LCUtils;->isPrimitive(Ljava/lang/reflect/Type;)Z

    move-result v0

    if-nez v0, :cond_1d

    instance-of v0, p1, Ljava/lang/Class;

    if-eqz v0, :cond_16

    const-class v0, Ljava/lang/String;

    move-object v1, p1

    check-cast v1, Ljava/lang/Class;

    .line 134
    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_1d

    .line 138
    :cond_16
    sget-object v0, Lcn/leancloud/gson/GsonWrapper;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v0, p0, p1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 135
    :cond_1d
    :goto_1d
    sget-object v0, Lcn/leancloud/gson/GsonWrapper;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v0, p0, p1}, Lcom/google/gson/Gson;->toJsonTree(Ljava/lang/Object;Ljava/lang/reflect/Type;)Lcom/google/gson/JsonElement;

    move-result-object p0

    .line 136
    invoke-virtual {v0, p0, p1}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static toJavaObject(Lcom/google/gson/JsonElement;)Ljava/lang/Object;
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 153
    :cond_4
    const-class v0, Ljava/lang/Object;

    invoke-static {p0, v0}, Lcn/leancloud/gson/GsonWrapper;->toJavaObject(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static toJavaObject(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/gson/JsonElement;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 146
    :cond_4
    sget-object v0, Lcn/leancloud/gson/GsonWrapper;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v0, p0, p1}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static toJsonElement(Ljava/lang/Object;)Lcom/google/gson/JsonElement;
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 88
    :cond_4
    instance-of v0, p0, Lcn/leancloud/gson/GsonObject;

    if-eqz v0, :cond_f

    .line 89
    check-cast p0, Lcn/leancloud/gson/GsonObject;

    invoke-virtual {p0}, Lcn/leancloud/gson/GsonObject;->getRawObject()Lcom/google/gson/JsonObject;

    move-result-object p0

    return-object p0

    .line 91
    :cond_f
    instance-of v0, p0, Lcn/leancloud/gson/GsonArray;

    if-eqz v0, :cond_1a

    .line 92
    check-cast p0, Lcn/leancloud/gson/GsonArray;

    invoke-virtual {p0}, Lcn/leancloud/gson/GsonArray;->getRawObject()Lcom/google/gson/JsonArray;

    move-result-object p0

    return-object p0

    .line 94
    :cond_1a
    sget-object v0, Lcn/leancloud/gson/GsonWrapper;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v0, p0}, Lcom/google/gson/Gson;->toJsonTree(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object p0

    return-object p0
.end method

.method public static toJsonString(Ljava/util/Map;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 77
    :cond_4
    sget-object v0, Lcn/leancloud/gson/GsonWrapper;->gson:Lcom/google/gson/Gson;

    invoke-virtual {v0, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

###### Class cn.leancloud.gson.GsonWrapper.AnonymousClass1 (cn.leancloud.gson.GsonWrapper$1)
.class final Lcn/leancloud/gson/GsonWrapper$1;
.super Lcom/google/gson/reflect/TypeToken;
.source "GsonWrapper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/gson/GsonWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/gson/reflect/TypeToken<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        ">;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 64
    invoke-direct {p0}, Lcom/google/gson/reflect/TypeToken;-><init>()V

    return-void
.end method

###### Class cn.leancloud.gson.GsonWrapper.AnonymousClass2 (cn.leancloud.gson.GsonWrapper$2)
.class final Lcn/leancloud/gson/GsonWrapper$2;
.super Lcom/google/gson/reflect/TypeToken;
.source "GsonWrapper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/gson/GsonWrapper;->parseObject(Ljava/lang/String;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/gson/reflect/TypeToken<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        ">;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 100
    invoke-direct {p0}, Lcom/google/gson/reflect/TypeToken;-><init>()V

    return-void
.end method
