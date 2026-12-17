###### Class com.umeng.pagesdk.b (com.umeng.pagesdk.b)
.class public final Lcom/umeng/pagesdk/b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/pagesdk/b$a;,
        Lcom/umeng/pagesdk/b$b;
    }
.end annotation


# static fields
.field private static a:Z = false

.field private static b:Landroid/content/Context;


# instance fields
.field private c:Lcom/umeng/pagesdk/b$b;

.field private d:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/umeng/pagesdk/b$1;

    invoke-direct {v0, p0}, Lcom/umeng/pagesdk/b$1;-><init>(Lcom/umeng/pagesdk/b;)V

    iput-object v0, p0, Lcom/umeng/pagesdk/b;->d:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method synthetic constructor <init>(B)V
    .registers 2

    invoke-direct {p0}, Lcom/umeng/pagesdk/b;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/umeng/pagesdk/b;)Lcom/umeng/pagesdk/b$b;
    .registers 1

    iget-object p0, p0, Lcom/umeng/pagesdk/b;->c:Lcom/umeng/pagesdk/b$b;

    return-object p0
.end method

.method public static a(Landroid/content/Context;)Lcom/umeng/pagesdk/b;
    .registers 2

    sget-object v0, Lcom/umeng/pagesdk/b;->b:Landroid/content/Context;

    if-nez v0, :cond_c

    if-eqz p0, :cond_c

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/umeng/pagesdk/b;->b:Landroid/content/Context;

    :cond_c
    invoke-static {}, Lcom/umeng/pagesdk/b$a;->a()Lcom/umeng/pagesdk/b;

    move-result-object p0

    return-object p0
.end method

.method private declared-synchronized b()V
    .registers 3

    monitor-enter p0

    :try_start_1
    sget-object v0, Lcom/umeng/pagesdk/b;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/umeng/pagesdk/b;->d:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/umeng/pagesdk/b;->a:Z
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    monitor-exit p0

    return-void

    :catchall_d
    monitor-exit p0

    return-void
.end method

.method static synthetic b(Lcom/umeng/pagesdk/b;)V
    .registers 1

    invoke-direct {p0}, Lcom/umeng/pagesdk/b;->b()V

    return-void
.end method


