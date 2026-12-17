###### Class com.uyumao.o (com.uyumao.o)
.class public Lcom/uyumao/o;
.super Ljava/lang/Object;
.source "SharedPrefs.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/uyumao/o$a;
    }
.end annotation


# static fields
.field public static volatile a:Lcom/uyumao/o;


# instance fields
.field public final b:Landroid/content/Context;

.field public final c:Lcom/uyumao/o$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Lcom/uyumao/o$a;

    const-string v1, "AZX"

    invoke-direct {v0, p0, v1}, Lcom/uyumao/o$a;-><init>(Lcom/uyumao/o;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/uyumao/o;->c:Lcom/uyumao/o$a;

    .line 5
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/uyumao/o;->b:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a()J
    .registers 5

    .line 7
    iget-object v0, p0, Lcom/uyumao/o;->c:Lcom/uyumao/o$a;

    const-string/jumbo v1, "smart_lc"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/uyumao/o$a;->a(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public a(J)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/uyumao/o;->c:Lcom/uyumao/o$a;

    const-string/jumbo v1, "smart_interval"

    invoke-virtual {v0, v1, p1, p2}, Lcom/uyumao/o$a;->b(Ljava/lang/String;J)V

    .line 2
    iget-object p1, p0, Lcom/uyumao/o;->c:Lcom/uyumao/o$a;

    const-string/jumbo p2, "smart_ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, p2, v0, v1}, Lcom/uyumao/o$a;->b(Ljava/lang/String;J)V

    return-void
.end method

.method public final a(Ljava/lang/String;)Z
    .registers 10

    .line 3
    iget-object v0, p0, Lcom/uyumao/o;->c:Lcom/uyumao/o$a;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "interval"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/uyumao/o$a;->a(Ljava/lang/String;J)J

    move-result-wide v0

    cmp-long v4, v0, v2

    const/4 v5, 0x1

    if-lez v4, :cond_4c

    .line 5
    iget-object v4, p0, Lcom/uyumao/o;->c:Lcom/uyumao/o$a;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string/jumbo v6, "ts"

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1, v2, v3}, Lcom/uyumao/o$a;->a(Ljava/lang/String;J)J

    move-result-wide v2

    .line 6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    const-wide/16 v6, 0x3e8

    div-long/2addr v2, v6

    cmp-long p1, v2, v0

    if-ltz p1, :cond_4b

    goto :goto_4c

    :cond_4b
    const/4 v5, 0x0

    :cond_4c
    :goto_4c
    return v5
.end method

###### Class com.uyumao.o.a (com.uyumao.o$a)
.class public Lcom/uyumao/o$a;
.super Ljava/lang/Object;
.source "SharedPrefs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uyumao/o;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/uyumao/o;Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1c

    .line 3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "_"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 5
    :cond_1c
    iput-object p2, p0, Lcom/uyumao/o$a;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;J)J
    .registers 6

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/uyumao/o$a;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 42
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    .line 43
    :try_start_17
    sget-object v1, Lcom/uyumao/e;->a:Landroid/content/Context;

    .line 44
    invoke-static {v1}, Lcom/uyumao/n;->c(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_30

    .line 45
    invoke-static {}, Lcom/uyumao/m;->a()Lcom/uyumao/m;

    move-result-object v1

    .line 46
    iget-object v1, v1, Lcom/uyumao/m;->b:Landroid/content/SharedPreferences;

    invoke-interface {v1, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_29} :catch_2c
    .catchall {:try_start_17 .. :try_end_29} :catchall_2a

    goto :goto_30

    :catchall_2a
    move-exception p1

    .line 49
    throw p1

    :catch_2c
    move-exception p1

    .line 47
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 48
    :cond_30
    :goto_30
    :try_start_30
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p1
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_34} :catch_35

    return-wide p1

    :catch_35
    return-wide p2
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 1
    :try_start_0
    sget-object v0, Lcom/uyumao/e;->a:Landroid/content/Context;

    .line 2
    invoke-static {v0}, Lcom/uyumao/n;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 3
    invoke-static {}, Lcom/uyumao/m;->a()Lcom/uyumao/m;

    move-result-object v0

    .line 4
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 38
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_22

    .line 39
    iget-object v0, v0, Lcom/uyumao/m;->b:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_22} :catch_23

    :cond_22
    return-void

    :catch_23
    move-exception p1

    .line 40
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_27
    return-void
.end method

.method public b(Ljava/lang/String;J)V
    .registers 6

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/uyumao/o$a;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/uyumao/o$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
