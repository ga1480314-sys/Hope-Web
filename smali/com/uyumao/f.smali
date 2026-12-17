###### Class com.uyumao.f (com.uyumao.f)
.class public final Lcom/uyumao/f;
.super Landroid/os/Handler;
.source "Dispatch.java"


# direct methods
.method public constructor <init>(Landroid/os/Looper;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 5

    .line 1
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x100

    if-eq v0, v1, :cond_7

    goto :goto_2b

    .line 2
    :cond_7
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 3
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 5
    div-int/lit8 v1, v0, 0x64

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 6
    sget-object v2, Lcom/uyumao/g;->c:Ljava/util/HashMap;

    if-nez v2, :cond_16

    goto :goto_2b

    .line 10
    :cond_16
    invoke-virtual {v2, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 11
    sget-object v2, Lcom/uyumao/g;->c:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/uyumao/g$a;

    goto :goto_26

    :cond_25
    const/4 v1, 0x0

    :goto_26
    if-eqz v1, :cond_2b

    .line 15
    invoke-interface {v1, p1, v0}, Lcom/uyumao/g$a;->a(Ljava/lang/Object;I)V

    :cond_2b
    :goto_2b
    return-void
.end method
