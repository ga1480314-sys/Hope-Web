###### Class com.uyumao.g (com.uyumao.g)
.class public Lcom/uyumao/g;
.super Ljava/lang/Object;
.source "Dispatch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/uyumao/g$a;
    }
.end annotation


# static fields
.field public static a:Landroid/os/HandlerThread;

.field public static b:Landroid/os/Handler;

.field public static c:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/uyumao/g$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static a(Landroid/content/Context;IILcom/uyumao/g$a;Ljava/lang/Object;J)V
    .registers 8

    if-eqz p0, :cond_64

    if-nez p3, :cond_5

    goto :goto_64

    .line 1
    :cond_5
    sget-object p0, Lcom/uyumao/g;->c:Ljava/util/HashMap;

    if-nez p0, :cond_10

    .line 2
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    sput-object p0, Lcom/uyumao/g;->c:Ljava/util/HashMap;

    .line 4
    :cond_10
    div-int/lit8 p0, p2, 0x64

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 5
    sget-object v0, Lcom/uyumao/g;->c:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 6
    sget-object v0, Lcom/uyumao/g;->c:Ljava/util/HashMap;

    invoke-virtual {v0, p0, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    :cond_23
    sget-object p0, Lcom/uyumao/g;->a:Landroid/os/HandlerThread;

    if-eqz p0, :cond_2b

    sget-object p0, Lcom/uyumao/g;->b:Landroid/os/Handler;

    if-nez p0, :cond_51

    :cond_2b
    const-class p0, Lcom/uyumao/g;

    monitor-enter p0

    .line 9
    :try_start_2e
    sget-object p3, Lcom/uyumao/g;->a:Landroid/os/HandlerThread;

    if-nez p3, :cond_50

    .line 10
    new-instance p3, Landroid/os/HandlerThread;

    const-string/jumbo v0, "yumao_ccg"

    invoke-direct {p3, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object p3, Lcom/uyumao/g;->a:Landroid/os/HandlerThread;

    .line 11
    invoke-virtual {p3}, Landroid/os/HandlerThread;->start()V

    .line 12
    sget-object p3, Lcom/uyumao/g;->b:Landroid/os/Handler;

    if-nez p3, :cond_50

    .line 13
    new-instance p3, Lcom/uyumao/f;

    sget-object v0, Lcom/uyumao/g;->a:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p3, v0}, Lcom/uyumao/f;-><init>(Landroid/os/Looper;)V

    sput-object p3, Lcom/uyumao/g;->b:Landroid/os/Handler;
    :try_end_50
    .catchall {:try_start_2e .. :try_end_50} :catchall_50

    :catchall_50
    :cond_50
    monitor-exit p0

    .line 14
    :cond_51
    :try_start_51
    sget-object p0, Lcom/uyumao/g;->b:Landroid/os/Handler;

    if-eqz p0, :cond_64

    .line 16
    invoke-virtual {p0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object p0

    .line 17
    iput p1, p0, Landroid/os/Message;->what:I

    .line 18
    iput p2, p0, Landroid/os/Message;->arg1:I

    .line 20
    iput-object p4, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 21
    sget-object p1, Lcom/uyumao/g;->b:Landroid/os/Handler;

    invoke-virtual {p1, p0, p5, p6}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
    :try_end_64
    .catchall {:try_start_51 .. :try_end_64} :catchall_64

    :catchall_64
    :cond_64
    :goto_64
    return-void
.end method

.method public static a(Landroid/content/Context;ILcom/uyumao/g$a;Ljava/lang/Object;)V
    .registers 11

    const/16 v1, 0x100

    const-wide/16 v5, 0x0

    move-object v0, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    .line 22
    invoke-static/range {v0 .. v6}, Lcom/uyumao/g;->a(Landroid/content/Context;IILcom/uyumao/g$a;Ljava/lang/Object;J)V

    return-void
.end method

###### Class com.uyumao.g.a (com.uyumao.g$a)
.class public interface abstract Lcom/uyumao/g$a;
.super Ljava/lang/Object;
.source "Dispatch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uyumao/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Ljava/lang/Object;I)V
.end method
