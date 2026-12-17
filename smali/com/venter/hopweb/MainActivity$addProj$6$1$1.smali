###### Class com.venter.hopweb.MainActivity$addProj$6$1$1 (com.venter.hopweb.MainActivity$addProj$6$1$1)
.class public final Lcom/venter/hopweb/MainActivity$addProj$6$1$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lcom/venter/filepicker/OnSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/MainActivity;->addProj()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/venter/hopweb/MainActivity$addProj$6$1$1",
        "Lcom/venter/filepicker/OnSelectedListener;",
        "run",
        "",
        "dialog",
        "Landroidx/appcompat/app/AlertDialog;",
        "file",
        "Ljava/io/File;",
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
.field final synthetic $ad:Landroidx/appcompat/app/AlertDialog;

.field final synthetic this$0:Lcom/venter/hopweb/MainActivity;


# direct methods
.method public static synthetic $r8$lambda$NACRaX7QdE8vVXVS0PxP8LPZfi0(Lcom/venter/hopweb/MainActivity;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/hopweb/MainActivity$addProj$6$1$1;->run$lambda$2$lambda$0(Lcom/venter/hopweb/MainActivity;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XtqWCQr8xWVKoSVuDjKoRLQLXPY(Lcom/venter/hopweb/MainActivity;Ljava/lang/Exception;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/MainActivity$addProj$6$1$1;->run$lambda$2$lambda$1(Lcom/venter/hopweb/MainActivity;Ljava/lang/Exception;)V

    return-void
.end method

.method public static synthetic $r8$lambda$psl8p_uf8JTUxBvDBm0_TFO4ALI(Ljava/io/File;Ljava/io/File;Lcom/venter/hopweb/MainActivity;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/hopweb/MainActivity$addProj$6$1$1;->run$lambda$2(Ljava/io/File;Ljava/io/File;Lcom/venter/hopweb/MainActivity;)V

    return-void
.end method

.method constructor <init>(Lcom/venter/hopweb/MainActivity;Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    iput-object p1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1;->this$0:Lcom/venter/hopweb/MainActivity;

    iput-object p2, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1;->$ad:Landroidx/appcompat/app/AlertDialog;

    .line 964
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final run$lambda$2(Ljava/io/File;Ljava/io/File;Lcom/venter/hopweb/MainActivity;)V
    .registers 6

    const-string v0, "/"

    const-string v1, "$file"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$toFile"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "this$0"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 985
    :try_start_11
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 986
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 984
    invoke-static {p0, v0}, Lcom/venter/hopweb/u/Utils;->copyDir(Ljava/lang/String;Ljava/lang/String;)I

    .line 988
    sget-object p0, Lcom/venter/hopweb/u/ProjectHelper;->Companion:Lcom/venter/hopweb/u/ProjectHelper$Companion;

    move-object v0, p2

    check-cast v0, Landroid/content/Context;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "toFile.name"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0, p1}, Lcom/venter/hopweb/u/ProjectHelper$Companion;->record(Landroid/content/Context;Ljava/lang/String;)V

    .line 989
    new-instance p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda1;

    invoke-direct {p0, p2}, Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/MainActivity;)V

    invoke-virtual {p2, p0}, Lcom/venter/hopweb/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_57} :catch_58

    goto :goto_61

    :catch_58
    move-exception p0

    .line 995
    new-instance p1, Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda2;

    invoke-direct {p1, p2, p0}, Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda2;-><init>(Lcom/venter/hopweb/MainActivity;Ljava/lang/Exception;)V

    invoke-virtual {p2, p1}, Lcom/venter/hopweb/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_61
    return-void
.end method

.method private static final run$lambda$2$lambda$0(Lcom/venter/hopweb/MainActivity;)V
    .registers 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 990
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    const v0, 0x7f10011c

    .line 991
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/MainActivity;->toast(I)V

    .line 992
    invoke-static {p0}, Lcom/venter/hopweb/MainActivity;->access$reloadProjects(Lcom/venter/hopweb/MainActivity;)V

    return-void
.end method

.method private static final run$lambda$2$lambda$1(Lcom/venter/hopweb/MainActivity;Ljava/lang/Exception;)V
    .registers 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 996
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    .line 998
    check-cast p0, Landroid/content/Context;

    .line 997
    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    return-void
.end method


# virtual methods
.method public run(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 9

    const-string v0, "dialog"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "file"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 968
    :try_start_a
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/venter/hopweb/u/Vers;->getProjectsFolder()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 969
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_26

    .line 970
    iget-object p1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1;->this$0:Lcom/venter/hopweb/MainActivity;

    const p2, 0x7f100130

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/MainActivity;->toast(I)V

    return-void

    .line 973
    :cond_26
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "toFile.path"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    const-string v3, "file.path"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v1, v2, v5, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4a

    .line 974
    iget-object p1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1;->this$0:Lcom/venter/hopweb/MainActivity;

    const p2, 0x7f1000a2

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/MainActivity;->toast(I)V

    return-void

    .line 977
    :cond_4a
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 978
    iget-object p1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1;->$ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 981
    iget-object p1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1;->this$0:Lcom/venter/hopweb/MainActivity;

    move-object v1, p1

    check-cast v1, Landroid/app/Activity;

    .line 979
    new-instance v2, Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, p2, v0, p1}, Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda0;-><init>(Ljava/io/File;Ljava/io/File;Lcom/venter/hopweb/MainActivity;)V

    invoke-static {v5, v1, v2}, Lcom/venter/hopweb/u/Utils;->showWaitAndRunInThread(ZLandroid/app/Activity;Ljava/lang/Runnable;)V
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_5f} :catch_60

    goto :goto_68

    :catch_60
    move-exception p1

    .line 1005
    iget-object p2, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1;->this$0:Lcom/venter/hopweb/MainActivity;

    check-cast p2, Landroid/content/Context;

    invoke-static {p2, p1}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    :goto_68
    return-void
.end method

###### Class com.venter.hopweb.MainActivity$addProj$6$1$1$$ExternalSyntheticLambda0 (com.venter.hopweb.MainActivity$addProj$6$1$1$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/io/File;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Lcom/venter/hopweb/MainActivity;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;Ljava/io/File;Lcom/venter/hopweb/MainActivity;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda0;->f$0:Ljava/io/File;

    iput-object p2, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda0;->f$2:Lcom/venter/hopweb/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda0;->f$0:Ljava/io/File;

    iget-object v1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda0;->f$2:Lcom/venter/hopweb/MainActivity;

    invoke-static {v0, v1, v2}, Lcom/venter/hopweb/MainActivity$addProj$6$1$1;->$r8$lambda$psl8p_uf8JTUxBvDBm0_TFO4ALI(Ljava/io/File;Ljava/io/File;Lcom/venter/hopweb/MainActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.MainActivity$addProj$6$1$1$$ExternalSyntheticLambda1 (com.venter.hopweb.MainActivity$addProj$6$1$1$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/MainActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/MainActivity;

    invoke-static {v0}, Lcom/venter/hopweb/MainActivity$addProj$6$1$1;->$r8$lambda$NACRaX7QdE8vVXVS0PxP8LPZfi0(Lcom/venter/hopweb/MainActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.MainActivity$addProj$6$1$1$$ExternalSyntheticLambda2 (com.venter.hopweb.MainActivity$addProj$6$1$1$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/MainActivity;

.field public final synthetic f$1:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/MainActivity;Ljava/lang/Exception;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/MainActivity;

    iput-object p2, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/MainActivity;

    iget-object v1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$1$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Exception;

    invoke-static {v0, v1}, Lcom/venter/hopweb/MainActivity$addProj$6$1$1;->$r8$lambda$XtqWCQr8xWVKoSVuDjKoRLQLXPY(Lcom/venter/hopweb/MainActivity;Ljava/lang/Exception;)V

    return-void
.end method
