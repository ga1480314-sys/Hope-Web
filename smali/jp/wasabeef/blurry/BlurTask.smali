###### Class jp.wasabeef.blurry.BlurTask (jp.wasabeef.blurry.BlurTask)
.class Ljp/wasabeef/blurry/BlurTask;
.super Ljava/lang/Object;
.source "BlurTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/wasabeef/blurry/BlurTask$Callback;
    }
.end annotation


# static fields
.field private static final THREAD_POOL:Ljava/util/concurrent/ExecutorService;


# instance fields
.field private final bitmap:Landroid/graphics/Bitmap;

.field private final callback:Ljp/wasabeef/blurry/BlurTask$Callback;

.field private final contextWeakRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private final factor:Ljp/wasabeef/blurry/BlurFactor;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 39
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Ljp/wasabeef/blurry/BlurTask;->THREAD_POOL:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/graphics/Bitmap;Ljp/wasabeef/blurry/BlurFactor;Ljp/wasabeef/blurry/BlurTask$Callback;)V
    .registers 5

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p3, p0, Ljp/wasabeef/blurry/BlurTask;->factor:Ljp/wasabeef/blurry/BlurFactor;

    .line 54
    iput-object p4, p0, Ljp/wasabeef/blurry/BlurTask;->callback:Ljp/wasabeef/blurry/BlurTask$Callback;

    .line 55
    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p3, p0, Ljp/wasabeef/blurry/BlurTask;->contextWeakRef:Ljava/lang/ref/WeakReference;

    .line 57
    iput-object p2, p0, Ljp/wasabeef/blurry/BlurTask;->bitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;Ljp/wasabeef/blurry/BlurFactor;Ljp/wasabeef/blurry/BlurTask$Callback;)V
    .registers 4

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p2, p0, Ljp/wasabeef/blurry/BlurTask;->factor:Ljp/wasabeef/blurry/BlurFactor;

    .line 43
    iput-object p3, p0, Ljp/wasabeef/blurry/BlurTask;->callback:Ljp/wasabeef/blurry/BlurTask$Callback;

    .line 44
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p2, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Ljp/wasabeef/blurry/BlurTask;->contextWeakRef:Ljava/lang/ref/WeakReference;

    const/4 p2, 0x1

    .line 46
    invoke-virtual {p1, p2}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    .line 47
    invoke-virtual {p1}, Landroid/view/View;->destroyDrawingCache()V

    const/high16 p2, 0x80000

    .line 48
    invoke-virtual {p1, p2}, Landroid/view/View;->setDrawingCacheQuality(I)V

    .line 49
    invoke-virtual {p1}, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Ljp/wasabeef/blurry/BlurTask;->bitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method static synthetic access$000(Ljp/wasabeef/blurry/BlurTask;)Ljava/lang/ref/WeakReference;
    .registers 1

    .line 29
    iget-object p0, p0, Ljp/wasabeef/blurry/BlurTask;->contextWeakRef:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$100(Ljp/wasabeef/blurry/BlurTask;)Ljp/wasabeef/blurry/BlurTask$Callback;
    .registers 1

    .line 29
    iget-object p0, p0, Ljp/wasabeef/blurry/BlurTask;->callback:Ljp/wasabeef/blurry/BlurTask$Callback;

    return-object p0
.end method

.method static synthetic access$200(Ljp/wasabeef/blurry/BlurTask;)Landroid/graphics/Bitmap;
    .registers 1

    .line 29
    iget-object p0, p0, Ljp/wasabeef/blurry/BlurTask;->bitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$300(Ljp/wasabeef/blurry/BlurTask;)Ljp/wasabeef/blurry/BlurFactor;
    .registers 1

    .line 29
    iget-object p0, p0, Ljp/wasabeef/blurry/BlurTask;->factor:Ljp/wasabeef/blurry/BlurFactor;

    return-object p0
.end method


