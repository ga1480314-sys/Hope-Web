###### Class com.umeng.ccg.c (com.umeng.ccg.c)
.class public Lcom/umeng/ccg/c;
.super Ljava/lang/Object;
.source "Dispatch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/ccg/c$a;
    }
.end annotation


# static fields
.field public static final a:I = 0x65

.field public static final b:I = 0x66

.field public static final c:I = 0x67

.field public static final d:I = 0x68

.field public static final e:I = 0x69

.field public static final f:I = 0x6a

.field public static final g:I = 0x6b

.field public static final h:I = 0x0

.field public static final i:I = 0x1

.field public static final j:I = 0x2

.field public static final k:I = 0xc9

.field public static final l:I = 0xca

.field public static final m:I = 0xcb

.field public static final n:I = 0x12d

.field public static final o:I = 0x12e

.field public static final p:I = 0x12f

.field private static q:Landroid/os/HandlerThread; = null

.field private static r:Landroid/os/Handler; = null

.field private static s:Ljava/util/HashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/umeng/ccg/c$a;",
            ">;"
        }
    .end annotation
.end field

.field private static final t:I = 0x100


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static declared-synchronized a()V
    .registers 3

    const-class v0, Lcom/umeng/ccg/c;

    monitor-enter v0

    .line 107
    :try_start_3
    sget-object v1, Lcom/umeng/ccg/c;->q:Landroid/os/HandlerThread;

    if-nez v1, :cond_24

    .line 108
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "ccg_dispatch"

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v1, Lcom/umeng/ccg/c;->q:Landroid/os/HandlerThread;

    .line 109
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 110
    sget-object v1, Lcom/umeng/ccg/c;->r:Landroid/os/Handler;

    if-nez v1, :cond_24

    .line 111
    new-instance v1, Lcom/umeng/ccg/c$1;

    sget-object v2, Lcom/umeng/ccg/c;->q:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/umeng/ccg/c$1;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/umeng/ccg/c;->r:Landroid/os/Handler;
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_24

    .line 128
    :catchall_24
    :cond_24
    monitor-exit v0

    return-void
.end method

.method public static a(Landroid/content/Context;IILcom/umeng/ccg/c$a;Ljava/lang/Object;J)V
    .registers 8

    if-eqz p0, :cond_41

    if-nez p3, :cond_5

    goto :goto_41

    .line 63
    :cond_5
    sget-object p0, Lcom/umeng/ccg/c;->s:Ljava/util/HashMap;

    if-nez p0, :cond_10

    .line 64
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    sput-object p0, Lcom/umeng/ccg/c;->s:Ljava/util/HashMap;

    .line 66
    :cond_10
    div-int/lit8 p0, p2, 0x64

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 67
    sget-object v0, Lcom/umeng/ccg/c;->s:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 68
    sget-object v0, Lcom/umeng/ccg/c;->s:Ljava/util/HashMap;

    invoke-virtual {v0, p0, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    :cond_23
    sget-object p0, Lcom/umeng/ccg/c;->q:Landroid/os/HandlerThread;

    if-eqz p0, :cond_2b

    sget-object p0, Lcom/umeng/ccg/c;->r:Landroid/os/Handler;

    if-nez p0, :cond_2e

    .line 71
    :cond_2b
    invoke-static {}, Lcom/umeng/ccg/c;->a()V

    .line 75
    :cond_2e
    :try_start_2e
    sget-object p0, Lcom/umeng/ccg/c;->r:Landroid/os/Handler;

    if-eqz p0, :cond_41

    .line 77
    invoke-virtual {p0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object p0

    .line 78
    iput p1, p0, Landroid/os/Message;->what:I

    .line 79
    iput p2, p0, Landroid/os/Message;->arg1:I

    .line 81
    iput-object p4, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 82
    sget-object p1, Lcom/umeng/ccg/c;->r:Landroid/os/Handler;

    invoke-virtual {p1, p0, p5, p6}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
    :try_end_41
    .catchall {:try_start_2e .. :try_end_41} :catchall_41

    :catchall_41
    :cond_41
    :goto_41
    return-void
.end method

.method public static a(Landroid/content/Context;ILcom/umeng/ccg/c$a;Ljava/lang/Object;)V
    .registers 11

    const/16 v1, 0x100

    const-wide/16 v5, 0x0

    move-object v0, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    .line 90
    invoke-static/range {v0 .. v6}, Lcom/umeng/ccg/c;->a(Landroid/content/Context;IILcom/umeng/ccg/c$a;Ljava/lang/Object;J)V

    return-void
.end method

.method public static a(Landroid/content/Context;ILcom/umeng/ccg/c$a;Ljava/lang/Object;J)V
    .registers 13

    const/16 v1, 0x100

    move-object v0, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-wide v5, p4

    .line 94
    invoke-static/range {v0 .. v6}, Lcom/umeng/ccg/c;->a(Landroid/content/Context;IILcom/umeng/ccg/c$a;Ljava/lang/Object;J)V

    return-void
.end method

.method static synthetic a(Landroid/os/Message;)V
    .registers 1

    .line 9
    invoke-static {p0}, Lcom/umeng/ccg/c;->b(Landroid/os/Message;)V

    return-void
.end method

.method private static b(Landroid/os/Message;)V
    .registers 4

    .line 153
    iget v0, p0, Landroid/os/Message;->arg1:I

    .line 154
    iget-object p0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 156
    div-int/lit8 v1, v0, 0x64

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 157
    sget-object v2, Lcom/umeng/ccg/c;->s:Ljava/util/HashMap;

    if-nez v2, :cond_f

    return-void

    .line 161
    :cond_f
    invoke-virtual {v2, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 162
    sget-object v2, Lcom/umeng/ccg/c;->s:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/umeng/ccg/c$a;

    goto :goto_1f

    :cond_1e
    const/4 v1, 0x0

    :goto_1f
    if-eqz v1, :cond_24

    .line 166
    invoke-interface {v1, p0, v0}, Lcom/umeng/ccg/c$a;->a(Ljava/lang/Object;I)V

    :cond_24
    return-void
.end method

###### Class com.umeng.ccg.c.AnonymousClass1 (com.umeng.ccg.c$1)
.class final Lcom/umeng/ccg/c$1;
.super Landroid/os/Handler;
.source "Dispatch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/ccg/c;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/os/Looper;)V
    .registers 2

    .line 111
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4

    .line 114
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x100

    if-eq v0, v1, :cond_7

    goto :goto_a

    .line 116
    :cond_7
    invoke-static {p1}, Lcom/umeng/ccg/c;->a(Landroid/os/Message;)V

    :goto_a
    return-void
.end method

###### Class com.umeng.ccg.c.a (com.umeng.ccg.c$a)
.class public interface abstract Lcom/umeng/ccg/c$a;
.super Ljava/lang/Object;
.source "Dispatch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/ccg/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Ljava/lang/Object;I)V
.end method
