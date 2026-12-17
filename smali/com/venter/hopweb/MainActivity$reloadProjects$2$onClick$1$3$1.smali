###### Class com.venter.hopweb.MainActivity$reloadProjects$2$onClick$1$3$1 (com.venter.hopweb.MainActivity$reloadProjects$2$onClick$1$3$1)
.class public final Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/MainActivity$reloadProjects$2;->onClick(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0007\u001a\u00020\u0008H\u0016R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0002\u0010\u0004\"\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\t"
    }
    d2 = {
        "com/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1",
        "Ljava/lang/Runnable;",
        "isDelAccomplish",
        "",
        "()Z",
        "setDelAccomplish",
        "(Z)V",
        "run",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $file:Ljava/io/File;

.field private isDelAccomplish:Z

.field final synthetic this$0:Lcom/venter/hopweb/MainActivity;


# direct methods
.method public static synthetic $r8$lambda$BdIRUg8v5i4Odlm8J0f3h8ADWqE(Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;Lcom/venter/hopweb/MainActivity;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;->run$lambda$0(Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;Lcom/venter/hopweb/MainActivity;)V

    return-void
.end method

.method constructor <init>(Ljava/io/File;Lcom/venter/hopweb/MainActivity;)V
    .registers 3

    iput-object p1, p0, Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;->$file:Ljava/io/File;

    iput-object p2, p0, Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;->this$0:Lcom/venter/hopweb/MainActivity;

    .line 463
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final run$lambda$0(Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;Lcom/venter/hopweb/MainActivity;)V
    .registers 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$1"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 473
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    .line 474
    iget-boolean p0, p0, Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;->isDelAccomplish:Z

    if-eqz p0, :cond_1d

    .line 475
    invoke-static {p1}, Lcom/venter/hopweb/MainActivity;->access$reloadProjects(Lcom/venter/hopweb/MainActivity;)V

    .line 477
    check-cast p1, Landroid/content/Context;

    const p0, 0x7f10011c

    .line 476
    invoke-static {p1, p0}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    goto :goto_2b

    .line 482
    :cond_1d
    check-cast p1, Landroid/content/Context;

    .line 483
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Can\'t delete this website."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Exception;

    .line 481
    invoke-static {p1, p0}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    :goto_2b
    return-void
.end method


# virtual methods
.method public final isDelAccomplish()Z
    .registers 2

    .line 464
    iget-boolean v0, p0, Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;->isDelAccomplish:Z

    return v0
.end method

.method public run()V
    .registers 3

    .line 470
    iget-object v0, p0, Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;->$file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 469
    invoke-static {v0}, Lcom/venter/hopweb/u/Utils;->delete(Ljava/lang/String;)Z

    move-result v0

    .line 468
    iput-boolean v0, p0, Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;->isDelAccomplish:Z

    .line 472
    iget-object v0, p0, Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;->this$0:Lcom/venter/hopweb/MainActivity;

    new-instance v1, Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;Lcom/venter/hopweb/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final setDelAccomplish(Z)V
    .registers 2

    .line 464
    iput-boolean p1, p0, Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;->isDelAccomplish:Z

    return-void
.end method

###### Class com.venter.hopweb.MainActivity$reloadProjects$2$onClick$1$3$1$$ExternalSyntheticLambda0 (com.venter.hopweb.MainActivity$reloadProjects$2$onClick$1$3$1$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;

.field public final synthetic f$1:Lcom/venter/hopweb/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;Lcom/venter/hopweb/MainActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;

    iput-object p2, p0, Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1$$ExternalSyntheticLambda0;->f$1:Lcom/venter/hopweb/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;

    iget-object v1, p0, Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1$$ExternalSyntheticLambda0;->f$1:Lcom/venter/hopweb/MainActivity;

    invoke-static {v0, v1}, Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;->$r8$lambda$BdIRUg8v5i4Odlm8J0f3h8ADWqE(Lcom/venter/hopweb/MainActivity$reloadProjects$2$onClick$1$3$1;Lcom/venter/hopweb/MainActivity;)V

    return-void
.end method
