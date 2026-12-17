###### Class com.umeng.ccg.b (com.umeng.ccg.b)
.class public Lcom/umeng/ccg/b;
.super Ljava/lang/Object;
.source "CcgSwitch.java"


# static fields
.field private static volatile a:Z = true

.field private static volatile b:Z = true

.field private static volatile c:Z = true

.field private static volatile d:Z = true

.field private static e:Ljava/lang/Object;

.field private static f:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 18
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/umeng/ccg/b;->f:Ljava/util/Map;

    .line 19
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/umeng/ccg/b;->e:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Z)V
    .registers 4

    .line 68
    sget-object v0, Lcom/umeng/ccg/b;->e:Ljava/lang/Object;

    monitor-enter v0

    .line 69
    :try_start_3
    sput-boolean p0, Lcom/umeng/ccg/b;->d:Z

    .line 70
    sget-object v1, Lcom/umeng/ccg/b;->f:Ljava/util/Map;

    const-string v2, "col_apl"

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {v1, v2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    monitor-exit v0

    return-void

    :catchall_12
    move-exception p0

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw p0
.end method

.method public static a()Z
    .registers 2

    .line 23
    sget-object v0, Lcom/umeng/ccg/b;->e:Ljava/lang/Object;

    monitor-enter v0

    .line 24
    :try_start_3
    sget-boolean v1, Lcom/umeng/ccg/b;->a:Z

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    .line 25
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public static a(Ljava/lang/String;)Z
    .registers 3

    .line 76
    sget-object v0, Lcom/umeng/ccg/b;->e:Ljava/lang/Object;

    monitor-enter v0

    .line 77
    :try_start_3
    sget-object v1, Lcom/umeng/ccg/b;->f:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 78
    sget-object v1, Lcom/umeng/ccg/b;->f:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_19

    :cond_18
    const/4 p0, 0x1

    .line 80
    :goto_19
    monitor-exit v0

    return p0

    :catchall_1b
    move-exception p0

    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_1b

    throw p0
.end method

.method public static b()Z
    .registers 2

    .line 36
    sget-object v0, Lcom/umeng/ccg/b;->e:Ljava/lang/Object;

    monitor-enter v0

    .line 37
    :try_start_3
    sget-boolean v1, Lcom/umeng/ccg/b;->b:Z

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    .line 38
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public static c()Z
    .registers 2

    .line 49
    sget-object v0, Lcom/umeng/ccg/b;->e:Ljava/lang/Object;

    monitor-enter v0

    .line 50
    :try_start_3
    sget-boolean v1, Lcom/umeng/ccg/b;->c:Z

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    .line 51
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public static d()Z
    .registers 2

    .line 62
    sget-object v0, Lcom/umeng/ccg/b;->e:Ljava/lang/Object;

    monitor-enter v0

    .line 63
    :try_start_3
    sget-boolean v1, Lcom/umeng/ccg/b;->d:Z

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    .line 64
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method
