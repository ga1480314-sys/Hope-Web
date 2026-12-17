###### Class com.umeng.analytics.pro.an (com.umeng.analytics.pro.an)
.class public Lcom/umeng/analytics/pro/an;
.super Ljava/lang/Object;
.source "HttpPostDataThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final a:Ljava/lang/String; = "https://aspect-upush.umeng.com/occa/v1/event/report"


# instance fields
.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/json/JSONObject;)V
    .registers 3

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/umeng/analytics/pro/an;->b:Ljava/lang/String;

    .line 19
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/umeng/analytics/pro/an;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 26
    :try_start_0
    iget-object v0, p0, Lcom/umeng/analytics/pro/an;->c:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    .line 27
    iget-object v0, p0, Lcom/umeng/analytics/pro/an;->c:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 28
    iget-object v1, p0, Lcom/umeng/analytics/pro/an;->b:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/umeng/analytics/pro/am;->b(Ljava/lang/String;[B)V
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_13

    :catchall_13
    :cond_13
    return-void
.end method
