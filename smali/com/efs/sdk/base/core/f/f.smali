###### Class com.efs.sdk.base.core.f.f (com.efs.sdk.base.core.f.f)
.class public final Lcom/efs/sdk/base/core/f/f;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/efs/sdk/base/core/f/f$a;
    }
.end annotation


# instance fields
.field public a:Lcom/efs/sdk/base/core/f/c;

.field public b:Lcom/efs/sdk/base/core/controller/ControllerCenter;

.field public c:Lcom/efs/sdk/base/core/f/d;

.field public d:Lcom/efs/sdk/base/core/f/g;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Lcom/efs/sdk/base/core/f/c;

    invoke-direct {v0}, Lcom/efs/sdk/base/core/f/c;-><init>()V

    iput-object v0, p0, Lcom/efs/sdk/base/core/f/f;->a:Lcom/efs/sdk/base/core/f/c;

    .line 38
    new-instance v0, Lcom/efs/sdk/base/core/f/d;

    invoke-direct {v0}, Lcom/efs/sdk/base/core/f/d;-><init>()V

    iput-object v0, p0, Lcom/efs/sdk/base/core/f/f;->c:Lcom/efs/sdk/base/core/f/d;

    .line 39
    new-instance v0, Lcom/efs/sdk/base/core/f/g;

    invoke-direct {v0}, Lcom/efs/sdk/base/core/f/g;-><init>()V

    iput-object v0, p0, Lcom/efs/sdk/base/core/f/f;->d:Lcom/efs/sdk/base/core/f/g;

    return-void
.end method

.method synthetic constructor <init>(B)V
    .registers 2

    .line 13
    invoke-direct {p0}, Lcom/efs/sdk/base/core/f/f;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;I)Lcom/efs/sdk/base/core/f/b;
    .registers 6

    .line 205
    new-instance v0, Lcom/efs/sdk/base/core/f/b;

    iget-object v1, p0, Lcom/efs/sdk/base/core/f/f;->a:Lcom/efs/sdk/base/core/f/c;

    iget-object v1, v1, Lcom/efs/sdk/base/core/f/c;->c:Ljava/lang/String;

    const-string v2, "efs_core"

    invoke-direct {v0, v2, p1, v1}, Lcom/efs/sdk/base/core/f/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "cver"

    .line 206
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/efs/sdk/base/core/f/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public final a(I)V
    .registers 4

    .line 177
    iget-object v0, p0, Lcom/efs/sdk/base/core/f/f;->b:Lcom/efs/sdk/base/core/controller/ControllerCenter;

    if-eqz v0, :cond_d

    const-string v1, "flow_limit"

    .line 178
    invoke-virtual {p0, v1, p1}, Lcom/efs/sdk/base/core/f/f;->a(Ljava/lang/String;I)Lcom/efs/sdk/base/core/f/b;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->send(Lcom/efs/sdk/base/protocol/ILogProtocol;)V

    :cond_d
    return-void
.end method

.method public final a(ILjava/lang/String;)V
    .registers 4

    .line 183
    iget-object v0, p0, Lcom/efs/sdk/base/core/f/f;->b:Lcom/efs/sdk/base/core/controller/ControllerCenter;

    if-nez v0, :cond_e

    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object v0

    invoke-virtual {v0}, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->isEnableWaStat()Z

    move-result v0

    if-eqz v0, :cond_1e

    :cond_e
    const-string v0, "flow_limit_type"

    .line 184
    invoke-virtual {p0, v0, p1}, Lcom/efs/sdk/base/core/f/f;->a(Ljava/lang/String;I)Lcom/efs/sdk/base/core/f/b;

    move-result-object p1

    const-string v0, "code"

    .line 185
    invoke-virtual {p1, v0, p2}, Lcom/efs/sdk/base/core/f/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 186
    iget-object p2, p0, Lcom/efs/sdk/base/core/f/f;->b:Lcom/efs/sdk/base/core/controller/ControllerCenter;

    invoke-virtual {p2, p1}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->send(Lcom/efs/sdk/base/protocol/ILogProtocol;)V

    :cond_1e
    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 169
    iget-object v0, p0, Lcom/efs/sdk/base/core/f/f;->d:Lcom/efs/sdk/base/core/f/g;

    invoke-virtual {v0, p1, p2, p3}, Lcom/efs/sdk/base/core/f/g;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.efs.sdk.base.core.f.f.a (com.efs.sdk.base.core.f.f$a)
.class public final Lcom/efs/sdk/base/core/f/f$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/base/core/f/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/efs/sdk/base/core/f/f;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 46
    new-instance v0, Lcom/efs/sdk/base/core/f/f;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/efs/sdk/base/core/f/f;-><init>(B)V

    sput-object v0, Lcom/efs/sdk/base/core/f/f$a;->a:Lcom/efs/sdk/base/core/f/f;

    return-void
.end method

.method public static synthetic a()Lcom/efs/sdk/base/core/f/f;
    .registers 1

    .line 45
    sget-object v0, Lcom/efs/sdk/base/core/f/f$a;->a:Lcom/efs/sdk/base/core/f/f;

    return-object v0
.end method
