###### Class com.umeng.analytics.pro.ax (com.umeng.analytics.pro.ax)
.class public Lcom/umeng/analytics/pro/ax;
.super Ljava/lang/Object;
.source "DeviceIdSupplier.java"


# static fields
.field private static final a:Ljava/lang/String; = "ro.build.version.emui"

.field private static final b:Ljava/lang/String; = "hw_sc.build.platform.version"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/umeng/analytics/pro/au;
    .registers 4

    .line 19
    sget-object p0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "Brand"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    aput-object p0, v0, v1

    const-string v1, "Device"

    .line 20
    invoke-static {v1, v0}, Lcom/umeng/analytics/pro/bg;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 22
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    return-object v1

    :cond_1a
    const-string v0, "huawei"

    .line 24
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_ff

    const-string v0, "honor"

    .line 25
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_ff

    const-string/jumbo v0, "\u534e\u4e3a"

    .line 26
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_35

    goto/16 :goto_ff

    :cond_35
    const-string/jumbo v0, "xiaomi"

    .line 28
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f9

    const-string v0, "redmi"

    .line 29
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f9

    const-string v0, "meitu"

    .line 30
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f9

    const-string/jumbo v0, "\u5c0f\u7c73"

    .line 31
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f9

    const-string v0, "blackshark"

    .line 32
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_61

    goto/16 :goto_f9

    :cond_61
    const-string/jumbo v0, "vivo"

    .line 34
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_70

    .line 35
    new-instance p0, Lcom/umeng/analytics/pro/be;

    invoke-direct {p0}, Lcom/umeng/analytics/pro/be;-><init>()V

    return-object p0

    :cond_70
    const-string v0, "oppo"

    .line 36
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f3

    const-string v0, "oneplus"

    .line 37
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f3

    const-string v0, "realme"

    .line 38
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_89

    goto :goto_f3

    :cond_89
    const-string v0, "lenovo"

    .line 40
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_ed

    const-string/jumbo v0, "zuk"

    .line 41
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9b

    goto :goto_ed

    :cond_9b
    const-string v0, "nubia"

    .line 43
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a9

    .line 44
    new-instance p0, Lcom/umeng/analytics/pro/bb;

    invoke-direct {p0}, Lcom/umeng/analytics/pro/bb;-><init>()V

    return-object p0

    :cond_a9
    const-string v0, "samsung"

    .line 45
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b7

    .line 46
    new-instance p0, Lcom/umeng/analytics/pro/bd;

    invoke-direct {p0}, Lcom/umeng/analytics/pro/bd;-><init>()V

    return-object p0

    .line 47
    :cond_b7
    invoke-static {}, Lcom/umeng/analytics/pro/ax;->a()Z

    move-result v0

    if-eqz v0, :cond_c3

    .line 48
    new-instance p0, Lcom/umeng/analytics/pro/ay;

    invoke-direct {p0}, Lcom/umeng/analytics/pro/ay;-><init>()V

    return-object p0

    :cond_c3
    const-string v0, "meizu"

    .line 49
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e7

    const-string v0, "mblu"

    .line 50
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_e7

    .line 51
    invoke-static {}, Lcom/umeng/analytics/pro/ax;->c()Z

    move-result p0

    if-eqz p0, :cond_da

    goto :goto_e7

    .line 54
    :cond_da
    invoke-static {}, Lcom/umeng/analytics/pro/ax;->b()Z

    move-result p0

    if-eqz p0, :cond_e6

    .line 55
    new-instance p0, Lcom/umeng/analytics/pro/aw;

    invoke-direct {p0}, Lcom/umeng/analytics/pro/aw;-><init>()V

    return-object p0

    :cond_e6
    return-object v1

    .line 52
    :cond_e7
    :goto_e7
    new-instance p0, Lcom/umeng/analytics/pro/ba;

    invoke-direct {p0}, Lcom/umeng/analytics/pro/ba;-><init>()V

    return-object p0

    .line 42
    :cond_ed
    :goto_ed
    new-instance p0, Lcom/umeng/analytics/pro/az;

    invoke-direct {p0}, Lcom/umeng/analytics/pro/az;-><init>()V

    return-object p0

    .line 39
    :cond_f3
    :goto_f3
    new-instance p0, Lcom/umeng/analytics/pro/bc;

    invoke-direct {p0}, Lcom/umeng/analytics/pro/bc;-><init>()V

    return-object p0

    .line 33
    :cond_f9
    :goto_f9
    new-instance p0, Lcom/umeng/analytics/pro/bf;

    invoke-direct {p0}, Lcom/umeng/analytics/pro/bf;-><init>()V

    return-object p0

    .line 27
    :cond_ff
    :goto_ff
    new-instance p0, Lcom/umeng/analytics/pro/ay;

    invoke-direct {p0}, Lcom/umeng/analytics/pro/ay;-><init>()V

    return-object p0
.end method

.method private static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    :try_start_0
    const-string v0, "android.os.SystemProperties"

    .line 82
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "get"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    .line 83
    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v5

    const/4 p0, 0x0

    .line 84
    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_1f
    .catchall {:try_start_0 .. :try_end_1f} :catchall_20

    goto :goto_22

    :catchall_20
    const-string p0, ""

    :goto_22
    return-object p0
.end method

.method private static a()Z
    .registers 2

    const-string v0, "ro.build.version.emui"

    .line 61
    invoke-static {v0}, Lcom/umeng/analytics/pro/ax;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "hw_sc.build.platform.version"

    .line 62
    invoke-static {v1}, Lcom/umeng/analytics/pro/ax;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 64
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 v0, 0x0

    return v0

    :cond_1b
    :goto_1b
    const/4 v0, 0x1

    return v0
.end method

.method private static b()Z
    .registers 1

    const-string v0, "ro.coolos.version"

    .line 71
    invoke-static {v0}, Lcom/umeng/analytics/pro/ax;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 72
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method private static c()Z
    .registers 7

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "android.os.SystemProperties"

    .line 94
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "get"

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Class;

    .line 95
    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "ro.build.flyme.version"

    aput-object v4, v3, v0

    const-string v4, ""

    aput-object v4, v3, v6

    .line 96
    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 97
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_2d} :catch_2e

    xor-int/2addr v0, v6

    :catch_2e
    return v0
.end method
