###### Class com.umeng.analytics.pro.az (com.umeng.analytics.pro.az)
.class public Lcom/umeng/analytics/pro/az;
.super Ljava/lang/Object;
.source "LenovoDeviceIdSupplier.java"

# interfaces
.implements Lcom/umeng/analytics/pro/au;


# static fields
.field private static final a:I = 0x1


# instance fields
.field private b:Lorg/repackage/com/zui/opendeviceidlibrary/OpenDeviceId;

.field private c:Z

.field private d:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lcom/umeng/analytics/pro/az;->c:Z

    .line 21
    iput-boolean v0, p0, Lcom/umeng/analytics/pro/az;->d:Z

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 28
    :cond_4
    iget-boolean v1, p0, Lcom/umeng/analytics/pro/az;->c:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_1e

    .line 29
    new-instance v1, Lorg/repackage/com/zui/opendeviceidlibrary/OpenDeviceId;

    invoke-direct {v1}, Lorg/repackage/com/zui/opendeviceidlibrary/OpenDeviceId;-><init>()V

    iput-object v1, p0, Lcom/umeng/analytics/pro/az;->b:Lorg/repackage/com/zui/opendeviceidlibrary/OpenDeviceId;

    .line 30
    invoke-virtual {v1, p1, v0}, Lorg/repackage/com/zui/opendeviceidlibrary/OpenDeviceId;->a(Landroid/content/Context;Lorg/repackage/com/zui/opendeviceidlibrary/OpenDeviceId$CallBack;)I

    move-result p1

    if-ne p1, v3, :cond_19

    move p1, v3

    goto :goto_1a

    :cond_19
    move p1, v2

    .line 31
    :goto_1a
    iput-boolean p1, p0, Lcom/umeng/analytics/pro/az;->d:Z

    .line 32
    iput-boolean v3, p0, Lcom/umeng/analytics/pro/az;->c:Z

    :cond_1e
    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const-string v1, "isSupported"

    aput-object v1, p1, v2

    .line 35
    iget-boolean v1, p0, Lcom/umeng/analytics/pro/az;->d:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    aput-object v1, p1, v3

    const-string v1, "getOAID"

    invoke-static {v1, p1}, Lcom/umeng/analytics/pro/bg;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 36
    iget-boolean p1, p0, Lcom/umeng/analytics/pro/az;->d:Z

    if-eqz p1, :cond_45

    iget-object p1, p0, Lcom/umeng/analytics/pro/az;->b:Lorg/repackage/com/zui/opendeviceidlibrary/OpenDeviceId;

    invoke-virtual {p1}, Lorg/repackage/com/zui/opendeviceidlibrary/OpenDeviceId;->c()Z

    move-result p1

    if-eqz p1, :cond_45

    .line 37
    iget-object p1, p0, Lcom/umeng/analytics/pro/az;->b:Lorg/repackage/com/zui/opendeviceidlibrary/OpenDeviceId;

    invoke-virtual {p1}, Lorg/repackage/com/zui/opendeviceidlibrary/OpenDeviceId;->a()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_45
    return-object v0
.end method
