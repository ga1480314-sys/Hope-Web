###### Class com.uyumao.j (com.uyumao.j)
.class public Lcom/uyumao/j;
.super Ljava/lang/Object;
.source "BatteryUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/uyumao/j$a;
    }
.end annotation


# static fields
.field public static a:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized a()Lcom/uyumao/i;
    .registers 12

    monitor-enter p0

    const/4 v0, 0x0

    .line 1
    :try_start_2
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 2
    sget-object v2, Lcom/uyumao/j;->a:Landroid/content/Context;

    invoke-virtual {v2, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "level"

    const/4 v3, 0x0

    .line 4
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    const-string/jumbo v4, "voltage"

    .line 6
    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    const-string/jumbo v5, "temperature"

    .line 8
    invoke-virtual {v1, v5, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    const-string/jumbo v6, "status"

    .line 11
    invoke-virtual {v1, v6, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    const/4 v7, -0x1

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eq v6, v9, :cond_41

    if-eq v6, v8, :cond_40

    const/4 v10, 0x3

    if-eq v6, v10, :cond_3e

    const/4 v10, 0x4

    if-eq v6, v10, :cond_3e

    const/4 v10, 0x5

    if-eq v6, v10, :cond_3c

    goto :goto_41

    :cond_3c
    move v7, v8

    goto :goto_41

    :cond_3e
    move v7, v3

    goto :goto_41

    :cond_40
    move v7, v9

    :cond_41
    :goto_41
    const-string v6, "plugged"

    .line 38
    invoke-virtual {v1, v6, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    if-eq v1, v9, :cond_4e

    if-eq v1, v8, :cond_4c

    goto :goto_4f

    :cond_4c
    move v3, v8

    goto :goto_4f

    :cond_4e
    move v3, v9

    .line 50
    :goto_4f
    new-instance v1, Lcom/uyumao/i;

    invoke-direct {v1}, Lcom/uyumao/i;-><init>()V
    :try_end_54
    .catchall {:try_start_2 .. :try_end_54} :catchall_65

    .line 51
    :try_start_54
    iput v2, v1, Lcom/uyumao/i;->a:I

    .line 52
    iput v4, v1, Lcom/uyumao/i;->b:I

    .line 53
    iput v7, v1, Lcom/uyumao/i;->d:I

    .line 54
    iput v5, v1, Lcom/uyumao/i;->c:I

    .line 55
    iput v3, v1, Lcom/uyumao/i;->e:I

    .line 56
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/uyumao/i;->f:J
    :try_end_64
    .catchall {:try_start_54 .. :try_end_64} :catchall_64

    :catchall_64
    move-object v0, v1

    :catchall_65
    monitor-exit p0

    return-object v0
.end method

###### Class com.uyumao.j.a (com.uyumao.j$a)
.class public Lcom/uyumao/j$a;
.super Ljava/lang/Object;
.source "BatteryUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uyumao/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final a:Lcom/uyumao/j;


# direct methods
.method public static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Lcom/uyumao/j;

    .line 2
    invoke-direct {v0}, Lcom/uyumao/j;-><init>()V

    .line 3
    sput-object v0, Lcom/uyumao/j$a;->a:Lcom/uyumao/j;

    return-void
.end method
