###### Class com.efs.sdk.net.a.a.c (com.efs.sdk.net.a.a.c)
.class public final Lcom/efs/sdk/net/a/a/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final a:Lcom/efs/sdk/net/a/a/f;

.field private final b:Ljava/lang/String;

.field private c:I

.field private d:I


# direct methods
.method public constructor <init>(Lcom/efs/sdk/net/a/a/f;Ljava/lang/String;)V
    .registers 4

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lcom/efs/sdk/net/a/a/c;->c:I

    const/4 v0, -0x1

    .line 22
    iput v0, p0, Lcom/efs/sdk/net/a/a/c;->d:I

    .line 25
    iput-object p1, p0, Lcom/efs/sdk/net/a/a/c;->a:Lcom/efs/sdk/net/a/a/f;

    .line 26
    iput-object p2, p0, Lcom/efs/sdk/net/a/a/c;->b:Ljava/lang/String;

    return-void
.end method
