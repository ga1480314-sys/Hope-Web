###### Class com.efs.sdk.fluttersdk.FlutterConfigManager (com.efs.sdk.fluttersdk.FlutterConfigManager)
.class public Lcom/efs/sdk/fluttersdk/FlutterConfigManager;
.super Ljava/lang/Object;


# instance fields
.field private final a:Ljava/lang/String;

.field private final b:I

.field private c:Lcom/efs/sdk/base/EfsReporter;

.field private d:I

.field private e:I

.field private f:I

.field private g:I

.field private h:Z

.field private i:Landroid/content/Context;

.field private j:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/efs/sdk/base/EfsReporter;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "FlutterConfigManager"

    iput-object v0, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->a:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->b:I

    iput v0, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->d:I

    iput v0, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->e:I

    iput v0, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->f:I

    iput v0, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->g:I

    iput-boolean v0, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->h:Z

    iput-boolean v0, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->j:Z

    iput-object p1, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->i:Landroid/content/Context;

    iput-object p2, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->c:Lcom/efs/sdk/base/EfsReporter;

    const-string p1, "flutter_dart_exception_state"

    const-string v0, "flutter_dart_exception_max_count"

    const-string v1, "flutter_pv_sampling_rate"

    const-string v2, "flutter_pv_max_count"

    filled-new-array {v1, v2, p1, v0}, [Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager$1;

    invoke-direct {v0, p0}, Lcom/efs/sdk/fluttersdk/FlutterConfigManager$1;-><init>(Lcom/efs/sdk/fluttersdk/FlutterConfigManager;)V

    invoke-virtual {p2, p1, v0}, Lcom/efs/sdk/base/EfsReporter;->getAllSdkConfig([Ljava/lang/String;Lcom/efs/sdk/base/observer/IConfigCallback;)V

    return-void
.end method

.method static synthetic a(Lcom/efs/sdk/fluttersdk/FlutterConfigManager;)I
    .registers 1

    iget p0, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->d:I

    return p0
.end method

.method static synthetic a(Lcom/efs/sdk/fluttersdk/FlutterConfigManager;I)I
    .registers 2

    iput p1, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->d:I

    return p1
.end method

.method static synthetic a(I)Z
    .registers 4

    invoke-static {}, Lcom/efs/sdk/base/samplingwhitelist/SamplingWhiteListUtil;->isHitWL()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    :cond_8
    if-eqz p0, :cond_1b

    const/16 v0, 0x64

    if-ne p0, v0, :cond_f

    return v1

    :cond_f
    new-instance v2, Ljava/util/Random;

    invoke-direct {v2}, Ljava/util/Random;-><init>()V

    invoke-virtual {v2, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    if-gt v0, p0, :cond_1b

    return v1

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic a(Lcom/efs/sdk/fluttersdk/FlutterConfigManager;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->h:Z

    return p1
.end method

.method static synthetic b(Lcom/efs/sdk/fluttersdk/FlutterConfigManager;I)I
    .registers 2

    iput p1, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->e:I

    return p1
.end method

.method static synthetic b(Lcom/efs/sdk/fluttersdk/FlutterConfigManager;)Z
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->j:Z

    return v0
.end method

.method static synthetic c(Lcom/efs/sdk/fluttersdk/FlutterConfigManager;I)I
    .registers 2

    iput p1, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->f:I

    return p1
.end method

.method static synthetic d(Lcom/efs/sdk/fluttersdk/FlutterConfigManager;I)I
    .registers 2

    iput p1, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->g:I

    return p1
.end method


# virtual methods
.method public getCloudConfig()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->j:Z

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget v1, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->e:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "flutter_pv_max_count"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v1, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->f:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "flutter_dart_exception_state"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v1, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->g:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "flutter_dart_exception_max_count"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean v1, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->h:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "flutter_pv_sampling_hit"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public getNativeParams()Ljava/util/Map;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const-string/jumbo v0, "temperature"

    iget-boolean v1, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->j:Z

    const/4 v2, 0x0

    if-nez v1, :cond_9

    return-object v2

    :cond_9
    :try_start_9
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V
    :try_end_e
    .catchall {:try_start_9 .. :try_end_e} :catchall_8b

    :try_start_e
    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->i:Landroid/content/Context;

    invoke-virtual {v4, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "battery"

    const-string v4, "level"

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2, v0, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "disk_ratio"

    new-instance v2, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/os/StatFs;->getBlockSizeLong()J

    move-result-wide v3

    invoke-virtual {v2}, Landroid/os/StatFs;->getBlockCountLong()J

    move-result-wide v6

    mul-long/2addr v6, v3

    invoke-virtual {v2}, Landroid/os/StatFs;->getAvailableBlocksLong()J

    move-result-wide v8

    mul-long/2addr v8, v3

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    const-string v3, "%.2f"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    long-to-double v8, v8

    long-to-double v6, v6

    div-double/2addr v8, v6

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    mul-double/2addr v8, v6

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/efs/sdk/base/core/config/GlobalInfoManager;->getInstance()Lcom/efs/sdk/base/core/config/GlobalInfoManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/efs/sdk/base/core/config/GlobalInfoManager;->getGlobalInfo()Lcom/efs/sdk/base/core/config/GlobalInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/efs/sdk/base/core/config/GlobalInfo;->getGlobalInfoMap()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object v0

    invoke-virtual {v0}, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->getPublicParamMap()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V
    :try_end_89
    .catchall {:try_start_e .. :try_end_89} :catchall_8a

    goto :goto_8c

    :catchall_8a
    move-object v2, v1

    :catchall_8b
    move-object v1, v2

    :goto_8c
    return-object v1
.end method

.method public isFlutterEnable()Z
    .registers 2

    iget-boolean v0, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->h:Z

    return v0
.end method

###### Class com.efs.sdk.fluttersdk.FlutterConfigManager.AnonymousClass1 (com.efs.sdk.fluttersdk.FlutterConfigManager$1)
.class final Lcom/efs/sdk/fluttersdk/FlutterConfigManager$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/efs/sdk/base/observer/IConfigCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/fluttersdk/FlutterConfigManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/efs/sdk/fluttersdk/FlutterConfigManager;


# direct methods
.method constructor <init>(Lcom/efs/sdk/fluttersdk/FlutterConfigManager;)V
    .registers 2

    iput-object p1, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager$1;->a:Lcom/efs/sdk/fluttersdk/FlutterConfigManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onChange(Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    :try_start_0
    const-string v0, "flutter_pv_sampling_rate"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_27

    iget-object v1, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager$1;->a:Lcom/efs/sdk/fluttersdk/FlutterConfigManager;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v0}, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->a(Lcom/efs/sdk/fluttersdk/FlutterConfigManager;I)I

    iget-object v0, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager$1;->a:Lcom/efs/sdk/fluttersdk/FlutterConfigManager;

    invoke-static {v0}, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->a(Lcom/efs/sdk/fluttersdk/FlutterConfigManager;)I

    move-result v1

    invoke-static {v1}, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->a(I)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->a(Lcom/efs/sdk/fluttersdk/FlutterConfigManager;Z)Z
    :try_end_22
    .catchall {:try_start_0 .. :try_end_22} :catchall_23

    goto :goto_27

    :catchall_23
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_27
    :goto_27
    :try_start_27
    const-string v0, "flutter_pv_max_count"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_41

    iget-object v1, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager$1;->a:Lcom/efs/sdk/fluttersdk/FlutterConfigManager;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v0}, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->b(Lcom/efs/sdk/fluttersdk/FlutterConfigManager;I)I
    :try_end_3c
    .catchall {:try_start_27 .. :try_end_3c} :catchall_3d

    goto :goto_41

    :catchall_3d
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_41
    :goto_41
    :try_start_41
    const-string v0, "flutter_dart_exception_state"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_5b

    iget-object v1, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager$1;->a:Lcom/efs/sdk/fluttersdk/FlutterConfigManager;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v0}, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->c(Lcom/efs/sdk/fluttersdk/FlutterConfigManager;I)I
    :try_end_56
    .catchall {:try_start_41 .. :try_end_56} :catchall_57

    goto :goto_5b

    :catchall_57
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_5b
    :goto_5b
    :try_start_5b
    const-string v0, "flutter_dart_exception_max_count"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_75

    iget-object v0, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager$1;->a:Lcom/efs/sdk/fluttersdk/FlutterConfigManager;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {v0, p1}, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->d(Lcom/efs/sdk/fluttersdk/FlutterConfigManager;I)I
    :try_end_70
    .catchall {:try_start_5b .. :try_end_70} :catchall_71

    goto :goto_75

    :catchall_71
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_75
    :goto_75
    iget-object p1, p0, Lcom/efs/sdk/fluttersdk/FlutterConfigManager$1;->a:Lcom/efs/sdk/fluttersdk/FlutterConfigManager;

    invoke-static {p1}, Lcom/efs/sdk/fluttersdk/FlutterConfigManager;->b(Lcom/efs/sdk/fluttersdk/FlutterConfigManager;)Z

    return-void
.end method
