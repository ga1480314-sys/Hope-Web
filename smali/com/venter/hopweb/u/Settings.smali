###### Class com.venter.hopweb.u.Settings (com.venter.hopweb.u.Settings)
.class public Lcom/venter/hopweb/u/Settings;
.super Ljava/lang/Object;
.source "Settings.java"


# static fields
.field public static i:Lcom/venter/hopweb/u/Settings; = null

.field public static input_chars_default:Ljava/lang/String; = "< > { } [ ] ( ) ; , . : ` & = + # \" \' ! ? % * - _ / | $ @ ~ \\"

.field public static language:I


# instance fields
.field private activity:Landroid/app/Activity;

.field public autoRestartPHP:Z

.field public autoStartPHP:Z

.field public control_js:I

.field public darkMode:I

.field public input_chars:Ljava/lang/String;

.field public phpMaxMemory:I

.field public phpPort:I

.field private settingsFile:Ljava/io/File;


# direct methods
.method public static synthetic $r8$lambda$Xh-QVghrcjjTa3wqmnv3CtChbYc(Lcom/venter/hopweb/u/Settings;)V
    .registers 1

    invoke-direct {p0}, Lcom/venter/hopweb/u/Settings;->lambda$saveSettings$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$Y_p1hi_RE9om2-f96AeH32YEQ2c(Lcom/venter/hopweb/u/Settings;)V
    .registers 1

    invoke-direct {p0}, Lcom/venter/hopweb/u/Settings;->lambda$saveSettings$1()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .registers 13

    const-string v0, "language"

    const-string v1, "dark_mode"

    const-string v2, "php_max_memory"

    const-string v3, "php_port"

    const-string v4, "php_auto_restart"

    const-string v5, "php_autostart"

    const-string v6, "control_js"

    const-string v7, "input_chars"

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    sget-object v8, Lcom/venter/hopweb/u/Settings;->input_chars_default:Ljava/lang/String;

    iput-object v8, p0, Lcom/venter/hopweb/u/Settings;->input_chars:Ljava/lang/String;

    const/4 v8, 0x0

    .line 102
    iput v8, p0, Lcom/venter/hopweb/u/Settings;->control_js:I

    .line 103
    sget-boolean v9, Lcom/venter/hopweb/u/Vers;->isArm64:Z

    iput-boolean v9, p0, Lcom/venter/hopweb/u/Settings;->autoStartPHP:Z

    const/4 v9, 0x1

    .line 104
    iput-boolean v9, p0, Lcom/venter/hopweb/u/Settings;->autoRestartPHP:Z

    const v9, 0xb0d3

    .line 105
    iput v9, p0, Lcom/venter/hopweb/u/Settings;->phpPort:I

    const/16 v9, 0x100

    .line 106
    iput v9, p0, Lcom/venter/hopweb/u/Settings;->phpMaxMemory:I

    const/4 v9, 0x2

    .line 107
    iput v9, p0, Lcom/venter/hopweb/u/Settings;->darkMode:I

    .line 25
    iput-object p1, p0, Lcom/venter/hopweb/u/Settings;->activity:Landroid/app/Activity;

    .line 26
    new-instance v9, Ljava/io/File;

    invoke-virtual {p1}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v10, "settings.json"

    invoke-direct {v9, p1, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v9, p0, Lcom/venter/hopweb/u/Settings;->settingsFile:Ljava/io/File;

    .line 29
    :try_start_3c
    new-instance p1, Ljava/io/FileReader;

    iget-object v9, p0, Lcom/venter/hopweb/u/Settings;->settingsFile:Ljava/io/File;

    invoke-direct {p1, v9}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-static {p1}, Lcom/google/gson/JsonParser;->parseReader(Ljava/io/Reader;)Lcom/google/gson/JsonElement;

    move-result-object p1

    check-cast p1, Lcom/google/gson/JsonObject;

    .line 31
    invoke-virtual {p1, v7}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_59

    .line 32
    invoke-virtual {p1, v7}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v7

    invoke-virtual {v7}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/venter/hopweb/u/Settings;->input_chars:Ljava/lang/String;

    .line 33
    :cond_59
    invoke-virtual {p1, v6}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_69

    .line 34
    invoke-virtual {p1, v6}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v6

    invoke-virtual {v6}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result v6

    iput v6, p0, Lcom/venter/hopweb/u/Settings;->control_js:I

    .line 35
    :cond_69
    invoke-virtual {p1, v5}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_79

    .line 36
    invoke-virtual {p1, v5}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v5

    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v5

    iput-boolean v5, p0, Lcom/venter/hopweb/u/Settings;->autoStartPHP:Z

    .line 37
    :cond_79
    invoke-virtual {p1, v4}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_89

    .line 38
    invoke-virtual {p1, v4}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v4

    iput-boolean v4, p0, Lcom/venter/hopweb/u/Settings;->autoRestartPHP:Z

    .line 39
    :cond_89
    sget-boolean v4, Lcom/venter/hopweb/u/Vers;->isArm64:Z

    if-nez v4, :cond_8f

    .line 40
    iput-boolean v8, p0, Lcom/venter/hopweb/u/Settings;->autoStartPHP:Z

    .line 41
    :cond_8f
    invoke-virtual {p1, v3}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9f

    .line 42
    invoke-virtual {p1, v3}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result v3

    iput v3, p0, Lcom/venter/hopweb/u/Settings;->phpPort:I

    .line 43
    :cond_9f
    invoke-virtual {p1, v2}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_af

    .line 44
    invoke-virtual {p1, v2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result v2

    iput v2, p0, Lcom/venter/hopweb/u/Settings;->phpMaxMemory:I

    .line 45
    :cond_af
    invoke-virtual {p1, v1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_bf

    .line 46
    invoke-virtual {p1, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result v1

    iput v1, p0, Lcom/venter/hopweb/u/Settings;->darkMode:I

    .line 47
    :cond_bf
    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_cf

    .line 48
    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result p1

    sput p1, Lcom/venter/hopweb/u/Settings;->language:I
    :try_end_cf
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_cf} :catch_cf

    :catch_cf
    :cond_cf
    return-void
.end method

.method static synthetic lambda$saveSettings$0()V
    .registers 0

    .line 89
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    return-void
.end method

.method private synthetic lambda$saveSettings$1()V
    .registers 3

    .line 93
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    .line 94
    iget-object v0, p0, Lcom/venter/hopweb/u/Settings;->activity:Landroid/app/Activity;

    const v1, 0x7f10009f

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    return-void
.end method

.method private synthetic lambda$saveSettings$2()V
    .registers 4

    .line 56
    new-instance v0, Lcom/google/gson/JsonObject;

    invoke-direct {v0}, Lcom/google/gson/JsonObject;-><init>()V

    .line 59
    iget-object v1, p0, Lcom/venter/hopweb/u/Settings;->input_chars:Ljava/lang/String;

    sget-object v2, Lcom/venter/hopweb/u/Settings;->input_chars_default:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16

    const-string v1, "input_chars"

    .line 61
    iget-object v2, p0, Lcom/venter/hopweb/u/Settings;->input_chars:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    :cond_16
    iget v1, p0, Lcom/venter/hopweb/u/Settings;->control_js:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "control_js"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    .line 70
    iget-boolean v1, p0, Lcom/venter/hopweb/u/Settings;->autoStartPHP:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "php_autostart"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 71
    iget-boolean v1, p0, Lcom/venter/hopweb/u/Settings;->autoRestartPHP:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "php_auto_restart"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 72
    iget v1, p0, Lcom/venter/hopweb/u/Settings;->phpPort:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "php_port"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    .line 73
    iget v1, p0, Lcom/venter/hopweb/u/Settings;->phpMaxMemory:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "php_max_memory"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    .line 77
    iget v1, p0, Lcom/venter/hopweb/u/Settings;->darkMode:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "dark_mode"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    .line 81
    sget v1, Lcom/venter/hopweb/u/Settings;->language:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "language"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    .line 84
    iget-object v1, p0, Lcom/venter/hopweb/u/Settings;->settingsFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 86
    :try_start_68
    iget-object v1, p0, Lcom/venter/hopweb/u/Settings;->settingsFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z

    .line 87
    invoke-virtual {v0}, Lcom/google/gson/JsonObject;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/venter/hopweb/u/Settings;->settingsFile:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->write(Ljava/lang/String;Ljava/io/File;)V

    .line 88
    iget-object v0, p0, Lcom/venter/hopweb/u/Settings;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/venter/hopweb/u/Settings$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/venter/hopweb/u/Settings$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_80} :catch_81

    goto :goto_8b

    .line 92
    :catch_81
    iget-object v0, p0, Lcom/venter/hopweb/u/Settings;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/venter/hopweb/u/Settings$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/u/Settings$$ExternalSyntheticLambda2;-><init>(Lcom/venter/hopweb/u/Settings;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_8b
    return-void
.end method


# virtual methods
.method public getControlJsPath(I)Ljava/lang/String;
    .registers 5

    const-string/jumbo v0, "vconsole.min.js"

    const-string v1, ""

    const-string v2, "eruda.min.js"

    .line 111
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 116
    aget-object p1, v0, p1

    return-object p1
.end method

.method public saveSettings()V
    .registers 4

    .line 55
    iget-object v0, p0, Lcom/venter/hopweb/u/Settings;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/venter/hopweb/u/Settings$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/u/Settings$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/u/Settings;)V

    const/4 v2, 0x0

    invoke-static {v2, v0, v1}, Lcom/venter/hopweb/u/Utils;->showWaitAndRunInThread(ZLandroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.venter.hopweb.u.Settings$$ExternalSyntheticLambda0 (com.venter.hopweb.u.Settings$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/u/Settings$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/u/Settings;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/u/Settings;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/u/Settings$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/u/Settings;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/u/Settings$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/u/Settings;

    invoke-static {v0}, Lcom/venter/hopweb/u/Settings;->$r8$lambda$Xh-QVghrcjjTa3wqmnv3CtChbYc(Lcom/venter/hopweb/u/Settings;)V

    return-void
.end method

###### Class com.venter.hopweb.u.Settings$$ExternalSyntheticLambda1 (com.venter.hopweb.u.Settings$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/u/Settings$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    invoke-static {}, Lcom/venter/hopweb/u/Settings;->lambda$saveSettings$0()V

    return-void
.end method

###### Class com.venter.hopweb.u.Settings$$ExternalSyntheticLambda2 (com.venter.hopweb.u.Settings$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/u/Settings$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/u/Settings;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/u/Settings;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/u/Settings$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/u/Settings;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/u/Settings$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/u/Settings;

    invoke-static {v0}, Lcom/venter/hopweb/u/Settings;->$r8$lambda$Y_p1hi_RE9om2-f96AeH32YEQ2c(Lcom/venter/hopweb/u/Settings;)V

    return-void
.end method