# virtual methods
.method public execute()V
    .registers 3

    .line 61
    sget-object v0, Ljp/wasabeef/blurry/BlurTask;->THREAD_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Ljp/wasabeef/blurry/BlurTask$1;

    invoke-direct {v1, p0}, Ljp/wasabeef/blurry/BlurTask$1;-><init>(Ljp/wasabeef/blurry/BlurTask;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class jp.wasabeef.blurry.BlurTask.AnonymousClass1 (jp.wasabeef.blurry.BlurTask$1)
.class Ljp/wasabeef/blurry/BlurTask$1;
.super Ljava/lang/Object;
.source "BlurTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/wasabeef/blurry/BlurTask;->execute()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ljp/wasabeef/blurry/BlurTask;


# direct methods
.method constructor <init>(Ljp/wasabeef/blurry/BlurTask;)V
    .registers 2

    .line 61
    iput-object p1, p0, Ljp/wasabeef/blurry/BlurTask$1;->this$0:Ljp/wasabeef/blurry/BlurTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 64
    iget-object v0, p0, Ljp/wasabeef/blurry/BlurTask$1;->this$0:Ljp/wasabeef/blurry/BlurTask;

    invoke-static {v0}, Ljp/wasabeef/blurry/BlurTask;->access$000(Ljp/wasabeef/blurry/BlurTask;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    .line 65
    iget-object v1, p0, Ljp/wasabeef/blurry/BlurTask$1;->this$0:Ljp/wasabeef/blurry/BlurTask;

    invoke-static {v1}, Ljp/wasabeef/blurry/BlurTask;->access$100(Ljp/wasabeef/blurry/BlurTask;)Ljp/wasabeef/blurry/BlurTask$Callback;

    move-result-object v1

    if-eqz v1, :cond_25

    .line 66
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Ljp/wasabeef/blurry/BlurTask$1$1;

    invoke-direct {v2, p0, v0}, Ljp/wasabeef/blurry/BlurTask$1$1;-><init>(Ljp/wasabeef/blurry/BlurTask$1;Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_25
    return-void
.end method

###### Class jp.wasabeef.blurry.BlurTask.AnonymousClass1.RunnableC00401 (jp.wasabeef.blurry.BlurTask$1$1)
.class Ljp/wasabeef/blurry/BlurTask$1$1;
.super Ljava/lang/Object;
.source "BlurTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/wasabeef/blurry/BlurTask$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ljp/wasabeef/blurry/BlurTask$1;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Ljp/wasabeef/blurry/BlurTask$1;Landroid/content/Context;)V
    .registers 3

    .line 66
    iput-object p1, p0, Ljp/wasabeef/blurry/BlurTask$1$1;->this$1:Ljp/wasabeef/blurry/BlurTask$1;

    iput-object p2, p0, Ljp/wasabeef/blurry/BlurTask$1$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 69
    iget-object v0, p0, Ljp/wasabeef/blurry/BlurTask$1$1;->this$1:Ljp/wasabeef/blurry/BlurTask$1;

    iget-object v0, v0, Ljp/wasabeef/blurry/BlurTask$1;->this$0:Ljp/wasabeef/blurry/BlurTask;

    invoke-static {v0}, Ljp/wasabeef/blurry/BlurTask;->access$100(Ljp/wasabeef/blurry/BlurTask;)Ljp/wasabeef/blurry/BlurTask$Callback;

    move-result-object v0

    iget-object v1, p0, Ljp/wasabeef/blurry/BlurTask$1$1;->val$context:Landroid/content/Context;

    iget-object v2, p0, Ljp/wasabeef/blurry/BlurTask$1$1;->this$1:Ljp/wasabeef/blurry/BlurTask$1;

    iget-object v2, v2, Ljp/wasabeef/blurry/BlurTask$1;->this$0:Ljp/wasabeef/blurry/BlurTask;

    invoke-static {v2}, Ljp/wasabeef/blurry/BlurTask;->access$200(Ljp/wasabeef/blurry/BlurTask;)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v3, p0, Ljp/wasabeef/blurry/BlurTask$1$1;->this$1:Ljp/wasabeef/blurry/BlurTask$1;

    iget-object v3, v3, Ljp/wasabeef/blurry/BlurTask$1;->this$0:Ljp/wasabeef/blurry/BlurTask;

    invoke-static {v3}, Ljp/wasabeef/blurry/BlurTask;->access$300(Ljp/wasabeef/blurry/BlurTask;)Ljp/wasabeef/blurry/BlurFactor;

    move-result-object v3

    invoke-static {v1, v2, v3}, Ljp/wasabeef/blurry/Blur;->of(Landroid/content/Context;Landroid/graphics/Bitmap;Ljp/wasabeef/blurry/BlurFactor;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-interface {v0, v1}, Ljp/wasabeef/blurry/BlurTask$Callback;->done(Landroid/graphics/Bitmap;)V

    return-void
.end method

###### Class jp.wasabeef.blurry.BlurTask.Callback (jp.wasabeef.blurry.BlurTask$Callback)
.class public interface abstract Ljp/wasabeef/blurry/BlurTask$Callback;
.super Ljava/lang/Object;
.source "BlurTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/wasabeef/blurry/BlurTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Callback"
.end annotation


# virtual methods
.method public abstract done(Landroid/graphics/Bitmap;)V
.end method
