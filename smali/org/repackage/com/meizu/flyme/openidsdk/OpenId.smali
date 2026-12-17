###### Class org.repackage.com.meizu.flyme.openidsdk.OpenId (org.repackage.com.meizu.flyme.openidsdk.OpenId)
.class Lorg/repackage/com/meizu/flyme/openidsdk/OpenId;
.super Ljava/lang/Object;


# instance fields
.field a:J

.field b:Ljava/lang/String;

.field c:Ljava/lang/String;

.field d:I


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/repackage/com/meizu/flyme/openidsdk/OpenId;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method a(I)V
    .registers 2

    iput p1, p0, Lorg/repackage/com/meizu/flyme/openidsdk/OpenId;->d:I

    return-void
.end method

.method a(J)V
    .registers 3

    iput-wide p1, p0, Lorg/repackage/com/meizu/flyme/openidsdk/OpenId;->a:J

    return-void
.end method

.method a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lorg/repackage/com/meizu/flyme/openidsdk/OpenId;->b:Ljava/lang/String;

    return-void
.end method

.method a()Z
    .registers 5

    iget-wide v0, p0, Lorg/repackage/com/meizu/flyme/openidsdk/OpenId;->a:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method b()V
    .registers 3

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/repackage/com/meizu/flyme/openidsdk/OpenId;->a:J

    return-void
.end method
