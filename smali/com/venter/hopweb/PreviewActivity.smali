###### Class com.venter.hopweb.PreviewActivity (com.venter.hopweb.PreviewActivity)
.class public Lcom/venter/hopweb/PreviewActivity;
.super Lcom/venter/hopweb/BaseActivity;
.source "PreviewActivity.java"


# instance fields
.field private binding:Lcom/venter/hopweb/databinding/PreviewBinding;

.field private firstUrl:Ljava/lang/String;

.field private isFirstPage:Ljava/lang/Boolean;

.field webView:Landroid/webkit/WebView;


# direct methods
.method public static synthetic $r8$lambda$XQBIV99Xg54_QFuixRIVYdDX6v0(Lcom/venter/hopweb/PreviewActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .registers 7

    invoke-direct/range {p0 .. p6}, Lcom/venter/hopweb/PreviewActivity;->lambda$onCreate$0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    return-void
.end method

.method public static synthetic $r8$lambda$XuRm623IUUzCTgwBZnHNvSUdMu4(Lcom/venter/hopweb/PreviewActivity;Lcom/venter/hopweb/w/base/TextLayout;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/venter/hopweb/PreviewActivity;->lambda$downloadFileFromBase64$1(Lcom/venter/hopweb/w/base/TextLayout;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZF7_7OnSc_5YxIo3s41HkCdl-fg(Lcom/venter/hopweb/PreviewActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/PreviewActivity;->lambda$downloadFileFromBase64$2(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetbinding(Lcom/venter/hopweb/PreviewActivity;)Lcom/venter/hopweb/databinding/PreviewBinding;
    .registers 1

    iget-object p0, p0, Lcom/venter/hopweb/PreviewActivity;->binding:Lcom/venter/hopweb/databinding/PreviewBinding;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfirstUrl(Lcom/venter/hopweb/PreviewActivity;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/venter/hopweb/PreviewActivity;->firstUrl:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetisFirstPage(Lcom/venter/hopweb/PreviewActivity;)Ljava/lang/Boolean;
    .registers 1

    iget-object p0, p0, Lcom/venter/hopweb/PreviewActivity;->isFirstPage:Ljava/lang/Boolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputfirstUrl(Lcom/venter/hopweb/PreviewActivity;Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/venter/hopweb/PreviewActivity;->firstUrl:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputisFirstPage(Lcom/venter/hopweb/PreviewActivity;Ljava/lang/Boolean;)V
    .registers 2

    iput-object p1, p0, Lcom/venter/hopweb/PreviewActivity;->isFirstPage:Ljava/lang/Boolean;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 60
    invoke-direct {p0}, Lcom/venter/hopweb/BaseActivity;-><init>()V

    const/4 v0, 0x1

    .line 62
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/venter/hopweb/PreviewActivity;->isFirstPage:Ljava/lang/Boolean;

    const-string v0, ""

    .line 63
    iput-object v0, p0, Lcom/venter/hopweb/PreviewActivity;->firstUrl:Ljava/lang/String;

    return-void
.end method

.method private getJsControlScript(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 370
    sget-object v0, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    iget v0, v0, Lcom/venter/hopweb/u/Settings;->control_js:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_8

    return-object p1

    .line 372
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<script>(function(){"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/io/InputStreamReader;

    .line 375
    invoke-virtual {p0}, Lcom/venter/hopweb/PreviewActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    sget-object v3, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    sget-object v4, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    iget v4, v4, Lcom/venter/hopweb/u/Settings;->control_js:I

    invoke-virtual {v3, v4}, Lcom/venter/hopweb/u/Settings;->getControlJsPath(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 373
    invoke-static {v1}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/InputStreamReader;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "})();</script>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 378
    invoke-static {p1}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object p1

    .line 379
    invoke-virtual {p1}, Lorg/jsoup/nodes/Document;->head()Lorg/jsoup/nodes/Element;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/jsoup/nodes/Element;->prepend(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    .line 380
    invoke-virtual {p1}, Lorg/jsoup/nodes/Document;->html()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$downloadFileFromBase64$1(Lcom/venter/hopweb/w/base/TextLayout;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 451
    iget-object p3, p1, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    const-string p4, ""

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_40

    .line 453
    new-instance p3, Ljava/io/File;

    sget-object p4, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {p4}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object p4

    iget-object p1, p1, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    .line 454
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p4, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 455
    invoke-static {p2}, Lcom/venter/hopweb/u/Base64;->decode(Ljava/lang/String;)[B

    move-result-object p1

    .line 457
    :try_start_2f
    invoke-virtual {p3}, Ljava/io/File;->createNewFile()Z

    .line 458
    invoke-static {p1, p3}, Lcom/venter/hopweb/u/Utils;->write([BLjava/io/File;)V

    const p1, 0x7f100101

    .line 459
    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_3b} :catch_3c

    goto :goto_40

    :catch_3c
    move-exception p1

    .line 461
    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    :cond_40
    :goto_40
    return-void
.end method

.method private synthetic lambda$downloadFileFromBase64$2(Ljava/lang/String;)V
    .registers 7

    .line 444
    new-instance v0, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const v1, 0x7f100115

    const/4 v2, -0x1

    const/4 v3, 0x0

    .line 445
    invoke-virtual {v0, v2, v3, v1, v3}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 446
    new-instance v1, Lcom/venter/hopweb/w/Dl;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 447
    iget-object v2, v1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v4, 0x7f10023f

    .line 448
    invoke-virtual {v2, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    .line 449
    invoke-virtual {v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v4, Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0, v0, p1}, Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda2;-><init>(Lcom/venter/hopweb/PreviewActivity;Lcom/venter/hopweb/w/base/TextLayout;Ljava/lang/String;)V

    const p1, 0x104000a

    .line 450
    invoke-virtual {v2, p1, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const/high16 v0, 0x1040000

    .line 465
    invoke-virtual {p1, v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 466
    invoke-virtual {v1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private synthetic lambda$onCreate$0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .registers 7

    const-string p2, "blob:"

    .line 306
    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_24

    .line 307
    iget-object p2, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "(function() {var xhr = new XMLHttpRequest();xhr.open(\'GET\', \'"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\', true);xhr.responseType = \'blob\';xhr.onload = function(e) {  if (this.status == 200) {    var blob = this.response;    var reader = new FileReader();    reader.readAsDataURL(blob);    reader.onloadend = function() {      var base64data = reader.result.replace(\'data:text/plain;base64,\', \'\');      Android.downloadFileFromBase64(base64data);    }  }};xhr.send();})()"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    invoke-virtual {p2, p1, p3}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void

    .line 326
    :cond_24
    invoke-static {p0, p1, p3, p4}, Lcom/venter/hopweb/u/Utils;->downloadBySystem(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)J

    return-void
.end method

.method private preview()V
    .registers 10

    .line 336
    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 337
    sget-boolean v1, Lcom/venter/hopweb/u/Vers;->isPreviewWithPCMode:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1f

    const-string v1, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/114.0.0.0 Safari/537.36"

    .line 338
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 339
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 340
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 341
    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setInitialScale(I)V

    goto :goto_31

    .line 343
    :cond_1f
    invoke-static {p0}, Landroid/webkit/WebSettings;->getDefaultUserAgent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 344
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 345
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 346
    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setInitialScale(I)V

    .line 348
    :goto_31
    invoke-virtual {p0}, Lcom/venter/hopweb/PreviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "isLoadFromCode"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_4d

    .line 352
    invoke-virtual {p0}, Lcom/venter/hopweb/PreviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "url"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 353
    iget-object v1, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_74

    .line 356
    :cond_4d
    :try_start_4d
    invoke-virtual {p0}, Lcom/venter/hopweb/PreviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "html"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 357
    invoke-virtual {p0}, Lcom/venter/hopweb/PreviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "baseUrl"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 358
    iget-object v3, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    invoke-direct {p0, v0}, Lcom/venter/hopweb/PreviewActivity;->getJsControlScript(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "text/html"

    const-string v7, "UTF-8"

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_6f} :catch_70

    goto :goto_74

    :catch_70
    move-exception v0

    .line 363
    invoke-static {p0, v0}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    :goto_74
    return-void
.end method


# virtual methods
.method public downloadFileFromBase64(Ljava/lang/String;)V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 443
    new-instance v0, Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/PreviewActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/PreviewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 7

    .line 70
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 72
    invoke-virtual {p0}, Lcom/venter/hopweb/PreviewActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-static {p1}, Lcom/venter/hopweb/databinding/PreviewBinding;->inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/PreviewBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/venter/hopweb/PreviewActivity;->binding:Lcom/venter/hopweb/databinding/PreviewBinding;

    .line 73
    invoke-virtual {p1}, Lcom/venter/hopweb/databinding/PreviewBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/PreviewActivity;->setContentView(Landroid/view/View;)V

    .line 75
    iget-object p1, p0, Lcom/venter/hopweb/PreviewActivity;->binding:Lcom/venter/hopweb/databinding/PreviewBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/PreviewBinding;->toolbar:Lcom/venter/hopweb/w/HWToolBar;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/PreviewActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 77
    new-instance p1, Landroid/webkit/WebView;

    invoke-direct {p1, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    .line 78
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    iget-object p1, p0, Lcom/venter/hopweb/PreviewActivity;->binding:Lcom/venter/hopweb/databinding/PreviewBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/PreviewBinding;->lyWebviewCup:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 81
    iget-object p1, p0, Lcom/venter/hopweb/PreviewActivity;->binding:Lcom/venter/hopweb/databinding/PreviewBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/PreviewBinding;->toolbar:Lcom/venter/hopweb/w/HWToolBar;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/venter/hopweb/w/HWToolBar;->controlProgressBar(Z)V

    .line 82
    iget-object p1, p0, Lcom/venter/hopweb/PreviewActivity;->binding:Lcom/venter/hopweb/databinding/PreviewBinding;

    iget-object p1, p1, Lcom/venter/hopweb/databinding/PreviewBinding;->toolbar:Lcom/venter/hopweb/w/HWToolBar;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/venter/hopweb/w/HWToolBar;->setSubtitle(Ljava/lang/CharSequence;)V

    .line 84
    new-instance p1, Lcom/venter/hopweb/PreviewActivity$1;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/PreviewActivity$1;-><init>(Lcom/venter/hopweb/PreviewActivity;)V

    .line 158
    iget-object v1, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    const-string v2, "Android"

    invoke-virtual {v1, p0, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 159
    new-instance v1, Lcom/venter/hopweb/PreviewActivity$2;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/PreviewActivity$2;-><init>(Lcom/venter/hopweb/PreviewActivity;)V

    .line 273
    iget-object v2, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    .line 275
    invoke-virtual {v2, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 277
    invoke-virtual {v2, v0}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 279
    invoke-virtual {v2, v0}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 281
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v3

    iget-object v4, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v3, v4, v0}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V

    .line 283
    invoke-virtual {v2, v0}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 285
    invoke-virtual {v2, v0}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    const/4 v3, 0x0

    .line 287
    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    .line 289
    invoke-virtual {v2, v0}, Landroid/webkit/WebSettings;->setLoadsImagesAutomatically(Z)V

    .line 291
    invoke-virtual {v2, v0}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 292
    invoke-virtual {v2, v0}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 294
    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 296
    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setBlockNetworkImage(Z)V

    .line 298
    invoke-virtual {v2, v0}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 299
    invoke-virtual {v2, v0}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 300
    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setBlockNetworkLoads(Z)V

    .line 301
    invoke-virtual {v2, v0}, Landroid/webkit/WebSettings;->setAllowFileAccessFromFileURLs(Z)V

    .line 302
    invoke-virtual {v2, v0}, Landroid/webkit/WebSettings;->setAllowUniversalAccessFromFileURLs(Z)V

    .line 304
    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    new-instance v2, Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/PreviewActivity;)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    .line 329
    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 330
    iget-object p1, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 332
    invoke-direct {p0}, Lcom/venter/hopweb/PreviewActivity;->preview()V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 5

    const v0, 0x7f10022a

    const/4 v1, 0x1

    .line 385
    invoke-interface {p1, v1, v1, v1, v0}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 386
    sget-boolean v0, Lcom/venter/hopweb/u/Vers;->isPreviewWithPCMode:Z

    if-eqz v0, :cond_f

    const v0, 0x7f100277

    goto :goto_12

    :cond_f
    const v0, 0x7f100276

    :goto_12
    const/4 v2, 0x2

    invoke-interface {p1, v1, v2, v2, v0}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    const v0, 0x7f1001f3

    const/4 v2, 0x3

    .line 387
    invoke-interface {p1, v1, v2, v2, v0}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    const v0, 0x7f1000ba

    const/4 v2, 0x4

    .line 388
    invoke-interface {p1, v1, v2, v2, v0}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    return v1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 3

    const/4 p2, 0x4

    if-ne p1, p2, :cond_1e

    .line 429
    iget-object p1, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    if-eqz p1, :cond_13

    invoke-virtual {p1}, Landroid/webkit/WebView;->canGoBack()Z

    move-result p1

    if-eqz p1, :cond_13

    .line 430
    iget-object p1, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->goBack()V

    goto :goto_1e

    .line 432
    :cond_13
    iget-object p1, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->destroy()V

    const/4 p1, 0x0

    .line 433
    iput-object p1, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    .line 434
    invoke-virtual {p0}, Lcom/venter/hopweb/PreviewActivity;->finish()V

    :cond_1e
    :goto_1e
    const/4 p1, 0x0

    return p1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 5

    .line 394
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_5c

    const/4 v2, 0x2

    if-eq v0, v2, :cond_45

    const/4 v1, 0x3

    if-eq v0, v1, :cond_15

    const/4 v1, 0x4

    if-eq v0, v1, :cond_11

    goto :goto_5f

    .line 420
    :cond_11
    invoke-virtual {p0}, Lcom/venter/hopweb/PreviewActivity;->finish()V

    goto :goto_5f

    .line 404
    :cond_15
    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_25

    const-string v1, "about:blank"

    .line 406
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 408
    :cond_25
    invoke-virtual {p0}, Lcom/venter/hopweb/PreviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "url"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_2f
    if-eqz v0, :cond_3e

    const-string v1, "file://"

    .line 411
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3a

    goto :goto_3e

    .line 417
    :cond_3a
    invoke-static {v0, p0}, Lcom/venter/hopweb/u/Utils;->openUrl(Ljava/lang/String;Landroid/content/Context;)V

    goto :goto_5f

    :cond_3e
    :goto_3e
    const v0, 0x7f100099

    .line 413
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/PreviewActivity;->toast(I)V

    goto :goto_5f

    .line 399
    :cond_45
    sget-boolean v0, Lcom/venter/hopweb/u/Vers;->isPreviewWithPCMode:Z

    xor-int/2addr v0, v1

    sput-boolean v0, Lcom/venter/hopweb/u/Vers;->isPreviewWithPCMode:Z

    .line 400
    sget-boolean v0, Lcom/venter/hopweb/u/Vers;->isPreviewWithPCMode:Z

    if-eqz v0, :cond_52

    const v0, 0x7f100277

    goto :goto_55

    :cond_52
    const v0, 0x7f100276

    :goto_55
    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    .line 401
    invoke-direct {p0}, Lcom/venter/hopweb/PreviewActivity;->preview()V

    goto :goto_5f

    .line 396
    :cond_5c
    invoke-direct {p0}, Lcom/venter/hopweb/PreviewActivity;->preview()V

    .line 423
    :goto_5f
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

###### Class com.venter.hopweb.PreviewActivity.AnonymousClass1 (com.venter.hopweb.PreviewActivity$1)
.class Lcom/venter/hopweb/PreviewActivity$1;
.super Landroid/webkit/WebChromeClient;
.source "PreviewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/PreviewActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/PreviewActivity;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/PreviewActivity;)V
    .registers 2

    .line 84
    iput-object p1, p0, Lcom/venter/hopweb/PreviewActivity$1;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method

.method static synthetic lambda$onJsConfirm$0(Landroid/webkit/JsResult;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 112
    invoke-virtual {p0}, Landroid/webkit/JsResult;->confirm()V

    return-void
.end method

.method static synthetic lambda$onJsConfirm$1(Landroid/webkit/JsResult;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 115
    invoke-virtual {p0}, Landroid/webkit/JsResult;->cancel()V

    return-void
.end method

.method static synthetic lambda$onJsPrompt$2(Landroid/webkit/JsPromptResult;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 132
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/webkit/JsPromptResult;->confirm(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$onJsPrompt$3(Landroid/webkit/JsPromptResult;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 135
    invoke-virtual {p0}, Landroid/webkit/JsPromptResult;->cancel()V

    return-void
.end method

.method static synthetic lambda$onShowFileChooser$4(Landroid/webkit/ValueCallback;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 4

    .line 148
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    const/4 p1, 0x1

    new-array p1, p1, [Landroid/net/Uri;

    const/4 v0, 0x0

    .line 149
    invoke-static {p2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p2

    aput-object p2, p1, v0

    invoke-interface {p0, p1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$onShowFileChooser$5(Landroid/webkit/ValueCallback;Landroid/content/DialogInterface;)V
    .registers 2

    const/4 p1, 0x0

    .line 153
    invoke-interface {p0, p1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public onJsAlert(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/JsResult;)Z
    .registers 7

    .line 99
    new-instance p1, Lcom/venter/hopweb/w/Dl;

    iget-object p2, p0, Lcom/venter/hopweb/PreviewActivity$1;->this$0:Lcom/venter/hopweb/PreviewActivity;

    const v0, 0x104000a

    invoke-virtual {p2, v0}, Lcom/venter/hopweb/PreviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Alert"

    invoke-direct {p1, p2, v1, p3, v0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 101
    invoke-virtual {p4}, Landroid/webkit/JsResult;->confirm()V

    const/4 p1, 0x1

    return p1
.end method

.method public onJsConfirm(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/JsResult;)Z
    .registers 6

    .line 107
    new-instance p1, Lcom/venter/hopweb/w/Dl;

    iget-object p2, p0, Lcom/venter/hopweb/PreviewActivity$1;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-direct {p1, p2}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 108
    iget-object p2, p1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const-string v0, "Confirm"

    .line 109
    invoke-virtual {p2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    .line 110
    invoke-virtual {p2, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    new-instance p3, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda2;

    invoke-direct {p3, p4}, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda2;-><init>(Landroid/webkit/JsResult;)V

    const v0, 0x1040013

    .line 111
    invoke-virtual {p2, v0, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    new-instance p3, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda3;

    invoke-direct {p3, p4}, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda3;-><init>(Landroid/webkit/JsResult;)V

    const p4, 0x1040009

    .line 114
    invoke-virtual {p2, p4, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p2

    const/4 p3, 0x0

    .line 117
    invoke-virtual {p2, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 118
    invoke-virtual {p1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    const/4 p1, 0x1

    return p1
.end method

.method public onJsPrompt(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/JsPromptResult;)Z
    .registers 7

    .line 124
    new-instance p1, Landroid/widget/EditText;

    iget-object p2, p0, Lcom/venter/hopweb/PreviewActivity$1;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-direct {p1, p2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 125
    invoke-virtual {p1, p4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 126
    new-instance p2, Lcom/venter/hopweb/w/Dl;

    iget-object p4, p0, Lcom/venter/hopweb/PreviewActivity$1;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-direct {p2, p4}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 127
    iget-object p4, p2, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const-string v0, "Prompt"

    .line 128
    invoke-virtual {p4, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p4

    .line 129
    invoke-virtual {p4, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p3

    .line 130
    invoke-virtual {p3, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p3

    new-instance p4, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {p4, p5, p1}, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda0;-><init>(Landroid/webkit/JsPromptResult;Landroid/widget/EditText;)V

    const p1, 0x1040013

    .line 131
    invoke-virtual {p3, p1, p4}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p3, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda1;

    invoke-direct {p3, p5}, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda1;-><init>(Landroid/webkit/JsPromptResult;)V

    const p4, 0x1040009

    .line 134
    invoke-virtual {p1, p4, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const/4 p3, 0x0

    .line 137
    invoke-virtual {p1, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 138
    invoke-virtual {p2}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    const/4 p1, 0x1

    return p1
.end method

.method public onReceivedIcon(Landroid/webkit/WebView;Landroid/graphics/Bitmap;)V
    .registers 5

    .line 93
    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onReceivedIcon(Landroid/webkit/WebView;Landroid/graphics/Bitmap;)V

    .line 94
    iget-object p1, p0, Lcom/venter/hopweb/PreviewActivity$1;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-static {p1}, Lcom/venter/hopweb/PreviewActivity;->-$$Nest$fgetbinding(Lcom/venter/hopweb/PreviewActivity;)Lcom/venter/hopweb/databinding/PreviewBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/PreviewBinding;->toolbar:Lcom/venter/hopweb/w/HWToolBar;

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Lcom/venter/hopweb/PreviewActivity$1;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-virtual {v1}, Lcom/venter/hopweb/PreviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, v0}, Lcom/venter/hopweb/w/HWToolBar;->setLogo(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 3

    .line 87
    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 88
    iget-object p1, p0, Lcom/venter/hopweb/PreviewActivity$1;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-static {p1}, Lcom/venter/hopweb/PreviewActivity;->-$$Nest$fgetbinding(Lcom/venter/hopweb/PreviewActivity;)Lcom/venter/hopweb/databinding/PreviewBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/PreviewBinding;->toolbar:Lcom/venter/hopweb/w/HWToolBar;

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/w/HWToolBar;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebView;",
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/webkit/WebChromeClient$FileChooserParams;",
            ")Z"
        }
    .end annotation

    .line 146
    new-instance p1, Lcom/venter/filepicker/FilePicker;

    iget-object p3, p0, Lcom/venter/hopweb/PreviewActivity$1;->this$0:Lcom/venter/hopweb/PreviewActivity;

    iget-boolean v0, p3, Lcom/venter/hopweb/PreviewActivity;->isNightMode:Z

    invoke-direct {p1, p3, v0}, Lcom/venter/filepicker/FilePicker;-><init>(Landroid/content/Context;Z)V

    .line 147
    new-instance p3, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda4;

    invoke-direct {p3, p2}, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda4;-><init>(Landroid/webkit/ValueCallback;)V

    invoke-virtual {p1, p3}, Lcom/venter/filepicker/FilePicker;->setOnSelectedListener(Lcom/venter/filepicker/OnSelectedListener;)V

    .line 151
    invoke-virtual {p1}, Lcom/venter/filepicker/FilePicker;->show()V

    .line 152
    invoke-virtual {p1}, Lcom/venter/filepicker/FilePicker;->getDialog()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    new-instance p3, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda5;

    invoke-direct {p3, p2}, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda5;-><init>(Landroid/webkit/ValueCallback;)V

    invoke-virtual {p1, p3}, Landroidx/appcompat/app/AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    const/4 p1, 0x1

    return p1
.end method

###### Class com.venter.hopweb.PreviewActivity$1$$ExternalSyntheticLambda0 (com.venter.hopweb.PreviewActivity$1$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/webkit/JsPromptResult;

.field public final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Landroid/webkit/JsPromptResult;Landroid/widget/EditText;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda0;->f$0:Landroid/webkit/JsPromptResult;

    iput-object p2, p0, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda0;->f$1:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda0;->f$0:Landroid/webkit/JsPromptResult;

    iget-object v1, p0, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda0;->f$1:Landroid/widget/EditText;

    invoke-static {v0, v1, p1, p2}, Lcom/venter/hopweb/PreviewActivity$1;->lambda$onJsPrompt$2(Landroid/webkit/JsPromptResult;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.PreviewActivity$1$$ExternalSyntheticLambda1 (com.venter.hopweb.PreviewActivity$1$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/webkit/JsPromptResult;


# direct methods
.method public synthetic constructor <init>(Landroid/webkit/JsPromptResult;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda1;->f$0:Landroid/webkit/JsPromptResult;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda1;->f$0:Landroid/webkit/JsPromptResult;

    invoke-static {v0, p1, p2}, Lcom/venter/hopweb/PreviewActivity$1;->lambda$onJsPrompt$3(Landroid/webkit/JsPromptResult;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.PreviewActivity$1$$ExternalSyntheticLambda2 (com.venter.hopweb.PreviewActivity$1$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/webkit/JsResult;


# direct methods
.method public synthetic constructor <init>(Landroid/webkit/JsResult;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda2;->f$0:Landroid/webkit/JsResult;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda2;->f$0:Landroid/webkit/JsResult;

    invoke-static {v0, p1, p2}, Lcom/venter/hopweb/PreviewActivity$1;->lambda$onJsConfirm$0(Landroid/webkit/JsResult;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.PreviewActivity$1$$ExternalSyntheticLambda3 (com.venter.hopweb.PreviewActivity$1$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/webkit/JsResult;


# direct methods
.method public synthetic constructor <init>(Landroid/webkit/JsResult;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda3;->f$0:Landroid/webkit/JsResult;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda3;->f$0:Landroid/webkit/JsResult;

    invoke-static {v0, p1, p2}, Lcom/venter/hopweb/PreviewActivity$1;->lambda$onJsConfirm$1(Landroid/webkit/JsResult;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.PreviewActivity$1$$ExternalSyntheticLambda4 (com.venter.hopweb.PreviewActivity$1$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/venter/filepicker/OnSelectedListener;


# instance fields
.field public final synthetic f$0:Landroid/webkit/ValueCallback;


# direct methods
.method public synthetic constructor <init>(Landroid/webkit/ValueCallback;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda4;->f$0:Landroid/webkit/ValueCallback;

    return-void
.end method


# virtual methods
.method public final run(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda4;->f$0:Landroid/webkit/ValueCallback;

    invoke-static {v0, p1, p2}, Lcom/venter/hopweb/PreviewActivity$1;->lambda$onShowFileChooser$4(Landroid/webkit/ValueCallback;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V

    return-void
.end method

###### Class com.venter.hopweb.PreviewActivity$1$$ExternalSyntheticLambda5 (com.venter.hopweb.PreviewActivity$1$$ExternalSyntheticLambda5)
.class public final synthetic Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field public final synthetic f$0:Landroid/webkit/ValueCallback;


# direct methods
.method public synthetic constructor <init>(Landroid/webkit/ValueCallback;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda5;->f$0:Landroid/webkit/ValueCallback;

    return-void
.end method


# virtual methods
.method public final onCancel(Landroid/content/DialogInterface;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity$1$$ExternalSyntheticLambda5;->f$0:Landroid/webkit/ValueCallback;

    invoke-static {v0, p1}, Lcom/venter/hopweb/PreviewActivity$1;->lambda$onShowFileChooser$5(Landroid/webkit/ValueCallback;Landroid/content/DialogInterface;)V

    return-void
.end method

###### Class com.venter.hopweb.PreviewActivity.AnonymousClass2 (com.venter.hopweb.PreviewActivity$2)
.class Lcom/venter/hopweb/PreviewActivity$2;
.super Landroid/webkit/WebViewClient;
.source "PreviewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/PreviewActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/PreviewActivity;


# direct methods
.method public static synthetic $r8$lambda$9RgrLsbaOyatB7x3M1DD6B6b430(Lcom/venter/hopweb/PreviewActivity$2;)V
    .registers 1

    invoke-direct {p0}, Lcom/venter/hopweb/PreviewActivity$2;->lambda$onPageStarted$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$YuSNWiet6NZAJCUB51uk2sr-SJU(Lcom/venter/hopweb/PreviewActivity$2;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/PreviewActivity$2;->lambda$onPageFinished$1(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/venter/hopweb/PreviewActivity;)V
    .registers 2

    .line 159
    iput-object p1, p0, Lcom/venter/hopweb/PreviewActivity$2;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method private synthetic lambda$onPageFinished$1(Ljava/lang/String;)V
    .registers 5

    .line 180
    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity$2;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-static {v0}, Lcom/venter/hopweb/PreviewActivity;->-$$Nest$fgetbinding(Lcom/venter/hopweb/PreviewActivity;)Lcom/venter/hopweb/databinding/PreviewBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/PreviewBinding;->toolbar:Lcom/venter/hopweb/w/HWToolBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/w/HWToolBar;->controlProgressBar(Z)V

    .line 181
    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity$2;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-virtual {v0}, Lcom/venter/hopweb/PreviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "isPHPOffline"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 183
    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity$2;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-static {v0}, Lcom/venter/hopweb/PreviewActivity;->-$$Nest$fgetfirstUrl(Lcom/venter/hopweb/PreviewActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_34

    .line 184
    iget-object p1, p0, Lcom/venter/hopweb/PreviewActivity$2;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-static {p1}, Lcom/venter/hopweb/PreviewActivity;->-$$Nest$fgetbinding(Lcom/venter/hopweb/PreviewActivity;)Lcom/venter/hopweb/databinding/PreviewBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/PreviewBinding;->toolbar:Lcom/venter/hopweb/w/HWToolBar;

    const v0, 0x7f100207

    invoke-virtual {p1, v0}, Lcom/venter/hopweb/w/HWToolBar;->setSubtitle(I)V

    :cond_34
    return-void
.end method

.method private synthetic lambda$onPageStarted$0()V
    .registers 3

    .line 165
    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity$2;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-static {v0}, Lcom/venter/hopweb/PreviewActivity;->-$$Nest$fgetbinding(Lcom/venter/hopweb/PreviewActivity;)Lcom/venter/hopweb/databinding/PreviewBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/PreviewBinding;->toolbar:Lcom/venter/hopweb/w/HWToolBar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/w/HWToolBar;->controlProgressBar(Z)V

    .line 166
    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity$2;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-static {v0}, Lcom/venter/hopweb/PreviewActivity;->-$$Nest$fgetbinding(Lcom/venter/hopweb/PreviewActivity;)Lcom/venter/hopweb/databinding/PreviewBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/PreviewBinding;->toolbar:Lcom/venter/hopweb/w/HWToolBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/w/HWToolBar;->setSubtitle(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 4

    .line 172
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 174
    iget-object p1, p0, Lcom/venter/hopweb/PreviewActivity$2;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-static {p1}, Lcom/venter/hopweb/PreviewActivity;->-$$Nest$fgetisFirstPage(Lcom/venter/hopweb/PreviewActivity;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_14

    .line 176
    iget-object p1, p0, Lcom/venter/hopweb/PreviewActivity$2;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-static {p1, p2}, Lcom/venter/hopweb/PreviewActivity;->-$$Nest$fputfirstUrl(Lcom/venter/hopweb/PreviewActivity;Ljava/lang/String;)V

    .line 179
    :cond_14
    iget-object p1, p0, Lcom/venter/hopweb/PreviewActivity$2;->this$0:Lcom/venter/hopweb/PreviewActivity;

    new-instance v0, Lcom/venter/hopweb/PreviewActivity$2$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2}, Lcom/venter/hopweb/PreviewActivity$2$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/PreviewActivity$2;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/venter/hopweb/PreviewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .registers 4

    .line 163
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    .line 164
    iget-object p1, p0, Lcom/venter/hopweb/PreviewActivity$2;->this$0:Lcom/venter/hopweb/PreviewActivity;

    new-instance p2, Lcom/venter/hopweb/PreviewActivity$2$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/venter/hopweb/PreviewActivity$2$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/PreviewActivity$2;)V

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/PreviewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .registers 8

    .line 254
    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity$2;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-virtual {v0}, Lcom/venter/hopweb/PreviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "url"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_78

    .line 257
    :try_start_e
    sget-object v0, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    if-eqz v0, :cond_78

    .line 258
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_78

    .line 260
    new-instance v0, Ljava/io/BufferedInputStream;

    new-instance v1, Ljava/io/FileInputStream;

    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    .line 261
    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 262
    invoke-static {v0}, Ljava/net/URLConnection;->guessContentTypeFromStream(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    .line 263
    new-instance v2, Landroid/webkit/WebResourceResponse;

    const-string v3, "UTF-8"

    invoke-direct {v2, v1, v3, v0}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_72
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_72} :catch_73

    return-object v2

    .line 266
    :catch_73
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    .line 269
    :cond_78
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .registers 8

    const-string v0, "(function() {var xhr = new XMLHttpRequest();xhr.open(\'GET\', \'"

    const/4 v1, 0x0

    .line 192
    :try_start_3
    iget-object v2, p0, Lcom/venter/hopweb/PreviewActivity$2;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-static {v2}, Lcom/venter/hopweb/PreviewActivity;->-$$Nest$fgetbinding(Lcom/venter/hopweb/PreviewActivity;)Lcom/venter/hopweb/databinding/PreviewBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/venter/hopweb/databinding/PreviewBinding;->toolbar:Lcom/venter/hopweb/w/HWToolBar;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/venter/hopweb/w/HWToolBar;->setLogo(Landroid/graphics/drawable/Drawable;)V

    .line 193
    iget-object v2, p0, Lcom/venter/hopweb/PreviewActivity$2;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/venter/hopweb/PreviewActivity;->-$$Nest$fputisFirstPage(Lcom/venter/hopweb/PreviewActivity;Ljava/lang/Boolean;)V

    const-string v2, "intent://"

    .line 195
    invoke-virtual {p2, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1e} :catch_c7

    const/4 v4, 0x1

    if-eqz v2, :cond_4d

    .line 198
    :try_start_21
    invoke-static {p2, v4}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "android.intent.category.BROWSABLE"

    .line 199
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 200
    invoke-virtual {p1, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 201
    invoke-virtual {p1, v3}, Landroid/content/Intent;->setSelector(Landroid/content/Intent;)V

    .line 202
    iget-object p2, p0, Lcom/venter/hopweb/PreviewActivity$2;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-virtual {p2}, Lcom/venter/hopweb/PreviewActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    invoke-virtual {p2, p1, v1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p2

    .line 203
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_46

    .line 204
    iget-object p2, p0, Lcom/venter/hopweb/PreviewActivity$2;->this$0:Lcom/venter/hopweb/PreviewActivity;

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Lcom/venter/hopweb/PreviewActivity;->startActivityIfNeeded(Landroid/content/Intent;I)Z
    :try_end_46
    .catch Ljava/net/URISyntaxException; {:try_start_21 .. :try_end_46} :catch_47
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_46} :catch_c7

    :cond_46
    return v4

    :catch_47
    move-exception p1

    .line 208
    :try_start_48
    invoke-virtual {p1}, Ljava/net/URISyntaxException;->printStackTrace()V

    goto/16 :goto_cb

    :cond_4d
    const-string v2, "blob:"

    .line 211
    invoke-virtual {p2, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6c

    .line 212
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\', true);xhr.responseType = \'blob\';xhr.onload = function(e) {  if (this.status == 200) {    var blob = this.response;    var reader = new FileReader();    reader.readAsDataURL(blob);    reader.onloadend = function() {      var base64data = reader.result.replace(\'data:text/plain;base64,\', \'\');      Android.downloadFileFromBase64(base64data);    }  }};xhr.send();})()"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v3}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return v4

    :cond_6c
    const-string p1, "http://"

    .line 231
    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_cb

    const-string p1, "https://"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_cb

    const-string p1, "file://"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_cb

    const-string p1, "ftp://"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_cb

    const-string p1, "ftps://"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_cb

    const-string p1, "sftp://"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_cb

    const-string p1, "javascript:"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_cb

    const-string p1, "about:blank"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_aa
    .catch Ljava/lang/Exception; {:try_start_48 .. :try_end_aa} :catch_c7

    if-nez p1, :cond_cb

    .line 234
    :try_start_ac
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    .line 235
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-direct {p1, v0, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 p2, 0x30000000

    .line 236
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 238
    iget-object p2, p0, Lcom/venter/hopweb/PreviewActivity$2;->this$0:Lcom/venter/hopweb/PreviewActivity;

    invoke-virtual {p2, p1}, Lcom/venter/hopweb/PreviewActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_c1
    .catch Ljava/lang/Exception; {:try_start_ac .. :try_end_c1} :catch_c2

    goto :goto_c6

    :catch_c2
    move-exception p1

    .line 240
    :try_start_c3
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_c6
    .catch Ljava/lang/Exception; {:try_start_c3 .. :try_end_c6} :catch_c7

    :goto_c6
    return v4

    :catch_c7
    move-exception p1

    .line 245
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_cb
    :goto_cb
    return v1
.end method

###### Class com.venter.hopweb.PreviewActivity$2$$ExternalSyntheticLambda0 (com.venter.hopweb.PreviewActivity$2$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/PreviewActivity$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/PreviewActivity$2;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/PreviewActivity$2;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/PreviewActivity$2$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/PreviewActivity$2;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity$2$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/PreviewActivity$2;

    invoke-static {v0}, Lcom/venter/hopweb/PreviewActivity$2;->$r8$lambda$9RgrLsbaOyatB7x3M1DD6B6b430(Lcom/venter/hopweb/PreviewActivity$2;)V

    return-void
.end method

###### Class com.venter.hopweb.PreviewActivity$2$$ExternalSyntheticLambda1 (com.venter.hopweb.PreviewActivity$2$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/PreviewActivity$2$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/PreviewActivity$2;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/PreviewActivity$2;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/PreviewActivity$2$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/PreviewActivity$2;

    iput-object p2, p0, Lcom/venter/hopweb/PreviewActivity$2$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity$2$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/PreviewActivity$2;

    iget-object v1, p0, Lcom/venter/hopweb/PreviewActivity$2$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/venter/hopweb/PreviewActivity$2;->$r8$lambda$YuSNWiet6NZAJCUB51uk2sr-SJU(Lcom/venter/hopweb/PreviewActivity$2;Ljava/lang/String;)V

    return-void
.end method

###### Class com.venter.hopweb.PreviewActivity$$ExternalSyntheticLambda0 (com.venter.hopweb.PreviewActivity$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/PreviewActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/PreviewActivity;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/PreviewActivity;

    iput-object p2, p0, Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/PreviewActivity;

    iget-object v1, p0, Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/venter/hopweb/PreviewActivity;->$r8$lambda$ZF7_7OnSc_5YxIo3s41HkCdl-fg(Lcom/venter/hopweb/PreviewActivity;Ljava/lang/String;)V

    return-void
.end method

###### Class com.venter.hopweb.PreviewActivity$$ExternalSyntheticLambda1 (com.venter.hopweb.PreviewActivity$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/DownloadListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/PreviewActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/PreviewActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/PreviewActivity;

    return-void
.end method


# virtual methods
.method public final onDownloadStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .registers 14

    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/PreviewActivity;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-wide v5, p5

    invoke-static/range {v0 .. v6}, Lcom/venter/hopweb/PreviewActivity;->$r8$lambda$XQBIV99Xg54_QFuixRIVYdDX6v0(Lcom/venter/hopweb/PreviewActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    return-void
.end method

###### Class com.venter.hopweb.PreviewActivity$$ExternalSyntheticLambda2 (com.venter.hopweb.PreviewActivity$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/PreviewActivity;

.field public final synthetic f$1:Lcom/venter/hopweb/w/base/TextLayout;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/PreviewActivity;Lcom/venter/hopweb/w/base/TextLayout;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/PreviewActivity;

    iput-object p2, p0, Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda2;->f$1:Lcom/venter/hopweb/w/base/TextLayout;

    iput-object p3, p0, Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    iget-object v0, p0, Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/PreviewActivity;

    iget-object v1, p0, Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda2;->f$1:Lcom/venter/hopweb/w/base/TextLayout;

    iget-object v2, p0, Lcom/venter/hopweb/PreviewActivity$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/venter/hopweb/PreviewActivity;->$r8$lambda$XuRm623IUUzCTgwBZnHNvSUdMu4(Lcom/venter/hopweb/PreviewActivity;Lcom/venter/hopweb/w/base/TextLayout;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
