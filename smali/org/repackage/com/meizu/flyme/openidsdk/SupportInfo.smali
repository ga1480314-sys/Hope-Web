###### Class org.repackage.com.meizu.flyme.openidsdk.SupportInfo (org.repackage.com.meizu.flyme.openidsdk.SupportInfo)
.class Lorg/repackage/com/meizu/flyme/openidsdk/SupportInfo;
.super Ljava/lang/Object;


# instance fields
.field a:Ljava/lang/String;

.field b:Ljava/lang/Boolean;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method a(Z)V
    .registers 2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/repackage/com/meizu/flyme/openidsdk/SupportInfo;->b:Ljava/lang/Boolean;

    return-void
.end method

.method a()Z
    .registers 2

    iget-object v0, p0, Lorg/repackage/com/meizu/flyme/openidsdk/SupportInfo;->b:Ljava/lang/Boolean;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method a(Ljava/lang/String;)Z
    .registers 3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    iget-object v0, p0, Lorg/repackage/com/meizu/flyme/openidsdk/SupportInfo;->a:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    return p1
.end method

.method b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lorg/repackage/com/meizu/flyme/openidsdk/SupportInfo;->a:Ljava/lang/String;

    return-void
.end method

.method b()Z
    .registers 2

    iget-object v0, p0, Lorg/repackage/com/meizu/flyme/openidsdk/SupportInfo;->b:Ljava/lang/Boolean;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method
