###### Class com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2 (com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2)
.class public final Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;
.super Ljava/lang/Object;
.source "ProjectListActivity.kt"

# interfaces
.implements Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/ProjectListActivity;->reloadProjects(Ljava/lang/String;)V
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
        "com/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2",
        "Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;",
        "onClick",
        "",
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
.field final synthetic $keyword:Ljava/lang/String;

.field final synthetic this$0:Lcom/venter/hopweb/ProjectListActivity;


# direct methods
.method public static synthetic $r8$lambda$5tgm76x2QMZo6hsarDFiGMea4jc(Lcom/venter/hopweb/ProjectListActivity;Ljava/io/File;Landroid/widget/EditText;Ljava/lang/String;)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->onClick$lambda$4$lambda$2$lambda$1(Lcom/venter/hopweb/ProjectListActivity;Ljava/io/File;Landroid/widget/EditText;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Gx5a3mIRftR4p4JTLg5C2OWhq44(Lcom/venter/hopweb/ProjectListActivity;Ljava/io/File;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->onClick$lambda$4(Lcom/venter/hopweb/ProjectListActivity;Ljava/io/File;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$aw1V4LJWKJOIsE75tDYjjM5Motc(Lcom/venter/hopweb/ProjectListActivity;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->onClick$lambda$4$lambda$2$lambda$1$lambda$0(Lcom/venter/hopweb/ProjectListActivity;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fQxwANnbi43WhihlbV1VQ3nQ9Ao(Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/ProjectListActivity;Ljava/io/File;Ljava/lang/String;Landroid/view/View;)V
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->onClick$lambda$4$lambda$3(Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/ProjectListActivity;Ljava/io/File;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vwxY-rMVOs-SOvGX4OK-lodysk0(Landroid/widget/EditText;Lcom/venter/hopweb/ProjectListActivity;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;Ljava/lang/String;Landroid/view/View;)V
    .registers 6

    invoke-static/range {p0 .. p5}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->onClick$lambda$4$lambda$2(Landroid/widget/EditText;Lcom/venter/hopweb/ProjectListActivity;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method constructor <init>(Lcom/venter/hopweb/ProjectListActivity;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->this$0:Lcom/venter/hopweb/ProjectListActivity;

    iput-object p2, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->$keyword:Ljava/lang/String;

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onClick$lambda$4(Lcom/venter/hopweb/ProjectListActivity;Ljava/io/File;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 11

    const-string p3, "this$0"

    invoke-static {p0, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$file"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$keyword"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p3, -0x1

    const/4 v0, 0x0

    if-eqz p4, :cond_59

    const/4 v1, 0x1

    if-eq p4, v1, :cond_48

    const/4 v1, 0x2

    if-eq p4, v1, :cond_1b

    goto/16 :goto_99

    .line 164
    :cond_1b
    new-instance p4, Lcom/venter/hopweb/w/Dl;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-direct {p4, v1}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 165
    iget-object v1, p4, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f1000ed

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x7f1000ee

    .line 166
    invoke-virtual {v1, v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 168
    invoke-virtual {p4}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object p4

    .line 170
    invoke-virtual {p4, p3}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p3

    const/high16 v0, -0x10000

    .line 171
    invoke-virtual {p3, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 172
    new-instance v0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda1;

    invoke-direct {v0, p4, p0, p1, p2}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda1;-><init>(Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/ProjectListActivity;Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p3, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_99

    .line 154
    :cond_48
    check-cast p0, Landroid/app/Activity;

    .line 155
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    .line 157
    new-instance p3, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$2;

    invoke-direct {p3}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$2;-><init>()V

    check-cast p3, Lcom/venter/filepicker/OnSelectedListener;

    .line 154
    invoke-static {p0, p2, p1, p3}, Lcom/venter/hopweb/u/Utils;->exportProjToZip(Landroid/app/Activity;Ljava/lang/String;Ljava/io/File;Lcom/venter/filepicker/OnSelectedListener;)V

    goto :goto_99

    .line 118
    :cond_59
    new-instance v1, Landroid/widget/EditText;

    move-object p4, p0

    check-cast p4, Landroid/content/Context;

    invoke-direct {v1, p4}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 119
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 120
    new-instance v2, Lcom/venter/hopweb/w/Dl;

    invoke-direct {v2, p4}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 121
    iget-object p4, v2, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v3, 0x7f10022f

    invoke-virtual {p4, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p4

    .line 122
    move-object v3, v1

    check-cast v3, Landroid/view/View;

    invoke-virtual {p4, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p4

    const v3, 0x104000a

    .line 123
    invoke-virtual {p4, v3, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 125
    invoke-virtual {v2}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object v3

    .line 127
    invoke-virtual {v3, p3}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p3

    .line 128
    new-instance p4, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda0;

    move-object v0, p4

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda0;-><init>(Landroid/widget/EditText;Lcom/venter/hopweb/ProjectListActivity;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p3, p4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_99
    return-void
.end method

.method private static final onClick$lambda$4$lambda$2(Landroid/widget/EditText;Lcom/venter/hopweb/ProjectListActivity;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;Ljava/lang/String;Landroid/view/View;)V
    .registers 10

    const-string p5, "$editText"

    invoke-static {p0, p5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p5, "this$0"

    invoke-static {p1, p5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p5, "$file"

    invoke-static {p3, p5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p5, "$keyword"

    invoke-static {p4, p5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p5

    check-cast p5, Ljava/lang/CharSequence;

    invoke-static {p5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p5

    const-string v0, ""

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_6c

    .line 130
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p5

    check-cast p5, Ljava/lang/CharSequence;

    const-string v0, "/"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {p5, v0, v3, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_6c

    .line 131
    new-instance p5, Ljava/io/File;

    invoke-static {}, Lcom/venter/hopweb/u/Vers;->getProjectsFolder()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p5, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p5}, Ljava/io/File;->exists()Z

    move-result p5

    if-eqz p5, :cond_5d

    goto :goto_6c

    .line 136
    :cond_5d
    invoke-virtual {p2}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 139
    move-object p2, p1

    check-cast p2, Landroid/app/Activity;

    .line 137
    new-instance p5, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda3;

    invoke-direct {p5, p1, p3, p0, p4}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda3;-><init>(Lcom/venter/hopweb/ProjectListActivity;Ljava/io/File;Landroid/widget/EditText;Ljava/lang/String;)V

    invoke-static {v3, p2, p5}, Lcom/venter/hopweb/u/Utils;->showWaitAndRunInThread(ZLandroid/app/Activity;Ljava/lang/Runnable;)V

    return-void

    .line 133
    :cond_6c
    :goto_6c
    check-cast p1, Landroid/content/Context;

    const p0, 0x7f10023c

    invoke-static {p1, p0}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    return-void
.end method

.method private static final onClick$lambda$4$lambda$2$lambda$1(Lcom/venter/hopweb/ProjectListActivity;Ljava/io/File;Landroid/widget/EditText;Ljava/lang/String;)V
    .registers 7

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$file"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$editText"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$keyword"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 141
    sget-object v0, Lcom/venter/hopweb/u/ProjectHelper;->Companion:Lcom/venter/hopweb/u/ProjectHelper$Companion;

    .line 142
    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    .line 143
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v2, "file.name"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 141
    invoke-virtual {v0, v1, p1, p2}, Lcom/venter/hopweb/u/ProjectHelper$Companion;->renameProject(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    new-instance p1, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0, p3}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda2;-><init>(Lcom/venter/hopweb/ProjectListActivity;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/ProjectListActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static final onClick$lambda$4$lambda$2$lambda$1$lambda$0(Lcom/venter/hopweb/ProjectListActivity;Ljava/lang/String;)V
    .registers 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$keyword"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 146
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    .line 147
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/ProjectListActivity;->reloadProjects(Ljava/lang/String;)V

    .line 148
    check-cast p0, Landroid/content/Context;

    const p1, 0x7f100101

    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    return-void
.end method

.method private static final onClick$lambda$4$lambda$3(Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/ProjectListActivity;Ljava/io/File;Ljava/lang/String;Landroid/view/View;)V
    .registers 5

    const-string p4, "this$0"

    invoke-static {p1, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p4, "$file"

    invoke-static {p2, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p4, "$keyword"

    invoke-static {p3, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 173
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 176
    move-object p0, p1

    check-cast p0, Landroid/app/Activity;

    .line 177
    new-instance p4, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;

    invoke-direct {p4, p2, p1, p3}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$3$1;-><init>(Ljava/io/File;Lcom/venter/hopweb/ProjectListActivity;Ljava/lang/String;)V

    check-cast p4, Ljava/lang/Runnable;

    const/4 p1, 0x0

    .line 174
    invoke-static {p1, p0, p4}, Lcom/venter/hopweb/u/Utils;->showWaitAndRunInThread(ZLandroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public onClick(Ljava/io/File;)V
    .registers 8

    const-string v0, "file"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    .line 106
    iget-object v1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->this$0:Lcom/venter/hopweb/ProjectListActivity;

    const v2, 0x7f10022f

    invoke-virtual {v1, v2}, Lcom/venter/hopweb/ProjectListActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "getString(R.string.rename_project)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 107
    iget-object v1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->this$0:Lcom/venter/hopweb/ProjectListActivity;

    const v2, 0x7f1001f7

    invoke-virtual {v1, v2}, Lcom/venter/hopweb/ProjectListActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "this@ProjectListActivity\u2026tring(R.string.pack_proj)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 108
    iget-object v1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->this$0:Lcom/venter/hopweb/ProjectListActivity;

    const v2, 0x7f1000ec

    invoke-virtual {v1, v2}, Lcom/venter/hopweb/ProjectListActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "this@ProjectListActivity\u2026String(R.string.del_proj)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 111
    new-instance v1, Lcom/venter/hopweb/w/Dl;

    iget-object v2, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->this$0:Lcom/venter/hopweb/ProjectListActivity;

    check-cast v2, Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 112
    iget-object v2, v1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 113
    iget-object v2, v1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    .line 114
    check-cast v0, [Ljava/lang/CharSequence;

    .line 113
    iget-object v3, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->this$0:Lcom/venter/hopweb/ProjectListActivity;

    iget-object v4, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->$keyword:Ljava/lang/String;

    new-instance v5, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda4;

    invoke-direct {v5, v3, p1, v4}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda4;-><init>(Lcom/venter/hopweb/ProjectListActivity;Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2, v0, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 209
    invoke-virtual {v1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

###### Class com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda0 (com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Lcom/venter/hopweb/ProjectListActivity;

.field public final synthetic f$2:Landroidx/appcompat/app/AlertDialog;

.field public final synthetic f$3:Ljava/io/File;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Lcom/venter/hopweb/ProjectListActivity;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;Ljava/lang/String;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda0;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda0;->f$1:Lcom/venter/hopweb/ProjectListActivity;

    iput-object p3, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda0;->f$2:Landroidx/appcompat/app/AlertDialog;

    iput-object p4, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda0;->f$3:Ljava/io/File;

    iput-object p5, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda0;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 8

    iget-object v0, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda0;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda0;->f$1:Lcom/venter/hopweb/ProjectListActivity;

    iget-object v2, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda0;->f$2:Landroidx/appcompat/app/AlertDialog;

    iget-object v3, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda0;->f$3:Ljava/io/File;

    iget-object v4, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda0;->f$4:Ljava/lang/String;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->$r8$lambda$vwxY-rMVOs-SOvGX4OK-lodysk0(Landroid/widget/EditText;Lcom/venter/hopweb/ProjectListActivity;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda1 (com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroidx/appcompat/app/AlertDialog;

.field public final synthetic f$1:Lcom/venter/hopweb/ProjectListActivity;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/ProjectListActivity;Ljava/io/File;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda1;->f$0:Landroidx/appcompat/app/AlertDialog;

    iput-object p2, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda1;->f$1:Lcom/venter/hopweb/ProjectListActivity;

    iput-object p3, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda1;->f$2:Ljava/io/File;

    iput-object p4, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    iget-object v0, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda1;->f$0:Landroidx/appcompat/app/AlertDialog;

    iget-object v1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda1;->f$1:Lcom/venter/hopweb/ProjectListActivity;

    iget-object v2, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda1;->f$2:Ljava/io/File;

    iget-object v3, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->$r8$lambda$fQxwANnbi43WhihlbV1VQ3nQ9Ao(Landroidx/appcompat/app/AlertDialog;Lcom/venter/hopweb/ProjectListActivity;Ljava/io/File;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda2 (com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/ProjectListActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/ProjectListActivity;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/ProjectListActivity;

    iput-object p2, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/ProjectListActivity;

    iget-object v1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->$r8$lambda$aw1V4LJWKJOIsE75tDYjjM5Motc(Lcom/venter/hopweb/ProjectListActivity;Ljava/lang/String;)V

    return-void
.end method

###### Class com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda3 (com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/ProjectListActivity;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/ProjectListActivity;Ljava/io/File;Landroid/widget/EditText;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/ProjectListActivity;

    iput-object p2, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda3;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda3;->f$2:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/ProjectListActivity;

    iget-object v1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda3;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda3;->f$2:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->$r8$lambda$5tgm76x2QMZo6hsarDFiGMea4jc(Lcom/venter/hopweb/ProjectListActivity;Ljava/io/File;Landroid/widget/EditText;Ljava/lang/String;)V

    return-void
.end method

###### Class com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda4 (com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/ProjectListActivity;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/ProjectListActivity;Ljava/io/File;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda4;->f$0:Lcom/venter/hopweb/ProjectListActivity;

    iput-object p2, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda4;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    iget-object v0, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda4;->f$0:Lcom/venter/hopweb/ProjectListActivity;

    iget-object v1, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda4;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2;->$r8$lambda$Gx5a3mIRftR4p4JTLg5C2OWhq44(Lcom/venter/hopweb/ProjectListActivity;Ljava/io/File;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$onClick$1$2 (com.venter.hopweb.ProjectListActivity$reloadProjects$1$2$2$onClick$1$2)
.class public final Lcom/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$2;
.super Ljava/lang/Object;
.source "ProjectListActivity.kt"

# interfaces
.implements Lcom/venter/filepicker/OnSelectedListener;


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
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/venter/hopweb/ProjectListActivity$reloadProjects$1$2$2$onClick$1$2",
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


# direct methods
.method constructor <init>()V
    .registers 1

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 4

    const-string v0, "dialog"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "file"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
