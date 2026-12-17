###### Class com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1 (com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1)
.class public final Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;
.super Ljava/lang/Object;
.source "ProjectListActivity.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->onClick(Ljava/io/File;)V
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
        "com/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1",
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

.field final synthetic $keyword:Ljava/lang/String;

.field private isDelAccomplish:Z

.field final synthetic this$0:Lcom/venter/hopweb/ProjectListActivity;


# direct methods
.method public static synthetic $r8$lambda$jKySz4Q7WOKQkT2_a56IA8nXQNM(Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;Lcom/venter/hopweb/ProjectListActivity;Ljava/lang/String;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;->run$lambda$0(Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;Lcom/venter/hopweb/ProjectListActivity;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Ljava/io/File;Lcom/venter/hopweb/ProjectListActivity;Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;->$file:Ljava/io/File;

    iput-object p2, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;->this$0:Lcom/venter/hopweb/ProjectListActivity;

    iput-object p3, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;->$keyword:Ljava/lang/String;

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final run$lambda$0(Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;Lcom/venter/hopweb/ProjectListActivity;Ljava/lang/String;)V
    .registers 4

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$1"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$keyword"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 187
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    .line 188
    iget-boolean p0, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;->isDelAccomplish:Z

    if-eqz p0, :cond_22

    .line 189
    invoke-virtual {p1, p2}, Lcom/venter/hopweb/ProjectListActivity;->reloadProjects(Ljava/lang/String;)V

    .line 191
    check-cast p1, Landroid/content/Context;

    const p0, 0x7f10011c

    .line 190
    invoke-static {p1, p0}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    goto :goto_30

    .line 196
    :cond_22
    check-cast p1, Landroid/content/Context;

    .line 197
    new-instance p0, Ljava/io/IOException;

    const-string p2, "Can\'t delete this website."

    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Exception;

    .line 195
    invoke-static {p1, p0}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    :goto_30
    return-void
.end method


# virtual methods
.method public final isDelAccomplish()Z
    .registers 2

    .line 178
    iget-boolean v0, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;->isDelAccomplish:Z

    return v0
.end method

.method public run()V
    .registers 4

    .line 184
    iget-object v0, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;->$file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 183
    invoke-static {v0}, Lcom/venter/hopweb/u/Utils;->delete(Ljava/lang/String;)Z

    move-result v0

    .line 182
    iput-boolean v0, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;->isDelAccomplish:Z

    .line 186
    iget-object v0, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;->this$0:Lcom/venter/hopweb/ProjectListActivity;

    iget-object v1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;->$keyword:Ljava/lang/String;

    new-instance v2, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0, v1}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;Lcom/venter/hopweb/ProjectListActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/venter/hopweb/ProjectListActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final setDelAccomplish(Z)V
    .registers 2

    .line 178
    iput-boolean p1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;->isDelAccomplish:Z

    return-void
.end method

###### Class com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1$$ExternalSyntheticLambda0 (com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;

.field public final synthetic f$1:Lcom/venter/hopweb/ProjectListActivity;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;Lcom/venter/hopweb/ProjectListActivity;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;

    iput-object p2, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1$$ExternalSyntheticLambda0;->f$1:Lcom/venter/hopweb/ProjectListActivity;

    iput-object p3, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;

    iget-object v1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1$$ExternalSyntheticLambda0;->f$1:Lcom/venter/hopweb/ProjectListActivity;

    iget-object v2, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;->$r8$lambda$jKySz4Q7WOKQkT2_a56IA8nXQNM(Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;Lcom/venter/hopweb/ProjectListActivity;Ljava/lang/String;)V

    return-void
.end method
