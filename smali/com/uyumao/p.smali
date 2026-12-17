###### Class com.uyumao.p (com.uyumao.p)
.class public Lcom/uyumao/p;
.super Ljava/lang/Object;
.source "UMAppInfo.java"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:J

.field public final e:J

.field public final f:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    check-cast p1, Landroid/content/pm/PackageManager;

    .line 3
    check-cast p2, Landroid/content/pm/PackageInfo;

    .line 4
    iget-object v0, p2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iput-object v0, p0, Lcom/uyumao/p;->a:Ljava/lang/String;

    .line 5
    iget-object v0, p2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    iput-object v0, p0, Lcom/uyumao/p;->c:Ljava/lang/String;

    .line 6
    iget-wide v0, p2, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    iput-wide v0, p0, Lcom/uyumao/p;->d:J

    .line 7
    iget-wide v0, p2, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iput-wide v0, p0, Lcom/uyumao/p;->e:J

    .line 8
    invoke-virtual {p0, p2}, Lcom/uyumao/p;->a(Landroid/content/pm/PackageInfo;)I

    move-result v0

    iput v0, p0, Lcom/uyumao/p;->f:I

    .line 11
    :try_start_1d
    iget-object p2, p2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_27
    .catchall {:try_start_1d .. :try_end_27} :catchall_28

    goto :goto_2a

    :catchall_28
    const-string p1, ""

    .line 15
    :goto_2a
    iput-object p1, p0, Lcom/uyumao/p;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/pm/PackageInfo;)I
    .registers 4

    .line 1
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-nez p1, :cond_6

    const/4 p1, -0x1

    return p1

    .line 4
    :cond_6
    iget p1, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v0, p1, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    return v1

    :cond_e
    and-int/lit16 p1, p1, 0x80

    if-eqz p1, :cond_13

    return v1

    :cond_13
    const/4 p1, 0x1

    return p1
.end method
