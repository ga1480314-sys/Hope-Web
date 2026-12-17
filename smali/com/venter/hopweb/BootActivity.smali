###### Class com.venter.hopweb.BootActivity (com.venter.hopweb.BootActivity)
.class public Lcom/venter/hopweb/BootActivity;
.super Lcom/venter/hopweb/BaseActivity;
.source "BootActivity.java"


# instance fields
.field private binding:Lcom/venter/hopweb/databinding/BootBinding;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Lcom/venter/hopweb/BaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 20
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 22
    invoke-virtual {p0}, Lcom/venter/hopweb/BootActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-static {p1}, Lcom/venter/hopweb/databinding/BootBinding;->inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/BootBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/venter/hopweb/BootActivity;->binding:Lcom/venter/hopweb/databinding/BootBinding;

    .line 24
    invoke-virtual {p1}, Lcom/venter/hopweb/databinding/BootBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/BootActivity;->setContentView(Landroid/view/View;)V

    .line 26
    new-instance p1, Lcom/venter/hopweb/u/Vers;

    invoke-direct {p1}, Lcom/venter/hopweb/u/Vers;-><init>()V

    sput-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    .line 28
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/venter/hopweb/BootActivity$1;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/BootActivity$1;-><init>(Lcom/venter/hopweb/BootActivity;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 94
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

###### Class com.venter.hopweb.BootActivity.AnonymousClass1 (com.venter.hopweb.BootActivity$1)
.class Lcom/venter/hopweb/BootActivity$1;
.super Ljava/lang/Object;
.source "BootActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/BootActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/BootActivity;


# direct methods
.method public static synthetic $r8$lambda$JBmEivHR3obFBA_imHf8VBXd41U(Lcom/venter/hopweb/BootActivity$1;)V
    .registers 1

    invoke-direct {p0}, Lcom/venter/hopweb/BootActivity$1;->lambda$run$0()V

    return-void
.end method

.method constructor <init>(Lcom/venter/hopweb/BootActivity;)V
    .registers 2

    .line 28
    iput-object p1, p0, Lcom/venter/hopweb/BootActivity$1;->this$0:Lcom/venter/hopweb/BootActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$run$0()V
    .registers 5

    .line 83
    iget-object v0, p0, Lcom/venter/hopweb/BootActivity$1;->this$0:Lcom/venter/hopweb/BootActivity;

    invoke-static {v0}, Lcom/venter/hopweb/u/TipsManager;->isNewVersion(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1c

    sget-boolean v0, Lcom/venter/hopweb/u/Vers;->isGlobal:Z

    if-eqz v0, :cond_d

    goto :goto_1c

    .line 89
    :cond_d
    iget-object v0, p0, Lcom/venter/hopweb/BootActivity$1;->this$0:Lcom/venter/hopweb/BootActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/venter/hopweb/BootActivity$1;->this$0:Lcom/venter/hopweb/BootActivity;

    const-class v3, Lcom/venter/hopweb/PolicyActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/BootActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_2a

    .line 85
    :cond_1c
    :goto_1c
    iget-object v0, p0, Lcom/venter/hopweb/BootActivity$1;->this$0:Lcom/venter/hopweb/BootActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/venter/hopweb/BootActivity$1;->this$0:Lcom/venter/hopweb/BootActivity;

    const-class v3, Lcom/venter/hopweb/MainActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/BootActivity;->startActivity(Landroid/content/Intent;)V

    .line 91
    :goto_2a
    iget-object v0, p0, Lcom/venter/hopweb/BootActivity$1;->this$0:Lcom/venter/hopweb/BootActivity;

    invoke-virtual {v0}, Lcom/venter/hopweb/BootActivity;->finish()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    const-string v0, "/lib"

    const-string v1, "mysql_charsets.zip"

    const-string v2, "[\""

    .line 31
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/venter/hopweb/BootActivity$1;->this$0:Lcom/venter/hopweb/BootActivity;

    invoke-virtual {v4}, Lcom/venter/hopweb/BootActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "bookmark.json"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 32
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_36

    .line 34
    :try_start_19
    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z

    .line 35
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/venter/hopweb/u/Vers;->getProjectsFolder()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\"]"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v3}, Lcom/venter/hopweb/u/Utils;->write(Ljava/lang/String;Ljava/io/File;)V
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_36} :catch_36

    .line 42
    :catch_36
    :cond_36
    :try_start_36
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/venter/hopweb/BootActivity$1;->this$0:Lcom/venter/hopweb/BootActivity;

    invoke-virtual {v4}, Lcom/venter/hopweb/BootActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/lib.zip"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 43
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/venter/hopweb/BootActivity$1;->this$0:Lcom/venter/hopweb/BootActivity;

    invoke-virtual {v5}, Lcom/venter/hopweb/BootActivity;->getFilesDir()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 45
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_81

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 46
    :cond_81
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_8e

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/venter/hopweb/u/Utils;->delete(Ljava/lang/String;)Z

    .line 48
    :cond_8e
    iget-object v3, p0, Lcom/venter/hopweb/BootActivity$1;->this$0:Lcom/venter/hopweb/BootActivity;

    const-string v4, "lib.zip"

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/venter/hopweb/u/Utils;->copyDataToSD(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    iget-object v3, p0, Lcom/venter/hopweb/BootActivity$1;->this$0:Lcom/venter/hopweb/BootActivity;

    invoke-virtual {v3}, Lcom/venter/hopweb/BootActivity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/venter/hopweb/u/Utils;->upZipFileDir(Ljava/io/File;Ljava/io/File;)Z

    .line 51
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/venter/hopweb/BootActivity$1;->this$0:Lcom/venter/hopweb/BootActivity;

    invoke-virtual {v4}, Lcom/venter/hopweb/BootActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 52
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_c8
    if-ge v3, v2, :cond_d3

    aget-object v4, v0, v3

    const/4 v5, 0x1

    .line 53
    invoke-virtual {v4, v5}, Ljava/io/File;->setExecutable(Z)Z
    :try_end_d0
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_d0} :catch_d3

    add-int/lit8 v3, v3, 0x1

    goto :goto_c8

    .line 60
    :catch_d3
    :cond_d3
    :try_start_d3
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lcom/venter/hopweb/BootActivity$1;->this$0:Lcom/venter/hopweb/BootActivity;

    invoke-virtual {v2}, Lcom/venter/hopweb/BootActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "mysql"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 61
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 62
    new-instance v2, Ljava/io/File;

    const-string v3, "charsets"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 63
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_110

    .line 65
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/venter/hopweb/BootActivity$1;->this$0:Lcom/venter/hopweb/BootActivity;

    .line 66
    invoke-virtual {v3}, Lcom/venter/hopweb/BootActivity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 65
    invoke-static {v1, v2}, Lcom/venter/hopweb/u/Utils;->copyFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/venter/hopweb/BootActivity$1;->this$0:Lcom/venter/hopweb/BootActivity;

    invoke-virtual {v3}, Lcom/venter/hopweb/BootActivity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v0}, Lcom/venter/hopweb/u/Utils;->upZipFileDir(Ljava/io/File;Ljava/io/File;)Z
    :try_end_110
    .catch Ljava/io/IOException; {:try_start_d3 .. :try_end_110} :catch_110

    :catch_110
    :cond_110
    const-wide/16 v0, 0x1f4

    .line 77
    :try_start_112
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_115
    .catch Ljava/lang/InterruptedException; {:try_start_112 .. :try_end_115} :catch_116

    goto :goto_11a

    :catch_116
    move-exception v0

    .line 79
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 81
    :goto_11a
    iget-object v0, p0, Lcom/venter/hopweb/BootActivity$1;->this$0:Lcom/venter/hopweb/BootActivity;

    new-instance v1, Lcom/venter/hopweb/BootActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/BootActivity$1$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/BootActivity$1;)V

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/BootActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.venter.hopweb.BootActivity$1$$ExternalSyntheticLambda0 (com.venter.hopweb.BootActivity$1$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/BootActivity$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/BootActivity$1;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/BootActivity$1;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/BootActivity$1$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/BootActivity$1;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/BootActivity$1$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/BootActivity$1;

    invoke-static {v0}, Lcom/venter/hopweb/BootActivity$1;->$r8$lambda$JBmEivHR3obFBA_imHf8VBXd41U(Lcom/venter/hopweb/BootActivity$1;)V

    return-void
.end method
