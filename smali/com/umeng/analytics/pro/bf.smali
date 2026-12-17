###### Class com.umeng.analytics.pro.bf (com.umeng.analytics.pro.bf)
.class Lcom/umeng/analytics/pro/bf;
.super Ljava/lang/Object;
.source "XiaomiDeviceIdSupplier.java"

# interfaces
.implements Lcom/umeng/analytics/pro/au;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x2

    .line 28
    :try_start_2
    invoke-static {}, Lorg/repackage/com/miui/deviceid/IdentifierManager;->a()Z

    move-result v2

    if-nez v2, :cond_13

    const-string/jumbo p1, "\u5f53\u524d\u8bbe\u5907\u4e0d\u652f\u6301\u83b7\u53d6OAID"

    .line 30
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/umeng/commonsdk/debug/UMLog;->mutlInfo(I[Ljava/lang/String;)V

    goto :goto_23

    .line 34
    :cond_13
    invoke-static {p1}, Lorg/repackage/com/miui/deviceid/IdentifierManager;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_17} :catch_19

    move-object v0, p1

    goto :goto_23

    :catch_19
    const-string/jumbo p1, "\u672a\u68c0\u6d4b\u5230\u60a8\u96c6\u6210OAID SDK\u5305"

    .line 39
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/umeng/commonsdk/debug/UMLog;->mutlInfo(I[Ljava/lang/String;)V

    :goto_23
    return-object v0
.end method
