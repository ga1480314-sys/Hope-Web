###### Class com.uyumao.q (com.uyumao.q)
.class public final Lcom/uyumao/q;
.super Ljava/lang/Object;
.source "UMAppScanTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    .line 1
    sget-object v0, Lcom/uyumao/e;->a:Landroid/content/Context;

    .line 2
    sget-object v1, Lcom/uyumao/o;->a:Lcom/uyumao/o;

    if-nez v1, :cond_19

    .line 3
    const-class v1, Lcom/uyumao/o;

    monitor-enter v1

    .line 4
    :try_start_9
    sget-object v2, Lcom/uyumao/o;->a:Lcom/uyumao/o;

    if-nez v2, :cond_14

    .line 5
    new-instance v2, Lcom/uyumao/o;

    invoke-direct {v2, v0}, Lcom/uyumao/o;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/uyumao/o;->a:Lcom/uyumao/o;

    .line 7
    :cond_14
    monitor-exit v1

    goto :goto_19

    :catchall_16
    move-exception v0

    monitor-exit v1
    :try_end_18
    .catchall {:try_start_9 .. :try_end_18} :catchall_16

    throw v0

    .line 9
    :cond_19
    :goto_19
    sget-object v0, Lcom/uyumao/o;->a:Lcom/uyumao/o;

    .line 10
    iget-object v1, v0, Lcom/uyumao/o;->b:Landroid/content/Context;

    .line 11
    invoke-static {v1}, Lcom/uyumao/n;->c(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_24

    goto :goto_33

    .line 12
    :cond_24
    invoke-virtual {v0}, Lcom/uyumao/o;->a()J

    move-result-wide v1

    .line 13
    iget-object v3, v0, Lcom/uyumao/o;->c:Lcom/uyumao/o$a;

    const-wide/16 v4, 0x1

    add-long/2addr v1, v4

    const-string/jumbo v4, "smart_lc"

    invoke-virtual {v3, v4, v1, v2}, Lcom/uyumao/o$a;->b(Ljava/lang/String;J)V

    .line 14
    :goto_33
    iget-object v1, v0, Lcom/uyumao/o;->c:Lcom/uyumao/o$a;

    .line 15
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v1, Lcom/uyumao/o$a;->a:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "smart_lt"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 16
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 17
    :try_start_50
    sget-object v4, Lcom/uyumao/e;->a:Landroid/content/Context;

    .line 18
    invoke-static {v4}, Lcom/uyumao/n;->c(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_69

    .line 19
    invoke-static {}, Lcom/uyumao/m;->a()Lcom/uyumao/m;

    move-result-object v4

    .line 20
    iget-object v4, v4, Lcom/uyumao/m;->b:Landroid/content/SharedPreferences;

    invoke-interface {v4, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_62
    .catch Ljava/lang/Exception; {:try_start_50 .. :try_end_62} :catch_65
    .catchall {:try_start_50 .. :try_end_62} :catchall_63

    goto :goto_69

    :catchall_63
    move-exception v0

    .line 374
    throw v0

    :catch_65
    move-exception v1

    .line 21
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 22
    :cond_69
    :goto_69
    :try_start_69
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_6d
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_6d} :catch_6e

    goto :goto_6f

    :catch_6e
    move v1, v2

    .line 23
    :goto_6f
    invoke-virtual {v0}, Lcom/uyumao/o;->a()J

    move-result-wide v3

    int-to-long v5, v1

    cmp-long v1, v3, v5

    if-gez v1, :cond_79

    return-void

    :cond_79
    const-string/jumbo v1, "smart_"

    .line 24
    invoke-virtual {v0, v1}, Lcom/uyumao/o;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_83

    return-void

    .line 25
    :cond_83
    :try_start_83
    sget-object v5, Lcom/uyumao/e;->a:Landroid/content/Context;

    .line 26
    invoke-static {v5}, Lcom/umeng/commonsdk/utils/UMUtils;->getAppkey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    .line 27
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V
    :try_end_8e
    .catchall {:try_start_83 .. :try_end_8e} :catchall_1b0

    const-string/jumbo v3, "zid"

    .line 28
    :try_start_91
    invoke-static {v5}, Lcom/umeng/commonsdk/utils/UMUtils;->getZid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_98
    .catchall {:try_start_91 .. :try_end_98} :catchall_1b0

    const-string v3, "imei"

    .line 30
    :try_start_9a
    invoke-static {v5}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getImeiNew(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_a1
    .catchall {:try_start_9a .. :try_end_a1} :catchall_aa

    const-string v3, "oaid"

    .line 31
    :try_start_a3
    invoke-static {v5}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getOaid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_aa
    .catchall {:try_start_a3 .. :try_end_aa} :catchall_aa

    :catchall_aa
    const-string v3, "idfa"

    .line 35
    :try_start_ac
    invoke-static {v5}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getIdfa(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_b3
    .catchall {:try_start_ac .. :try_end_b3} :catchall_b3

    :catchall_b3
    const-string/jumbo v3, "umid"

    .line 38
    :try_start_b6
    invoke-static {v5}, Lcom/umeng/commonsdk/utils/UMUtils;->getUMId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_bd
    .catchall {:try_start_b6 .. :try_end_bd} :catchall_1b0

    const-string v3, "android_id"

    .line 40
    :try_start_bf
    invoke-static {v5}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getAndroidId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "sdk_v"

    const-string v4, "1.1.2"

    .line 41
    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_cd
    .catchall {:try_start_bf .. :try_end_cd} :catchall_1b0

    const-string v3, "os_v"

    .line 42
    :try_start_cf
    sget-object v4, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_d4
    .catchall {:try_start_cf .. :try_end_d4} :catchall_1b0

    const-string v3, "lvl"

    .line 43
    :try_start_d6
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 44
    invoke-static {v5}, Lcom/umeng/commonsdk/utils/UMUtils;->getNetworkAccessMode(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v3

    .line 45
    aget-object v4, v3, v2

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_eb

    const-string v4, "Unknown"

    .line 46
    aput-object v4, v3, v2
    :try_end_eb
    .catchall {:try_start_d6 .. :try_end_eb} :catchall_1b0

    :cond_eb
    const-string v4, "net"

    .line 48
    :try_start_ed
    aget-object v3, v3, v2

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_f2
    .catchall {:try_start_ed .. :try_end_f2} :catchall_1b0

    const-string v3, "brand"

    .line 49
    :try_start_f4
    invoke-static {}, Lcom/uyumao/n;->b()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 50
    iget-object v3, v0, Lcom/uyumao/o;->c:Lcom/uyumao/o$a;

    const-string/jumbo v4, "smart_ts"

    const-wide/16 v6, 0x0

    invoke-virtual {v3, v4, v6, v7}, Lcom/uyumao/o$a;->a(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long v9, v3, v6

    if-lez v9, :cond_10f

    const-string v9, "last"

    .line 51
    invoke-virtual {v1, v9, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_10f
    .catchall {:try_start_f4 .. :try_end_10f} :catchall_1b0

    :cond_10f
    :try_start_10f
    const-string v3, "https://ccs.umeng.com/ra"

    .line 55
    invoke-static {v1, v3, v8, v2}, Lcom/uyumao/e;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_115
    .catch Ljava/lang/Exception; {:try_start_10f .. :try_end_115} :catch_116
    .catchall {:try_start_10f .. :try_end_115} :catchall_1b0

    goto :goto_117

    :catch_116
    const/4 v1, 0x0

    :goto_117
    const-wide/16 v2, 0x1c20

    if-nez v1, :cond_11f

    .line 78
    :try_start_11b
    invoke-virtual {v0, v2, v3}, Lcom/uyumao/o;->a(J)V

    return-void

    :cond_11f
    const-string v4, "data"

    .line 81
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_12b

    .line 87
    invoke-virtual {v0, v2, v3}, Lcom/uyumao/o;->a(J)V

    return-void

    :cond_12b
    const-string v2, "aa"

    .line 92
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_138

    .line 94
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :cond_138
    const-string v3, "launch"

    const/4 v4, 0x5

    .line 96
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    .line 97
    iget-object v4, v0, Lcom/uyumao/o;->c:Lcom/uyumao/o$a;
    :try_end_141
    .catchall {:try_start_11b .. :try_end_141} :catchall_1b0

    const-string/jumbo v9, "smart_lt"

    .line 98
    :try_start_144
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v4, Lcom/uyumao/o$a;->a:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 99
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v9, v10}, Lcom/uyumao/o$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    invoke-virtual {v0}, Lcom/uyumao/o;->a()J

    move-result-wide v9

    int-to-long v3, v3

    cmp-long v3, v9, v3

    if-gez v3, :cond_168

    return-void

    :cond_168
    const-string/jumbo v3, "ttl"

    const-wide/32 v9, 0x15180

    .line 108
    invoke-virtual {v1, v3, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 109
    invoke-virtual {v0, v3, v4}, Lcom/uyumao/o;->a(J)V

    const-string v0, "id"

    const-wide/16 v3, -0x1

    .line 112
    invoke-virtual {v1, v0, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    cmp-long v0, v9, v6

    if-gtz v0, :cond_182

    return-void

    :cond_182
    const-string v0, "batch"

    const/16 v1, 0x12c

    .line 122
    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v1, 0x64

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v7

    const-string v0, "action"

    const/4 v1, 0x1

    .line 124
    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    const-string v0, "delay"

    .line 127
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    if-eq v6, v1, :cond_1a3

    const/4 v1, 0x2

    if-eq v6, v1, :cond_1a3

    return-void

    .line 136
    :cond_1a3
    new-instance v1, Lcom/uyumao/q$a;

    move-object v3, v1

    move-object v4, p0

    invoke-direct/range {v3 .. v10}, Lcom/uyumao/q$a;-><init>(Lcom/uyumao/q;Landroid/content/Context;IILjava/lang/String;J)V

    int-to-long v2, v0

    .line 373
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v1, v2, v3, v0}, Lcom/uyumao/s;->a(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)V
    :try_end_1b0
    .catchall {:try_start_144 .. :try_end_1b0} :catchall_1b0

    :catchall_1b0
    return-void
.end method

###### Class com.uyumao.q.a (com.uyumao.q$a)
.class public Lcom/uyumao/q$a;
.super Ljava/lang/Object;
.source "UMAppScanTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uyumao/q;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/content/Context;

.field public final synthetic b:I

.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:J


# direct methods
.method public constructor <init>(Lcom/uyumao/q;Landroid/content/Context;IILjava/lang/String;J)V
    .registers 8

    .line 1
    iput-object p2, p0, Lcom/uyumao/q$a;->a:Landroid/content/Context;

    iput p3, p0, Lcom/uyumao/q$a;->b:I

    iput p4, p0, Lcom/uyumao/q$a;->c:I

    iput-object p5, p0, Lcom/uyumao/q$a;->d:Ljava/lang/String;

    iput-wide p6, p0, Lcom/uyumao/q$a;->e:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 29

    move-object/from16 v1, p0

    const/4 v2, 0x0

    .line 1
    :try_start_3
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 8
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_6bc

    const/16 v4, 0xbb

    :try_start_f
    new-array v5, v4, [B

    const/16 v6, 0x12

    const/4 v7, 0x0

    aput-byte v6, v5, v7

    const/16 v6, -0x77

    const/4 v8, 0x1

    aput-byte v6, v5, v8

    const/16 v6, 0x1f

    const/4 v9, 0x2

    aput-byte v6, v5, v9

    const/4 v10, 0x3

    const/16 v11, 0x16

    aput-byte v11, v5, v10

    const/4 v10, 0x4

    const/16 v11, 0x8

    aput-byte v11, v5, v10

    const/16 v10, 0x2d

    const/4 v12, 0x5

    aput-byte v10, v5, v12

    const/4 v10, 0x6

    aput-byte v11, v5, v10

    const/4 v10, 0x7

    const/16 v13, 0x1a

    aput-byte v13, v5, v10

    aput-byte v12, v5, v11

    const/16 v10, 0x9

    const/16 v13, 0xa

    aput-byte v13, v5, v10

    const/16 v10, 0xa

    const/16 v13, 0x62

    aput-byte v13, v5, v10

    const/16 v10, 0xb

    const/16 v14, 0x4e

    aput-byte v14, v5, v10

    const/16 v10, -0x33

    const/16 v14, 0xc

    aput-byte v10, v5, v14

    const/16 v10, 0xd

    const/16 v15, 0x2f

    aput-byte v15, v5, v10

    const/16 v10, -0x7d

    const/16 v15, 0xe

    aput-byte v10, v5, v15

    const/16 v10, 0xf

    const/16 v16, 0x22

    aput-byte v16, v5, v10

    const/16 v10, 0x10

    const/16 v17, 0x11

    aput-byte v17, v5, v10

    const/16 v10, 0x11

    const/16 v17, 0x6c

    aput-byte v17, v5, v10

    const/16 v10, 0x12

    const/16 v17, -0x70

    aput-byte v17, v5, v10

    const/16 v10, 0x13

    const/16 v17, -0x68

    aput-byte v17, v5, v10

    const/16 v10, 0x14

    const/16 v17, 0x5f

    aput-byte v17, v5, v10

    const/16 v10, 0x15

    aput-byte v16, v5, v10

    const/16 v17, 0x16

    const/16 v18, 0x78

    aput-byte v18, v5, v17

    const/16 v17, 0x17

    const/16 v19, 0x3d

    aput-byte v19, v5, v17

    const/16 v17, 0x18

    const/16 v19, -0x34

    aput-byte v19, v5, v17

    const/16 v17, 0x19

    const/16 v19, -0x4d

    aput-byte v19, v5, v17

    const/16 v17, 0x1a

    aput-byte v11, v5, v17

    const/16 v17, 0x1b

    const/16 v19, 0x6b

    aput-byte v19, v5, v17

    const/16 v17, -0x4

    const/16 v19, 0x1c

    aput-byte v17, v5, v19

    const/16 v17, 0x38

    const/16 v20, 0x1d

    aput-byte v17, v5, v20

    const/16 v17, 0x1e

    const/16 v21, 0x52

    aput-byte v21, v5, v17

    const/16 v17, -0x31

    aput-byte v17, v5, v6

    const/16 v17, 0x20

    const/16 v22, -0x77

    aput-byte v22, v5, v17

    const/16 v17, 0x21

    const/16 v22, -0x12

    aput-byte v22, v5, v17

    const/16 v17, -0x6f

    aput-byte v17, v5, v16

    const/16 v17, -0x14

    const/16 v22, 0x23

    aput-byte v17, v5, v22

    const/16 v17, 0x24

    const/16 v23, 0x6e

    aput-byte v23, v5, v17

    const/16 v17, 0x25

    const/16 v23, -0x6c

    aput-byte v23, v5, v17

    const/16 v17, 0x26

    const/16 v24, -0x20

    aput-byte v24, v5, v17

    const/16 v17, 0x27

    const/16 v25, -0x1c

    aput-byte v25, v5, v17

    const/16 v17, 0x28

    const/16 v25, 0x58

    aput-byte v25, v5, v17

    const/16 v17, 0x29

    const/16 v26, -0x5

    aput-byte v26, v5, v17

    const/16 v17, 0x2a

    const/16 v26, 0x45

    aput-byte v26, v5, v17

    const/16 v17, 0x2b

    const/16 v26, -0x1a

    aput-byte v26, v5, v17

    const/16 v17, 0x2c

    aput-byte v18, v5, v17

    const/16 v17, 0x2d

    const/16 v26, -0x24

    aput-byte v26, v5, v17

    const/16 v17, 0x2e

    aput-byte v12, v5, v17

    const/16 v17, 0x2f

    const/16 v26, -0x4d

    aput-byte v26, v5, v17

    const/16 v17, 0x30

    const/16 v26, -0x2e

    aput-byte v26, v5, v17

    const/16 v17, 0x31

    aput-byte v20, v5, v17

    const/16 v17, 0x32

    const/16 v26, 0x18

    aput-byte v26, v5, v17

    const/16 v17, 0x33

    const/16 v26, -0x73

    aput-byte v26, v5, v17

    const/16 v17, 0x34

    const/16 v26, -0x76

    aput-byte v26, v5, v17

    const/16 v17, 0x35

    const/16 v26, -0x9

    aput-byte v26, v5, v17

    const/16 v17, 0x36

    aput-byte v23, v5, v17

    const/16 v17, 0x37

    const/16 v26, -0x56

    aput-byte v26, v5, v17

    const/16 v17, 0x38

    const/16 v27, -0x11

    aput-byte v27, v5, v17

    const/16 v17, 0x39

    aput-byte v16, v5, v17

    const/16 v16, 0x3a

    const/16 v17, 0x73

    aput-byte v17, v5, v16

    const/16 v16, 0x3b

    const/16 v17, -0x7b

    aput-byte v17, v5, v16

    const/16 v16, 0x3c

    const/16 v17, 0x5d

    aput-byte v17, v5, v16

    const/16 v16, 0x3d

    const/16 v17, 0x35

    aput-byte v17, v5, v16

    const/16 v16, 0x3e

    const/16 v17, 0x76

    aput-byte v17, v5, v16

    const/16 v16, 0x3f

    const/16 v17, 0x40

    aput-byte v17, v5, v16

    const/16 v16, 0x40

    const/16 v17, 0x30

    aput-byte v17, v5, v16

    const/16 v16, 0x41

    const/16 v17, -0x65

    aput-byte v17, v5, v16

    const/16 v16, 0x42

    const/16 v17, -0x53

    aput-byte v17, v5, v16

    const/16 v16, 0x43

    const/16 v17, -0x3b

    aput-byte v17, v5, v16

    const/16 v16, 0x44

    const/16 v17, -0x63

    aput-byte v17, v5, v16

    const/16 v16, 0x45

    const/16 v17, 0x24

    aput-byte v17, v5, v16

    const/16 v16, 0x46

    const/16 v17, 0x45

    aput-byte v17, v5, v16

    const/16 v16, 0x47

    const/16 v17, -0x68

    aput-byte v17, v5, v16

    const/16 v16, 0x48

    const/16 v17, 0x33

    aput-byte v17, v5, v16

    const/16 v16, 0x49

    const/16 v17, -0x7e

    aput-byte v17, v5, v16

    const/16 v16, 0x4a

    aput-byte v11, v5, v16

    const/16 v16, 0x4b

    const/16 v17, -0x12

    aput-byte v17, v5, v16

    const/16 v16, 0x4c

    const/16 v17, 0x4f

    aput-byte v17, v5, v16

    const/16 v16, 0x4d

    const/16 v17, -0x73

    aput-byte v17, v5, v16

    const/16 v16, 0x4e

    const/16 v17, -0x10

    aput-byte v17, v5, v16

    const/16 v16, 0x4f

    const/16 v17, 0x54

    aput-byte v17, v5, v16

    const/16 v16, 0x50

    const/16 v17, -0x31

    aput-byte v17, v5, v16

    const/16 v16, 0x51

    const/16 v17, 0x48

    aput-byte v17, v5, v16

    const/16 v16, 0x42

    aput-byte v16, v5, v21

    const/16 v16, 0x53

    const/16 v17, 0x31

    aput-byte v17, v5, v16

    const/16 v16, 0x54

    const/16 v17, 0x5d

    aput-byte v17, v5, v16

    const/16 v16, 0x55

    const/16 v17, -0x16

    aput-byte v17, v5, v16

    const/16 v16, 0x56

    const/16 v17, -0x7f

    aput-byte v17, v5, v16

    const/16 v16, 0x57

    const/16 v17, -0x2f

    aput-byte v17, v5, v16

    const/16 v16, -0x3b

    aput-byte v16, v5, v25

    const/16 v16, 0x59

    aput-byte v26, v5, v16

    const/16 v16, 0x5a

    aput-byte v15, v5, v16

    const/16 v16, 0x5b

    const/16 v17, -0xc

    aput-byte v17, v5, v16

    const/16 v16, 0x5c

    const/16 v17, -0x64

    aput-byte v17, v5, v16

    const/16 v16, 0x5d

    const/16 v27, -0xc

    aput-byte v27, v5, v16

    const/16 v16, 0x5e

    const/16 v27, 0x35

    aput-byte v27, v5, v16

    const/16 v16, 0x5f

    const/16 v27, 0x55

    aput-byte v27, v5, v16

    const/16 v16, 0x60

    const/16 v27, 0x25

    aput-byte v27, v5, v16

    const/16 v16, 0x61

    const/16 v27, -0x4b

    aput-byte v27, v5, v16

    const/16 v16, -0x1e

    aput-byte v16, v5, v13

    const/16 v16, 0x63

    aput-byte v6, v5, v16

    const/16 v6, 0x64

    const/16 v16, 0x2c

    aput-byte v16, v5, v6

    const/16 v6, 0x65

    const/16 v16, -0x53

    aput-byte v16, v5, v6

    const/16 v6, 0x66

    const/16 v16, 0x63

    aput-byte v16, v5, v6

    const/16 v6, 0x67

    aput-byte v23, v5, v6

    const/16 v6, 0x68

    const/16 v16, -0x5c

    aput-byte v16, v5, v6

    const/16 v6, 0x69

    const/16 v16, -0x7f

    aput-byte v16, v5, v6

    const/16 v6, 0x6a

    aput-byte v24, v5, v6

    const/16 v6, 0x6b

    const/16 v16, 0x57

    aput-byte v16, v5, v6

    const/16 v6, 0x6c

    const/16 v16, -0x3d

    aput-byte v16, v5, v6

    const/16 v6, 0x6d

    const/16 v16, -0x53

    aput-byte v16, v5, v6

    const/16 v6, 0x6e

    const/16 v16, -0x5a

    aput-byte v16, v5, v6

    const/16 v6, 0x6f

    const/16 v16, 0x7b

    aput-byte v16, v5, v6

    const/16 v6, 0x70

    const/16 v16, -0x62

    aput-byte v16, v5, v6

    const/16 v6, 0x71

    aput-byte v24, v5, v6

    const/16 v6, 0x72

    const/16 v16, -0x3c

    aput-byte v16, v5, v6

    const/16 v6, 0x73

    const/16 v16, 0x4d

    aput-byte v16, v5, v6

    const/16 v6, 0x74

    const/16 v16, 0x71

    aput-byte v16, v5, v6

    const/16 v6, 0x75

    const/16 v16, -0x3c

    aput-byte v16, v5, v6

    const/16 v6, 0x76

    const/16 v16, 0x65

    aput-byte v16, v5, v6

    const/16 v6, 0x77

    const/16 v16, 0x51

    aput-byte v16, v5, v6

    const/16 v6, 0x39

    aput-byte v6, v5, v18

    const/16 v6, 0x79

    const/16 v16, -0x48

    aput-byte v16, v5, v6

    const/16 v6, 0x7a

    aput-byte v26, v5, v6

    const/16 v6, 0x7b

    aput-byte v19, v5, v6

    const/16 v6, 0x7c

    const/16 v16, -0x4a

    aput-byte v16, v5, v6

    const/16 v6, 0x7d

    aput-byte v25, v5, v6

    const/16 v6, 0x7e

    aput-byte v22, v5, v6

    const/16 v6, 0x7f

    const/16 v16, -0x76

    aput-byte v16, v5, v6

    const/16 v6, 0x80

    const/16 v16, -0x16

    aput-byte v16, v5, v6

    const/16 v6, 0x81

    const/16 v16, -0x4a

    aput-byte v16, v5, v6

    const/16 v6, 0x82

    const/16 v16, -0x1d

    aput-byte v16, v5, v6

    const/16 v6, 0x83

    const/16 v16, -0x67

    aput-byte v16, v5, v6

    const/16 v6, 0x84

    aput-byte v26, v5, v6

    const/16 v6, 0x85

    const/16 v16, -0x19

    aput-byte v16, v5, v6

    const/16 v6, 0x86

    const/16 v16, 0x13

    aput-byte v16, v5, v6

    const/16 v6, 0x87

    const/16 v16, -0x4e

    aput-byte v16, v5, v6

    const/16 v6, 0x88

    const/16 v16, 0x3e

    aput-byte v16, v5, v6

    const/16 v6, 0x89

    aput-byte v19, v5, v6

    const/16 v6, 0x8a

    aput-byte v17, v5, v6

    const/16 v6, 0x8b

    const/16 v16, -0x44

    aput-byte v16, v5, v6

    const/16 v6, 0x8c

    aput-byte v8, v5, v6

    const/16 v6, 0x8d

    aput-byte v22, v5, v6

    const/16 v6, 0x8e

    const/16 v16, -0x44

    aput-byte v16, v5, v6

    const/16 v6, 0x8f

    const/16 v16, 0x3a

    aput-byte v16, v5, v6

    const/16 v6, 0x90

    aput-byte v17, v5, v6

    const/16 v6, 0x91

    aput-byte v20, v5, v6

    const/16 v6, 0x92

    aput-byte v12, v5, v6

    const/16 v6, 0x93

    const/16 v12, -0xa

    aput-byte v12, v5, v6

    const/16 v6, 0x94

    const/16 v12, -0x5f

    aput-byte v12, v5, v6

    const/16 v6, 0x95

    const/16 v12, 0x14

    aput-byte v12, v5, v6

    const/16 v6, 0x96

    aput-byte v13, v5, v6

    const/16 v6, 0x97

    const/16 v12, 0x7c

    aput-byte v12, v5, v6

    const/16 v6, 0x98

    const/16 v12, -0x28

    aput-byte v12, v5, v6

    const/16 v6, 0x99

    const/16 v12, 0x63

    aput-byte v12, v5, v6

    const/16 v6, 0x9a

    aput-byte v17, v5, v6

    const/16 v6, 0x9b

    aput-byte v11, v5, v6

    const/16 v6, 0x9c

    const/16 v11, -0x7e

    aput-byte v11, v5, v6

    const/16 v6, 0x9d

    const/16 v11, -0xa

    aput-byte v11, v5, v6

    const/16 v6, 0x9e

    const/16 v11, 0x4f

    aput-byte v11, v5, v6

    const/16 v6, 0x9f

    const/16 v11, -0x1f

    aput-byte v11, v5, v6

    const/16 v6, 0xa0

    const/16 v11, -0x2a

    aput-byte v11, v5, v6

    const/16 v6, 0xa1

    const/16 v11, -0x72

    aput-byte v11, v5, v6

    const/16 v6, 0xa2

    aput-byte v14, v5, v6

    const/16 v6, 0xa3

    const/16 v11, 0x1b

    aput-byte v11, v5, v6

    const/16 v6, 0xa4

    const/16 v11, -0x66

    aput-byte v11, v5, v6

    const/16 v6, 0xa5

    const/16 v11, 0x72

    aput-byte v11, v5, v6

    const/16 v6, 0xa6

    const/16 v11, -0x6b

    aput-byte v11, v5, v6

    const/16 v6, 0xa7

    const/16 v11, -0x23

    aput-byte v11, v5, v6

    const/16 v6, 0xa8

    aput-byte v21, v5, v6

    const/16 v6, 0xa9

    aput-byte v10, v5, v6

    const/16 v6, 0xaa

    const/16 v11, 0x61

    aput-byte v11, v5, v6

    const/16 v6, 0xab

    const/16 v11, -0x9

    aput-byte v11, v5, v6

    const/16 v6, 0xac

    const/16 v11, 0x27

    aput-byte v11, v5, v6

    const/16 v6, 0xad

    const/16 v11, -0x14

    aput-byte v11, v5, v6

    const/16 v6, 0xae

    const/16 v11, 0x7b

    aput-byte v11, v5, v6

    const/16 v6, 0xaf

    const/16 v11, -0x25

    aput-byte v11, v5, v6

    const/16 v6, 0xb0

    const/16 v11, -0x44

    aput-byte v11, v5, v6

    const/16 v6, 0xb1

    const/16 v11, -0x4e

    aput-byte v11, v5, v6

    const/16 v6, 0xb2

    const/16 v11, -0x59

    aput-byte v11, v5, v6

    const/16 v6, 0xb3

    const/16 v11, 0xd

    aput-byte v11, v5, v6

    const/16 v6, 0xb4

    const/4 v11, 0x3

    aput-byte v11, v5, v6

    const/16 v6, 0xb5

    aput-byte v10, v5, v6

    const/16 v6, 0xb6

    aput-byte v10, v5, v6

    const/16 v6, 0xb7

    aput-byte v14, v5, v6

    const/16 v6, 0xb8

    const/16 v10, 0x28

    aput-byte v10, v5, v6

    const/16 v6, 0xb9

    aput-byte v15, v5, v6

    const/16 v6, 0xba

    aput-byte v20, v5, v6

    const/16 v6, 0xb3

    .line 59
    invoke-static {v5, v6, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    .line 60
    invoke-static {v5, v6}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v5

    .line 61
    invoke-static {v5, v4}, Lcom/uyumao/e;->a([B[B)[B

    .line 62
    invoke-static {v5, v3}, Lcom/uyumao/e;->a([BLjava/io/OutputStream;)V

    .line 63
    new-instance v4, Lorg/json/JSONObject;

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "c"

    .line 67
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "p"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v10, v1, Lcom/uyumao/q$a;->a:Landroid/content/Context;

    invoke-static {v5, v6, v2, v10, v2}, Lcom/uyumao/t;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 70
    iget v5, v1, Lcom/uyumao/q$a;->b:I

    if-ne v8, v5, :cond_4c8

    const-string v5, "i"

    .line 71
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-array v6, v8, [Ljava/lang/Class;

    const-class v10, Ljava/lang/String;

    aput-object v10, v6, v7

    new-array v10, v8, [Ljava/lang/Object;

    const-string v11, "a"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v10, v7

    invoke-static {v5, v6, v10}, Lcom/uyumao/t;->a(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const-string v6, "m"

    .line 72
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v10, "q"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-array v11, v9, [Ljava/lang/Class;

    const-string v12, "i"

    invoke-virtual {v4, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/uyumao/t;->a(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    aput-object v12, v11, v7

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v8

    new-array v9, v9, [Ljava/lang/Object;

    aput-object v5, v9, v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v9, v8

    invoke-static {v6, v10, v11, v2, v9}, Lcom/uyumao/t;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 73
    instance-of v6, v5, Ljava/util/List;

    if-eqz v6, :cond_518

    const-string v6, "r"

    .line 74
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v9, "s"

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v6, v9}, Lcom/uyumao/t;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    const-string/jumbo v9, "t"

    .line 75
    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "n"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v9, v4}, Lcom/uyumao/t;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 76
    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4ae
    :goto_4ae
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_518

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 77
    invoke-static {v6, v9}, Lcom/uyumao/t;->a(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v4, v9}, Lcom/uyumao/t;->a(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_4ae

    .line 79
    check-cast v9, Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_4ae

    :cond_4c8
    const-string v5, "m"

    .line 88
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "u"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-array v9, v8, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v7

    new-array v10, v8, [Ljava/lang/Object;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v7

    invoke-static {v5, v6, v9, v2, v10}, Lcom/uyumao/t;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 89
    instance-of v6, v5, Ljava/util/List;

    if-eqz v6, :cond_518

    const-string/jumbo v6, "v"

    .line 90
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v9, "n"

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Lcom/uyumao/t;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 91
    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_502
    :goto_502
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_518

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 92
    invoke-static {v4, v6}, Lcom/uyumao/t;->a(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_502

    .line 94
    check-cast v6, Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_502

    .line 103
    :cond_518
    invoke-virtual {v0}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v4
    :try_end_51c
    .catchall {:try_start_f .. :try_end_51c} :catchall_6b9

    if-eqz v4, :cond_522

    .line 229
    invoke-static {v3}, Lcom/uyumao/n;->a(Ljava/io/Closeable;)V

    return-void

    :cond_522
    if-nez v2, :cond_528

    invoke-static {v3}, Lcom/uyumao/n;->a(Ljava/io/Closeable;)V

    return-void

    .line 230
    :cond_528
    :try_start_528
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 232
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 233
    invoke-virtual {v0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v6, v7

    :cond_537
    :goto_537
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_597

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 234
    invoke-static {v2, v9, v7}, Lcom/uyumao/n;->a(Ljava/lang/Object;Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_54a

    goto :goto_537

    .line 238
    :cond_54a
    new-instance v10, Lcom/uyumao/p;

    invoke-direct {v10, v2, v9}, Lcom/uyumao/p;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 239
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V
    :try_end_554
    .catchall {:try_start_528 .. :try_end_554} :catchall_6b9

    const-string v11, "a"

    .line 240
    :try_start_556
    iget-object v12, v10, Lcom/uyumao/p;->b:Ljava/lang/String;

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_55b
    .catchall {:try_start_556 .. :try_end_55b} :catchall_6b9

    const-string v11, "p"

    .line 241
    :try_start_55d
    iget-object v12, v10, Lcom/uyumao/p;->a:Ljava/lang/String;

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_562
    .catchall {:try_start_55d .. :try_end_562} :catchall_6b9

    const-string/jumbo v11, "v"

    .line 242
    :try_start_565
    iget-object v12, v10, Lcom/uyumao/p;->c:Ljava/lang/String;

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_56a
    .catchall {:try_start_565 .. :try_end_56a} :catchall_6b9

    const-string/jumbo v11, "t"

    .line 243
    :try_start_56d
    iget v12, v10, Lcom/uyumao/p;->f:I

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_572
    .catchall {:try_start_56d .. :try_end_572} :catchall_6b9

    const-string v11, "i"

    .line 244
    :try_start_574
    iget-wide v12, v10, Lcom/uyumao/p;->d:J

    invoke-virtual {v9, v11, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_579
    .catchall {:try_start_574 .. :try_end_579} :catchall_6b9

    const-string/jumbo v11, "u"

    .line 245
    :try_start_57c
    iget-wide v12, v10, Lcom/uyumao/p;->e:J

    invoke-virtual {v9, v11, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 247
    invoke-virtual {v5, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v6, v6, 0x1

    .line 249
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v9

    iget v10, v1, Lcom/uyumao/q$a;->c:I

    if-ne v9, v10, :cond_537

    .line 250
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 251
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    goto :goto_537

    .line 254
    :cond_597
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_5a0

    .line 255
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 267
    :cond_5a0
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0
    :try_end_5a4
    .catchall {:try_start_57c .. :try_end_5a4} :catchall_6b9

    if-eqz v0, :cond_5aa

    .line 335
    invoke-static {v3}, Lcom/uyumao/n;->a(Ljava/io/Closeable;)V

    return-void

    .line 336
    :cond_5aa
    :try_start_5aa
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_5af
    .catchall {:try_start_5aa .. :try_end_5af} :catchall_6b9

    const-string/jumbo v2, "zid"

    .line 337
    :try_start_5b2
    iget-object v5, v1, Lcom/uyumao/q$a;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/umeng/commonsdk/utils/UMUtils;->getZid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5bb
    .catchall {:try_start_5b2 .. :try_end_5bb} :catchall_6b9

    const-string v2, "appkey"

    .line 338
    :try_start_5bd
    iget-object v5, v1, Lcom/uyumao/q$a;->d:Ljava/lang/String;

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5c2
    .catchall {:try_start_5bd .. :try_end_5c2} :catchall_6b9

    const-string/jumbo v2, "umid"

    .line 339
    :try_start_5c5
    iget-object v5, v1, Lcom/uyumao/q$a;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/umeng/commonsdk/utils/UMUtils;->getUMId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v2, "v"

    const-string v5, "2.0"

    .line 342
    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "sdk_v"

    const-string v5, "1.1.2"

    .line 343
    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5dd
    .catchall {:try_start_5c5 .. :try_end_5dd} :catchall_6b9

    const-string v2, "os_v"

    .line 344
    :try_start_5df
    sget-object v5, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5e4
    .catchall {:try_start_5df .. :try_end_5e4} :catchall_6b9

    const-string v2, "brand"

    .line 345
    :try_start_5e6
    invoke-static {}, Lcom/uyumao/n;->b()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5ed
    .catchall {:try_start_5e6 .. :try_end_5ed} :catchall_6b9

    const-string v2, "model"

    .line 346
    :try_start_5ef
    invoke-static {}, Lcom/uyumao/n;->c()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5f6
    .catchall {:try_start_5ef .. :try_end_5f6} :catchall_6b9

    const-string/jumbo v2, "smart_id"

    .line 347
    :try_start_5f9
    iget-wide v9, v1, Lcom/uyumao/q$a;->e:J

    invoke-virtual {v0, v2, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v2, "src"

    const-string v5, "risk"

    .line 348
    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_606
    .catchall {:try_start_5f9 .. :try_end_606} :catchall_6b9

    const-string v2, "imei"

    .line 350
    :try_start_608
    iget-object v5, v1, Lcom/uyumao/q$a;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getImeiNew(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_611
    .catchall {:try_start_608 .. :try_end_611} :catchall_6b9

    const-string v2, "oaid"

    .line 352
    :try_start_613
    iget-object v5, v1, Lcom/uyumao/q$a;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getOaid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_61c
    .catchall {:try_start_613 .. :try_end_61c} :catchall_61c

    :catchall_61c
    const-string v2, "idfa"

    .line 356
    :try_start_61e
    iget-object v5, v1, Lcom/uyumao/q$a;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getIdfa(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_627
    .catchall {:try_start_61e .. :try_end_627} :catchall_627

    :catchall_627
    const-string v2, "android_id"

    .line 359
    :try_start_629
    iget-object v5, v1, Lcom/uyumao/q$a;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getAndroidId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_632
    .catchall {:try_start_629 .. :try_end_632} :catchall_6b9

    const-string v2, "pkg"

    .line 362
    :try_start_634
    iget-object v5, v1, Lcom/uyumao/q$a;->a:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_63d
    .catchall {:try_start_634 .. :try_end_63d} :catchall_6b9

    const-string v2, "app_v"

    .line 363
    :try_start_63f
    iget-object v5, v1, Lcom/uyumao/q$a;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/umeng/commonsdk/utils/UMUtils;->getAppVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_648
    .catchall {:try_start_63f .. :try_end_648} :catchall_6b9

    const-string v2, "board"

    .line 364
    :try_start_64a
    invoke-static {}, Lcom/uyumao/n;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_651
    .catchall {:try_start_64a .. :try_end_651} :catchall_6b9

    .line 366
    :try_start_651
    iget-object v2, v1, Lcom/uyumao/q$a;->a:Landroid/content/Context;

    invoke-static {v2}, Lcom/umeng/commonsdk/utils/UMUtils;->getLocale(Landroid/content/Context;)Ljava/util/Locale;

    move-result-object v2
    :try_end_657
    .catchall {:try_start_651 .. :try_end_657} :catchall_662

    if-eqz v2, :cond_662

    const-string v5, "os_lang"

    .line 368
    :try_start_65b
    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_662
    .catchall {:try_start_65b .. :try_end_662} :catchall_662

    :catchall_662
    :cond_662
    const-string v2, "c_ts"

    .line 372
    :try_start_664
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-virtual {v0, v2, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v2, "total"

    .line 373
    invoke-virtual {v0, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_671
    .catchall {:try_start_664 .. :try_end_671} :catchall_6b9

    const-string v2, "os_i"

    .line 376
    :try_start_673
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_678
    .catchall {:try_start_673 .. :try_end_678} :catchall_690

    const-string v2, "os_t"

    .line 377
    :try_start_67a
    iget-object v5, v1, Lcom/uyumao/q$a;->a:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v5

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_685
    .catchall {:try_start_67a .. :try_end_685} :catchall_690

    const-string v2, "grant"

    .line 378
    :try_start_687
    iget-object v5, v1, Lcom/uyumao/q$a;->a:Landroid/content/Context;

    invoke-static {v5}, Lcom/uyumao/n;->a(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {v0, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_690
    .catchall {:try_start_687 .. :try_end_690} :catchall_690

    .line 384
    :catchall_690
    :try_start_690
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_694
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6b5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONArray;

    add-int/2addr v7, v8

    const-string v5, "batch"

    .line 385
    invoke-virtual {v0, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v5, "data"

    .line 386
    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_6ab
    .catchall {:try_start_690 .. :try_end_6ab} :catchall_6b9

    const-string v4, "https://sss.umeng.com/api/v2/al"

    .line 388
    :try_start_6ad
    iget-object v5, v1, Lcom/uyumao/q$a;->d:Ljava/lang/String;

    invoke-static {v0, v4, v5}, Lcom/uyumao/e;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6b2
    .catch Ljava/lang/Exception; {:try_start_6ad .. :try_end_6b2} :catch_6b3
    .catchall {:try_start_6ad .. :try_end_6b2} :catchall_6b9

    goto :goto_694

    :catch_6b3
    move-exception v0

    .line 393
    :try_start_6b4
    throw v0
    :try_end_6b5
    .catchall {:try_start_6b4 .. :try_end_6b5} :catchall_6b9

    .line 400
    :cond_6b5
    invoke-static {v3}, Lcom/uyumao/n;->a(Ljava/io/Closeable;)V

    goto :goto_6c3

    :catchall_6b9
    move-exception v0

    move-object v2, v3

    goto :goto_6bd

    :catchall_6bc
    move-exception v0

    .line 401
    :goto_6bd
    :try_start_6bd
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    :try_end_6c0
    .catchall {:try_start_6bd .. :try_end_6c0} :catchall_6c4

    .line 403
    invoke-static {v2}, Lcom/uyumao/n;->a(Ljava/io/Closeable;)V

    :goto_6c3
    return-void

    :catchall_6c4
    move-exception v0

    move-object v3, v0

    invoke-static {v2}, Lcom/uyumao/n;->a(Ljava/io/Closeable;)V

    .line 404
    throw v3
.end method
