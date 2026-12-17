###### Class com.uyumao.h (com.uyumao.h)
.class public Lcom/uyumao/h;
.super Landroid/content/BroadcastReceiver;
.source "NetChangeReceiver.java"


# instance fields
.field public a:J


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const-wide/16 v0, 0x0

    .line 11
    iput-wide v0, p0, Lcom/uyumao/h;->a:J

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 16

    const-string v0, "android.net.conn.CONNECTIVITY_CHANGE"

    .line 1
    :try_start_2
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_134

    const-string p2, "android.permission.ACCESS_NETWORK_STATE"

    .line 2
    invoke-static {p1, p2}, Lcom/uyumao/e;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_15

    return-void

    :cond_15
    const-string p2, "connectivity"

    .line 6
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/ConnectivityManager;

    const/4 v0, 0x1

    .line 7
    invoke-virtual {p2, v0}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v1

    const/4 v2, 0x0

    .line 8
    invoke-virtual {p2, v2}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object p2

    .line 13
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v3
    :try_end_2b
    .catchall {:try_start_2 .. :try_end_2b} :catchall_134

    const-wide/16 v4, 0x1f4

    const-wide/16 v6, 0x0

    const-string v8, "NetChangeReceiver"

    const/4 v9, 0x0

    if-eqz v3, :cond_6e

    :try_start_34
    invoke-virtual {p2}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_6e

    .line 14
    iget-wide v10, p0, Lcom/uyumao/h;->a:J

    cmp-long v1, v10, v6

    if-ltz v1, :cond_4c

    .line 15
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v10, p0, Lcom/uyumao/h;->a:J

    sub-long/2addr v6, v10

    cmp-long v1, v6, v4

    if-gtz v1, :cond_4c

    return-void

    .line 19
    :cond_4c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/uyumao/h;->a:J

    const-string v1, "WIFI\u5df2\u8fde\u63a5,\u79fb\u52a8\u6570\u636e\u5df2\u8fde\u63a5"

    .line 21
    invoke-static {v8, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 23
    invoke-static {p1}, Lcom/uyumao/e;->g(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v1

    .line 24
    aget-object v2, v1, v2

    .line 25
    aget-object v0, v1, v0

    .line 26
    invoke-static {p2}, Lcom/uyumao/e;->a(Landroid/net/NetworkInfo;)Ljava/lang/String;

    move-result-object p2

    .line 27
    invoke-static {p1}, Lcom/uyumao/e;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x3

    move-object v12, v1

    move-object v1, v0

    move v0, v3

    move-object v3, v2

    move-object v2, v12

    goto :goto_ca

    .line 28
    :cond_6e
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v3

    if-nez v3, :cond_8c

    invoke-virtual {p2}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_8c

    const-string v0, "WIFI\u5df2\u65ad\u5f00,\u79fb\u52a8\u6570\u636e\u5df2\u8fde\u63a5"

    .line 30
    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    invoke-static {p2}, Lcom/uyumao/e;->a(Landroid/net/NetworkInfo;)Ljava/lang/String;

    move-result-object p2

    .line 33
    invoke-static {p1}, Lcom/uyumao/e;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const/4 v0, 0x2

    move-object v2, v1

    move-object v1, v9

    move-object v3, v1

    goto :goto_ca

    .line 34
    :cond_8c
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_c0

    invoke-virtual {p2}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p2

    if-nez p2, :cond_c0

    .line 35
    iget-wide v10, p0, Lcom/uyumao/h;->a:J

    cmp-long p2, v10, v6

    if-ltz p2, :cond_aa

    .line 36
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v10, p0, Lcom/uyumao/h;->a:J

    sub-long/2addr v6, v10

    cmp-long p2, v6, v4

    if-gtz p2, :cond_aa

    return-void

    .line 40
    :cond_aa
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/uyumao/h;->a:J

    const-string p2, "WIFI\u5df2\u8fde\u63a5,\u79fb\u52a8\u6570\u636e\u5df2\u65ad\u5f00"

    .line 42
    invoke-static {v8, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    invoke-static {p1}, Lcom/uyumao/e;->g(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p2

    .line 45
    aget-object v3, p2, v2

    .line 46
    aget-object v1, p2, v0

    move-object p2, v9

    move-object v2, p2

    goto :goto_ca

    :cond_c0
    const-string p2, "WIFI\u5df2\u65ad\u5f00,\u79fb\u52a8\u6570\u636e\u5df2\u65ad\u5f00"

    .line 49
    invoke-static {v8, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c5
    .catchall {:try_start_34 .. :try_end_c5} :catchall_134

    move v0, v2

    move-object p2, v9

    move-object v1, p2

    move-object v2, v1

    move-object v3, v2

    .line 50
    :goto_ca
    :try_start_ca
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V
    :try_end_cf
    .catchall {:try_start_ca .. :try_end_cf} :catchall_111

    :try_start_cf
    const-string/jumbo v5, "type"

    .line 52
    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 54
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ed

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ed

    const-string/jumbo v0, "wifi_ssid"

    .line 55
    invoke-virtual {v4, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v0, "wifi_bssid"

    .line 56
    invoke-virtual {v4, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 59
    :cond_ed
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_103

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_103

    const-string v0, "mobile_type"

    .line 60
    invoke-virtual {v4, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "mobile_carrier"

    .line 61
    invoke-virtual {v4, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_103
    .catchall {:try_start_cf .. :try_end_103} :catchall_10e

    :cond_103
    const-string/jumbo p2, "systemtime"

    .line 63
    :try_start_106
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {v4, p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_10d
    .catchall {:try_start_106 .. :try_end_10d} :catchall_10e

    goto :goto_116

    :catchall_10e
    move-exception p2

    move-object v9, v4

    goto :goto_112

    :catchall_111
    move-exception p2

    .line 65
    :goto_112
    :try_start_112
    invoke-virtual {p2}, Ljava/lang/Throwable;->printStackTrace()V

    move-object v4, v9

    :goto_116
    if-eqz v4, :cond_134

    .line 66
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v8, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_11f
    .catchall {:try_start_112 .. :try_end_11f} :catchall_134

    .line 68
    :try_start_11f
    invoke-static {}, Lcom/uyumao/l;->a()Lcom/uyumao/l;

    move-result-object p2

    invoke-virtual {p2}, Lcom/uyumao/l;->b()Ljava/util/concurrent/ExecutorService;

    move-result-object p2

    new-instance v0, Lcom/uyumao/h$a;

    invoke-direct {v0, p0, p1, v4}, Lcom/uyumao/h$a;-><init>(Lcom/uyumao/h;Landroid/content/Context;Lorg/json/JSONObject;)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_12f
    .catchall {:try_start_11f .. :try_end_12f} :catchall_130

    goto :goto_134

    :catchall_130
    move-exception p1

    .line 78
    :try_start_131
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_134
    .catchall {:try_start_131 .. :try_end_134} :catchall_134

    :catchall_134
    :cond_134
    :goto_134
    return-void
.end method

###### Class com.uyumao.h.a (com.uyumao.h$a)
.class public Lcom/uyumao/h$a;
.super Ljava/lang/Object;
.source "NetChangeReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uyumao/h;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/content/Context;

.field public final synthetic b:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>(Lcom/uyumao/h;Landroid/content/Context;Lorg/json/JSONObject;)V
    .registers 4

    .line 1
    iput-object p2, p0, Lcom/uyumao/h$a;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/uyumao/h$a;->b:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/uyumao/h$a;->a:Landroid/content/Context;

    .line 2
    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "net_change"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/uyumao/h$a;->b:Lorg/json/JSONObject;

    .line 3
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    .line 4
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-static {v0, v1, v2}, Lcom/uyumao/e;->a(Ljava/io/File;[BZ)Z

    return-void
.end method