# virtual methods
.method public final declared-synchronized a()Lcom/umeng/pagesdk/a;
    .registers 12

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/umeng/pagesdk/b;->b:Landroid/content/Context;

    invoke-virtual {v2, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "level"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    const-string/jumbo v4, "voltage"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    const-string/jumbo v5, "temperature"

    invoke-virtual {v1, v5, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    const-string/jumbo v6, "status"

    invoke-virtual {v1, v6, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    const/4 v7, -0x1

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eq v6, v9, :cond_3e

    if-eq v6, v8, :cond_3d

    const/4 v10, 0x4

    if-eq v6, v10, :cond_3b

    const/4 v10, 0x5

    if-eq v6, v10, :cond_39

    goto :goto_3e

    :cond_39
    move v7, v8

    goto :goto_3e

    :cond_3b
    move v7, v3

    goto :goto_3e

    :cond_3d
    move v7, v9

    :cond_3e
    :goto_3e
    const-string v6, "plugged"

    invoke-virtual {v1, v6, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    if-eq v1, v9, :cond_4b

    if-eq v1, v8, :cond_49

    goto :goto_4c

    :cond_49
    move v3, v8

    goto :goto_4c

    :cond_4b
    move v3, v9

    :goto_4c
    new-instance v1, Lcom/umeng/pagesdk/a;

    invoke-direct {v1}, Lcom/umeng/pagesdk/a;-><init>()V
    :try_end_51
    .catchall {:try_start_2 .. :try_end_51} :catchall_63

    :try_start_51
    iput v2, v1, Lcom/umeng/pagesdk/a;->a:I

    iput v4, v1, Lcom/umeng/pagesdk/a;->b:I

    iput v7, v1, Lcom/umeng/pagesdk/a;->d:I

    iput v5, v1, Lcom/umeng/pagesdk/a;->c:I

    iput v3, v1, Lcom/umeng/pagesdk/a;->e:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/umeng/pagesdk/a;->f:J
    :try_end_61
    .catchall {:try_start_51 .. :try_end_61} :catchall_62

    goto :goto_64

    :catchall_62
    move-object v0, v1

    :catchall_63
    move-object v1, v0

    :goto_64
    monitor-exit p0

    return-object v1
.end method

.method public final declared-synchronized a(Lcom/umeng/pagesdk/b$b;)V
    .registers 5

    monitor-enter p0

    :try_start_1
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    sget-object v1, Lcom/umeng/pagesdk/b;->b:Landroid/content/Context;

    iget-object v2, p0, Lcom/umeng/pagesdk/b;->d:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/umeng/pagesdk/b;->a:Z

    iput-object p1, p0, Lcom/umeng/pagesdk/b;->c:Lcom/umeng/pagesdk/b$b;
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_19

    monitor-exit p0

    return-void

    :catchall_19
    monitor-exit p0

    return-void
.end method

###### Class com.umeng.pagesdk.b.AnonymousClass1 (com.umeng.pagesdk.b$1)
.class final Lcom/umeng/pagesdk/b$1;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/pagesdk/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/pagesdk/b;


# direct methods
.method constructor <init>(Lcom/umeng/pagesdk/b;)V
    .registers 2

    iput-object p1, p0, Lcom/umeng/pagesdk/b$1;->a:Lcom/umeng/pagesdk/b;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 11

    :try_start_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_74

    const-string p1, "level"

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const-string/jumbo v1, "voltage"

    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const-string/jumbo v2, "temperature"

    invoke-virtual {p2, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    const-string/jumbo v3, "status"

    invoke-virtual {p2, v3, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eq v3, v6, :cond_3b

    if-eq v3, v5, :cond_3a

    const/4 v7, 0x4

    if-eq v3, v7, :cond_38

    const/4 v7, 0x5

    if-eq v3, v7, :cond_36

    goto :goto_3b

    :cond_36
    move v4, v5

    goto :goto_3b

    :cond_38
    move v4, v0

    goto :goto_3b

    :cond_3a
    move v4, v6

    :cond_3b
    :goto_3b
    const-string v3, "plugged"

    invoke-virtual {p2, v3, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    if-eq p2, v6, :cond_48

    if-eq p2, v5, :cond_46

    goto :goto_49

    :cond_46
    move v0, v5

    goto :goto_49

    :cond_48
    move v0, v6

    :goto_49
    new-instance p2, Lcom/umeng/pagesdk/a;

    invoke-direct {p2}, Lcom/umeng/pagesdk/a;-><init>()V

    iput p1, p2, Lcom/umeng/pagesdk/a;->a:I

    iput v1, p2, Lcom/umeng/pagesdk/a;->b:I

    iput v4, p2, Lcom/umeng/pagesdk/a;->d:I

    iput v2, p2, Lcom/umeng/pagesdk/a;->c:I

    iput v0, p2, Lcom/umeng/pagesdk/a;->e:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p2, Lcom/umeng/pagesdk/a;->f:J

    iget-object p1, p0, Lcom/umeng/pagesdk/b$1;->a:Lcom/umeng/pagesdk/b;

    invoke-static {p1}, Lcom/umeng/pagesdk/b;->a(Lcom/umeng/pagesdk/b;)Lcom/umeng/pagesdk/b$b;

    move-result-object p1

    if-eqz p1, :cond_6f

    iget-object p1, p0, Lcom/umeng/pagesdk/b$1;->a:Lcom/umeng/pagesdk/b;

    invoke-static {p1}, Lcom/umeng/pagesdk/b;->a(Lcom/umeng/pagesdk/b;)Lcom/umeng/pagesdk/b$b;

    move-result-object p1

    invoke-interface {p1, p2}, Lcom/umeng/pagesdk/b$b;->a(Lcom/umeng/pagesdk/a;)V

    :cond_6f
    iget-object p1, p0, Lcom/umeng/pagesdk/b$1;->a:Lcom/umeng/pagesdk/b;

    invoke-static {p1}, Lcom/umeng/pagesdk/b;->b(Lcom/umeng/pagesdk/b;)V
    :try_end_74
    .catchall {:try_start_0 .. :try_end_74} :catchall_74

    :catchall_74
    :cond_74
    return-void
.end method

###### Class com.umeng.pagesdk.b.a (com.umeng.pagesdk.b$a)
.class final Lcom/umeng/pagesdk/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/pagesdk/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/umeng/pagesdk/b;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/umeng/pagesdk/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/umeng/pagesdk/b;-><init>(B)V

    sput-object v0, Lcom/umeng/pagesdk/b$a;->a:Lcom/umeng/pagesdk/b;

    return-void
.end method

.method static synthetic a()Lcom/umeng/pagesdk/b;
    .registers 1

    sget-object v0, Lcom/umeng/pagesdk/b$a;->a:Lcom/umeng/pagesdk/b;

    return-object v0
.end method

###### Class com.umeng.pagesdk.b.InterfaceC0033b (com.umeng.pagesdk.b$b)
.class public interface abstract Lcom/umeng/pagesdk/b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/pagesdk/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a(Lcom/umeng/pagesdk/a;)V
.end method
