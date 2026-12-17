###### Class cn.leancloud.types.LCDate (cn.leancloud.types.LCDate)
.class public Lcn/leancloud/types/LCDate;
.super Ljava/lang/Object;
.source "LCDate.java"


# static fields
.field public static final DEFAULT_FORMAT:Ljava/lang/String; = "yyyy-MM-dd\'T\'HH:mm:ss.SSS\'Z\'"

.field private static final THREAD_LOCAL_DATE_FORMAT:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/text/SimpleDateFormat;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private iso:Ljava/lang/String;

.field private type:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "__type"
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 15
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcn/leancloud/types/LCDate;->THREAD_LOCAL_DATE_FORMAT:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "Date"

    .line 18
    iput-object v0, p0, Lcn/leancloud/types/LCDate;->type:Ljava/lang/String;

    const-string v0, ""

    .line 21
    iput-object v0, p0, Lcn/leancloud/types/LCDate;->iso:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcn/leancloud/json/JSONObject;)V
    .registers 3

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "Date"

    .line 18
    iput-object v0, p0, Lcn/leancloud/types/LCDate;->type:Ljava/lang/String;

    const-string v0, ""

    .line 21
    iput-object v0, p0, Lcn/leancloud/types/LCDate;->iso:Ljava/lang/String;

    if-eqz p1, :cond_15

    const-string v0, "iso"

    .line 28
    invoke-virtual {p1, v0}, Lcn/leancloud/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/types/LCDate;->iso:Ljava/lang/String;

    :cond_15
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "Date"

    .line 18
    iput-object v0, p0, Lcn/leancloud/types/LCDate;->type:Ljava/lang/String;

    .line 50
    iput-object p1, p0, Lcn/leancloud/types/LCDate;->iso:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getDate()Ljava/util/Date;
    .registers 4

    .line 32
    sget-object v0, Lcn/leancloud/types/LCDate;->THREAD_LOCAL_DATE_FORMAT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/text/SimpleDateFormat;

    if-nez v1, :cond_1e

    .line 34
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string/jumbo v2, "yyyy-MM-dd\'T\'HH:mm:ss.SSS\'Z\'"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    const-string v2, "UTC"

    .line 35
    invoke-static {v2}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 36
    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 38
    :cond_1e
    iget-object v0, p0, Lcn/leancloud/types/LCDate;->iso:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_28

    return-object v2

    .line 42
    :cond_28
    :try_start_28
    iget-object v0, p0, Lcn/leancloud/types/LCDate;->iso:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0
    :try_end_2e
    .catch Ljava/text/ParseException; {:try_start_28 .. :try_end_2e} :catch_2f

    return-object v0

    :catch_2f
    return-object v2
.end method

.method public getIso()Ljava/lang/String;
    .registers 2

    .line 62
    iget-object v0, p0, Lcn/leancloud/types/LCDate;->iso:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .registers 2

    .line 54
    iget-object v0, p0, Lcn/leancloud/types/LCDate;->type:Ljava/lang/String;

    return-object v0
.end method

.method public setIso(Ljava/lang/String;)V
    .registers 2

    .line 66
    iput-object p1, p0, Lcn/leancloud/types/LCDate;->iso:Ljava/lang/String;

    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .registers 2

    .line 58
    iput-object p1, p0, Lcn/leancloud/types/LCDate;->type:Ljava/lang/String;

    return-void
.end method

.method public toJSONString()Ljava/lang/String;
    .registers 2

    .line 70
    invoke-static {p0}, Lcn/leancloud/json/JSON;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
