###### Class com.venter.hopweb.MainActivity$addProj$6$1$2 (com.venter.hopweb.MainActivity$addProj$6$1$2)
.class public final Lcom/venter/hopweb/MainActivity$addProj$6$1$2;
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
        "com/venter/hopweb/MainActivity$addProj$6$1$2",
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
.method public static synthetic $r8$lambda$QOymlEownl3xFhCyfhFKd7jY12M(Lcom/venter/hopweb/MainActivity;Ljava/lang/Exception;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/MainActivity$addProj$6$1$2;->run$lambda$2$lambda$1(Lcom/venter/hopweb/MainActivity;Ljava/lang/Exception;)V

    return-void
.end method

.method public static synthetic $r8$lambda$U5Xb6A7n9obr132Y9XTroLqWUJY(Lcom/venter/hopweb/MainActivity;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/hopweb/MainActivity$addProj$6$1$2;->run$lambda$2$lambda$0(Lcom/venter/hopweb/MainActivity;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vWKvSHjGLsFJRYbxwnsisj3lGaQ(Ljava/io/File;Ljava/io/File;Lcom/venter/hopweb/MainActivity;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/hopweb/MainActivity$addProj$6$1$2;->run$lambda$2(Ljava/io/File;Ljava/io/File;Lcom/venter/hopweb/MainActivity;)V

    return-void
.end method

.method constructor <init>(Lcom/venter/hopweb/MainActivity;Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    iput-object p1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2;->this$0:Lcom/venter/hopweb/MainActivity;

    iput-object p2, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2;->$ad:Landroidx/appcompat/app/AlertDialog;

    .line 1018
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final run$lambda$2(Ljava/io/File;Ljava/io/File;Lcom/venter/hopweb/MainActivity;)V
    .registers 5

    const-string v0, "$file"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$toFile"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1043
    :try_start_f
    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->upZipFileDir(Ljava/io/File;Ljava/io/File;)Z

    .line 1047
    sget-object p0, Lcom/venter/hopweb/u/ProjectHelper;->Companion:Lcom/venter/hopweb/u/ProjectHelper$Companion;

    move-object v0, p2

    check-cast v0, Landroid/content/Context;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "toFile.name"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0, p1}, Lcom/venter/hopweb/u/ProjectHelper$Companion;->record(Landroid/content/Context;Ljava/lang/String;)V

    .line 1048
    new-instance p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda0;

    invoke-direct {p0, p2}, Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/MainActivity;)V

    invoke-virtual {p2, p0}, Lcom/venter/hopweb/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_2b} :catch_2c

    goto :goto_35

    :catch_2c
    move-exception p0

    .line 1054
    new-instance p1, Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda1;

    invoke-direct {p1, p2, p0}, Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/MainActivity;Ljava/lang/Exception;)V

    invoke-virtual {p2, p1}, Lcom/venter/hopweb/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_35
    return-void
.end method

.method private static final run$lambda$2$lambda$0(Lcom/venter/hopweb/MainActivity;)V
    .registers 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1049
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    const v0, 0x7f10011c

    .line 1050
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/MainActivity;->toast(I)V

    .line 1051
    invoke-static {p0}, Lcom/venter/hopweb/MainActivity;->access$reloadProjects(Lcom/venter/hopweb/MainActivity;)V

    return-void
.end method

.method private static final run$lambda$2$lambda$1(Lcom/venter/hopweb/MainActivity;Ljava/lang/Exception;)V
    .registers 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1055
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    .line 1057
    check-cast p0, Landroid/content/Context;

    .line 1056
    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    return-void
.end method


# virtual methods
.method public run(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 15

    const-string v0, "dialog"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "file"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1020
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "file.name"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    const-string v3, "getDefault()"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "this as java.lang.String).toLowerCase(locale)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x2

    const/4 v3, 0x0

    const-string v4, ".zip"

    const/4 v5, 0x0

    .line 1021
    invoke-static {v0, v4, v5, v2, v3}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39

    .line 1023
    iget-object p1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2;->this$0:Lcom/venter/hopweb/MainActivity;

    const p2, 0x7f1001f1

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/MainActivity;->toast(I)V

    return-void

    .line 1026
    :cond_39
    new-instance v0, Ljava/io/File;

    .line 1027
    invoke-static {}, Lcom/venter/hopweb/u/Vers;->getProjectsFolder()Ljava/io/File;

    move-result-object v2

    .line 1028
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v6, v4

    check-cast v6, Ljava/lang/CharSequence;

    const-string v7, "."

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x6

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v1

    invoke-virtual {v3, v5, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const-string v3, "this as java.lang.String\u2026ing(startIndex, endIndex)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1026
    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1030
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_75

    .line 1031
    iget-object p1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2;->this$0:Lcom/venter/hopweb/MainActivity;

    const p2, 0x7f100130

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/MainActivity;->toast(I)V

    return-void

    .line 1034
    :cond_75
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1035
    iget-object p1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2;->$ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1037
    :try_start_7d
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1040
    iget-object p1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2;->this$0:Lcom/venter/hopweb/MainActivity;

    move-object v1, p1

    check-cast v1, Landroid/app/Activity;

    .line 1038
    new-instance v2, Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda2;

    invoke-direct {v2, p2, v0, p1}, Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda2;-><init>(Ljava/io/File;Ljava/io/File;Lcom/venter/hopweb/MainActivity;)V

    invoke-static {v5, v1, v2}, Lcom/venter/hopweb/u/Utils;->showWaitAndRunInThread(ZLandroid/app/Activity;Ljava/lang/Runnable;)V
    :try_end_8d
    .catch Ljava/lang/Exception; {:try_start_7d .. :try_end_8d} :catch_8e

    goto :goto_96

    :catch_8e
    move-exception p1

    .line 1064
    iget-object p2, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2;->this$0:Lcom/venter/hopweb/MainActivity;

    check-cast p2, Landroid/content/Context;

    invoke-static {p2, p1}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    :goto_96
    return-void
.end method

###### Class com.venter.hopweb.MainActivity$addProj$6$1$2$$ExternalSyntheticLambda0 (com.venter.hopweb.MainActivity$addProj$6$1$2$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda0;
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

    iput-object p1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/MainActivity;

    invoke-static {v0}, Lcom/venter/hopweb/MainActivity$addProj$6$1$2;->$r8$lambda$U5Xb6A7n9obr132Y9XTroLqWUJY(Lcom/venter/hopweb/MainActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.MainActivity$addProj$6$1$2$$ExternalSyntheticLambda1 (com.venter.hopweb.MainActivity$addProj$6$1$2$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda1;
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

    iput-object p1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/MainActivity;

    iput-object p2, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/MainActivity;

    iget-object v1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Exception;

    invoke-static {v0, v1}, Lcom/venter/hopweb/MainActivity$addProj$6$1$2;->$r8$lambda$QOymlEownl3xFhCyfhFKd7jY12M(Lcom/venter/hopweb/MainActivity;Ljava/lang/Exception;)V

    return-void
.end method

###### Class com.venter.hopweb.MainActivity$addProj$6$1$2$$ExternalSyntheticLambda2 (com.venter.hopweb.MainActivity$addProj$6$1$2$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda2;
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

    iput-object p1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda2;->f$0:Ljava/io/File;

    iput-object p2, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda2;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda2;->f$2:Lcom/venter/hopweb/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda2;->f$0:Ljava/io/File;

    iget-object v1, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda2;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/venter/hopweb/MainActivity$addProj$6$1$2$$ExternalSyntheticLambda2;->f$2:Lcom/venter/hopweb/MainActivity;

    invoke-static {v0, v1, v2}, Lcom/venter/hopweb/MainActivity$addProj$6$1$2;->$r8$lambda$vWKvSHjGLsFJRYbxwnsisj3lGaQ(Ljava/io/File;Ljava/io/File;Lcom/venter/hopweb/MainActivity;)V

    return-void
.end method
