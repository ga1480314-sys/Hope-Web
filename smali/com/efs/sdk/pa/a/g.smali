###### Class com.efs.sdk.pa.a.g (com.efs.sdk.pa.a.g)
.class final Lcom/efs/sdk/pa/a/g;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/efs/sdk/pa/a/g$a;
    }
.end annotation


# instance fields
.field a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/efs/sdk/pa/a/g$a;",
            ">;"
        }
    .end annotation
.end field

.field b:Z


# direct methods
.method constructor <init>()V
    .registers 2

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/efs/sdk/pa/a/g;->a:Ljava/util/HashMap;

    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lcom/efs/sdk/pa/a/g;->b:Z

    return-void
.end method

###### Class com.efs.sdk.pa.a.g.a (com.efs.sdk.pa.a.g$a)
.class final Lcom/efs/sdk/pa/a/g$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/pa/a/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field a:J


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(B)V
    .registers 2

    .line 52
    invoke-direct {p0}, Lcom/efs/sdk/pa/a/g$a;-><init>()V

    return-void
.end method
