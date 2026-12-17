###### Class com.efs.sdk.net.a.a.h (com.efs.sdk.net.a.a.h)
.class public final Lcom/efs/sdk/net/a/a/h;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/efs/sdk/net/a/a/f;

.field public b:Ljava/io/ByteArrayOutputStream;

.field public c:Lcom/efs/sdk/net/a/a/a;

.field private final d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/efs/sdk/net/a/a/f;Ljava/lang/String;)V
    .registers 3

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/efs/sdk/net/a/a/h;->a:Lcom/efs/sdk/net/a/a/f;

    .line 43
    iput-object p2, p0, Lcom/efs/sdk/net/a/a/h;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 2

    .line 69
    iget-object v0, p0, Lcom/efs/sdk/net/a/a/h;->b:Ljava/io/ByteArrayOutputStream;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final b()V
    .registers 3

    .line 81
    invoke-virtual {p0}, Lcom/efs/sdk/net/a/a/h;->a()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 82
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No body found; has createBodySink been called?"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
