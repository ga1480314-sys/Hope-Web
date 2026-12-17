###### Class com.efs.sdk.pa.a.b (com.efs.sdk.pa.a.b)
.class final Lcom/efs/sdk/pa/a/b;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/efs/sdk/pa/a/b$a;
    }
.end annotation


# instance fields
.field a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/efs/sdk/pa/a/b$a;",
            ">;"
        }
    .end annotation
.end field

.field b:Z


# direct methods
.method constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/efs/sdk/pa/a/b;->a:Ljava/util/HashMap;

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lcom/efs/sdk/pa/a/b;->b:Z

    return-void
.end method

###### Class com.efs.sdk.pa.a.b.a (com.efs.sdk.pa.a.b$a)
.class final Lcom/efs/sdk/pa/a/b$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/pa/a/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field a:J

.field b:J

.field c:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field d:Landroid/view/View;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(B)V
    .registers 2

    .line 59
    invoke-direct {p0}, Lcom/efs/sdk/pa/a/b$a;-><init>()V

    return-void
.end method

###### Class com.efs.sdk.pa.a.b.a.AnonymousClass1 (com.efs.sdk.pa.a.b$a$1)
.class final Lcom/efs/sdk/pa/a/b$a$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/pa/a/b$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/efs/sdk/pa/a/b$a;


# direct methods
.method constructor <init>(Lcom/efs/sdk/pa/a/b$a;)V
    .registers 2

    .line 75
    iput-object p1, p0, Lcom/efs/sdk/pa/a/b$a$1;->a:Lcom/efs/sdk/pa/a/b$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onPreDraw()Z
    .registers 6

    .line 78
    iget-object v0, p0, Lcom/efs/sdk/pa/a/b$a$1;->a:Lcom/efs/sdk/pa/a/b$a;

    .line 1059
    iget-wide v1, v0, Lcom/efs/sdk/pa/a/b$a;->b:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/efs/sdk/pa/a/b$a;->b:J

    const/4 v0, 0x1

    return v0
.end method
