###### Class com.uyumao.m (com.uyumao.m)
.class public Lcom/uyumao/m;
.super Ljava/lang/Object;
.source "DataStore.java"


# static fields
.field public static volatile a:Lcom/uyumao/m;


# instance fields
.field public final b:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    invoke-static {}, Lcom/uyumao/e;->a()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "um_social_azx"

    const/4 v2, 0x0

    .line 3
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/uyumao/m;->b:Landroid/content/SharedPreferences;

    return-void
.end method

.method public static a()Lcom/uyumao/m;
    .registers 2

    .line 1
    sget-object v0, Lcom/uyumao/m;->a:Lcom/uyumao/m;

    if-nez v0, :cond_17

    .line 2
    const-class v0, Lcom/uyumao/m;

    monitor-enter v0

    .line 3
    :try_start_7
    sget-object v1, Lcom/uyumao/m;->a:Lcom/uyumao/m;

    if-nez v1, :cond_12

    .line 4
    new-instance v1, Lcom/uyumao/m;

    invoke-direct {v1}, Lcom/uyumao/m;-><init>()V

    sput-object v1, Lcom/uyumao/m;->a:Lcom/uyumao/m;

    .line 6
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 8
    :cond_17
    :goto_17
    sget-object v0, Lcom/uyumao/m;->a:Lcom/uyumao/m;

    return-object v0
.end method
