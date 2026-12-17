###### Class com.umeng.analytics.pro.ab (com.umeng.analytics.pro.ab)
.class public Lcom/umeng/analytics/pro/ab;
.super Lcom/umeng/analytics/pro/z;
.source "AplAction.java"


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lcom/umeng/analytics/pro/aa;",
            ">;)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/umeng/analytics/pro/z;-><init>(Ljava/lang/String;Ljava/util/ArrayList;)V

    const-string p1, ""

    .line 10
    iput-object p1, p0, Lcom/umeng/analytics/pro/ab;->a:Ljava/lang/String;

    .line 11
    iput-object p1, p0, Lcom/umeng/analytics/pro/ab;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 4

    .line 35
    invoke-super {p0, p1, p2}, Lcom/umeng/analytics/pro/z;->a(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_14

    :try_start_6
    const-string p2, "batch"

    .line 38
    iget-object v0, p0, Lcom/umeng/analytics/pro/ab;->a:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "action"

    .line 39
    iget-object v0, p0, Lcom/umeng/analytics/pro/ab;->b:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_14
    .catchall {:try_start_6 .. :try_end_14} :catchall_14

    :catchall_14
    :cond_14
    return-object p1
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    .line 22
    iput-object p1, p0, Lcom/umeng/analytics/pro/ab;->a:Ljava/lang/String;

    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 2

    .line 14
    iget-object v0, p0, Lcom/umeng/analytics/pro/ab;->a:Ljava/lang/String;

    return-object v0
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    .line 26
    iput-object p1, p0, Lcom/umeng/analytics/pro/ab;->b:Ljava/lang/String;

    return-void
.end method

.method public e()Ljava/lang/String;
    .registers 2

    .line 18
    iget-object v0, p0, Lcom/umeng/analytics/pro/ab;->b:Ljava/lang/String;

    return-object v0
.end method
