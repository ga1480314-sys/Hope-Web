###### Class com.venter.hopweb.AppConvertActivity$onCreate$3$runBuild$1$2 (com.venter.hopweb.AppConvertActivity$onCreate$3$runBuild$1$2)
.class public final Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2;
.super Ljava/lang/Object;
.source "AppConvertActivity.kt"

# interfaces
.implements Lcom/venter/venterweaver/FinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/AppConvertActivity;->onCreate$lambda$5$runBuild(Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/AppConvertActivity;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ColorLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/TextLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/FeedSwitcher;Lcom/venter/hopweb/w/base/ChoiceLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "com/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2",
        "Lcom/venter/venterweaver/FinishListener;",
        "run",
        "",
        "apk",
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
.field final synthetic this$0:Lcom/venter/hopweb/AppConvertActivity;


# direct methods
.method public static synthetic $r8$lambda$W5PLsREp4prym64t62ift48sZEw(Ljava/io/File;Lcom/venter/hopweb/AppConvertActivity;Landroid/content/DialogInterface;I)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2;->run$lambda$1$lambda$0(Ljava/io/File;Lcom/venter/hopweb/AppConvertActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$pW_7eL1XfJ3jQiGReTC2YX7TUwk(Lcom/venter/hopweb/AppConvertActivity;Ljava/io/File;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2;->run$lambda$1(Lcom/venter/hopweb/AppConvertActivity;Ljava/io/File;)V

    return-void
.end method

.method constructor <init>(Lcom/venter/hopweb/AppConvertActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    .line 392
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final run$lambda$1(Lcom/venter/hopweb/AppConvertActivity;Ljava/io/File;)V
    .registers 5

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$apk"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 395
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    .line 396
    sget-boolean v0, Lcom/venter/hopweb/u/Vers;->isForPlay:Z

    if-eqz v0, :cond_3d

    .line 398
    new-instance v0, Lcom/venter/hopweb/w/Dl;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 399
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f1000cb

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x7f1000ca

    .line 400
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const/4 v2, 0x0

    .line 401
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 402
    new-instance v2, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1, p0}, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda1;-><init>(Ljava/io/File;Lcom/venter/hopweb/AppConvertActivity;)V

    const p0, 0x104000a

    invoke-virtual {v1, p0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 406
    invoke-virtual {v0}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    goto :goto_46

    .line 410
    :cond_3d
    check-cast p0, Landroid/content/Context;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->installApkFile(Landroid/content/Context;Ljava/lang/String;)V

    :goto_46
    return-void
.end method

.method private static final run$lambda$1$lambda$0(Ljava/io/File;Lcom/venter/hopweb/AppConvertActivity;Landroid/content/DialogInterface;I)V
    .registers 4

    const-string p2, "$apk"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "this$0"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "application/vnd.android.package-archive"

    .line 404
    check-cast p1, Landroid/content/Context;

    .line 403
    invoke-static {p0, p2, p1}, Lcom/venter/hopweb/u/Utils;->shareFile(Ljava/io/File;Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public run(Ljava/io/File;)V
    .registers 4

    const-string v0, "apk"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 394
    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    new-instance v1, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p1}, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/AppConvertActivity;Ljava/io/File;)V

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/AppConvertActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.venter.hopweb.AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda0 (com.venter.hopweb.AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/AppConvertActivity;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/AppConvertActivity;Ljava/io/File;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/AppConvertActivity;

    iput-object p2, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/AppConvertActivity;

    iget-object v1, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2;->$r8$lambda$pW_7eL1XfJ3jQiGReTC2YX7TUwk(Lcom/venter/hopweb/AppConvertActivity;Ljava/io/File;)V

    return-void
.end method

###### Class com.venter.hopweb.AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda1 (com.venter.hopweb.AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljava/io/File;

.field public final synthetic f$1:Lcom/venter/hopweb/AppConvertActivity;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;Lcom/venter/hopweb/AppConvertActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda1;->f$0:Ljava/io/File;

    iput-object p2, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda1;->f$1:Lcom/venter/hopweb/AppConvertActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda1;->f$0:Ljava/io/File;

    iget-object v1, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2$$ExternalSyntheticLambda1;->f$1:Lcom/venter/hopweb/AppConvertActivity;

    invoke-static {v0, v1, p1, p2}, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$2;->$r8$lambda$W5PLsREp4prym64t62ift48sZEw(Ljava/io/File;Lcom/venter/hopweb/AppConvertActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method
