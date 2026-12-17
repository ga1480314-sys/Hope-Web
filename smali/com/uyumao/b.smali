###### Class com.uyumao.b (com.uyumao.b)
.class public final Lcom/uyumao/b;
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
    iput-object p1, p0, Lcom/uyumao/b;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 1
    :try_start_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/uyumao/b;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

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

    invoke-static {v0}, Lcom/uyumao/e;->b(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 3
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_4e

    const-string v1, "\n"

    .line 4
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 5
    array-length v1, v0

    if-lez v1, :cond_4e

    .line 6
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 7
    array-length v3, v0

    move v4, v2

    :goto_3f
    if-ge v4, v3, :cond_4f

    aget-object v5, v0, v4

    .line 8
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 9
    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v4, v4, 0x1

    goto :goto_3f

    :cond_4e
    const/4 v1, 0x0

    .line 13
    :cond_4f
    iget-object v0, p0, Lcom/uyumao/b;->a:Landroid/content/Context;

    .line 14
    sget-object v3, Lcom/uyumao/j;->a:Landroid/content/Context;

    if-nez v3, :cond_5d

    if-eqz v0, :cond_5d

    .line 16
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/uyumao/j;->a:Landroid/content/Context;

    .line 19
    :cond_5d
    sget-object v0, Lcom/uyumao/j$a;->a:Lcom/uyumao/j;

    .line 20
    invoke-virtual {v0}, Lcom/uyumao/j;->a()Lcom/uyumao/i;

    move-result-object v0

    .line 21
    iget-object v3, p0, Lcom/uyumao/b;->a:Landroid/content/Context;

    invoke-static {v3, v0, v1}, Lcom/uyumao/c;->a(Landroid/content/Context;Lcom/uyumao/i;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    move-result-object v0

    .line 22
    iget-object v3, p0, Lcom/uyumao/b;->a:Landroid/content/Context;

    if-eqz v1, :cond_6e

    const/4 v2, 0x1

    :cond_6e
    invoke-static {v3, v0, v2}, Lcom/uyumao/c;->a(Landroid/content/Context;Lorg/json/JSONObject;Z)V
    :try_end_71
    .catchall {:try_start_0 .. :try_end_71} :catchall_72

    goto :goto_76

    :catchall_72
    move-exception v0

    .line 24
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_76
    return-void
.end method
