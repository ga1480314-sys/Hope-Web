###### Class com.venter.hopweb.AppConvertActivity$onCreate$3$runBuild$1$1 (com.venter.hopweb.AppConvertActivity$onCreate$3$runBuild$1$1)
.class public final Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$1;
.super Ljava/lang/Object;
.source "AppConvertActivity.kt"

# interfaces
.implements Lcom/venter/venterweaver/ErrorListener;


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
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "com/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$1",
        "Lcom/venter/venterweaver/ErrorListener;",
        "run",
        "",
        "error",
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
.field final synthetic this$0:Lcom/venter/hopweb/AppConvertActivity;


# direct methods
.method public static synthetic $r8$lambda$TlsiGlWibRhLd_5xqqGyyup33mo(Lcom/venter/hopweb/AppConvertActivity;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$1;->run$lambda$0(Lcom/venter/hopweb/AppConvertActivity;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/venter/hopweb/AppConvertActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$1;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    .line 381
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final run$lambda$0(Lcom/venter/hopweb/AppConvertActivity;Ljava/lang/String;)V
    .registers 4

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 384
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    .line 385
    new-instance v0, Lcom/venter/hopweb/w/Dl;

    check-cast p0, Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 386
    iget-object p0, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f100105

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 387
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const p1, 0x104000a

    const/4 v1, 0x0

    .line 388
    invoke-virtual {p0, p1, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 389
    invoke-virtual {v0}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/String;)V
    .registers 4

    const-string v0, "error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 383
    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$1;->this$0:Lcom/venter/hopweb/AppConvertActivity;

    new-instance v1, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p1}, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$1$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/AppConvertActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/AppConvertActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.venter.hopweb.AppConvertActivity$onCreate$3$runBuild$1$1$$ExternalSyntheticLambda0 (com.venter.hopweb.AppConvertActivity$onCreate$3$runBuild$1$1$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/AppConvertActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/AppConvertActivity;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$1$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/AppConvertActivity;

    iput-object p2, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$1$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$1$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/AppConvertActivity;

    iget-object v1, p0, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$1$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/venter/hopweb/AppConvertActivity$onCreate$3$runBuild$1$1;->$r8$lambda$TlsiGlWibRhLd_5xqqGyyup33mo(Lcom/venter/hopweb/AppConvertActivity;Ljava/lang/String;)V

    return-void
.end method
