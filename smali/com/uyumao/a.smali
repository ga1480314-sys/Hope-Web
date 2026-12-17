###### Class com.uyumao.a (com.uyumao.a)
.class public final Lcom/uyumao/a;
.super Ljava/lang/Object;
.source "UYMInnerManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/uyumao/a;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/uyumao/a;->a:Landroid/content/Context;

    .line 2
    sget-object v1, Lcom/uyumao/j;->a:Landroid/content/Context;

    if-nez v1, :cond_e

    if-eqz v0, :cond_e

    .line 4
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/uyumao/j;->a:Landroid/content/Context;

    .line 7
    :cond_e
    sget-object v0, Lcom/uyumao/j$a;->a:Lcom/uyumao/j;

    .line 8
    invoke-virtual {v0}, Lcom/uyumao/j;->a()Lcom/uyumao/i;

    move-result-object v0

    .line 9
    iget-object v1, p0, Lcom/uyumao/a;->a:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lcom/uyumao/c;->a(Landroid/content/Context;Lcom/uyumao/i;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    move-result-object v0

    .line 10
    iget-object v1, p0, Lcom/uyumao/a;->a:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lcom/uyumao/c;->a(Landroid/content/Context;Lorg/json/JSONObject;Z)V
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_21

    :catchall_21
    return-void
.end method
